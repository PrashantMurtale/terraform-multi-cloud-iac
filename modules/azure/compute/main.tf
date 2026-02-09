# Azure Compute Module - Virtual Machines
# This module creates Azure VMs with network interfaces

# Network Interface
resource "azurerm_network_interface" "main" {
  count               = var.instance_count
  name                = "${var.environment}-${var.instance_name}-nic-${count.index + 1}"
  location            = var.location
  resource_group_name = var.resource_group_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.subnet_ids[count.index % length(var.subnet_ids)]
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = var.assign_public_ip ? azurerm_public_ip.main[count.index].id : null
  }

  tags = {
    Environment = var.environment
  }
}

# Public IP (optional)
resource "azurerm_public_ip" "main" {
  count               = var.assign_public_ip ? var.instance_count : 0
  name                = "${var.environment}-${var.instance_name}-pip-${count.index + 1}"
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"

  tags = {
    Environment = var.environment
  }
}

# Virtual Machine
resource "azurerm_linux_virtual_machine" "main" {
  count               = var.instance_count
  name                = "${var.environment}-${var.instance_name}-vm-${count.index + 1}"
  location            = var.location
  resource_group_name = var.resource_group_name
  size                = var.vm_size
  admin_username      = var.admin_username

  network_interface_ids = [azurerm_network_interface.main[count.index].id]

  admin_ssh_key {
    username   = var.admin_username
    public_key = var.ssh_public_key
  }

  os_disk {
    name                 = "${var.environment}-${var.instance_name}-osdisk-${count.index + 1}"
    caching              = "ReadWrite"
    storage_account_type = var.os_disk_type
    disk_size_gb         = var.os_disk_size
  }

  source_image_reference {
    publisher = var.image_publisher
    offer     = var.image_offer
    sku       = var.image_sku
    version   = var.image_version
  }

  custom_data = var.custom_data != null ? base64encode(var.custom_data) : null

  tags = {
    Name        = "${var.environment}-${var.instance_name}-${count.index + 1}"
    Environment = var.environment
  }
}

# Associate NICs with NSG
resource "azurerm_network_interface_security_group_association" "main" {
  count                     = var.network_security_group_id != null ? var.instance_count : 0
  network_interface_id      = azurerm_network_interface.main[count.index].id
  network_security_group_id = var.network_security_group_id
}
