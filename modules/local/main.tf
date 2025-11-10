terraform {
  required_version = ">= 1.1.5"

  required_providers {
    local = {
      source = "hashicorp/local"
      version = "2.5.3"
    }
  }

  backend "local" {}
}

provider "local" {}

resource "local_file" "foo" {
  content  = "foo!"
  filename = "${path.module}/foo.bar"
}
