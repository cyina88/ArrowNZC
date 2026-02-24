# Deployment Fix: Formula Field Cannot Be Unique

## Issue
**Error:** `Can not specify unique for CustomFields that have a formula`

**Root Cause:** Formula fields cannot have `unique="true"` or `externalId="true"` attributes in Salesforce.

---

## ✅ Fixed

**File:** `force-app/main/default/objects/Quarterly_Reporting_Period__c/Quarterly_Reporting_Period__c.object-meta.xml`

**Field:** `Period_Key__c`

**Removed:**
- ❌ `<unique>true</unique>`
- ❌ `<externalId>true</externalId>`

**Kept:**
- ✅ Formula definition
- ✅ Formula treat blanks as setting

---

## Why This Happens

**Salesforce Limitation:**
- Formula fields are calculated automatically
- They cannot be marked as unique or external IDs
- Only non-formula fields can be unique/external IDs

**Workaround:**
- If you need uniqueness, create a separate non-formula text field
- Use a workflow/flow to populate it from the formula
- Then mark that field as unique

---

## Updated Field Definition

**Before (Incorrect):**
```xml
<fields>
    <fullName>Period_Key__c</fullName>
    <externalId>true</externalId>  ❌ Cannot have externalId
    <unique>true</unique>          ❌ Cannot have unique
    <type>Text</type>
    <formula>TEXT(Fiscal_Year__c) &amp; "-" &amp; Quarter__c</formula>
</fields>
```

**After (Correct):**
```xml
<fields>
    <fullName>Period_Key__c</fullName>
    <type>Text</type>
    <formula>TEXT(Fiscal_Year__c) &amp; "-" &amp; Quarter__c</formula>
    <formulaTreatBlanksAs>BlankAsZero</formulaTreatBlanksAs>
</fields>
```

---

## Deploy Now

**The file is now fixed. Deploy:**

```
Right-click: force-app/main/default/objects/Quarterly_Reporting_Period__c
→ SFDX: Deploy Source to Org
→ Should deploy successfully ✅
```

---

## Alternative: Create Unique Non-Formula Field

**If you need uniqueness:**

1. **Keep Period_Key__c as formula** (for display)
2. **Create Period_Key_Unique__c** (non-formula text field)
3. **Mark Period_Key_Unique__c as unique and externalId**
4. **Use Flow/Process Builder to populate** Period_Key_Unique__c from Period_Key__c

**But for now:** The formula field without unique/externalId should work fine for your use case.

---

## Status

✅ **Fixed:** Removed `unique` and `externalId` from formula field  
✅ **Ready to Deploy:** File is now valid  
⚠️ **Note:** Period_Key__c will not be unique (but formula will still calculate correctly)

---

**Deploy the object now - it should work!** 🚀
