resource "aws_iam_user" "iam-user" {
  name = var.iam_users
}

# resource "aws_iam_user" "iam-user" {
#   count = length(var.iam_users)
#   name = var.iam_users[count.index]
# }

# resource "aws_iam_user" "iam-user" {
#   for_each = var.iam_users
#   name = each.value
# }

# resource "aws_iam_user" "iam-user" {
#   for_each = toset(var.iam_users)
#   name = each.value
# }

resource "aws_iam_access_key" "iam-access-key" {
  user = aws_iam_user.iam-user.id
}

resource "aws_iam_user_policy" "iam-user-policy" {
  name = var.iam_users_policy
  user = aws_iam_user.iam-user.id
  policy = jsonencode({
    "Version": "2012-10-17",
    "Statement": [
        {
            "Sid": "AllowEc2andAllowVpcFullAccess",
            "Effect": "Allow",
            "Action": ["ec2:*"],
            "Resource": "*"
        }
    ]
  })
}

resource "aws_iam_user_login_profile" "login-profile" {
  user = aws_iam_user.iam-user.name
  password_length = 17
  password_reset_required = true
}