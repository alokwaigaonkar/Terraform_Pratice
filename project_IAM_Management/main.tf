terraform {

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }
  }

}

locals {
  users_data = yamldecode(file("${path.module}/users.yaml")).users

  user_role_pair = flatten([for user in user_data : [for role in user.role :{
    username = user.username
    role = user.role
  }]])

}


data "aws_iam_user" "name" {
  user_name = "alokpratice123"
}

output "name" {
  value = data.aws_iam_user.name
}

resource "aws_iam_user_policy" "name" {
  user = data.aws_iam_user.name.user_name
  name = "allow-iam-login-creation"
  policy = jsonencode({
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": [
        "iam:CreateLoginProfile",
        "iam:GetLoginProfile",
        "iam:UpdateLoginProfile",
        "iam:DeleteLoginProfile"
      ],
      "Resource": "arn:aws:iam::*:user/*"
    }
  ]
}
)
}

resource "aws_iam_user" "main" {
  for_each = toset(local.users_data[*].username)
  name = each.value
}

resource "aws_iam_user_login_profile" "name" {
  for_each = aws_iam_user.main
  user = each.value.name
  password_length = 12
  lifecycle {
    ignore_changes = [
      password_length,
      password_reset_required,
      pgp_key,
    ]
  }
}

resource "aws_iam_user_policy_attachment" "name" {
  for_each = {
    for pair in local.user_local.user_role_pair :
    "${pair.username}-${pair.role}" =>pair
  }
  user = aws_iam_user.main[each.value.username].name
  policy_arn = "arn:aws:iam::aws:policy/${each.value.role}"
}

#1. we had the users list in yaml
#2. we converted that list into object list anf flattened it 
#3. then converted that list into unique key value pair by mapping them
# according to the combination of the name and role and forming a mapping pair