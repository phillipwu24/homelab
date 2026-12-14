# Home Lab: Active Directory, Microsoft 365 & Azure

A home lab that simulates the IT environment of a small company (**Contoso Lab**, about 15 users in 3 departments). I use it to practise the day-to-day work of a service desk and systems administrator: managing users and access, Group Policy, troubleshooting and documenting fixes. It grows into hybrid identity and Azure as I go.

## Lab environment

| Component | Details |
|---|---|
| Hypervisor | VirtualBox / Hyper-V on a Windows 11 host |
| Domain controller | Windows Server 2022 (evaluation): AD DS, DNS, DHCP |
| Clients | Windows 11 Enterprise (evaluation), joined to the domain |
| Domain | `lab.contoso.local` |
| Network | Internal network `10.0.10.0/24`, DC at `10.0.10.10` |
| Cloud | Entra ID (Azure free account), Microsoft 365 trial, Azure |
| Networking practice | Cisco Packet Tracer |

![Lab diagram](diagrams/lab-diagram.png)
<!-- Export your draw.io diagram as diagrams/lab-diagram.png -->

## Sections

| # | Section | What it covers | Status |
|---|---|---|---|
| 01 | [Active Directory](01-active-directory/) | Domain controller, DNS, DHCP, users, OUs, groups, permissions | 🟡 In progress |
| 02 | [Group Policy](02-group-policy/) | Password policy, drive mapping, desktop and security settings | ⚪ Planned |
| 03 | [Entra ID hybrid identity](03-entra-id-hybrid/) | Entra Connect sync, MFA, self-service password reset | ⚪ Planned |
| 04 | [Networking (Packet Tracer)](04-networking-packet-tracer/) | Subnetting, VLANs, routing, DHCP, troubleshooting | 🟡 Weekly |
| 05 | [Microsoft 365](05-microsoft-365/) | Licensing, Exchange, Teams, SharePoint, Intune | ⚪ Planned |
| 06 | [Azure capstone](06-azure-capstone/) | VNet, VMs, RBAC, backups, monitoring and alerts | ⚪ Planned |
| 07 | [Entra ID identity & access](07-entra-id-identity-access/) | Users, groups, Entra roles vs RBAC, least privilege, MFA, user lifecycle | ✅ Done |

- 🛠️ [Scripts](scripts/): PowerShell automation
- 🧾 [Troubleshooting log](troubleshooting.md): problems I hit and how I fixed them

## Skills practised

Active Directory · Group Policy · DNS / DHCP · Windows Server · Windows 11 · PowerShell · Entra ID · Microsoft 365 · Intune · Azure · Networking fundamentals · Troubleshooting & documentation

## About me

Computer Engineering grad (University of Waterloo) moving into IT support and cloud administration. AZ-900 certified.
[LinkedIn](www.linkedin.com/in/phillip-wu-dev117) <!-- replace with your profile link -->
