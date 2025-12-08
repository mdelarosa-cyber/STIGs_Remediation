# 🛡️ Windows 11 STIG Remediation Project  
**Azure VM Hardening Using Tenable & PowerShell Automation**

This repository contains **DISA STIG remediation PowerShell scripts** created during a hands-on hardening project. An Azure Virtual Machine was scanned using **Tenable**, failed STIGs were identified in the audit results, and each misconfiguration was remediated using targeted PowerShell scripts.

This project demonstrates real-world skills in:

- Vulnerability management & STIG compliance  
- Hardening Windows systems in Azure  
- Writing automated PowerShell remediation scripts  
- Understanding registry-based GPO enforcement  
- Using Tenable to validate remediation  
- Cloud security operations  

---

## 🔎 Project Workflow

1. An Azure Windows 11 VM was deployed as a test environment.  
2. A Tenable vulnerability scan was run against the system.  
3. Failed **DISA STIG checks** were identified under the **Audit** section.  
4. Each STIG failure was reviewed, analyzed, and mapped to its required policy behavior.  
5. A PowerShell remediation script was written for each STIG rule.  
6. Scripts were executed with administrative privileges on the VM.  
7. A Tenable rescan validated successful remediation.  

This repository now contains **10 completed STIG remediations** w

---

## 📂 Repository Contents

### **STIG Remediation Scripts**

| STIG ID | Description | Script Link |
|--------|-------------|-------------|
| WN11-AU-000500 | Configure auditing policies (example remediation) | 🔗 [WN11-AU-000500.ps1](https://github.com/mdelarosa-cyber/STIGs_Remediation/blob/main/STIG/WN11-AU-000500.PS1) |
| WN11-00-000031 | Disable Windows Consumer Features | 🔗 [WN11-00-000031.ps1](https://github.com/mdelarosa-cyber/STIGs_Remediation/blob/main/STIG/WN11-00-000031.ps1) |
| WN11-00-000032 | Disable HTTP Printing | 🔗 [WN11-00-000032.ps1](https://github.com/mdelarosa-cyber/STIGs_Remediation/blob/main/STIG/WN11-00-000032.ps1) |
| WN11-CC-000068 | Configure DPR policy / Min PIN or related STIG | 🔗 [WN11-CC-000068.ps1](https://github.com/mdelarosa-cyber/STIGs_Remediation/blob/main/STIG/WN11-CC-000068%20.ps1) |
| WN11-CC-000090 | Enforce Secure RPC Communication | 🔗 [WN11-CC-000090.ps1](https://github.com/mdelarosa-cyber/STIGs_Remediation/blob/main/STIG/WN11-CC-000090%20.ps1) |
| WN11-CC-000110 | Reprocess GPO Even If Unchanged | 🔗 [WN11-CC-000110.ps1](https://github.com/mdelarosa-cyber/STIGs_Remediation/blob/main/STIG/WN11-CC-000110.ps1) |
| WN11-CC-000197 | Require Hardware TPM for Windows Hello for Business | 🔗 [WN11-CC-000197.ps1](https://github.com/mdelarosa-cyber/STIGs_Remediation/blob/main/STIG/WN11-CC-000197.ps1) |
| WN11-CC-000255 | Disable Windows Installer Elevated Privileges | 🔗 [WN11-CC-000255.ps1](https://github.com/mdelarosa-cyber/STIGs_Remediation/blob/main/STIG/WN11-CC-000255.ps1) |
| WN11-CC-000285 | Enable Protected Credentials Delegation | 🔗 [WN11-CC-000285.ps1](https://github.com/mdelarosa-cyber/STIGs_Remediation/blob/main/STIG/WN11-CC-000285.ps1) |
| WN11-CC-000315 | Require Security Device (TPM) for WHfB | 🔗 [WN11-CC-000315.ps1](https://github.com/mdelarosa-cyber/STIGs_Remediation/blob/main/STIG/WN11-CC-000315.ps1) |

---

## 🛠️ How to Use These Scripts

All scripts are executed with the same workflow:


PS C:\> .\ScriptName.ps1

Must be run from an elevated PowerShell session

Scripts will create registry paths if missing

Required STIG-compliant values are applied automatically

No parameters are required unless you modify/enhance the scripts

Each script includes the following documentation format:

.SYNOPSIS  
.DESCRIPTION  
.USAGE  
Example syntax

---

## 📄 Official DISA STIG Reference

All remediations were based on DISA STIG documentation:

🔗 https://public.cyber.mil/stigs/downloads/

(WN11 — Windows 11 Security Technical Implementation Guide)

You may link directly to the Windows 11 STIG PDF here:

🔗 https://dl.dod.cyber.mil/wp-content/uploads/stigs/zip/U_MS_Windows_11_V1R4_STIG.zip

---

## 🎯 Learning Objectives & Skills Demonstrated

Through this project, I gained hands-on experience in:

STIG interpretation & mapping

Registry-based system hardening

Tenable vulnerability lifecycle management

Azure VM security configuration

PowerShell remediation scripting

Compliance validation workflows

Security baselining and policy enforcement

This project mirrors real SOC, ISSO, and vulnerability analyst responsibilities.

---

## 🚀 Future Enhancements

### Planned improvements:

Add automated compliance checker

Generate before/after Tenable scan comparison report

Convert scripts into a single master remediation module

Include logging, backup, and rollback capabilities

Create Azure Automation runbooks for enterprise deployment

---

## 👤 Author

Marcos De La Rosa
Cybersecurity Analyst | SOC | Azure | Vulnerability Management
GitHub: https://github.com/mdelarosa-cyber

Portfolio: https://github.com/mdelarosa-cyber/mdelarosa-cyber?tab=readme-ov-file

