export SELF ?= $(MAKE)

SHELL := /bin/bash
.SHELLFLAGS += -e
.ONESHELL:

upgrade ?= false
ns1_region_code ?= use1
refresh ?= false
aws_account ?= management
aws_sso_session ?= management
ns1_workspace ?= $(aws_sso_session)-$(region_code)-ns1

## Run terraform init on ns1 workspace
ns1/init:
	cd ns1/ && \
		export AWS_DEFAULT_PROFILE=$(aws_sso_session) && \
		export TF_WORKSPACE=$(ns1_workspace) && \
		terraform init -backend-config="workspaces/$(ns1_workspace).hcl" -reconfigure -upgrade=$(upgrade)

## Run terraform plan on ns1 workspace
ns1/plan:
	cd ns1/ && \
	export AWS_DEFAULT_PROFILE=$(aws_sso_session) && \
	export TF_WORKSPACE=$(ns1_workspace) && \
	terraform plan -var-file="${HOME}/tfvars/$(aws_account)/ns1.tfvars"

## Run terraform apply on ns1 workspace
ns1/apply:
	cd ns1/ && \
		export AWS_DEFAULT_PROFILE=$(aws_sso_session) && \
		export TF_WORKSPACE=$(ns1_workspace) && \
		terraform apply -var-file="${HOME}/tfvars/$(aws_account)/ns1.tfvars" -refresh-only=$(refresh)

## Run terraform destroy on ns1 workspace
ns1/destroy:
	cd ns1/ && \
		terraform destroy -var-file="${HOME}/tfvars/$(aws_account)/ns1.tfvars"

## Run terraform validate on ns1 directory
ns1/validate: ns1/init
	cd ns1/$(directory) && terraform validate

## Run terraform providers lock on ns1 directory
ns1/lock: ns1/init
	cd ns1/ && \
		export AWS_DEFAULT_PROFILE=$(aws_sso_session) && \
		export TF_WORKSPACE=$(ns1_workspace) && \
		terraform providers lock -platform=darwin_amd64 -platform=linux_amd64

## List resources in terraform state for the currently initialized workspace. Example: make ns1/state/list
ns1/state/list:
	cd ns1/ && \
		terraform state list
