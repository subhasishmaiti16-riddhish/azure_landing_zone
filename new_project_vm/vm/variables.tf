variable "machine_new" {
  #   type = map(object({
  #     vm_name = string
  #     rg_name = string
  #     location = string
  #     vm_size = string
  #     admin_username = string
  #     key_name = string
  #     nic_name = string
  #     secret_name = string 
  #   }))
  type = map(any)
}