variable "subnet_id" {
  description = "Адрес подсети, в которой разворачивается nginx"
  type        = string
}

variable "image_id" {
  description = "Идентификатор образа, с виртуальными хостами под nginx"
  type        = string
}
