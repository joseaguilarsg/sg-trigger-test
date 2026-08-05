terraform {
  required_providers {
    null   = { source = "hashicorp/null", version = "~> 3.2" }
    random = { source = "hashicorp/random", version = "~> 3.6" }
    time   = { source = "hashicorp/time", version = "~> 0.11" }
  }
}

# Fixture: wfr-in-flight
#
# A run that stays observable instead of finishing before you can look at it.
# The wait lives in the APPLY phase, produced by a real resource rather than by a
# workflow hook — hooks take their command from the step template, not from the
# workflow, so a hook cannot be told to wait from here.
#
# No cloud credentials: null, random and time are all local providers.

variable "hold_seconds" {
  description = "How long the apply stays in flight. Long enough to open the run, read the header and confirm a cancel without racing the clock."
  type        = number
  default     = 300
}

variable "greeting" {
  type    = string
  default = "hello from stackguardian — in-flight fixture"
}

resource "random_pet" "name" {
  length = 3
}

# Waits BEFORE the rest of the graph, so the run sits in apply with nothing created yet.
resource "time_sleep" "hold" {
  create_duration = "${var.hold_seconds}s"
}

resource "null_resource" "noop" {
  depends_on = [time_sleep.hold]
  triggers = {
    greeting = var.greeting
    pet      = random_pet.name.id
  }
}

output "pet_name" {
  value = random_pet.name.id
}

output "held_for" {
  value = "${var.hold_seconds}s"
}
