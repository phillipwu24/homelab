# 02 · Group Policy

## Goal
Use Group Policy to apply settings to users and computers centrally instead of configuring each machine by hand.

## Policies created
| GPO | Linked to | What it does |
|---|---|---|
| Password & Lockout Policy | Domain | Minimum length, complexity, lockout after 5 attempts |
| Map Department Drive | Department OUs | Maps `S:` to the department's shared folder |
| Desktop Restrictions | Sales OU | Example: blocks Control Panel |
| Security Baseline | Computers OU | Example: screen lock after 10 minutes |

## Testing
<!-- How you confirmed each policy applied: gpupdate /force, gpresult /r, signing in as a test user -->

## Screenshots
<!-- ![GPO management](screenshots/01-gpmc.png) -->

## What I learned
