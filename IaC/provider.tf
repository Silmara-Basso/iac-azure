# Start of Terraform block configuration
terraform {
  
  # Specifies the required providers
  required_providers {
    
    # Provedor AzureRM da HashiCorp
    azurerm = {
      
      # Source and provider version
      source  = "hashicorp/azurerm"
      version = "~> 3.0" 
    }
  }
}

# AzureRM provider configuration
provider "azurerm" {
  
  # Enables standard features and functionalities
  features {}
}
