# 07 · Entra ID: Identity & Access Management

## Goal
Manage identity and access for a small simulated organization in Microsoft Entra ID the way an IT admin would: users and groups, least-privilege roles, MFA, and a full joiner/leaver lifecycle.

## Environment
| Item | Details |
|---|---|
| Tenant | Microsoft Entra ID (Azure free account) |
| License | Entra ID Free |
| Test users | `jsmith` (Sales), `mlee` (IT), plus others <!-- list yours --> |
| Azure resources | One empty resource group (no cost) |

## Part 1: Users and groups
- [x] Created fictional users with **Job title** and **Department** filled in
- [x] Created a **security group with assigned membership** (`SG-Sales`) and added users

**Concepts**
| | |
|---|---|
| Security vs Microsoft 365 groups | Security groups grant access to resources; Microsoft 365 groups also create a shared mailbox, Teams team and SharePoint site |
| Assigned vs dynamic | Assigned = added by hand; dynamic = membership calculated from user attributes such as department (needs P1/P2) |
| Owners vs members | Owners manage the group; members receive whatever the group grants |

## Part 2: Roles and least privilege
Azure has two separate role systems:

| | Entra ID roles | Azure RBAC roles |
|---|---|---|
| Controls | Identity: users, groups, passwords | Resources: VMs, storage, resource groups |
| Where | Entra ID → Roles & admins | Subscription / resource group → Access control (IAM) |
| Examples | User Administrator, Helpdesk Administrator | Owner, Contributor, Reader |

**What I tested**
| Test | Expected | Result |
|---|---|---|
| Gave `mlee` **Helpdesk Administrator**, signed in as `mlee` | Can reset a standard user's password; can't create users or change roles | ✅ |
| Gave a user **Reader** on one resource group only | Can view it; can't create anything in it | ✅ |
| Assigned an RBAC role to a **group** instead of a user | Members inherit the role | ✅ |

**Least privilege:** the narrowest role, at the smallest scope, that still lets someone do their job. Avoid Global Administrator and subscription-wide Owner for day-to-day work, and assign roles to groups so access scales.

## Part 3: MFA
| Method | Notes | Used? |
|---|---|---|
| **Security defaults** | Free; requires MFA for everyone, no per-user control (Overview → Properties) | ✅ Used |
| Conditional Access | Microsoft's recommended approach for organizations; needs P1/P2 | Reviewed only |
| Per-user MFA | Legacy; Microsoft recommends against it | Reviewed only |

Also reviewed **Authentication methods → Policies**, which controls which methods users can register (Microsoft Authenticator, FIDO2 and others).

**Test:** signed in as a test user in a private window, changed the temporary password, and registered Microsoft Authenticator.

## Part 4: User lifecycle

### Onboarding (new hire in IT)
1. Created the user with department and job title
2. Added them to the right security groups
3. Assigned roles through group membership
4. User signed in, changed their temporary password and registered MFA

### Offboarding (order matters)
1. **Block sign-in:** stops new sign-ins immediately
2. **Revoke sessions:** signs them out of apps they're already in
3. **Reset password:** the old password is useless if sign-in is ever re-enabled
4. **Remove group memberships and role assignments** (Entra roles and RBAC)
5. **Delete the user:** deleted users stay restorable for 30 days. I restored a deleted user from **Deleted users** and confirmed the account came back
6. **Checked the audit logs** for a record of every change

## Screenshots
<!-- Suggested: SG-Sales members, Helpdesk Administrator assignment, mlee blocked from creating a user, Reader assignment on the resource group (IAM), security defaults setting, Deleted users → restore, audit log entries.
Blur tenant IDs, subscription IDs, domain names and email addresses before uploading. -->

## What I learned
<!-- 2–4 bullets in your own words, e.g. why Entra roles and RBAC are separate, why blocking sign-in comes before deleting -->
