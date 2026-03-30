module "law" {
  source = "git::https://github.com/RaionTechLab/modules.git//azurerm_log_analytics_workspace/20241003"

  name                = "${local.environment}-${local.subscription}-${local.location}-law"
  resource_group_name = local.resource_group_name
  location            = local.location
  sku                 = "PerGB2018"
  retention_in_days   = 30
}
