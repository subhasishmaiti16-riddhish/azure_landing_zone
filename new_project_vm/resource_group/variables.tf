variable "resource_group_new" {
  type = map(object({
    rg_name  = string
    location = string
  }))

}