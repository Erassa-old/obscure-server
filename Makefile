LAB = infra/vagrant

help:
	@echo "Targets: hooks, lint, up, down, reset, status"

hooks:
	pre-commit install

lint:
	pre-commit run --all-files

up:
	cd $(LAB) && vagrant up core server1 server2

down:
	cd $(LAB) && vagrant halt

reset:
	cd $(LAB) && vagrant destroy -f && vagrant up core server1 server2

status:
	cd $(LAB) && vagrant status

.PHONY: help hooks lint up down reset status
