upgrade ?= false
azure_region_code ?= east-us
directory ?= $(@F)
azure_subscription ?= production
azure_workspace ?= $(azure_subscription)-$(azure_region_code)-$(directory)
refresh_only ?= false

## Run terraform init on azure directory
azure/init/%:
	cd azure/$(@F) && \
		export ARM_SUBSCRIPTION_ID=$(az account show --query id -o tsv) && \
		export TF_WORKSPACE=$(azure_workspace) && \
		terraform init -backend-config="workspaces/$(azure_workspace).hcl" -reconfigure -upgrade=$(upgrade)

## Run terraform validate on azure directory
azure/validate/%: azure/init/%
	cd azure/$(directory) && terraform validate

## Run terraform plan on azure directory
azure/plan/%:
	cd azure/$(@F) && \
		export TF_CLI_ARGS_plan="-compact-warnings" && \
		export TF_WORKSPACE=$(azure_workspace) && \
		terraform plan -refresh-only=$(refresh_only)

## Run terraform apply on azure directory
azure/apply/%:
	cd azure/$(@F) && \
		export TF_CLI_ARGS_plan="-compact-warnings" && \
		export TF_WORKSPACE=$(azure_workspace) && \
		terraform apply -refresh-only=$(refresh_only)

## Run terraform providers lock on azure directory
azure/lock/%:
	cd azure/$(@F) && \
		export TF_WORKSPACE=$(azure_workspace) && \
		terraform init -backend-config="workspaces/$(azure_workspace).hcl" -reconfigure -upgrade=true && \
		terraform providers lock -platform=darwin_amd64 -platform=linux_amd64
