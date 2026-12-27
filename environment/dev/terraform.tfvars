rgs = {
  rg1 = {
    resource_group_name = "dev_rawat_rg"
    location            = "central india"
  }
}

vnets = {
  vnet1 = {
    virtual_network_name = "dev_rawat_vnet"
    location             = "cental india"
    resource_group_name  = "dev_rawat_rg"
    address_space        = ["10.0.0.0/16"]

  }
}

snets = {
  snet1 = {
    subnet_name          = "dev_rawat_snet"
    resource_group_name  = "dev_rawat_rg"
    virtual_network_name = "dev_rawat_vnet"
    address_prefixes     = ["10.0.1.0/24"]
  }
}

pips = {
  pip1 = {
    public_ip_name      = "Dev_rawat_pip"
    resource_group_name = "dev_rawat_rg"
    location            = "central india"
    allocation_method   = "Static"

  }
}



kvs = {
  kv1 = {
    key_vault_name      = "dev-rawat-kv"
    location            = "centralindia"
    resource_group_name = "dev_rawat_rg"
    sku_name            = "standard"
    secret_name         = "admin_password"
  }
}

vms = {
  vm1 = {
    virtual_machine_name = "dev_rawat_vm"
    location             = "centralindia"
    resource_group_name  = "dev_rawat_rg"

    vm_size        = "Standard_DS1_v2"
    admin_username = "sunilchp470"

    image_publisher = "Canonical"
    image_offer     = "0001-com-ubuntu-server-jammy"
    sku             = "22_04-lts"
    image_version   = "latest"

    nic_name        = "dev-rawat-nic"
    nic_subnet_name = "dev_rawat_snet"
    nic_vnet_name   = "dev_rawat_vnet"

    key_vault_name = "dev_rawat_kv"
    secret_name    = "admin_password"
  }
}