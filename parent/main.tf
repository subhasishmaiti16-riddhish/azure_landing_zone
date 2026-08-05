module "rgs" {
    source = "../new_project_vm/resource_group"
    resource_group_new = var.rgs
  
}

module "vnets" {
    depends_on = [ module.rgs ]
    source = "../new_project_vm/virtual_net"
    virtual_net_new = var.vnets
  
}
module "subnets" {
    depends_on = [ module.vnets ]
    source = "../new_project_vm/subnet"
    subnet_new = var.subnets
  
}
module "publics" {
    depends_on = [ module.rgs ]
    source = "../new_project_vm/public"
    public_new = var.publics
  
}
module "nics" {
    depends_on = [ module.vnets ]
    source = "../new_project_vm/nic"
    network_new = var.nics
  
}
module "nats" {
    depends_on = [ module.rgs ]
    source = "../new_project_vm/nat"
    nat_gw_new = var.nats
  
}

module "bastions" {
    depends_on = [ module.vnets, module.publics, module.subnets ]
    source = "../new_project_vm/bastion"
    bastion_host_new = var.bastions
  
}

module "keyvalts" {
    depends_on = [ module.rgs ]
    source = "../new_project_vm/key_vault"
    key_new = var.keyvalts
  
}

module "secure" {
    depends_on = [ module.rgs, module.keyvalts ]
    source = "../new_project_vm/key_vault_secure"
    secure_new = var.secures
  
}

module "vms" {
    depends_on = [ module.nats, module.keyvalts, module.secure ]
    source = "../new_project_vm/vm"
    machine_new = var.vms
  
}

