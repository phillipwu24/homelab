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

![Security groups in Entra ID](screenshots/Entra_Groups.png)

![SG-Sales group with assigned members](screenshots/Entra_Groups_Sales_Members.png)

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

![Reader role assigned at resource-group scope](screenshots/Entra_RBAC.png)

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

![Audit log entries showing the user deletion](screenshots/Entra_AuditLogs_UserDeletion.png)

## What I learned
- **Entra roles and Azure RBAC are separate systems.** Entra roles control identity (users, groups, passwords), while RBAC controls resources (VMs, storage, resource groups). A user can be an admin in one and have no access in the other.
- **Least privilege takes deliberate choices.** Helpdesk Administrator was enough for password resets, and Reader at resource-group scope gave view-only access without exposing the rest of the subscription. Assigning roles to groups instead of individuals makes access easier to manage as people join and leave.
- **Offboarding order matters.** Blocking sign-in stops new access immediately, but existing sessions stay active until they're revoked. Deleting first would skip that step and lose the chance to clean up access properly.
- **Deleted doesn't mean gone.** Deleted users can be restored for 30 days, and every change shows up in the audit logs. Both matter when someone is removed by mistake or a change needs to be traced.
