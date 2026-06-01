# Terraform configuration for Roche in Zentral Cloud

## Requirements

### Terraform state

To simplify things, we will use your Zentral tenant as Terraform state backend.

 - Go to [the Terraform states page](https://hlrmcos.zentral.cloud/terraform/) in your tenant
 - Add a new state with `config` as slug

### API authentication

First, we will use a superadmin personal API token. Later we can setup a service account with reduced permissions.

 - As a superuser, go to [your profile page](https://hlrmcos.zentral.cloud/accounts/settings/profile/)
 - Add an API token, and copy its value

### Install Terraform on your machine

TBD

## Local Terraform run

We can now apply the configuration. First, we need to finish configuring the Terraform state backend (the username is your email address):

```bash
terraform init \
  -backend-config="username=$ZTL_USERNAME" \
  -backend-config="password=$ZTL_API_TOKEN"
```

We can then see what will change:

```bash
terraform plan
```

To apply the changes:

```bash
terraform apply 
```
