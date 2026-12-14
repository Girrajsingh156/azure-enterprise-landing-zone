data "azurerm_policy_definition" "require_tag" {
  display_name = "Require a tag on resources"
}

resource "azurerm_resource_group_policy_assignment" "mandatory_tags" {
  for_each             = toset(var.mandatory_tags)
  name                 = "req-tag-${lower(each.value)}-${var.environment}"
  resource_group_id    = var.resource_group_id
  policy_definition_id = data.azurerm_policy_definition.require_tag.id
  display_name         = "Require ${each.value} tag (${var.environment})"

  parameters = jsonencode({
    tagName = {
      value = each.value
    }
  })
}

resource "azurerm_role_assignment" "rbac_assignments" {
  for_each             = var.rbac_assignments
  scope                = var.resource_group_id
  role_definition_name = each.value.role_definition_name
  principal_id         = each.value.principal_id
}
