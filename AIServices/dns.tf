module "dns_openai" {
  source = "git::https://github.com/RaionTechLab/modules.git//azurerm_private_dns_zone/20250813"

  name                = "privatelink.openai.azure.com"
  resource_group_name = local.resource_group_name

  vnet_links = {
    vnet-link = {
      virtual_network_id   = module.vnet.resource_id
      registration_enabled = false
    }
  }
}
