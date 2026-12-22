#!/bin/bash
set -eo pipefail

# Deployment status is owned by the Massdriver backend, which watches the Workflow.
# This step no longer reports it, so just log that the deployment is beginning.
echo "Beginning deployment ${MASSDRIVER_DEPLOYMENT_ID:-}"

# Does proper validation and error handling internally
xo bundle pull
