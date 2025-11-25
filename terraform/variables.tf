variable "region" {
  default = "us-east-1"
}

variable "ami" {
  default = "ami-0fa3fe0fa7920f68e"
}

variable "key_name" {
  default = "ranjit-key-new"
}

variable "instance_type" {
  default = "t3.micro"
}

variable "db_user" {
  default = "admin"
}

variable "db_password" {
  default = "admin123"
}

variable "db_name" {
  default = "projectdb"
}
