# --- root/aws/tf/root/main.tf ---

module "s3" {
  source    = "./modules/s3"
  s3_bucket = local.s3_bucket
}
