variable "aws_region" {
  description = "AWS region where resources will be provisioned"
  default     = "us-east-1"
}

variable "ami_id" {
  description = "AMI ID for the EC2 instance"
  default     = "ami-020cba7c55df1f615"
}

variable "instance_type" {
  description = "Instance type for the EC2 instance"
  default     = "t2.large"
}
variable "project_name" {
  description = "Project Name"
  default     = "test-project"
}

variable "instance_config" {
type = map(
    object(
      {
        ami = string
        instance_type = string
        tags          = map(string)
        file_name = string
        sg_name = string
      }
    )
  )
  default = {
    instance1 = { ami = "ami-020cba7c55df1f615", instance_type = "t2.large", tags ={Name = "Jenkins Master"}, 
        file_name = "jenkins-master.sh", 
        sg_name = "jenkins_master_sg"
        }
    instance2 = { ami = "ami-020cba7c55df1f615", instance_type = "t2.large" , tags ={Name = "Jenkins Worker"},
        file_name = "jenkins-worker.sh", 
        sg_name =  "jenkins_worker_sg"
        }
  }
}