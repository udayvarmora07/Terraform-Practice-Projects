output "user-password" {
  value = module.iam-module.user-password
  sensitive = true
}