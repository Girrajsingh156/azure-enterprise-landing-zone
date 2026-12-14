using '../main.bicep'

param environment = 'dev'
param spokeAddressPrefix = '10.10.0.0/16'
param appSubnetPrefix = '10.10.1.0/24'
param dataSubnetPrefix = '10.10.2.0/24'
param keyVaultName = 'kv-lz-dev-core-001'
param tags = {
  Environment: 'dev'
  Owner: 'girraj-singh'
  CostCenter: 'CC-DEV-101'
  ManagedBy: 'Bicep'
}
