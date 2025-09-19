# Define assume role policy
data "aws_iam_policy_document" "assume_role" {
  statement {
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["ec2.amazonaws.com"]
    }
  }
}

module "iam_role_east" {
  source = "./modules/iam-role"

  providers = {
    aws = aws
  }

  role_name          = "example-role-east"
  assume_role_policy = data.aws_iam_policy_document.assume_role.json
  policy_arns        = ["arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess"]
}

# Create role in us-west-2
module "iam_role_west" {
  source = "./modules/iam-role"

  providers = {
    aws = aws.west
  }

  role_name          = "example-role-west"
  assume_role_policy = data.aws_iam_policy_document.assume_role.json
  policy_arns        = ["arn:aws:iam::aws:policy/AmazonEC2FullAccess"]
}