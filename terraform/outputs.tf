output "east_role_arn" {
  value = module.iam_role_east.role_arn
}

output "west_role_arn" {
  value = module.iam_role_west.role_arn
}