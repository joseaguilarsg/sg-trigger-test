terraform {
  required_providers {
    null   = { source = "hashicorp/null", version = "~> 3.2" }
    random = { source = "hashicorp/random", version = "~> 3.6" }
  }
}

variable "greeting" {
  type    = string
  default = "hello from stackguardian — trigger test 1"
}

resource "random_pet" "name" {
  length = 3
}

resource "null_resource" "noop" {
  triggers = {
    greeting = var.greeting
    pet      = random_pet.name.id
  }
}

output "pet_name" {
  value = random_pet.name.id
}

output "greeting" {
  value = var.greeting
}
