module "vnet" {
  source = "git::https://github.com/RaionTechLab/modules.git//azurerm_virtual_network/20241027"

  name                = "${local.environment}-${local.subscription}-${local.location}-vnet"
  resource_group_name = local.resource_group_name
  location            = local.location
  address_space       = ["10.0.0.0/16"]

  subnets = {
    private-endpoints = {
      name                                          = "snet-private-endpoints"
      address_prefixes                              = ["10.0.1.0/24"]
      private_endpoint_network_policies             = "Disabled"
      private_link_service_network_policies_enabled = false
    }
  }
}
