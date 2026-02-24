# How to Find Connected Org Username

## Method 1: VS Code Command Palette

**In VS Code:**

1. **Open Command Palette:**
   ```
   Cmd+Shift+P (Mac) or Ctrl+Shift+P (Windows)
   ```

2. **Type:**
   ```
   SFDX: Show Default Org
   ```

3. **Or:**
   ```
   SFDX: List All Orgs
   ```

4. **Look for:** Spring26PreRelease
   - Username will be displayed next to org alias

---

## Method 2: Salesforce CLI Command

**In Terminal:**

```bash
sf org list
```

**Or:**

```bash
sf org display --target-org Spring26PreRelease
```

**This will show:**
- Username
- Org ID
- Instance URL
- Access Token info

---

## Method 3: VS Code Status Bar

**In VS Code:**
- Look at bottom status bar
- Should show connected org alias
- Click on it to see org details including username

---

## Method 4: Check Config Files

**Salesforce CLI stores org info in:**
```
~/.sfdx/orgs/
~/.config/sfdx/
```

**Look for files with org ID or alias**

---

## Method 5: From Salesforce Setup

**If you're logged into the org:**

1. **Go to Setup**
2. **Your Name → My Personal Information → Personal Information**
3. **Username is displayed there**

**Or:**

1. **Click your profile icon (top right)**
2. **Username is shown in dropdown**

---

## Quick Command

**Try this in VS Code Terminal:**

```bash
sf org list
```

**Or:**

```bash
sf org display --target-org Spring26PreRelease
```

**This should show the username for the Spring26PreRelease org.**

---

*Use one of these methods to find the username for your Spring26PreRelease org.*
