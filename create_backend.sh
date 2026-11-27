#!/bin/bash
## The Storage account name must be unique, and the values below should match your backend.tf
RESOURCE_GROUP_NAME=TF-Backend-RG
STORAGE_ACCOUNT_NAME=tfbackendsgaccgfdgd
CONTAINER_NAME=tfcontainer
REGION="centralindia"

az account set -s "Azure subscription 1"

# Create resource group
az group create --name $RESOURCE_GROUP_NAME --location centralindia

# Create storage account
az storage account create \
  --name $STORAGE_ACCOUNT_NAME \
  --resource-group $RESOURCE_GROUP_NAME \
  --location $REGION \
  --sku Standard_LRS \
  --kind StorageV2

# Create blob container
az storage container create --name $CONTAINER_NAME --account-name $STORAGE_ACCOUNT_NAME

