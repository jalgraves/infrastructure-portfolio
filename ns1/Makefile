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
# Only use the tfvars file if it exists
ns1_tfvars_file = ${HOME}/tfvars/$(aws_account)/ns1.tfvars
ns1_tfvars_arg = $(if $(wildcard $(aws_tfvars_file)),-var-file="$(ns1_tfvars_filens1)",)

ifeq ($(aws_account),production-use1)
remote_state_bucket = $(PRODUCTION_USE1_TERRAFORM_REMOTE_STATE_BUCKET)
else ifeq ($(aws_account),development-use1)
remote_state_bucket = $(DEVELOPMENT_USE1_TERRAFORM_REMOTE_STATE_BUCKET)
else
remote_state_bucket = $(if $(aws_account),$(aws_account)-terraform-remote-state,)
endif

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
	terraform plan $(ns1_tfvars_arg) -refresh-only=$(refresh_only)

## Run terraform apply on ns1 workspace
ns1/apply:
	cd ns1/ && \
		export AWS_DEFAULT_PROFILE=$(aws_sso_session) && \
		export TF_WORKSPACE=$(ns1_workspace) && \
		terraform apply $(ns1_tfvars_arg) -refresh-only=$(refresh)

## Run terraform destroy on ns1 workspace
ns1/destroy:
	cd ns1/ && \
		terraform destroy $(ns1_tfvars_arg)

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
