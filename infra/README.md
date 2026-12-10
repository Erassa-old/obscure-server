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

## Verification

```
vagrant ssh server1 -c "ip -br a"
vagrant ssh server1 -c "ping -c 2 192.168.200.1"      # reaches core
vagrant ssh server1 -c "ping -c 2 192.168.100.20"     # reaches server2
vagrant ssh attacker -c "ping -c 2 192.168.100.10"    # reaches server1
vagrant ssh attacker -c "ping -c 2 -W 2 192.168.200.1"  # must FAIL (no route)
```

If `ip -br a` shows interface names other than `enp0s8` / `enp0s9`, fix `infra/ansible/host_vars/*.yml`.
