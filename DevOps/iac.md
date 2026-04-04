# Infrastructure as Code 
Infrastructure Provisioning and Configuration Management are two different stages in DevOps automation
Tools like Terraform and Ansible represent these two areas

## Infrastructure Provisioning
What it means:
Infrastructure provisioning means creating the infrastructure resources needed to run applications

Examples of resources:
Virtual machines
Networks
Load balancers
Databases
Storage

These resources are usually created in cloud platforms like:
Amazon Web Services
Microsoft Azure
Google Cloud

Tool Example: Terraform
Terraform is used to create infrastructure using code (Infrastructure as Code)

Example: Create an EC2 instance in AWS

provider "aws" {
  region = "us-east-1"
}
resource "aws_instance" "web" {
  ami           = "ami-123456"
  instance_type = "t2.micro"
}

When you run:
terraform apply

Terraform will:
Create virtual machine
Create network resources
Allocate storage

So Terraform answers:
What infrastructure should exist?

## Configuration Management
What it means:
Configuration management means setting up software inside the infrastructure

After a server is created, we need to:
Install packages
Configure services
Start applications
Manage updates

Tool Example: Ansible
Ansible configures servers after they are created

Example: Install Nginx on a server

- hosts: webservers
  tasks:
  - name: Install nginx
    apt:
      name: nginx
      state: present

When you run:
ansible-playbook install-nginx.yml

Ansible will:
Connect to server
Install nginx
Configure nginx
Start nginx service

So Ansible answers:
How should the infrastructure be configured?

## Real DevOps Workflow Example

Step-by-step pipeline:

### Step 1 — Provision Infrastructure
Using Terraform:
Create AWS EC2 instance
Create security group
Create network

Result:
New server created

### Step 2 — Configure the Server
Using Ansible:
Install Docker
Install Nginx
Copy application files
Start services

Result:
Server ready to run application

## Simple Analogy
Think of building a restaurant 

Task	                    Tool
Build the building	      Terraform
Install kitchen equipment	Ansible

Terraform creates the building, Ansible sets up the inside

## Key Differences
Feature	      Infrastructure Provisioning	    Configuration Management
Purpose   	  Create infrastructure	          Configure infrastructure
Example Tool	Terraform	                      Ansible
Tasks	        Create servers, networks	      Install software, configure services
Focus	        Infrastructure setup	          Software setup
