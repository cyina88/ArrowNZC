# Final Deployment Order - Complete Sequence

## 🚀 Complete Deployment Sequence for Option 5 + Option 8B

**Follow this exact order to avoid dependency errors:**

---

## Phase 1: Foundation Components

### 1. Custom Objects
```
✅ Deploy: force-app/main/default/objects/Quarterly_Reporting_Period__c
✅ Deploy: force-app/main/default/objects/ImportRecord__c
```

**Why First:** Other components depend on objects existing.

---

## Phase 2: Apex Code

### 2. Apex Classes
```
✅ Deploy: force-app/main/default/classes
```

**Includes:**
- Import Management classes (including NZC_ImportRecordProcessingController)
- Option 8B classes (NZC_QuarterlyCarbonFootprintAutomation)
- Test classes

**Why Before LWC:** Lightning components reference Apex classes.

### 3. Apex Triggers
```
✅ Deploy: force-app/main/default/triggers
```

**Why After Classes:** Triggers may reference Apex classes.

---

## Phase 3: Lightning Components

### 4. Lightning Web Components (LWC)
```
✅ Deploy: force-app/main/default/lwc/nzc_ImportRecordBatchStart
```

**Why After Apex:** LWC components reference Apex classes (e.g., NZC_ImportRecordProcessingController).

---

## Phase 4: UI Components

### 5. Flexipages
```
✅ Deploy: force-app/main/default/flexipages
```

**Why After LWC:** Flexipages reference Lightning components.

---

## Phase 5: Configuration (Manual)

### 6. Custom Metadata Types
```
Setup → Custom Metadata Types
→ Create ConsumptionSetting__mdt records
→ Create ConsumptionMapping__mdt records
```

### 7. Custom Settings
```
Setup → Custom Settings
→ Configure NZCMasterSettings__c
```

### 8. Report Types & Reports
```
Setup → Report Types
→ Create report types
→ Create reports
```

---

## ⚡ Quick Deploy Commands

### Option A: Deploy Phase by Phase

**Phase 1:**
```
Right-click: force-app/main/default/objects
→ SFDX: Deploy Source to Org
```

**Phase 2:**
```
Right-click: force-app/main/default/classes
→ SFDX: Deploy Source to Org
```

**Phase 3:**
```
Right-click: force-app/main/default/triggers
→ SFDX: Deploy Source to Org
```

**Phase 4:**
```
Right-click: force-app/main/default/lwc
→ SFDX: Deploy Source to Org
```

**Phase 5:**
```
Right-click: force-app/main/default/flexipages
→ SFDX: Deploy Source to Org
```

---

### Option B: Deploy Everything (If No Dependencies)

**If all dependencies are met:**
```
Right-click: force-app/main/default
→ SFDX: Deploy Source to Org
```

**Note:** This may fail if dependencies aren't met. Use Option A if errors occur.

---

## ✅ Verification Checklist

After each phase, verify:

- [ ] No deployment errors
- [ ] Components visible in Setup
- [ ] Objects accessible
- [ ] Apex classes compile
- [ ] Lightning components visible

---

## 🆘 Common Errors & Fixes

### Error: "Object does not exist"
→ Deploy objects first (Phase 1)

### Error: "Component not found"
→ Deploy LWC first (Phase 2), then flexipage (Phase 5)

### Error: "Apex compilation error"
→ Check for missing dependencies, deploy in order

### Error: "Flexipage invalid"
→ Deploy LWC components first (Phase 2)

---

## 📋 Complete Checklist

- [ ] Phase 1: Objects deployed
- [ ] Phase 2: LWC deployed
- [ ] Phase 3: Apex classes deployed
- [ ] Phase 4: Triggers deployed
- [ ] Phase 5: Flexipages deployed
- [ ] Phase 6: Custom metadata configured
- [ ] Phase 7: Custom settings configured
- [ ] Phase 8: Reports created
- [ ] Tests passing
- [ ] Sample data created

---

**Follow this sequence to deploy successfully!** 🚀
