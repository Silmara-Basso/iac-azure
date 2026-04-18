# iac-azure
Terraform for provisioning data infrastructure through IaC in the Microsoft Azure Cloud


Run the command below to create the Docker image and container

```
docker build -t lab-terraform-azure-image:v1 .

docker run -dit --name lab-iac-azure-v1 -v ./IaC:/iac lab-terraform-azure-image:v1 /bin/bash
```

### In the virtual machine
```
terraform version
```
Install the Azure CLI

```
Reference: https://learn.microsoft.com/en-us/cli/azure/install-azure-cli-linux?pivots=apt

curl -sL https://aka.ms/InstallAzureCLIDeb | sudo bash

az upgrade
```

Sign in to Azure

```
az login
```


### Deploy

```
terraform init

terraform validate

terraform plan -out labiac.tfplan

terraform graph

terraform apply labiac.tfplan

terraform destroy
```
