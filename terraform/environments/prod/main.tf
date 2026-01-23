terraform {
  required_version = ">= 1.0"
  
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "AVASA-DevOps-Challenge"
      ManagedBy   = "Terraform"
      Environment = "production"
    }
  }
}

module "ecs_scheduled_task" {
  source = "../../modules/ecs-scheduled-task"

  project_name        = var.project_name
  environment         = var.environment
  schedule_expression = var.schedule_expression
  docker_image        = var.docker_image
  cpu                 = var.cpu
  memory              = var.memory
  aws_region          = var.aws_region
}
