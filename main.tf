terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
    }
  }
  required_version = ">= 0.13"

  backend "s3" {
    endpoint = "https://storage.yandexcloud.net"
    bucket   = "terraform-object-storage-simdyanov-ru"
    region   = "ru-central1"
    key      = "netology-ru/nginx-netology-ru-instance.tfstate"

    skip_region_validation      = true
    skip_credentials_validation = true
    skip_requesting_account_id  = true
    skip_s3_checksum            = true
  }
}

provider "yandex" {
  folder_id = "b1gdtl2rf29n03bd49nn"
  zone = "ru-central1-a"
}

data "yandex_vpc_network" "default" {
  network_id = "enpnlmaj2n7nigqh28a0"
}

data "yandex_vpc_subnet" "central1-a" {
  subnet_id = "e9bhf0kn9ngk71e56bs7"
}

data "yandex_compute_image" "netology-nginx-image" {
  name = "nginx-v20240310"
}

module "nginx" {
  source = "./modules/nginx"

  subnet_id = data.yandex_vpc_subnet.central1-a.subnet_id
  image_id  = data.yandex_compute_image.netology-nginx-image.image_id
}
