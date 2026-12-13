export SELF ?= $(MAKE)

SHELL := /bin/bash
.SHELLFLAGS += -e
.ONESHELL:

upgrade ?= false
github_region_code ?= use1
refresh ?= false
aws_account ?= management
aws_sso_session ?= management
github_workspace ?= $(aws_sso_session)-$(region_code)-github
# Only use the tfvars file if it exists
github_tfvars_file = $(HOME)/tfvars/$(aws_account)/github.tfvars
github_tfvars_arg = $(if $(wildcard $(github_tfvars_file)),-var-file="$(github_tfvars_file)",)

## Run terraform init on github workspace
github/init:
	cd github/ && \
		export AWS_DEFAULT_PROFILE=$(aws_sso_session) && \
		export TF_WORKSPACE=$(github_workspace) && \
		terraform init -backend-config="workspaces/$(github_workspace).hcl" -reconfigure -upgrade=$(upgrade)

## Run terraform plan on github workspace
github/plan:
	cd github/ && \
	export AWS_DEFAULT_PROFILE=$(aws_sso_session) && \
	export TF_WORKSPACE=$(github_workspace) && \
	terraform plan $(github_tfvars_arg)

## Run terraform apply on github workspace
github/apply:
	cd github/ && \
		export AWS_DEFAULT_PROFILE=$(aws_sso_session) && \
		export TF_WORKSPACE=$(github_workspace) && \
		terraform apply $(github_tfvars_arg) -refresh-only=$(refresh)

## Run terraform destroy on github workspace
github/destroy:
	cd github/ && \
		terraform destroy $(github_tfvars_arg)

## Run terraform validate on github directory
github/validate: github/init
	cd github/ && terraform validate

## Run terraform providers lock on github directory
github/lock: github/init
	cd github/ && \
		export AWS_DEFAULT_PROFILE=$(aws_sso_session) && \
		export TF_WORKSPACE=$(github_workspace) && \
		terraform providers lock -platform=darwin_amd64 -platform=linux_amd64

## List resources in terraform state for the currently initialized workspace. Example: make github/state/list
github/state/list:
	cd github/ && \
		terraform state list
