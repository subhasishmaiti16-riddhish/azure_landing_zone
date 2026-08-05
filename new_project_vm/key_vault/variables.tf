variable "key_new" {
  type = map(object({
    key_name = string
    location = string
    rg_name  = string
  }))

}