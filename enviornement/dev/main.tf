module "azurerm_resource_group" {
  source = "../../modules/azurerm_resource_group"
  rgs    = var.rgs
}

module "azurerm_storage_account" {
  depends_on = [module.azurerm_resource_group]
  source     = "../../modules/azurerm_storage_account"
  stgs       = var.stgs

}