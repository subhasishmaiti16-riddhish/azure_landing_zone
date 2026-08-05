rgs = {
  resource_group_new1 = {
    rg_name  = "rg_new"
    location = "South Africa North"
  }
  resource_group_new2 = {
    rg_name  = "rg_new1"
    location = "South Africa North"
  }
}

vnets = {
  virtual_net_new1 = {
    vnet_name     = "vnet_new"
    location      = "South Africa North"
    rg_name       = "rg_new"
    address_space = ["10.0.0.0/16"]
  }
}
subnets = {
  subnet_new1 = {
    sub_name         = "frontend_sub_new"
    rg_name          = "rg_new"
    vnet_name        = "vnet_new"
    address_prefixes = ["10.0.1.0/24"]
  }
  subnet_new2 = {
    sub_name         = "backend_sub_new"
    rg_name          = "rg_new"
    vnet_name        = "vnet_new"
    address_prefixes = ["10.0.2.0/24"]
  }
  subnet_new3 = {
    sub_name         = "AzureBastionSubnet"
    rg_name          = "rg_new"
    vnet_name        = "vnet_new"
    address_prefixes = ["10.0.3.0/24"]
  }
}

publics = {
  public_new1 = {
    pip_name          = "pip_new"
    location          = "South Africa North"
    rg_name           = "rg_new"
    allocation_method = "Static"
    sku               = "Standard"
  }
}

nics = {
  network_new1 = {
    nic_name  = "frontend_nic0_new"
    rg_name   = "rg_new"
    location  = "South Africa North"
    sub_name  = "frontend_sub_new"
    vnet_name = "vnet_new"
  }
  network_new2 = {
    nic_name  = "frontend_nic1_new"
    rg_name   = "rg_new"
    location  = "South Africa North"
    sub_name  = "frontend_sub_new"
    vnet_name = "vnet_new"
  }
  network_new3 = {
    nic_name  = "backend_nic0_new"
    rg_name   = "rg_new"
    location  = "South Africa North"
    sub_name  = "backend_sub_new"
    vnet_name = "vnet_new"
  }
  network_new4 = {
    nic_name  = "backend_nic1_new"
    rg_name   = "rg_new"
    location  = "South Africa North"
    sub_name  = "backend_sub_new"
    vnet_name = "vnet_new"
  }
}

nats = {
  nat_gw_new1 = {
    nat_name                = "nat_new"
    location                = "South Africa North"
    rg_name                 = "rg_new"
    sku_name                = "Standard"
    idle_timeout_in_minutes = 10
    zones                   = ["1"]
  }
}

bastions = {
  bastion_host_new1 = {
    bastion_name = "frontend-bastion-new"
    location     = "South Africa North"
    rg_name      = "rg_new"
    sub_name     = "AzureBastionSubnet"
    vnet_name    = "vnet_new"
    pip_name     = "pip_new"

  }
}

keyvalts = {
  key_new1 = {
    key_name     = "key-vault-new-7864"
    location     = "South Africa North"
    rg_name      = "rg_new"
    # secret_name  = "admin-password"
    # secret_value = "Password@123"

  }
}

secures = {
  secure_new1 = {
    rg_name      = "rg_new"
    secret_name  = "admin-password"
    secret_value = "Password@123"
    key_name     = "key-vault-new-7864"
  }
}

vms = {
  machine_new1 = {
    vm_name        = "frontent-vm-new-01"
    rg_name        = "rg_new"
    location       = "South Africa North"
    vm_size        = "Standard_DS11-1_v2"
    admin_username = "adminuser"
    key_name       = "key-vault-new-7864"
    nic_name       = "frontend_nic0_new"
    secret_name    = "admin-password"

  }
  machine_new2 = {
    vm_name        = "frontens-vm-new-02"
    rg_name        = "rg_new"
    location       = "South Africa North"
    vm_size        = "Standard_DS11-1_v2"
    admin_username = "adminuser"
    key_name       = "key-vault-new-7864"
    nic_name       = "frontend_nic1_new"
    secret_name    = "admin-password"

  }
  machine_new3 = {
    vm_name        = "backend-vm-new-01"
    rg_name        = "rg_new"
    location       = "South Africa North"
    vm_size        = "Standard_DS11-1_v2"
    admin_username = "adminuser"
    key_name       = "key-vault-new-7864"
    nic_name       = "backend_nic0_new"
    secret_name    = "admin-password"

  }
  machine_new4 = {
    vm_name        = "backend-vm-new-02"
    rg_name        = "rg_new"
    location       = "South Africa North"
    vm_size        = "Standard_DS11-1_v2"
    admin_username = "adminuser"
    key_name       = "key-vault-new-7864"
    nic_name       = "backend_nic1_new"
    secret_name    = "admin-password"

  }
}