locals {
  filename = "a1564364"
  content  = "test 123"
}

resource "random_password" "password" {
  length           = 16
  special          = true
  override_special = "!#$%&*()-_=+[]{}<>:?"
  min_numeric      = 11
}

resource "random_uuid" "test" {}

resource "local_file" "testfile1" {
  filename = local.filename
  content  = local.content
}

resource "local_file" "pwdfile" {
  filename = "a123221"
  content  = random_password.password.result
}

output "uuidval" {
  value = random_uuid.test.result
}

output "pwd" {
  value     = random_password.password.result
  sensitive = true
}
