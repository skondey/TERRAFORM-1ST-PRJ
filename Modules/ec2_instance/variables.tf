variable "instance_type" {
  description = "the type of instance to create"
  default     = "t2.micro"
}

variable "ami_id" {
  description = "AMI ID to use for the EC2 instance"
  default     = "ami-0bdd88bd06d16ba03" # This is the deault Amazon Linux 2 AMI in us-east-1
}

variable "instance_name" {
  description = "Name tag for the instance"
  default     = "terraform-demo"

}
