variable "secrets" {
    description = "List of key vault secrets to create"
    type = map(object({
        secret_name  = string
        secret_value = string
        kv_name      = string
        rg_name      = string
    }))
}