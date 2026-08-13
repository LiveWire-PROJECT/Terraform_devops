resource "azuread_user" "devops_users" {
  for_each = {
    andrew  = "Andrew Smith"
    ken     = "Ken Tanaka"
    faraz   = "Faraz Khan"
    mutsumi = "Mutsumi Ito"
    peter   = "Peter Johnson"
    steve   = "Steve Brown"
    braja   = "Braja Das"
  }
    
  user_principal_name = "${each.key}@waipayan649gmail.onmicrosoft.com"
  display_name        = each.value
  mail_nickname       = each.key
  password            = "TempP@ssword123!"
  department          = "DevOps"
}


data "azuread_user" "owner_user" {
  user_principal_name = "user01@dwaipayan649gmail.onmicrosoft.com"
}

resource "azuread_group" "group1" {
    display_name = "DevOps-ART-RET01"
    owners = [data.azuread_user.owner_user.object_id]
    security_enabled = true
    types            = ["DynamicMembership"]

    dynamic_membership {
        enabled = true
        rule = "users.department -eq \"DevOps\""
      
    }

  
}

