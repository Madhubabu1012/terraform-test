# Spring Boot on ECS Fargate - End-to-End CI/CD with Terraform

Flow: Dev/DevOps -> GitHub (source + Dockerfile + buildspec.yml) -> CodePipeline
-> CodeBuild (docker build, push to ECR) -> CodeDeploy (blue/green) -> ECS Fargate -> ALB -> User

## Steps
1. Copy app-repo-files/Dockerfile and app-repo-files/buildspec.yml to the ROOT of your Spring Boot GitHub repo and push.
2. cd terraform ; copy terraform.tfvars.example to terraform.tfvars and set github_repo.
3. terraform init
4. terraform apply -target=aws_ecr_repository.app      (create ECR first)
5. Push a first image (from any machine with Docker + AWS CLI):
     aws ecr get-login-password --region ap-south-1 | docker login --username AWS --password-stdin <account>.dkr.ecr.ap-south-1.amazonaws.com
     docker build -t <ecr_repository_url>:latest .
     docker push <ecr_repository_url>:latest
6. terraform apply                                       (create everything else)
7. Console > Developer Tools > Settings > Connections > select the PENDING GitHub connection > Update pending connection > authorise.
8. CodePipeline > springboot-ecs-pipeline > Release change.
9. Open the app_url output.

Every git push to the branch now runs build + blue/green deploy automatically.

## Cleanup
terraform destroy
