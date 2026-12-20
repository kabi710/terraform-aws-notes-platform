# Tell Terraform: the existing bucket belongs to this resource block.
import {
  to = aws_s3_bucket.imported
  id = var.existing_bucket_name
}

# You must write the resource block yourself. Import does not write it.
resource "aws_s3_bucket" "imported" {
  bucket = var.existing_bucket_name

  tags = {
    Name = var.existing_bucket_name
  }
}
