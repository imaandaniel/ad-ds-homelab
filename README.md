# \# Active Directory Domain Services (AD DS) Homelab

# 

# A hands-on Windows Server 2022 homelab built to practice on-premises identity and access management (IAM), organizational governance, PowerShell automation, and security hardening via Group Policy Objects (GPOs).

# 

# \## Objectives

# \- Promote Windows Server 2022 to a Domain Controller (`corp.internal`)

# \- Design department-based Organizational Units (HR, Finance, Engineering, IT-Admins)

# \- Automate bulk user provisioning (20–30 users) from CSV using PowerShell

# \- Configure baseline GPO security policies (account lockout, USB restrictions, mapped drives)

# \- Compare on-prem AD constructs (OUs/GPOs/Security Groups) with AWS IAM concepts

# 

# \## Lab Environment

# \- \*\*Host:\*\* HP Victus 15 (AMD Ryzen 7 7735HS, 16 GB RAM, 512 GB SSD)

# \- \*\*Hypervisor:\*\* Oracle VirtualBox

# \- \*\*VM (`DC01-Corp`):\*\*

# &#x20; - OS: Windows Server 2022 Standard Evaluation (Desktop Experience)

# &#x20; - RAM: 4096 MB (4 GB)

# &#x20; - CPU: 2 vCPUs

# &#x20; - Storage: 50 GB VDI (dynamically allocated)

# &#x20; - Network: NAT (initial setup; will transition to Internal Network post-setup)

# 

# \## Progress Log

# \- \[x] Step 1: Downloaded Server 2022 Eval ISO \& configured `DC01-Corp` VM

# \- \[ ] Step 2: OS installation, hostname, and static IP configuration

# \- \[ ] Step 3: AD DS role installation \& domain promotion

# \- \[ ] Step 4: OU structure \& security groups

# \- \[ ] Step 5: PowerShell CSV user import script

# \- \[ ] Step 6: Baseline GPOs \& testing

# \- \[ ] Step 7: Cloud IAM comparison (AD vs. AWS IAM)

# 

# \## Screenshots

# \### Initial VM Configuration (`DC01-Corp`)

# !\[VirtualBox VM Configuration](screenshots/01-vm-config.png)

