# Deployment Command Reference
## Quick Command Cheat Sheet

**Target:** Connected Salesforce Org  
**Method:** VS Code Salesforce Extension

---

## 🔌 Connection Commands

### Authorize Org
```
Command Palette → SFDX: Authorize an Org
```

### Show Default Org
```
Command Palette → SFDX: Show Default Org
```

### Set Default Org
```
Command Palette → SFDX: Set Default Org
```

---

## 📦 Deployment Commands

### Deploy Source to Org
```
Right-click on folder/file
→ SFDX: Deploy Source to Org
```

### Deploy Source to Org (with Tests)
```
Command Palette → SFDX: Deploy Source to Org
→ Select "Run Tests"
```

### Retrieve Source from Org
```
Right-click on folder/file
→ SFDX: Retrieve Source from Org
```

---

## 🧪 Testing Commands

### Run Apex Tests
```
Command Palette → SFDX: Run Apex Tests
→ Select test classes
```

### Run All Tests
```
Command Palette → SFDX: Run All Tests
```

---

## 📋 Deployment Order Commands

### 1. Deploy Objects First
```
Right-click: force-app/main/default/objects
→ SFDX: Deploy Source to Org
```

### 2. Deploy Apex Classes
```
Right-click: force-app/main/default/classes
→ SFDX: Deploy Source to Org
```

### 3. Deploy Triggers
```
Right-click: force-app/main/default/triggers
→ SFDX: Deploy Source to Org
```

### 4. Deploy Lightning Components
```
Right-click: force-app/main/default/lwc
→ SFDX: Deploy Source to Org
```

### 5. Deploy Everything
```
Right-click: force-app
→ SFDX: Deploy Source to Org
```

---

## 🔍 Verification Commands

### Check Deployment Status
```
View → Output → Select "Salesforce CLI"
```

### View Deployment Errors
```
Check Output panel for error messages
```

---

## ⚡ Quick Deploy Script

**For VS Code:**

1. **Open Command Palette** (Cmd+Shift+P / Ctrl+Shift+P)

2. **Deploy Objects:**
   ```
   SFDX: Deploy Source to Org
   → Select: force-app/main/default/objects
   ```

3. **Deploy Apex:**
   ```
   SFDX: Deploy Source to Org
   → Select: force-app/main/default/classes
   ```

4. **Deploy Triggers:**
   ```
   SFDX: Deploy Source to Org
   → Select: force-app/main/default/triggers
   ```

5. **Run Tests:**
   ```
   SFDX: Run Apex Tests
   → Select test classes
   ```

---

## 🆘 Troubleshooting Commands

### Clear Cache
```
Command Palette → SFDX: Clear Cache and Rebuild
```

### Refresh SObject Definitions
```
Command Palette → SFDX: Refresh SObject Definitions
```

### View Logs
```
Command Palette → SFDX: Get Apex Debug Logs
```

---

*Use these commands to deploy Option 5 + Option 8B to your connected org.*
