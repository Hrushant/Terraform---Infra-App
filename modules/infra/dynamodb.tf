resource "aws_dynamodb_table" "table" {

  name         = "${var.env}-employee-table"
  billing_mode = "PAY_PER_REQUEST"

  hash_key = "EmpID"

  attribute {
    name = "EmpID"
    type = "S"
  }
}