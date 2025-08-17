output "vpc_id" { value = aws_vpc.main.id }
output "public_subnet_id" { value = aws_subnet.public_a.id }
output "security_group_id" { value = aws_security_group.ec2.id }

output "ec2_instance_id" { value = aws_instance.k3s.id }
output "ec2_public_ip" { value = aws_instance.k3s.public_ip }

output "ecr_repository_url" { value = aws_ecr_repository.app.repository_url }
output "s3_bucket_name" { value = aws_s3_bucket.logs.bucket }

output "gha_deploy_role_arn" { value = aws_iam_role.gha_deploy_role.arn }
