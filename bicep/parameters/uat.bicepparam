using '../main.bicep'

param environment = 'uat'
param spokeAddressPrefix = '10.20.0.0/16'
param appSubnetPrefix = '10.20.1.0/24'
param dataSubnetPrefix = '10.20.2.0/24'
param keyVaultName = 'kv-lz-uat-core-001'
param tags = {
  Environment: 'uat'
  Owner: 'girraj-singh'
  CostCenter: 'CC-UAT-201'
  ManagedBy: 'Bicep'
}
