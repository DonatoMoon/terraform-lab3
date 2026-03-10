terraform {
  backend "s3" {
    bucket       = "tf-state-lab3-savchenko-andrii-17"
    key          = "env/dev/var17.tfstate"
    region       = "eu-central-1"
    encrypt      = true
    use_lockfile = true
  }
}