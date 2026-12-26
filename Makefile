.PHONY: help check-tools tf-docker-init tf-docker-plan tf-gcp-init tf-gcp-plan

help:
	@echo "Available targets:"
	@echo "  make check-tools     - Verify Git, Python, Docker, and Terraform versions"
	@echo "  make tf-docker-init  - Initialize Terraform in infra/local-docker"
	@echo "  make tf-docker-plan  - Run terraform plan in infra/local-docker"
	@echo "  make tf-gcp-init     - Initialize Terraform in infra/gcp-bigquery"
	@echo "  make tf-gcp-plan     - Run terraform plan in infra/gcp-bigquery"

check-tools:
	git --version
	python3 --version
	docker --version
	terraform -version

tf-docker-init:
	cd infra/local-docker && terraform init

tf-docker-plan:
	cd infra/local-docker && terraform plan

tf-gcp-init:
	cd infra/gcp-bigquery && terraform init

tf-gcp-plan:
	cd infra/gcp-bigquery && terraform plan