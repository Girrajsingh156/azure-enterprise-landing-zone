using '../main.bicep'

param environment = 'prod'
param spokeAddressPrefix = '10.30.0.0/16'
param appSubnetPrefix = '10.30.1.0/24'
param dataSubnetPrefix = '10.30.2.0/24'
param keyVaultName = 'kv-lz-prod-core-001'
param tags = {
  Environment: 'prod'
  Owner: 'girraj-singh'
  CostCenter: 'CC-PROD-301'
  ManagedBy: 'Bicep'
}
