# 🚀 DEPLOY NOW: Option 5 + Option 8B
## Quick Deployment Guide

**Target:** Connected Salesforce Org  
**Solution:** Import Management + v3.0 Minimal + Quarterly CFR Automation

---

## ⚡ Quick Start (VS Code)

### Step 1: Verify Connection

1. Open VS Code
2. Command Palette (Cmd+Shift+P / Ctrl+Shift+P)
3. Type: `SFDX: Show Default Org`
4. Verify your connected org is shown

**If Not Connected:**
```
Command Palette → SFDX: Authorize an Org
→ Select org type
→ Complete browser login
```

---

### Step 2: Deploy All Components

**Option A: Deploy Everything at Once**
```
Right-click on "force-app" folder in VS Code
→ SFDX: Deploy Source to Org
→ Wait for deployment to complete
→ Check Output panel for results
```

**Option B: Deploy in Phases (Recommended)**

**Phase 1: Custom Objects**
```
Right-click on force-app/main/default/objects
→ SFDX: Deploy Source to Org
```

**Phase 2: Import Management**
```
Right-click on force-app/main/default/classes (Import Management classes)
→ SFDX: Deploy Source to Org
```

**Phase 3: Option 8B**
```
Right-click on force-app/main/default/classes (NZC_QuarterlyCarbonFootprintAutomation)
→ SFDX: Deploy Source to Org
```

---

### Step 3: Run Tests

```
Command Palette
→ SFDX: Run Apex Tests
→ Select test classes:
  - NZC_ImportRecordBatchTest
  - NZC_QuarterlyCarbonFootprintAutomationTest
→ Click "Run Tests"
```

---

### Step 4: Post-Deployment Configuration

**Configure Import Management:**
1. Setup → Custom Metadata Types
2. Create ConsumptionSetting__mdt records
3. Create ConsumptionMapping__mdt records

**Configure Security:**
1. Setup → Profiles
2. Assign object permissions
3. Configure field-level security

**Create Sample Data:**
1. Create Quarterly_Reporting_Period__c records (Q1-Q4 2026)
2. Test Import Management with sample ImportRecord__c
3. Verify Energy Use records created
4. Verify CFR records created automatically

---

## 📋 Deployment Checklist

### Pre-Deployment
- [ ] Connected to target org
- [ ] Backup created
- [ ] Deployment window scheduled

### Deployment
- [ ] Custom objects deployed
- [ ] Custom fields deployed
- [ ] Import Management deployed
- [ ] Option 8B Apex deployed
- [ ] Option 8B Flows deployed (if created)
- [ ] Tests passing

### Post-Deployment
- [ ] Import Management configured
- [ ] Security configured
- [ ] Sample data created
- [ ] End-to-end testing completed

---

## ⚠️ Important Notes

1. **Deploy Order Matters:**
   - Objects → Fields → Apex → Flows → Reports

2. **Managed Package Restrictions:**
   - May not be able to add Quarter__c to CFR objects
   - Test in sandbox first
   - Use Account-based matching if not allowed

3. **Dependencies:**
   - Import Management must be deployed before Option 8B
   - Apex classes must be deployed before Flows

---

## 🆘 Troubleshooting

**Error: "Object does not exist"**
→ Deploy custom objects first

**Error: "Field does not exist"**
→ Deploy fields before layouts/flows

**Error: "Apex compilation error"**
→ Check for missing dependencies

**Error: "Managed package field cannot be modified"**
→ Cannot add fields to managed objects - use Account-based matching

---

## ✅ Success Criteria

After deployment, verify:
- [ ] Objects visible in Setup
- [ ] Fields visible on objects
- [ ] Apex classes deployed (no errors)
- [ ] Flows active
- [ ] Tests passing (>75% coverage)
- [ ] Sample data created successfully

---

**Ready to deploy? Follow the steps above!** 🚀
