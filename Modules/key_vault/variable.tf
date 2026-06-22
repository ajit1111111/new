variable "kvs" {
    description = "List of key vaults to create"
    type = map(object({
        kv_name                 = string
        rg_name                 = string
        location                = string
        tenant_id               = string
        sku_name                = string
        retention_days          = number
        purge_protection_enabled = bool
    }))
}