# Ansible Three-Tier Architecture

## Project overview
This project demonstrates basic configuration of three server groups using Ansible roles.

## Architecture
```text
                 Ansible Control Node
                         |
          +--------------+--------------+
          |              |              |
       web1             app1           db1
      Nginx            Python         MySQL
   Web server     Application host   Database
```

## Inventory details
Edit `inventory/hosts.ini` and replace the three `YOUR_*_PRIVATE_IP` placeholders with the private IP addresses of your VMs. Update `ansible_user` and the SSH key path if your working SSH setup uses different values.

## Role descriptions
- `webserver`: installs Nginx, deploys a simple HTML template, and starts/enables Nginx.
- `appserver`: installs Python and creates a sample application directory and file. It does not start a production application service.
- `database`: installs MySQL Server and starts/enables the MySQL service. It does not create a database or database user.

## Prerequisites
- Ansible installed on the control node.
- Three reachable Ubuntu servers.
- Passwordless SSH configured from the control node to all servers.
- Sudo privileges on the managed servers.

## Steps to execute
1. Update `inventory/hosts.ini` with the actual private IP addresses and SSH settings.
2. Check connectivity: `ansible all -m ping`.
3. View inventory groups: `ansible-inventory --graph`.
4. Check playbook syntax: `ansible-playbook site.yml --syntax-check`.
5. Run the deployment: `ansible-playbook site.yml -K`.

## Validation
- Nginx: `ansible webservers -m command -a "systemctl is-active nginx"`
- MySQL: `ansible databases -m command -a "systemctl is-active mysql"`
- Application file: `ansible appservers -m command -a "cat /opt/hospital-app/index.html"`
- Website file: `ansible webservers -m command -a "cat /var/www/html/index.html"`

## Notes
This is a basic Ansible configuration demonstration. It configures the three server roles but does not implement application-to-database connectivity or web-to-application reverse proxying. Review firewall/security-group rules before testing network access.

## GitHub
Create a GitHub repository, then connect and push this project using the repository URL:

```bash
git init
git add .
git commit -m "Initial three-tier Ansible project"
git branch -M main
git remote add origin YOUR_GITHUB_REPOSITORY_URL
git push -u origin main
```
