variable "vms" {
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