#!/bin/bash

terraform destroy --var-file="stage.tfvars" -var="instance_type=t3.micro" -auto-approve