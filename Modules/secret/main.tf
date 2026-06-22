data "azurerm_key_vault" "kv1" {
    for_each = var.secrets
    name                = each.value.kv_name
    resource_group_name = each.value.rg_name
}

resource "azurerm_key_vault_secret" "secret1" {
    for_each = var.secrets
    name         = each.value.secret_name
    value        = each.value.secret_value
    key_vault_id = data.azurerm_key_vault.kv1[each.key].id
}