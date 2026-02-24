# Troubleshoot Quarterly_KPI_Summary__c Deployment

## Issue
**Status:** Deployed but object not found in org  
**Problem:** Object doesn't appear in Object Manager after deployment

---

## Common Causes & Solutions

### 1. Prerequisite Not Met: Quarterly_Reporting_Period__c

**Check if parent object exists:**
```
In Salesforce Setup → Object Manager
→ Search for "Quarterly Reporting Period"
→ If NOT found, deploy it first!
```

**Deploy parent object first:**
```
Right-click: force-app/main/default/objects/Quarterly_Reporting_Period__c
→ SFDX: Deploy Source to Org
→ Wait for success ✅
→ Then deploy Quarterly_KPI_Summary__c
```

---

### 2. Deployment Failed Silently

**Check VS Code Output Panel:**
1. View → Output
2. Select "Salesforce CLI"
3. Look for error messages
4. Check for:
   - "Parent object does not exist"
   - "Invalid Master-Detail relationship"
   - "XML parsing error"
   - "Deployment failed"

---

### 3. XML Syntax Errors

**Verify object metadata file:**
- Check for unclosed tags
- Verify XML structure
- Check for invalid characters

**Common issues:**
- Missing closing tags
- Invalid field types
- Incorrect Master-Detail syntax

---

### 4. Deployment Status Check

**Verify deployment actually happened:**

**Method 1: Check Deployment Status**
```
In VS Code:
→ Check Output panel for deployment messages
→ Look for "Deployed successfully" or error messages
```

**Method 2: Query in Developer Console**
```apex
// Try to query the object
SELECT Id FROM Quarterly_KPI_Summary__c LIMIT 1
```
- **If object exists:** Query will execute (may return 0 rows)
- **If object doesn't exist:** Error: "sObject type 'Quarterly_KPI_Summary__c' is not supported"

---

## Step-by-Step Fix

### Step 1: Verify Prerequisites

**Check Quarterly_Reporting_Period__c:**
```
Setup → Object Manager → Search "Quarterly Reporting Period"
```

**If NOT found:**
```
Deploy Quarterly_Reporting_Period__c first:
Right-click: force-app/main/default/objects/Quarterly_Reporting_Period__c
→ SFDX: Deploy Source to Org
```

### Step 2: Check Deployment Errors

**In VS Code Output Panel:**
- Look for any error messages
- Check deployment status
- Note any warnings

### Step 3: Redeploy Quarterly_KPI_Summary__c

**After prerequisites are met:**
```
Right-click: force-app/main/default/objects/Quarterly_KPI_Summary__c
→ SFDX: Deploy Source to Org
→ Watch Output panel for errors
→ Wait for "Deployed successfully" message
```

### Step 4: Verify in Org

**In Salesforce Setup:**
1. Setup → Object Manager
2. Search for "Quarterly KPI Summary"
3. Should appear in list
4. Click to verify fields

---

## Alternative: Deploy via Setup UI

**If metadata deployment fails:**

1. **Create Object in Setup:**
   - Setup → Object Manager → Create → Custom Object
   - Label: Quarterly KPI Summary
   - Plural Label: Quarterly KPI Summaries
   - Object Name: Quarterly_KPI_Summary__c
   - Record Name: Auto-Number (QKPI-{00000})

2. **Add Master-Detail Field:**
   - Fields & Relationships → New
   - Data Type: Master-Detail Relationship
   - Related To: Quarterly Reporting Period
   - Field Label: Quarterly Reporting Period
   - Field Name: Quarterly_Reporting_Period__c
   - Required: Yes

3. **Add Other Fields:**
   - Add Account lookup
   - Add Summary_Type__c picklist
   - Add KPI fields

4. **Then Retrieve to force-app:**
   ```
   Right-click: force-app/main/default/objects/Quarterly_KPI_Summary__c
   → SFDX: Retrieve Source from Org
   ```

---

## Debugging Commands

### Check if Object Exists via CLI

```bash
# Query the object (if it exists)
sf data query --query "SELECT Id FROM Quarterly_KPI_Summary__c LIMIT 1" --target-org your-org-alias

# If object doesn't exist, you'll get an error
```

### Check Deployment Status

```bash
# Check recent deployments
sf project deploy report --target-org your-org-alias
```

---

## Most Likely Issue

**Based on error pattern:**
- ⚠️ **Quarterly_Reporting_Period__c not deployed first**
- Master-Detail relationships require parent object to exist
- Deployment may have failed silently due to missing parent

**Solution:**
1. Deploy Quarterly_Reporting_Period__c first
2. Verify it exists in Object Manager
3. Then deploy Quarterly_KPI_Summary__c

---

## Next Steps

1. ✅ **Verify Quarterly_Reporting_Period__c exists**
2. ✅ **Check VS Code Output for errors**
3. ✅ **Redeploy Quarterly_KPI_Summary__c**
4. ✅ **Verify in Object Manager**

---

*Check prerequisites first - this is the most common cause of deployment failures!*
