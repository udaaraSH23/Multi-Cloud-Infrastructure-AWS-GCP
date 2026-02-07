resource "random_id" "rand" {
  byte_length = 4
}

resource "aws_s3_bucket" "logs" {
  bucket = "${var.env}-logs-${random_id.rand.hex}"
}

resource "aws_s3_bucket_versioning" "versioning" {
  bucket = aws_s3_bucket.logs.id
  versioning_configuration {
    status = "Enabled"
  }
}
