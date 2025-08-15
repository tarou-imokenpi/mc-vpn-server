variable "project" {}
variable "region" { default = "asia-northeast1" }
variable "zone" { default = "asia-northeast1-b" }

variable "machine_type" { default = "e2-micro" }
variable "image" { default = "ubuntu-os-cloud/ubuntu-2204-lts" }
variable "image_type" { default = "pd-standard" }
variable "disk_size" { default = 10 }


variable "wg_port" { default = "51820" }
variable "mc_port" { default = "25565" }
