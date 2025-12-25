.PHONY: help tree k3s-apply k3s-del

help:
	@echo "Targets:"
	@echo "  make tree      - show repo structure"
	@echo "  make k3s-apply  - apply k3s manifests (later)"
	@echo "  make k3s-del    - delete k3s manifests (later)"

tree:
	@command -v tree >/dev/null 2>&1 || (echo "Installing tree..." && sudo apt-get update && sudo apt-get install -y tree)
	@tree -L 3

k3s-apply:
	sudo k3s kubectl apply -f infra/k8s/

k3s-del:
	sudo k3s kubectl delete -f infra/k8s/ --ignore-not-found=true
