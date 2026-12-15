
terraform {
  required_providers {
    gitlab = {
      source  = "gitlabhq/gitlab"
      version = "= 18.6.1"
    }
  }

  backend "http" {}

}

provider "gitlab" {
  token = var.gitlab_token
}

resource "gitlab_project_label" "demo" {
  project     = var.gitlab_project_id
  name        = "devops-demo"
  color       = "#FF0000"
  description = "Terraform drift detection demo"
}

