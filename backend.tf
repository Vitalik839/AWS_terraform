terraform {
  backend "s3" {
    bucket = "tf-state-lab3-novakovskyi-vitalii-15"
    key    = "env/dev/var-15.tfstate"
    region = "eu-central-1"
  }
}