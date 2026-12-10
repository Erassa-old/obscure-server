# infra: lab

Vagrant + Ansible lab. Ansible runs inside each guest (`ansible_local`), so a Windows host needs only Vagrant and VirtualBox.

## Topology

| Host | client-net 192.168.100.0/24 | mgmt-net 192.168.200.0/24 | Role |
|---|---|---|---|
| core | none | .1 | server (FastAPI, later) |
| server1 | .10 | .10 | protected host |
| server2 | .20 | .20 | protected host |
| attacker | .100 | none | attack scenarios (starts only on demand) |

The attacker has no route to mgmt-net.

## Requirements

- VirtualBox 7.1.x and Vagrant 2.4.x
- about 4 GB free RAM for core, server1, server2 (plus 1 GB for attacker)

## Commands (run in `infra/vagrant`)

```
vagrant up core server1 server2   # create and provision
vagrant up attacker               # only when needed
vagrant status
vagrant ssh server1
vagrant provision server1         # re-run Ansible
vagrant destroy -f                # remove everything
```

If the box is not found: `vagrant box add bento/ubuntu-24.04 --provider=virtualbox --architecture=amd64`.

`make up`, `make down`, `make reset` wrap the same commands on Linux, macOS and WSL. Plain Windows has no `make`: use `vagrant` directly.

## Verification: network (step 1)

```
vagrant ssh server1 -c "ip -br a"
vagrant ssh server1 -c "ping -c 2 192.168.200.1"
vagrant ssh server1 -c "ping -c 2 192.168.100.20"
vagrant ssh attacker -c "ping -c 2 192.168.100.10"
vagrant ssh attacker -c "ping -c 2 -W 2 192.168.200.1"   # must FAIL (no route)
```

## Interface names

The bento box uses classic names: `eth0` is the NAT adapter (Vagrant SSH), then `eth1`, `eth2` in the order of `private_network` entries in the Vagrantfile. Hosts: server1 and server2 have `eth1` = client-net and `eth2` = mgmt-net; core has `eth1` = mgmt-net. If you change the Vagrantfile, update `host_vars/*.yml`. The firewall role checks that every interface used in the rules exists and stops before applying anything if one is missing.

## Firewall (step 2)

Two tables with separate owners:

- `inet filter`: base policy, deployed by the Ansible role `firewall` (`infra/ansible/roles/firewall`). Drop by default; allowed services are listed per host in `host_vars/*.yml` (`fw_rules_tcp`).
- `inet security_monitor`: dynamic blocks and allowlist, owned by the agent's Firewall Manager. Schema: `agent/firewall/security_monitor.nft`.

Apply: `vagrant provision core server1 server2`. Reload the base rules on a host with `sudo systemctl reload nftables` (never `restart`: it flushes the agent's table).

Checks of the base ruleset:

```
vagrant ssh server1 -c "sudo nft list table inet filter"
vagrant ssh server1 -c "ping -c 2 192.168.200.1"                                   # ICMP allowed
vagrant ssh server1 -c "timeout 3 bash -c '</dev/tcp/192.168.200.1/22' && echo open"   # SSH over mgmt-net: open
vagrant ssh attacker -c "timeout 3 bash -c '</dev/tcp/192.168.100.10/22' && echo open || echo closed"   # closed
```

Manual check of the agent table (blocking works before the agent exists). On server1:

```
sudo nft -f /vagrant/agent/firewall/security_monitor.nft
sudo nft add element inet security_monitor blocked_ipv4 { 192.168.100.100 timeout 5m }
```

Then from the attacker `ping -c 3 192.168.100.10` fails. Back on server1:

```
sudo nft list chain inet security_monitor input     # counter grows
sudo nft delete element inet security_monitor blocked_ipv4 { 192.168.100.100 }
sudo nft delete table inet security_monitor         # clean up
```

The attacker's ping works again after the delete. Allowlist check: put the attacker into both `allow_ipv4` and `blocked_ipv4`; the ping must still work.

## Recovery if the firewall locks you out

`vagrant ssh` runs over the NAT adapter. If it stops working, open the VM console in VirtualBox Manager (login `vagrant`, password `vagrant`) and run:

```
sudo systemctl disable --now nftables
```

Then fix the cause and run `vagrant provision <host>` again; the role re-enables nftables.
