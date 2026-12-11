output "servers" {
  description = "Adresse IP de chaque serveur sur le reseau"
  value = { for name, c in docker_container.web :
  name => one([for n in c.network_data : n.ip_address if n.network_name == docker_network.front.name]) }
}
x=1
