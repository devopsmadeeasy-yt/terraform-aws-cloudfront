# Terraform on AWS - EP 18 - Amazon CloudFront

Explain origins, cache behavior and HTTPS; place CloudFront in front of the existing ECS application load balancer with Terraform.

## Watch DevOps Made Easy

[YouTube channel](https://www.youtube.com/channel/UCSaN3RgoJ7VGnPs6PnW285A)

## Companion files

- [versions.tf](versions.tf)
- [provider.tf](provider.tf)
- [variables.tf](variables.tf)
- [origin.tf](origin.tf)
- [policies.tf](policies.tf)
- [default.tf](default.tf)
- [static.tf](static.tf)
- [main.tf](main.tf)
- [outputs.tf](outputs.tf)
- [tests/cloudfront.tftest.hcl](tests/cloudfront.tftest.hcl)
- [lab-notes.txt](lab-notes.txt)

[Validation plan](validation-plan.txt)

Examples are for learning in an isolated development environment. Review the validation plan, costs and cleanup before running any commands. No account credentials or production resources should be used.
