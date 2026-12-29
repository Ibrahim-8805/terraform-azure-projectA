module "resource_group" {
    source              = "C:\\Users\\Ibrah\\Desktop\\modules\\terraform-azure-resourcegroup"
    resource_group_name = var.resource_group_name
    project_name        = var.project_name
  
}