variable "region" {
  description = "This is the cloud hosting region where your webapp will be deployed."
  type        = string
}

variable "prefix" {
  description = "Your unique prefix to identify your infrastructure."
  type        = string
}

variable "name" {
  description = "The name of your webapp."
  type        = string
}
