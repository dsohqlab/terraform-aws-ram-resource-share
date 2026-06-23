module "ram_route53_profile" {
  source = "../../"

  name = "route53-profile"

  shared_resource_arns = {
    route53-profile = "arn:aws:route53profiles:eu-central-1:123456789012:profile/rp-12345ab6c7de8fab"
  }

  principals = {
    staging_acc = "arn:aws:organizations::123456789014:account/o-a100abfooo/9876543210",
    prod_ou     = "arn:aws:organizations::123456789014:ou/o-a100abfooo/ou-00a1-abc1d2e5",
  }
}
