# Denies requests outside the allowed Region.
#
# NotAction exempts global services. Their API calls are signed for us-east-1
# (or have no Region), so a plain Deny on "*" would lock the whole
# organization out of IAM, STS, Organizations, Route 53, CloudFront and Support.
resource "aws_organizations_policy" "region_restriction" {
  name = "allowed-regions"
  type = "SERVICE_CONTROL_POLICY"

  content = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Sid    = "DenyOutsideAllowedRegions"
      Effect = "Deny"
      NotAction = [
        "account:*",
        "budgets:*",
        "ce:*",
        "cloudfront:*",
        "globalaccelerator:*",
        "health:*",
        "iam:*",
        "organizations:*",
        "route53:*",
        "route53domains:*",
        "shield:*",
        "sts:*",
        "support:*",
        "trustedadvisor:*",
        "waf:*",
        "wafv2:*",
      ]
      Resource = "*"

      Condition = {
        StringNotEquals = {
          "aws:RequestedRegion" = ["ap-south-1"]
        }
      }
    }]
  })
}
