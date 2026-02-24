# Quick Deploy Sequence - Fix ImportRecord__c Error

## 🚀 Correct Deployment Sequence

### Step 1: Deploy Objects First ⚠️ CRITICAL

```
Right-click on: force-app/main/default/objects/ImportRecord__c
→ SFDX: Deploy Source to Org
→ Wait for ✅ Success
```

```
Right-click on: force-app/main/default/objects/Quarterly_Reporting_Period__c
→ SFDX: Deploy Source to Org
→ Wait for ✅ Success
```

### Step 2: Deploy Flexipage (Now Objects Exist)

```
Right-click on: force-app/main/default/flexipages
→ SFDX: Deploy Source to Org
→ Should now work ✅
```

### Step 3: Deploy Everything Else

```
Right-click on: force-app/main/default/classes
→ SFDX: Deploy Source to Org
```

```
Right-click on: force-app/main/default/triggers
→ SFDX: Deploy Source to Org
```

```
Right-click on: force-app/main/default/lwc
→ SFDX: Deploy Source to Org
```

---

## ⚡ One-Command Alternative

If you want to deploy everything at once, use this order:

**Deploy objects folder first:**
```
Right-click: force-app/main/default/objects
→ SFDX: Deploy Source to Org
```

**Then deploy everything else:**
```
Right-click: force-app/main/default
→ SFDX: Deploy Source to Org
```

---

## ✅ Why This Works

- Flexipages reference objects via `<sobjectType>ImportRecord__c</sobjectType>`
- Salesforce validates that the object exists before deploying the flexipage
- Deploying objects first ensures the reference is valid

---

**Follow this sequence to avoid the "object type invalid" error!**
