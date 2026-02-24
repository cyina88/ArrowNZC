# Deployment Fix: Picklist Field in Formula

## Issue
**Error:** `Field Quarter__c is a picklist field. Picklist fields are only supported in certain functions`

**Root Cause:** Picklist fields must be wrapped in `TEXT()` function when used in formulas.

---

## ✅ Fixed

**File:** `force-app/main/default/objects/Quarterly_Reporting_Period__c/Quarterly_Reporting_Period__c.object-meta.xml`

**Field:** `Period_Key__c` formula field

**Before (Incorrect):**
```xml
<formula>TEXT(Fiscal_Year__c) &amp; "-" &amp; Quarter__c</formula>
```

**After (Correct):**
```xml
<formula>TEXT(Fiscal_Year__c) &amp; "-" &amp; TEXT(Quarter__c)</formula>
```

---

## Why This Happens

**Salesforce Limitation:**
- Picklist fields cannot be directly concatenated in formulas
- Must use `TEXT()` function to convert picklist to text
- Then can be used in string concatenation

**Supported Functions for Picklists:**
- `TEXT(picklist_field)` - Converts to text
- `ISPICKVAL(picklist_field, "value")` - Checks if equals value
- `CASE()` - Can use picklist in CASE statements

---

## Deploy Now

**The file is now fixed. Deploy:**

```
Right-click: force-app/main/default/objects/Quarterly_Reporting_Period__c
→ SFDX: Deploy Source to Org
→ Should deploy successfully ✅
```

---

## Formula Explanation

**Formula:** `TEXT(Fiscal_Year__c) & "-" & TEXT(Quarter__c)`

**Result:** "2026-Q1", "2026-Q2", etc.

**How it works:**
1. `TEXT(Fiscal_Year__c)` - Converts number to text (e.g., "2026")
2. `"-"` - Adds hyphen separator
3. `TEXT(Quarter__c)` - Converts picklist to text (e.g., "Q1")
4. `&` - Concatenates all parts together

---

## Status

✅ **Fixed:** Added `TEXT()` function around `Quarter__c` picklist  
✅ **Ready to Deploy:** Formula is now valid  
✅ **Result:** Will calculate correctly (e.g., "2026-Q1")

---

**Deploy the object now - it should work!** 🚀
