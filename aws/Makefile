export SELF ?= $(MAKE)

SHELL := /bin/bash
.SHELLFLAGS += -e
.ONESHELL:

upgrade ?= false
aws_region_code ?= use1
directory ?= $(@F)
aws_workspace ?= $(aws_account)-$(directory)
aws_account ?= management
aws_profile ?= $(aws_account)
refresh_only ?= false
# Only use the tfvars file if it exists
aws_tfvars_file = $(HOME)/tfvars/$(aws_account)/$(directory).tfvars
aws_tfvars_arg = $(if $(wildcard $(aws_tfvars_file)),-var-file="$(aws_tfvars_file)",)
ifeq ($(aws_account),production-use1)
remote_state_bucket = $(PRODUCTION_USE1_TERRAFORM_REMOTE_STATE_BUCKET)
else ifeq ($(aws_account),development-use1)
remote_state_bucket = $(DEVELOPMENT_USE1_TERRAFORM_REMOTE_STATE_BUCKET)
else
remote_state_bucket = $(if $(aws_account),$(aws_account)-terraform-remote-state-drjq1fqo,)
endif

## Run terraform init on aws directory
aws/init/%:
	cd aws/$(directory) && \
		aws sso login --sso-session $(aws_profile) && \
		export AWS_DEFAULT_PROFILE=$(aws_profile) && \
		export TF_WORKSPACE=$(aws_workspace) && \
		terraform init \
			-reconfigure \
			-upgrade=$(upgrade) \
			-backend-config="workspaces/$(aws_workspace).hcl"  \
			-backend-config="bucket=$(remote_state_bucket)"

## Run terraform plan on aws directory
aws/plan/%:
	cd aws/$(directory) && \
		export AWS_DEFAULT_PROFILE=$(aws_profile) && \
		export TF_CLI_ARGS_plan="-compact-warnings" && \
		export TF_WORKSPACE=$(aws_workspace) && \
		terraform plan $(aws_tfvars_arg) -refresh-only=$(refresh_only)

## Run terraform apply on aws directory
aws/apply/%:
	cd aws/$(directory) && \
		export AWS_DEFAULT_PROFILE=$(aws_profile) && \
		export TF_WORKSPACE=$(aws_workspace) && \
		terraform apply $(aws_tfvars_arg) -refresh-only=$(refresh_only)

## Run terraform apply on specific resource in an aws directory
aws/apply/target/%:
	cd aws/$(directory) && \
		export AWS_DEFAULT_PROFILE=$(aws_profile) && \
		export TF_WORKSPACE=$(aws_workspace) && \
		terraform apply $(aws_tfvars_arg) -target=$(target)

## Run terraform destroy on aws directory
aws/destroy/%:
	cd aws/$(directory) && \
		export AWS_DEFAULT_PROFILE=$(aws_profile) && \
		export TF_WORKSPACE=$(aws_workspace) && \
		terraform destroy $(aws_tfvars_arg)

## Run terraform validate on aws directory
aws/validate/%: aws/init/%
	cd aws/$(directory) && terraform validate

## Run terraform providers lock on aws directory
aws/lock/%:
	cd aws/$(directory) && \
		export AWS_DEFAULT_PROFILE=$(aws_profile) && \
		export TF_WORKSPACE=$(aws_workspace) && \
		terraform init \
			-backend-config="workspaces/$(aws_workspace).hcl" \
			-backend-config="bucket=$(remote_state_bucket)" \
			-reconfigure \
			-upgrade=true && \
		terraform providers lock -platform=darwin_amd64 -platform=linux_amd64

## List resources in terraform state for the currently initialized workspace. Example: make aws/state/list/vpc
aws/state/list/%:
	cd aws/$(@F) && \
		terraform state list
