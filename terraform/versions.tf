terraform {
  required_providers {
    okta = {
      source  = "okta/okta"
      version = "~> 6.11.0"
    }
  }

  # State lives in a remote HTTP backend. CI supplies the address and
  # credentials at init time (GitLab's managed Terraform state), so the
  # config stays empty here and no state is ever committed to the repo.
  backend "http" {}
}
