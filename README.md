# Tetris on AWS — Terraform + Ansible
Deploy a browser-playable Tetris game on Amazon Linux 2023 running on Amazon EC2, with AWS infrastructure provisioned by Terraform and server configuration automated by Ansible.

The project demonstrates an infrastructure-as-code workflow from provisioning to configuration and application deployment. Terraform also uses an Amazon S3 remote backend with state locking so the Terraform state is stored remotely and concurrent state operations are protected.


# Proof of deployment

![Live Tetris Deployment](docs/images/live-working-game.png)

## What this project does
1. Terraform provisions the AWS infrastructure required to host the application.
2. Terraform renders an Ansible inventory from the inventory.tftpl template using deployment outputs such as the EC2 public IP and SSH key path.
3. Ansible connects to the EC2 instance over SSH and configures the Amazon Linux 2023 server.
4. Ansible installs and configures Nginx, then deploys the Tetris web application.
5. The application is served to users through the EC2 instance's public endpoint.
6. Terraform stores its state in an S3 remote backend with state locking enabled.

## Architecture 

![Flow Diagram](docs/images/mermaid-diagram.png)

## Prerequisites
Install and configure the following on your workstation:
- An AWS account and AWS CLI credentials with permissions for the resources managed by this project and its S3 backend.
- Terraform.
- Ansible.
- Git.
- An SSH key pair usable for the EC2 instance.
Use the AWS region, instance settings, backend bucket, and variable names defined by your Terraform configuration. Do not copy example values blindly

## Commands to run 

### things to keep in mind --> 
1. Your device should have these 3 installed to deploy game on ec2 --> **terraform** , **ansible** , **aws-cli** 
2. always check the region where you are deploying
3. Like the above projects is deployed in **ap-southeast** 
4. configure things accordingly and what you find most appropriate ... 

---
**after_completing_the_configuration_to_your_own_will , Follow these commands to show it on your production**

```bash
terraform init
terraform validate
terraform plan
terraform apply -auto-approve
```
>> do these one by one , and make sure it does not throw error 

```bash
cd ../ansible/playbooks
ansible all -i inventory.ini -m ping # it should show **pong** | and connection successfull 
ansible-playbook -i inventory.ini install_nginx.yaml
```
### all done , now copy paste your public ip and run ...

```text
http://<your-ec2_instance_public_ip>
```

# Done ✅ , now you can play your tetris game all day long !
