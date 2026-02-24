# How to Find Custom Settings in Salesforce

## ⚠️ Important: Custom Settings Location

**Custom Settings do NOT appear in Object Manager!**

They appear in a **different location** in Setup.

---

## Where to Find Custom Settings

### Method 1: Setup → Custom Settings (Direct Path)

1. **Go to Setup**
2. **In Quick Find, type:** `Custom Settings`
3. **Click:** "Custom Settings" (under Platform Tools → Custom Code)
4. **Look for:** "NZC Import management settings" or "NZCMasterSettings__c"

**Path:** Setup → Custom Settings

---

### Method 2: Setup → Custom Code → Custom Settings

1. **Go to Setup**
2. **Expand:** Platform Tools
3. **Expand:** Custom Code
4. **Click:** Custom Settings
5. **Look for:** NZCMasterSettings__c

---

### Method 3: Developer Console Query

**Query Custom Settings:**
```apex
SELECT Id, Name FROM NZCMasterSettings__c LIMIT 1
```

**If deployed:** Query will execute (may return 0 rows if no records)
**If not deployed:** Error: "sObject type 'NZCMasterSettings__c' is not supported"

---

## Verify Deployment Status

### Check Deployment Output

**In VS Code:**
1. View → Output
2. Select "Salesforce CLI"
3. Look for deployment messages for NZCMasterSettings__c
4. Check for:
   - ✅ "Deployed NZCMasterSettings__c successfully"
   - ❌ Any error messages

---

## Custom Settings vs Custom Objects

**Custom Settings:**
- Appear in: Setup → Custom Settings
- NOT in: Object Manager
- Used for: Configuration data
- Type: List or Hierarchy

**Custom Objects:**
- Appear in: Setup → Object Manager
- Used for: Business data
- Type: Standard object

---

## If Still Not Found

### Option 1: Verify Deployment Actually Happened

**Check if file was deployed:**
```
In VS Code Output panel:
→ Look for "Deployed NZCMasterSettings__c successfully"
→ If no message, deployment may not have happened
```

### Option 2: Redeploy Custom Settings

**Try deploying again:**
```
Right-click: force-app/main/default/objects/NZCMasterSettings__c.object
→ SFDX: Deploy Source to Org
→ Watch Output panel carefully
→ Look for success/error messages
```

### Option 3: Check File Location

**Verify file exists:**
```
File should be at:
force-app/main/default/objects/NZCMasterSettings__c.object
```

**If file is in wrong location:**
- Custom Settings should be in `objects` folder
- File name should be `NZCMasterSettings__c.object` (not `.object-meta.xml`)

---

## Custom Settings Structure

**The file looks correct:**
- ✅ `<customSettingsType>List</customSettingsType>` - Correct
- ✅ Fields defined properly
- ✅ Label: "NZC Import management settings"

**This is a List Custom Setting:**
- Can have multiple records
- Accessed via SOQL or direct reference
- Used for configuration data

---

## Quick Verification Steps

1. ✅ **Check Setup → Custom Settings** (not Object Manager)
2. ✅ **Look for:** "NZC Import management settings"
3. ✅ **Or query:** `SELECT Id FROM NZCMasterSettings__c LIMIT 1`
4. ✅ **Check Output panel** for deployment messages

---

## If Deployment Shows Success But Not Visible

**Possible causes:**
1. **Wrong location:** Looking in Object Manager instead of Custom Settings
2. **Permissions:** User doesn't have access to Custom Settings
3. **Deployment didn't actually happen:** Check Output panel for real status
4. **File format issue:** Custom Settings use `.object` not `.object-meta.xml`

---

**Check Setup → Custom Settings (not Object Manager)!** 🔍
