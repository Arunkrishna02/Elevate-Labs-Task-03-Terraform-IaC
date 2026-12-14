
terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 4.0"
    }
  }
}

provider "docker" {
  host = "unix:///var/run/docker.sock"
}

# Download the Nginx image
resource "docker_image" "nginx" {
  name         = "nginx:alpine"
  keep_locally = true
}

# Create the Docker container
resource "docker_container" "nginx" {
  name  = "terraform-day3-nginx"
  image = docker_image.nginx.image_id

  ports {
    internal = 80
    external = 8085
    ip       = "127.0.0.1"
  }
}

# Display the application URL
output "nginx_url" {
  value = "http://localhost:8085"
}

output "container_name" {
  value = docker_container.nginx.name
}

