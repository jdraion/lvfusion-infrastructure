locals {
  location            = "eastus"
  environment         = "l"
  subscription        = "lvfusion"
  resource_group_name = module.rg.name

  rg_lock = {
    kind = "CanNotDelete"
  }

  openai_lock = {
    lock_level = "CanNotDelete"
    notes      = "Cannot delete the resource or its child resources."
  }
}
