module "resource_group" {
    source = "../../module/azurerm_resource_group"
    rgs = {
        manoj = "westus"
        lll = "centralindia"
    }
}

module "virtual_network" {
    depends_on = [ module.resource_group]
    source = "../../module/azurerm_virtual_network"
    vnets = {
        vnet1 = {
            name = "vnettest"
            location  = "westus"
            resource_group_name = "manoj"
            address_space = ["10.0.0.0/24"]
        }
    }

}

module "subnet" {
    depends_on = [ module.virtual_network]
    source = "../../module/azurerm_subnet" 
    snets = {
        snet1 = {
            name = "snetss"
            resource_group_name = "manoj"
            virtual_network_name = "vnettest"
            address_prefixes = ["10,0,0,0/26"]
        }
    }

}

module "public_ip" {
    depends_on = [ module.resource_group]
    source = "../../module/azurerm_public_ip"
    pips = {
        pip1 = {
             name                = "pipn"
  resource_group_name = "manoj"
  location            = "westus"
  allocation_method   = "Dynamic"
        }

    }
}

module "linux_virtual_machine" {
    source = "../../module/azurerm_virtual_machine"
    vms = {
        vm1 = {
     vm_name                = "manoj_vm"
  resource_group_name = "manoj"
  location            = "westus"
  size                = "Standard_DS2V3"
  admin_username      = "manoj_sharm"
  admin_password = "jhkppp_123"
  nic_name = "nic_02"
}
    }
}