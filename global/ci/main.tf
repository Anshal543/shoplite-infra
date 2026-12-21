# GitHub Actions OIDC provider
resource "aws_iam_openid_connect_provider" "github" {
  url = "https://token.actions.githubusercontent.com"

  client_id_list = [
    "sts.amazonaws.com"
  ]
}

# GitHub Actions trust policy
data "aws_iam_policy_document" "github_trust" {
  statement {
    effect = "Allow"

    actions = [
      "sts:AssumeRoleWithWebIdentity"
    ]

    principals {
      type = "Federated"

      identifiers = [
        aws_iam_openid_connect_provider.github.arn
      ]
    }

    condition {
      test     = "StringEquals"
      variable = "token.actions.githubusercontent.com:aud"

      values = [
        "sts.amazonaws.com"
      ]
    }

    condition {
      test     = "StringLike"
      variable = "token.actions.githubusercontent.com:sub"

      values = [
        "repo:${var.github_oidc_subject_prefix}:*"
      ]
    }
  }
}

# IAM role assumed by GitHub Actions
resource "aws_iam_role" "terraform_ci" {
  name = "shoplite-terraform-ci"

  description = "GitHub Actions OIDC role for ShopLite Terraform"

  assume_role_policy = data.aws_iam_policy_document.github_trust.json

  max_session_duration = 3600
}

# Terraform deployment permissions
data "aws_iam_policy_document" "terraform_permissions" {
  statement {
    sid    = "RegionalEC2Management"
    effect = "Allow"

    actions = [
      "ec2:*"
    ]

    resources = ["*"]

    condition {
      test     = "StringEquals"
      variable = "aws:RequestedRegion"
      values   = [var.aws_region]
    }
  }

  statement {
    sid    = "ReadPublicAMIParameters"
    effect = "Allow"

    actions = [
      "ssm:GetParameter",
      "ssm:GetParameters"
    ]

    resources = [
      "arn:aws:ssm:${var.aws_region}::parameter/aws/service/*"
    ]
  }

  statement {
    sid    = "TerraformStateBucketAccess"
    effect = "Allow"

    actions = [
      "s3:ListBucket",
      "s3:GetBucketLocation"
    ]

    resources = [
      "arn:aws:s3:::${var.state_bucket}"
    ]
  }

  statement {
    sid    = "TerraformDevStateAccess"
    effect = "Allow"

    actions = [
      "s3:GetObject",
      "s3:PutObject"
    ]

    resources = [
      "arn:aws:s3:::${var.state_bucket}/envs/dev/terraform.tfstate"
    ]
  }

  statement {
    sid    = "TerraformDevLockAccess"
    effect = "Allow"

    actions = [
      "s3:GetObject",
      "s3:PutObject",
      "s3:DeleteObject"
    ]

    resources = [
      "arn:aws:s3:::${var.state_bucket}/envs/dev/terraform.tfstate.tflock"
    ]
  }
}

resource "aws_iam_role_policy" "terraform_ci" {
  name = "shoplite-terraform-ci-policy"

  role = aws_iam_role.terraform_ci.id

  policy = data.aws_iam_policy_document.terraform_permissions.json
}
