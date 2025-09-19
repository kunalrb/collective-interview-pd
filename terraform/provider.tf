
# provider "aws" {
#     region = "us-east-1"
#     profile = "ll"
  
# }


provider "aws" {
  region  = "us-east-1"
  profile = "ll"
}

provider "aws" {
  alias   = "west"
  region  = "us-west-2"
  profile = "ll"
}