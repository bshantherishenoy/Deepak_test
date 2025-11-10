terraform {
backend "s3" {
bucket = "<YOUR-TF-STATE-BUCKET>"
key = "super-mario/terraform.tfstate"
region = "ap-south-1"
dynamodb_table = "<YOUR-LOCK-TABLE>"
encrypt = true
}
}