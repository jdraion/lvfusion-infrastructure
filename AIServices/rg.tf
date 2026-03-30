module "rg" {
  source = "git::https://github.com/RaionTechLab/modules.git//azurerm_resource_group/20250619"

  name     = "${local.environment}-${local.subscription}-${local.location}-ai-rg"
  location = local.location
  lock     = local.rg_lock
}
