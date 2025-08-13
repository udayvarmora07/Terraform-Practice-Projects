resource "aws_s3_bucket" "test-bucket" {
  bucket = var.s3_bucket

  tags = {
    "Name" = var.s3_bucket
  }
}

resource "aws_s3_object" "bucket_object" {
  bucket = aws_s3_bucket.test-bucket.id

  for_each     = fileset("../../week-1-code/StringScrambledGame/", "*")
  key          = each.value
  source       = "${var.s3_bucket_object_path}/${each.value}"
  content_type = each.value
  # etag         = filemd5("${var.s3_bucket_object_path}/${each.value}")
}

resource "aws_s3_bucket_public_access_block" "allow_public_access" {
  bucket = aws_s3_bucket.test-bucket.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

resource "aws_s3_bucket_policy" "bucket_policy" {
  bucket = aws_s3_bucket.test-bucket.id
  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Sid       = "AllowS3GetObjectAccess",
        Effect    = "Allow",
        Principal = "*",
        Action    = "s3:GetObject",
        Resource  = "${aws_s3_bucket.test-bucket.arn}/*"
      }
    ]
  })
  depends_on = [ aws_s3_bucket_public_access_block.allow_public_access ]
}

resource "aws_s3_bucket_website_configuration" "static_web_hosting" {
  bucket = aws_s3_bucket.test-bucket.id

  index_document {
    suffix = "index.html"
  }
}
