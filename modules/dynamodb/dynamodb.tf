resource "aws_dynamodb_table" "terraform_state_lock" {
  name           = "matsuno-${var.env}-tfstate-lock"
  write_capacity = 1
  read_capacity  = 1
  hash_key       = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }
}