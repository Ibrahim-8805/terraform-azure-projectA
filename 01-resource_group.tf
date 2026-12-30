module "resource_group" {
  source = "git::https://github.com/Ibrahim-8805/terraform-azure-resourcegroup.git?ref=main"

  resource_group_name = "rg-projecta-dev"
  location            = "Australia East"
  project_name        = "projectA"
}
