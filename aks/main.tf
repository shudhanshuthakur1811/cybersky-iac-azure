

resource "azurerm_kubernetes_cluster" "main" {
    name                = var.aks_name
    location            = var.location
    resource_group_name = var.resource_group_name
    dns_prefix = "cybercloud"

    default_node_pool {
      
      name = "default"
      node_count = 1
      vm_size = "standard_dc2as_v5"
      vnet_subnet_id = "/subscriptions/67ff06ff-18a3-4744-b2a7-c8e2917fcabd/resourceGroups/cybersky-devOps/providers/Microsoft.Network/virtualNetworks/vnet-cybersky-dev/subnets/cybersky-subnet-aks"
    }


    identity {
      
      type = "SystemAssigned"
    }

    network_profile {
      
    network_plugin     = "azure"
    service_cidr       = "172.16.0.0/16"
    dns_service_ip     = "172.16.0.10"

    }

  
}

