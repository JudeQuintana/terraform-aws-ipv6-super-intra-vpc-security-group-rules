/*
* # IPv6 Super Intra VPC Secuity Group Rules Description
* - This allowing inbound protocols for IPv6 CIDRs across regions based on rules (ie ssh, icmp, etc) that
*   were used in each intra_vpc_security_group_rules modules for all vpcs in each region.
* - Rule sets for local and peer should be the same. also enforce by validation
*
* - See [security_group_rules.tf](https://github.com/JudeQuintana/terraform-main/blob/main/super_router_revamped_demo/security_group_rules.tf) in the [Super Router Revamped Demo](https://github.com/JudeQuintana/terraform-main/tree/main/super_router_revamped_demo).
*
* Example:
* ```
* module "ipv6_super_intra_vpc_security_group_rules_usw2_to_use1" {
*   source  = "JudeQuintana/ipv6-super-intra-vpc-security-group-rules/aws"
*   version = "1.0.0"
*
*   providers = {
*     aws.local = aws.usw2
*     aws.peer  = aws.use1
*   }
*
*   env_prefix       = var.env_prefix
*   region_az_labels = var.region_az_labels
*   ipv6_super_intra_vpc_security_group_rules = {
*     local = {
*       ipv6_intra_vpc_security_group_rules = module.ipv6_intra_vpc_security_group_rules_usw2
*     }
*     peer = {
*       ipv6_intra_vpc_security_group_rules = module.ipv6_intra_vpc_security_group_rules_use1
*     }
*   }
* }
* ```
*
*/
