upgrade ?= false
region_code ?= useast-1
directory ?= $(@F)
gcp_environment ?=  production
gcp_workspace ?= $(gcp_environmet)-$(region_code)-$(directory)
refresh_only ?= false

## Run terraform init on gcp directory
gcp/init/%:
	cd gcp/$(@F) && \
		export TF_WORKSPACE=$(gcp_workspace) && \
		terraform init -backend-config="workspaces/$(gcp_workspace).hcl" -reconfigure -upgrade=$(upgrade)

## Run terraform plan on gcp directory
gcp/plan/%:
	cd gcp/$(@F) && \
		export TF_CLI_ARGS_plan="-compact-warnings" && \
		export TF_WORKSPACE=$(gcp_workspace) && \
		terraform plan -refresh-only=$(refresh_only)

## Run terraform apply on gcp directory
gcp/apply/%:
	cd gcp/$(@F) && \
		export TF_CLI_ARGS_plan="-compact-warnings" && \
		export TF_WORKSPACE=$(gcp_workspace) && \
		terraform apply -refresh-only=$(refresh_only)

## Run terraform providers lock on gcp directory
gcp/lock/%:
	cd gcp/$(@F) && \
		export TF_WORKSPACE=$(gcp_workspace) && \
		terraform init -backend-config="workspaces/$(gcp_workspace).hcl" -reconfigure -upgrade=true && \
		terraform providers lock -platform=darwin_amd64 -platform=linux_amd64
