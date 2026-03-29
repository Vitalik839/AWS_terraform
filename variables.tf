variable "region" {
  description = "AWS Region"
  type        = string
  default     = "eu-central-1"
}

variable "student_surname" {
  type = string
}

variable "student_name" {
  type = string
}

variable "variant_no" {
  type = string
}

variable "web_port" {
  type = number
}

variable "server_name" {
  type = string
}

variable "doc_root" {
  type = string
}