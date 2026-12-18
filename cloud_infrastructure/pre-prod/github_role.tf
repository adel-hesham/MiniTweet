resource "aws_iam_role" "github_role" {
  name = "github_role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        "Effect" : "Allow",
        "Principal" : {
          "Federated" : "arn:aws:iam::${data.aws_caller_identity.current.account_id}:oidc-provider/token.actions.githubusercontent.com"
        },
        "Action" : "sts:AssumeRoleWithWebIdentity",
        "Condition" : {
          "StringEquals" : {
            "token.actions.githubusercontent.com:aud" : "sts.amazonaws.com",
            "token.actions.githubusercontent.com:sub" = "repo:adel-hesham@78402898/MiniTweet@1455702432:environment:${var.environment == "pre-prod" ? "dev" : var.environment}"
          }
        }
      }

    ]
  })
}

resource "aws_iam_role_policy" "github_policy" {
  name = "github_policy"
  role = aws_iam_role.github_role.id

  policy = jsonencode({
    "Version" : "2012-10-17",
    "Statement" : [
      {
        "Effect" : "Allow",
        "Action" : [
          "ecr:GetAuthorizationToken"
        ],
        "Resource" : "*"
      },
      {
        "Effect" : "Allow",
        "Action" : [
          "ecr:BatchCheckLayerAvailability",
          "ecr:InitiateLayerUpload",
          "ecr:UploadLayerPart",
          "ecr:CompleteLayerUpload",
          "ecr:PutImage",
          "ecr:BatchGetImage"
        ],
        "Resource" : "arn:aws:ecr:us-east-1:${data.aws_caller_identity.current.account_id}:repository/minitweet"

      }
    ]
  })
}

data "aws_caller_identity" "current" {}