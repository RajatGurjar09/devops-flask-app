terraform {
  required_providers {
    null = {
      source  = "hashicorp/null"
      version = ">= 3.0"
    }
  }
}

resource "null_resource" "ubuntu_vm" {
  provisioner "local-exec" {
    command = "vagrant up --provision"
  }
}
