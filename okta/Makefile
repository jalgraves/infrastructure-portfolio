export SELF ?= $(MAKE)

SHELL := /bin/bash
.SHELLFLAGS += -e
.ONESHELL:

upgrade ?= false
region_code ?= use1
refresh ?= false
aws_account ?= management
aws_sso_session ?= management
okta_workspace ?= $(aws_sso_session)-$(region_code)-okta
# Only use the tfvars file if it exists
okta_tfvars_file = ${HOME}/tfvars/$(aws_account)/okta.tfvars
okta_tfvars_arg = $(if $(wildcard $(aws_tfvars_file)),-var-file="$(okta_tfvars_file)",)

## Run terraform init on okta workspace
okta/init:
	cd okta/ && \
		export AWS_DEFAULT_PROFILE=$(aws_sso_session) && \
		export TF_WORKSPACE=$(okta_workspace) && \
		terraform init -backend-config="workspaces/$(okta_workspace).hcl" -reconfigure -upgrade=$(upgrade)

## Run terraform plan on okta workspace
okta/plan:
	cd okta/ && \
	export AWS_DEFAULT_PROFILE=$(aws_sso_session) && \
	export TF_WORKSPACE=$(okta_workspace) && \
	terraform plan $(okta_tfvars_arg) -refresh-only=$(refresh_only)

## Run terraform apply on okta workspace
okta/apply:
	cd okta/ && \
		export AWS_DEFAULT_PROFILE=$(aws_sso_session) && \
		export TF_WORKSPACE=$(okta_workspace) && \
		terraform apply $(okta_tfvars_arg) -refresh-only=$(refresh_only)

## Run terraform destroy on okta workspace
okta/destroy:
	cd okta/ && \
		terraform destroy $(okta_tfvars_arg)

## Run terraform providers lock on okta directory
okta/lock: okta/init
	cd okta/ && \
		export AWS_DEFAULT_PROFILE=$(aws_sso_session) && \
		export TF_WORKSPACE=$(okta_workspace) && \
		terraform providers lock -platform=darwin_amd64 -platform=linux_amd64

## List resources in terraform state for the currently initialized workspace. Example: make okta/state/list
okta/state/list:
	cd okta/ && \
		terraform state list
