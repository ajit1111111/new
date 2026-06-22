variable "nics" {
  type = map(object({
  subnet_name = string 
  vnet_name =  string 
   rg_name = string 
   nic_name = string 
   location =  string 
   pip_name = string
   ip_configuration_name = string
   private_ip_address_allocation = optional(string)
 
  }))
  
}



