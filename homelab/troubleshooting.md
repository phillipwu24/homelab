# Troubleshooting Log

Problems I ran into while building the lab, written up like support tickets.
Newest entries at the top.

<!-- Copy this template for each new entry -->
<!--
### TKT-000: Short description of the problem
- **Date:** YYYY-MM-DD
- **Section:** 01 Active Directory
- **Symptom:** What I saw (error message, behaviour)
- **Investigation:** What I checked, in order
- **Cause:** The root cause
- **Fix:** What resolved it
- **Lesson:** What I'd check first next time
-->

### TKT-001: Example: Windows 11 client couldn't join the domain
- **Date:** YYYY-MM-DD
- **Section:** 01 Active Directory
- **Symptom:** "An Active Directory Domain Controller for the domain could not be contacted."
- **Investigation:** Pinged the DC by IP (worked) and by name (failed); ran `ipconfig /all` and saw DNS pointed at the router.
- **Cause:** Client was using the router for DNS, so it couldn't find the domain's records.
- **Fix:** Set the client's DNS server to the DC (`10.0.10.10`), ran `ipconfig /flushdns`, then rejoined.
- **Lesson:** AD depends on DNS. For any domain issue, check DNS first.

<!-- Delete the example above once you have your own first entry -->
