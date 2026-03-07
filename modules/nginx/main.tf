terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
    }
  }
  required_version = ">= 0.13"
}

resource "yandex_compute_instance" "vm-single-nginx" {
  name        = "vm-single-nginx"
  hostname    = "vm-single-nginx"
  description = "Разворачиваем одиночный веб-сервер"
  platform_id = "standard-v2"

  resources {
    core_fraction = 5
    cores         = 2
    memory        = 1
  }

  boot_disk {
    mode = "READ_WRITE"
    initialize_params {
      image_id = var.image_id
      size     = 10
    }
  }

  network_interface {
    subnet_id = var.subnet_id
    nat       = true
  }

  scheduling_policy {
    preemptible = true
  }

  labels = {
    label = "single-nginx"
  }

  metadata = {
    user-data = "${file("./main.txt")}"
  }
}

output "public_ip" {
  value       = yandex_compute_instance.vm-single-nginx.network_interface[0].nat_ip_address
  description = "Публичный IP-адрес только что созданной виртуальной машины"
}
