# Custom Settings Explained - Why Query Works But No Records

## ✅ Good News: Custom Setting EXISTS!

**Your query:** `SELECT Id FROM NZCMasterSettings__c LIMIT 1`

**Result:** Query executes (returns 0 rows)

**This means:** ✅ The Custom Setting object EXISTS in your org!

---

## Why You Don't See Records

**Custom Settings are EMPTY by default!**

- The object exists (that's why query works)
- But NO records exist yet (that's why query returns 0 rows)
- You need to CREATE records manually

---

## Where to Find Custom Settings

### ⚠️ NOT in Object Manager!

**Custom Settings appear in:**
- Setup → Custom Settings (separate section)

**Path:**
1. Setup
2. Quick Find: `Custom Settings`
3. Click "Custom Settings" (under Platform Tools → Custom Code)
4. Look for: "NZC Import management settings"

---

## How to Create Custom Setting Records

### Method 1: Setup UI

1. **Go to:** Setup → Custom Settings
2. **Click:** "NZC Import management settings" (or NZCMasterSettings__c)
3. **Click:** "Manage" button (top right)
4. **Click:** "New" button
5. **Fill in fields:**
   - Batch Processing Size: 200 (or desired number)
   - Logging Enabled: ✓ (checked)
   - Should Auto delete child records: ✓ (checked)
   - ShouldDerateRecords: ✓ (checked)
   - ShouldTriggerOnInsert: ✓ (checked)
   - ShouldTriggerOnUpdate: ✓ (checked)
6. **Click:** Save

### Method 2: Developer Console

**Insert a record:**
```apex
NZCMasterSettings__c settings = new NZCMasterSettings__c(
    Name = 'Default',
    BatchProcessingSize__c = 200,
    DoLog__c = true,
    ShouldAutodeletechildrecords__c = true,
    ShouldDerateRecords__c = true,
    ShouldTriggerOnInsert__c = true,
    ShouldTriggerOnUpdate__c = true
);
insert settings;
```

### Method 3: Data Loader

**Export template, fill values, import**

---

## Verify Custom Setting Exists

### Check 1: Query Works (You Already Did This ✅)
```apex
SELECT Id FROM NZCMasterSettings__c LIMIT 1
```
- ✅ Query executes = Object exists
- Returns 0 rows = No records yet (normal!)

### Check 2: Find in Setup
```
Setup → Custom Settings → Look for "NZC Import management settings"
```

### Check 3: Describe Object
```apex
Schema.DescribeSObjectResult describe = NZCMasterSettings__c.sObjectType.getDescribe();
System.debug('Label: ' + describe.getLabel());
System.debug('Name: ' + describe.getName());
```
- Should return: Label: "NZC Import management settings", Name: "NZCMasterSettings__c"

---

## Custom Settings vs Custom Objects

### Custom Settings
- **Location:** Setup → Custom Settings
- **Purpose:** Configuration data
- **Type:** List or Hierarchy
- **Records:** Must be created manually
- **Query:** Works even with 0 records

### Custom Objects
- **Location:** Setup → Object Manager
- **Purpose:** Business data
- **Records:** Created by users/apps
- **Query:** Works with records

---

## Why Deployment Shows Success But No Records

**This is NORMAL!**

1. ✅ **Deployment succeeded** = Custom Setting object created
2. ✅ **Query works** = Object exists
3. ⚠️ **0 records** = Normal - you need to create records

**Custom Settings don't auto-create records on deployment!**

---

## Next Steps

### Step 1: Verify Object Exists
```
Setup → Custom Settings → Find "NZC Import management settings"
```

### Step 2: Create Default Record
```
Click "Manage" → "New" → Fill fields → Save
```

### Step 3: Verify Record Created
```apex
SELECT Id, Name, BatchProcessingSize__c FROM NZCMasterSettings__c
```
- Should now return 1 record

---

## Troubleshooting

### If Still Can't Find in Setup

**Check permissions:**
- User needs "Customize Application" permission
- Check profile/permission set

**Try direct URL:**
```
https://yourinstance.salesforce.com/01I
```
(Replace with your instance URL)

**Or search in Setup:**
- Quick Find: `NZCMasterSettings`
- Quick Find: `NZC Import management settings`

---

## Summary

✅ **Deployment successful** = Object created  
✅ **Query works** = Object exists  
⚠️ **0 records** = Normal - create records manually  
📍 **Location:** Setup → Custom Settings (NOT Object Manager)

---

**The Custom Setting exists! You just need to create records in it.** 🎯
