# terraform {
#   backend "s3" {
#     bucket = "iam-users-remote-state-file-uv"
#     key = "stateFile"
#     region = "ap-south-1"
#     shared_config_files = ["~/.aws/credentials"]
#     profile = "user-uv"
#   }
# }

# data "terraform_remote_state" "remote_state" {
#   backend = "s3"

#   config = {
#     bucket = "iam-users-remote-state-file-uv"
#     key = "stateFile"
#     region = "ap-south-1"
#     profile = "user-uv"
#   }
# }

# output "terraform_remote_state_value" {
#   value = data.terraform_remote_state.remote_state
# }

module "iam-module" {
  source = "./modules/iam"
  iam_users = var.iam_users
  iam_users_policy = var.iam_users_policy
}