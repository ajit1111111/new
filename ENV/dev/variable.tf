variable "prgs" {
    type = map(object({
        rg_name = string
        location = string
  
}))
}

  
variable "pvnets" {
    type = map(object({ 
       vnet_name = string
       address_space = list(string)
       rg_name = string
       location = string
    
    }))
       }
    
    
  

       variable "pvsubnets" {
    type = map(object({
    subnet_name = string
    rg_name = string
    vnet_name = string 
    address_prefixes = list(string)
    }))
  
}

       variable "pvpips" {
  
  type = map(object({ 
  pip_name = string
  rg_name = string 
  location = string 
  allocation_method = string


  }))
}
variable "pvnics" {
  type = map(object({
  subnet_name = string 
  vnet_name =  string 
   rg_name = string 
   pip_name = string 
   nic_name = string 
   location =  string 
   ip_configuration_name = string 
   private_ip_address_allocation = optional(string)
 
  }))
  
}
variable "pkvs" {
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
variable "psecrets" {
    description = "List of key vault secrets to create"
    type = map(object({
        secret_name  = string
        secret_value = string
        kv_name      = string
        rg_name      = string
    }))
}


variable "pvms" {
    type = map(object({

nic_name=  string 

rg_name = string 
vm_name = string 
location = string 
size =  string 
admin_username = string
admin_password = string
kv_name = string
secret_name = string


    }))
}