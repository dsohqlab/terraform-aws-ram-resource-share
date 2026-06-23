# terraform-aws-ram-resource-share
Terraform module to create and associate an AWS RAM Resource Share

# Usage

To create an AWS RAM Resource share, define the following input variables:

1. `name` - This will be the name of the AWS RAM Resource Share
2. `shared_resource_arns` - This maps keys to resource ARNs that will be associated with the AWS RAM Resource Share

Optionally, you can associate the the AWS RAM Resource share to pricipals (like an AWS OU or an Account ID) like so:

```hcl
module "ram_route53_profile" {
  source  = "dsohqlab/ram-resource-share/aws"
  version = "~> 1.0.0"

  name = "route53-profile"

  shared_resource_arns = {
    route53-profile = "arn:aws:route53profiles:eu-central-1:123456789012:profile/rp-12345ab6c7de8fab"
  }

  principals = {
    staging_acc = "arn:aws:organizations::123456789014:account/o-a100abfooo/9876543210",
    prod_ou     = "arn:aws:organizations::123456789014:ou/o-a100abfooo/ou-00a1-abc1d2e5",
  }
}
```

## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.11.1 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 6.28 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_aws"></a> [aws](#provider\_aws) | >= 6.28 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [aws_ram_principal_association.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ram_principal_association) | resource |
| [aws_ram_resource_association.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ram_resource_association) | resource |
| [aws_ram_resource_share.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ram_resource_share) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_allow_external_principals"></a> [allow\_external\_principals](#input\_allow\_external\_principals) | Indicates whether principals outside your organization can be associated with the AWS RAM Resource Share. | `bool` | `false` | no |
| <a name="input_name"></a> [name](#input\_name) | Name of the AWS RAM Resource Share. | `string` | n/a | yes |
| <a name="input_permission_arns"></a> [permission\_arns](#input\_permission\_arns) | Specifies the Amazon Resource Names (ARNs) of the RAM permission to associate with the AWS RAM Resource Share. If you do not specify an ARN for the permission, AWS RAM automatically attaches the default version of the permission for each resource type. | `set(string)` | `null` | no |
| <a name="input_principals"></a> [principals](#input\_principals) | A map of keys to AWS Principals (Account ID's, OUs) to associate with the AWS RAM Resource Share. | `map(string)` | `{}` | no |
| <a name="input_region"></a> [region](#input\_region) | The AWS region where resources will be created; if omitted the default provider region is used. | `string` | `null` | no |
| <a name="input_shared_resource_arns"></a> [shared\_resource\_arns](#input\_shared\_resource\_arns) | A map of keys to Resource ARNs to associate with the AWS RAM Resource Share. | `map(string)` | n/a | yes |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_arn"></a> [arn](#output\_arn) | n/a |
| <a name="output_id"></a> [id](#output\_id) | n/a |
| <a name="output_name"></a> [name](#output\_name) | n/a |
