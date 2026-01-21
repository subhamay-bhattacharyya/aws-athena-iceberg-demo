# --- root/aws/tf/root/locals.tf ---

data "aws_region" "current" {}
data "aws_caller_identity" "current" {}
data "aws_kms_key" "kms" { key_id = local.s3_bucket.kms_key_alias }

locals {
  current_region = data.aws_region.current.id

  aws_iceberg_config = jsondecode(file("./input-jsons/aws-iceberg-config.json"))
  s3_bucket_config   = local.aws_iceberg_config["s3-bucket"]

  s3_bucket = {
    name          = "${var.project_name}-${local.s3_bucket_config["name"]}-${var.environment}-${local.current_region}"
    versioning    = local.s3_bucket_config["versioning"],
    kms_key_alias = startswith(local.s3_bucket_config["kms-key-alias"], "alias/") ? local.s3_bucket_config["kms-key-alias"] : "alias/${local.s3_bucket_config["kms-key-alias"]}"
    bucket_policy = null
    # bucket_policy = templatefile("./templates/s3-bucket-policy.tpl", {
    #   aws_account_id = data.aws_caller_identity.current.account_id
    #   bucket_name    = "${var.project_name}-${local.s3_bucket_config["name"]}-${var.environment}-${local.current_region}"
    # })
  }
}