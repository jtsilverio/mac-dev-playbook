.DEFAULT_GOAL := run

.PHONY: deps run dry-run

deps:
	ansible-galaxy install -r requirements.yml

run: deps
	ansible-playbook main.yml --ask-become-pass

dry-run: deps
	ansible-playbook main.yml --ask-become-pass --check
