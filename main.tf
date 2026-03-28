module "resourcegroup" {
    source = "./resourcegroup"
    resourcegroup_name = "avi"
    location = "West Europe"  
}

module "storageaccount" {
    source = "./storageaccount"
    resourcegroup_name = module.resourcegroup.rg_name_output
    location = module.resourcegroup.location_output
    storageaccount_name = "sto336699"
}

module "virtualnetwork" {
    source = "./network"
    resourcegroup_name = module.resourcegroup.rg_name_output
    location = module.resourcegroup.location_output
    vnet_name = "demo-vent002"
    app_subnet = "app-subnet"
    db_subnet = "db-subnet"      
}

module "networkcard" {
    source = "./interfacecard"
    resourcegroup_name = module.resourcegroup.rg_name_output
    location = module.resourcegroup.location_output
    nic_name = "demo-nic001"
    app_subnetid = module.virtualnetwork.app_subnetid_output
    pip_id = module.publicip.pip_id_output
}
 
module "publicip" {
  source = "./publicip"
  resourcegroup_name = module.resourcegroup.rg_name_output
  location = module.resourcegroup.location_output
  pip_name = "demo-pip001"
}

module "nsg" {
    source = "./securitygroup"
    resourcegroup_name = module.resourcegroup.rg_name_output
    location = module.resourcegroup.location_output
    app_subnetid = module.virtualnetwork.app_subnet_output
    nsg_name = "demo-nsg001"
  
}



