# Data block for VPC with ID
data "aws_vpc" "vpc" {
  id = var.vpc_id
}

# Data block for current AWS account ID
data "aws_caller_identity" "current" {}

# Data block for AWS region
data "aws_region" "current" {}

data "aws_ssm_parameter" "aws_sdk_pandas_layer" {
  name = "/aws/service/aws-sdk-pandas/3.18.0/py3.14/x86_64/layer-arn"
}

# Data block for master user password secret for RDS database
data "aws_secretsmanager_secret_version" "master_user_secret" {
  secret_id = var.master_user_secret_id
}
