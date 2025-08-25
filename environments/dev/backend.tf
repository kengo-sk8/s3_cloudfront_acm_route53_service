terraform {
  backend "s3" {
    bucket         = "matsuno-dev-tfstate"
    region         = "ap-northeast-1"
    key            = "terraform.json"
    dynamodb_table = "matsuno-dev-tfstate-lock"
  }
}
