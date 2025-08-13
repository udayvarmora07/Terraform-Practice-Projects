#!/bin/bash

terraform apply --var-file="stage.tfvars" -var="instance_type=t2.micro" -auto-approve