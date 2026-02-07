resource "aws_dynamodb_table" "meta" {
  name         = "${var.env}-metadata"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "id"

  attribute {
    name = "id"
    type = "S"
  }
}
