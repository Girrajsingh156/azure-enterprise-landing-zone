param environment string
param requiredTags array = ['Environment', 'Owner', 'CostCenter', 'ManagedBy']

// Built-in policy: Require a tag on resources
var requireTagPolicyId = '/providers/Microsoft.Authorization/policyDefinitions/871b6d14-10aa-478d-b590-94f262ecfa99'

resource tagPolicies 'Microsoft.Authorization/policyAssignments@2023-04-01' = [for tagName in requiredTags: {
  name: 'req-${toLower(tagName)}-${environment}'
  properties: {
    displayName: 'Require ${tagName} tag (${environment})'
    policyDefinitionId: requireTagPolicyId
    parameters: {
      tagName: {
        value: tagName
      }
    }
  }
}]
