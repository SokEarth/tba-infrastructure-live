remote_state {
  backend = "s3"
  generate = {
    path      = "state.tf"
    if_exists = "overwrite_terragrunt"
  }

  config = {
    profile = "somto"
    role_arn = "arn:aws:iam"
    bucket = "tba-terraform-state"

    key = "${path_relative_to_include()}/terraform.tfstate"
    region = "eu-north-1"
    encrypt = true
    dynamodb_table = "terraform_lock_table"
  }
}

generate "provider" {
  path = "provider.tf"
  if_exists = "overwrite_terragrunt"

  contents = <<EOF
provider "aws" {
  region = "eu-north-1"
  profile = "somto"

  assume_role {
    session_name = "tba-1"
    role_arn = "arn:aws:iam"
  }
}
EOF
}