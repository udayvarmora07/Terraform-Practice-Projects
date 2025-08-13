#!/bin/bash

terraform plan --var-file="stage.tfvars" -var="instance_type=t2.micro"