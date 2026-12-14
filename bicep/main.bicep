@allowed(['dev', 'uat', 'prod'])
param environment string
param location string = resourceGroup().location
param spokeAddressPrefix string
param appSubnetPrefix string
param dataSubnetPrefix string
param keyVaultName string
param tags object

module network 'modules/network.bicep' = {
  name: 'deploy-network-${environment}'
  params: {
    environment: environment
    location: location
    spokeAddressPrefix: spokeAddressPrefix
    appSubnetPrefix: appSubnetPrefix
    dataSubnetPrefix: dataSubnetPrefix
    tags: tags
  }
}

module security 'modules/keyvault.bicep' = {
  name: 'deploy-security-${environment}'
  params: {
    environment: environment
    location: location
    keyVaultName: keyVaultName
    enablePurgeProtection: environment != 'dev'
    tags: tags
  }
}

module governance 'modules/policy-tags.bicep' = {
  name: 'deploy-governance-${environment}'
  params: {
    environment: environment
  }
}

output spokeVnetId string = network.outputs.spokeVnetId
output keyVaultUri string = security.outputs.keyVaultUri
output managedIdentityId string = security.outputs.managedIdentityId
