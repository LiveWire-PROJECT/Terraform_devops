resource "azuread_user" "devops_users" {
  for_each = {
    andrew  = "Andrew Smith"
    ken     = "Ken Tanaka"
    faraz   = "Faraz Khan"
    mutsumi = "Mutsumi Ito"
  }
    
  user_principal_name = "${each.key}@dwaipayan649gmail.onmicrosoft.com"
  display_name        = each.value
  mail_nickname       = each.key
  password            = "TempP@ssword123!"
  department          = "DevOps"
}


data "azuread_user" "owner_user" {
  user_principal_name = "user01@dwaipayan649gmail.onmicrosoft.com"
}


data "azurerm_subscription" "primary" {
}

resource "azuread_group" "group1" {
    display_name = "DevOps-ART-RET01"
    owners = [data.azuread_user.owner_user.object_id]
    security_enabled = true


   

  
}

resource "azuread_group_member" "members" {
    for_each = azuread_user.devops_users
    group_object_id = azuread_group.group1.object_id
    member_object_id = each.value.object_id


  
}

resource "azurerm_role_assignment" "acr_push" {
  scope                = data.azurerm_subscription.primary.id 
  role_definition_name = "AcrPush"
  principal_id         = azuread_group.group1.object_id
}

resource "azurerm_role_assignment" "acr_pull" {
  scope                = data.azurerm_subscription.primary.id 
  role_definition_name = "AcrPull"
  principal_id         = azuread_group.group1.object_id
}

resource "azurerm_role_assignment" "acr_delete" {
  scope                = data.azurerm_subscription.primary.id 
  role_definition_name = "AcrDelete"
  principal_id         = azuread_group.group1.object_id
}




