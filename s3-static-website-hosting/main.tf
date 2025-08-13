module "s3-module" {
  source        = "./modules/s3"
  s3_bucket     = "test-bucket-uv-static-web-hosting-7"
  s3_bucket_key = "static_website"
  s3_bucket_object_path = "~/week-1-code/StringScrambledGame/"
}
