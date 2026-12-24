# Active Directory Domain Services (AD DS) Homelab

A hands-on Windows Server 2022 homelab built to practice on-premises identity and access management (IAM), organizational governance, PowerShell automation, and security hardening via Group Policy Objects (GPOs).

## Objectives
- Promote Windows Server 2022 to a Domain Controller (`corp.internal`)
- Design department-based Organizational Units (HR, Finance, Engineering, IT-Admins)
- Automate bulk user provisioning (20–30 users) from CSV using PowerShell
- Configure baseline GPO security policies (account lockout, USB restrictions, mapped drives)
- Compare on-prem AD constructs (OUs/GPOs/Security Groups) with AWS IAM concepts

## Lab Environment
- **Host:** HP Victus 16 (AMD Ryzen 7 7735HS, 16 GB RAM, 512 GB SSD)
- **Hypervisor:** Oracle VirtualBox
- **VM (`DC01-Corp`):**
  - OS: Windows Server 2022 Standard Evaluation (Desktop Experience)
  - RAM: 4096 MB (4 GB)
  - CPU: 2 vCPUs
  - Storage: 50 GB VDI (dynamically allocated)
  - Network: NAT (initial setup; will transition to Internal Network post-setup)

## Progress Log
- [x] Step 1: Downloaded Server 2022 Eval ISO & configured `DC01-Corp` VM
- [x] Step 2: OS installation, hostname, and static IP configuration
- [x] Step 3: AD DS role installation & domain promotion
- [x] Step 4: OU structure & security groups
- [x] Step 5: PowerShell CSV user import script
- [x] Step 6: Baseline GPOs & testing
- [x] Step 7: Cloud IAM comparison (AD vs. AWS IAM)

## Screenshots
### Initial VM Configuration (`DC01-Corp`)
![VirtualBox VM Configuration](screenshots/01-vm-config.png)

### Hostname & Static IP Configuration (`DC01`)
![Hostname and Static IP](screenshots/02-hostname-static-ip.png)

### Domain Controller Promotion (`corp.internal`)
![Domain Controller Promotion](screenshots/03-ad-ds-promoted.png)

### Organizational Units & Security Groups
![OU Structure and Security Groups](screenshots/04-ou-structure.png)

### Automated Bulk User Provisioning (PowerShell + CSV)
#### Engineering OU (7 users + `GRP-Engineering`)
![Engineering OU](screenshots/05-Engineering-users-created.png)

#### Finance OU (7 users + `GRP-Finance`)
![Finance OU](screenshots/05-Finance-users-created.png)

#### HR OU (7 users + `GRP-HR`)
![HR OU](screenshots/05-HR-users-created.png)

#### IT-Admins OU (7 users + `GRP-IT-Admins`)
![IT-Admins OU](screenshots/05-ITAdmins-users-created.png)

- Automation script and sample input schema: [`scripts/provision_users.ps1`](scripts/provision_users.ps1) and [`scripts/users.csv`](scripts/users.csv) *(passwords scrubbed; lab uses temporary mock accounts only)*

### Baseline Group Policy Objects (`GPO-Block-USB-Restricted`)
![GPO Security Policies](screenshots/06-gpo-security-policies.png)

## On-Premises Active Directory vs. AWS IAM

| Concept | On-Premises AD DS (`corp.internal`) | AWS IAM Equivalent |
| :--- | :--- | :--- |
| **Top-Level Boundary** | Forest / Domain (`corp.internal`) | AWS Organization / AWS Account |
| **Organizational Hierarchy** | Organizational Units (`HR`, `Finance`, `Engineering`, `IT-Admins`) | AWS Organizations Organizational Units (OUs) |
| **User Identity** | AD User (`arahman@corp.internal`) | IAM User / IAM Identity Center User |
| **Access Grouping** | Security Groups (`GRP-Finance`, `GRP-HR`) | IAM Groups (or Identity Center Groups) |
| **Policy & Guardrails** | Group Policy Objects (`Default Domain Policy`, `GPO-Block-USB-Restricted`) | Service Control Policies (SCPs) & IAM Policies |
| **Password / Lockout Rules** | Account Lockout Policy (5 attempts / 15 min) | IAM Account Password Policy & MFA |
| **Privileged Access** | `Domain Admins` / `IT-Admins` | IAM Roles (temporary credentials via STS) |
| **Automation** | PowerShell (`Import-Csv`, `New-ADUser`) | AWS CLI, Terraform, or CloudFormation |
