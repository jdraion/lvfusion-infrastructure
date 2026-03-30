resource "azurerm_cognitive_account_rai_policy" "grated" {
  name                 = "GRated"
  cognitive_account_id = module.openai.resource_id
  base_policy_name     = "Microsoft.Default"

  content_filter {
    name               = "Hate"
    filter_enabled     = true
    block_enabled      = true
    severity_threshold = "Low"
    source             = "Prompt"
  }

  content_filter {
    name               = "Hate"
    filter_enabled     = true
    block_enabled      = true
    severity_threshold = "Low"
    source             = "Completion"
  }

  content_filter {
    name               = "Sexual"
    filter_enabled     = true
    block_enabled      = true
    severity_threshold = "Low"
    source             = "Prompt"
  }

  content_filter {
    name               = "Sexual"
    filter_enabled     = true
    block_enabled      = true
    severity_threshold = "Low"
    source             = "Completion"
  }

  content_filter {
    name               = "Violence"
    filter_enabled     = true
    block_enabled      = true
    severity_threshold = "Low"
    source             = "Prompt"
  }

  content_filter {
    name               = "Violence"
    filter_enabled     = true
    block_enabled      = true
    severity_threshold = "Low"
    source             = "Completion"
  }

  content_filter {
    name               = "SelfHarm"
    filter_enabled     = true
    block_enabled      = true
    severity_threshold = "Low"
    source             = "Prompt"
  }

  content_filter {
    name               = "SelfHarm"
    filter_enabled     = true
    block_enabled      = true
    severity_threshold = "Low"
    source             = "Completion"
  }
}

module "openai" {
  source = "git::https://github.com/RaionTechLab/modules.git//azurerm_cognitive_account/20241022"

  name                          = "${local.environment}-${local.subscription}-${local.location}-oai"
  resource_group_name           = local.resource_group_name
  location                      = local.location
  kind                          = "OpenAI"
  sku_name                      = "S0"
  custom_subdomain_name         = "${local.environment}-${local.subscription}-${local.location}-oai"
  public_network_access_enabled = false
  workspace_id                  = module.law.resource_id
  subnet_id                     = module.vnet.subnets["snet-private-endpoints"]
  lock                          = local.openai_lock

  private_dns_zone_group = {
    name                 = "default"
    private_dns_zone_ids = [module.dns_openai.resource_id]
  }

  deployments = {
    gpt-4o-mini = {
      name            = "gpt-4o-mini"
      rai_policy_name = azurerm_cognitive_account_rai_policy.grated.name
      model = {
        format  = "OpenAI"
        name    = "gpt-4o-mini"
        version = "2024-07-18"
      }
      sku = {
        name     = "GlobalStandard"
        capacity = 10
      }
    }
  }
}
