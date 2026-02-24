# Import Management File Attachment Capabilities

## Question

**Can Import Management include files during upload?**

---

## Current State: ❌ **NOT Currently Supported**

### What's Missing

1. **No File Fields on ImportRecord__c**
   - `ImportRecord__c` object has no file attachment fields
   - No `ContentDocumentLink` relationships configured
   - No file upload UI components

2. **No File Handling in Code**
   - `NZC_ImportRecordService` doesn't process file attachments
   - `NZC_ImportRecordBatch` doesn't handle files
   - No ContentDocument/ContentVersion logic

3. **No File Upload UI**
   - LWC component (`nzc_ImportRecordBatchStart`) only starts batch jobs
   - No file upload interface
   - Import is CSV/Excel-based via Data Import or manual entry

---

## ✅ **What IS Possible (Standard Salesforce)**

### Standard File Attachment Capability

**Salesforce Files (ContentDocument) can be attached to ANY object:**

```
ImportRecord__c Record
├── Standard Related List: "Files"
│   └── Users can manually attach files
│
└── Standard Related List: "Notes & Attachments" (Classic)
    └── Users can attach files
```

**How Users Can Attach Files Today:**

1. **After Import Record Created:**
   - Navigate to ImportRecord__c record
   - Click "Files" related list
   - Upload files manually
   - Files attach to ImportRecord__c record

2. **Via Lightning Record Page:**
   - Standard "Files" component available
   - Drag-and-drop file upload
   - Works out of the box

**Limitation:** Files must be attached **manually after** the ImportRecord__c is created, not during the CSV/Excel import process.

---

## 🎯 **Enhancement Options**

### Option 1: Add File Upload to ImportRecord__c (Simple)

**What:** Enable standard Salesforce Files on ImportRecord__c

**Implementation:**
- ✅ Already enabled (standard Salesforce functionality)
- ✅ Add "Files" component to Lightning Record Page
- ✅ Users can attach files after record creation

**Use Case:** Attach source Excel/CSV files, invoices, bills as evidence

**Effort:** 0 hours (already available)

---

### Option 2: Bulk File Attachment via Data Import (Medium)

**What:** Attach files during bulk import process

**Implementation:**
1. **Add File Reference Field:**
   ```
   ImportRecord__c
   ├── Source_File_URL__c (Text/URL)
   └── Source_File_Name__c (Text)
   ```

2. **Create Apex Class:**
   ```apex
   public class NZC_ImportRecordFileAttacher {
       public static void attachFilesToImportRecords(
           Map<Id, String> importRecordIdToFileUrl
       ) {
           // Download files from URL
           // Create ContentVersion
           // Link to ImportRecord__c via ContentDocumentLink
       }
   }
   ```

3. **Update Batch Process:**
   - After ImportRecord__c created
   - Call file attachment logic
   - Attach files from URLs

**Use Case:** Attach source files automatically during import

**Effort:** 8-12 hours

---

### Option 3: File Upload UI Component (Complex)

**What:** Custom LWC component for file upload during import

**Implementation:**
1. **Create LWC Component:**
   ```javascript
   // nzc_ImportRecordFileUploader
   - File upload interface
   - Drag-and-drop support
   - Multiple file selection
   - Progress indicator
   ```

2. **Create Apex Controller:**
   ```apex
   @AuraEnabled
   public static String uploadFile(
       String importRecordId,
       String fileName,
       String base64Data
   ) {
       // Create ContentVersion
       // Link to ImportRecord__c
       // Return ContentDocument ID
   }
   ```

3. **Add to Flexipage:**
   - Add component to ImportRecord__c record page
   - Or create standalone import page

**Use Case:** Upload files directly when creating ImportRecord__c records

**Effort:** 16-24 hours

---

### Option 4: Copy Files to Generated Energy Use Records (Advanced)

**What:** Automatically copy files from ImportRecord__c to generated Energy Use Records

**Implementation:**
1. **Update NZC_ImportRecordService:**
   ```apex
   public static Map<Id, String> createAndInsertEURRecords(
       List<ImportRecord__c> importRecordsList
   ) {
       // Existing logic...
       
       // After EUR records created:
       copyFilesToEURRecords(importRecordsList, newEURRecordsList);
   }
   
   private static void copyFilesToEURRecords(
       List<ImportRecord__c> importRecords,
       List<SObject> eurRecords
   ) {
       // Query ContentDocumentLinks for ImportRecord__c
       // Create new ContentDocumentLinks for EUR records
       // Copy files to each generated record
   }
   ```

**Use Case:** Evidence files automatically attached to Energy Use Records

**Effort:** 12-16 hours

---

## 📋 Recommended Approach

### Phase 1: Use Standard Functionality (Immediate)

**Enable Standard Files:**

1. **Add Files Component to Record Page:**
   ```
   Setup → Object Manager → ImportRecord__c
   → Lightning Record Pages → Edit
   → Add "Files" component
   → Save & Activate
   ```

2. **User Workflow:**
   - User imports CSV/Excel data → ImportRecord__c created
   - User navigates to ImportRecord__c record
   - User clicks "Files" → Uploads source file
   - File attached to ImportRecord__c ✅

**Effort:** 15 minutes  
**Cost:** $0

---

### Phase 2: Add File Reference Fields (Optional)

**Add Fields to Track Source Files:**

```xml
<fields>
    <fullName>Source_File_Name__c</fullName>
    <label>Source File Name</label>
    <type>Text</type>
    <length>255</length>
</fields>

<fields>
    <fullName>Source_File_Uploaded__c</fullName>
    <label>Source File Uploaded</label>
    <type>Checkbox</type>
    <defaultValue>false</defaultValue>
</fields>
```

**Use Case:** Track which ImportRecord__c records have source files attached

**Effort:** 1 hour  
**Cost:** Minimal

---

### Phase 3: Auto-Copy Files to EUR Records (If Needed)

**Only if business requires files on Energy Use Records:**

- Implement Option 4 (copy files to EUR records)
- Add configuration toggle (copy files yes/no)
- Update batch process

**Effort:** 12-16 hours  
**Cost:** $2,400-$3,200

---

## 🎯 Use Cases

### Use Case 1: Evidence for Import Data

**Scenario:** User imports energy consumption data and wants to attach the source invoice/bill

**Current Solution:**
1. Import CSV → ImportRecord__c created
2. Navigate to ImportRecord__c record
3. Click "Files" → Upload invoice PDF
4. ✅ File attached

**Enhancement Needed:** None (works today)

---

### Use Case 2: Bulk File Attachment

**Scenario:** Import 100 records, each needs a source file attached

**Current Solution:**
- ❌ Must attach files manually one-by-one
- ⚠️ Time-consuming

**Enhancement Needed:** Option 2 or 3 (bulk file attachment)

---

### Use Case 3: Files on Generated Records

**Scenario:** Files attached to ImportRecord__c should also appear on generated Energy Use Records

**Current Solution:**
- ❌ Files stay on ImportRecord__c only
- ⚠️ Not copied to EUR records

**Enhancement Needed:** Option 4 (copy files to EUR records)

---

## ✅ Summary

### Current Capabilities

- ✅ **Standard file attachment** works on ImportRecord__c (manual)
- ✅ **Files component** available on Lightning Record Pages
- ❌ **No automatic file handling** during import process
- ❌ **No bulk file attachment** capability
- ❌ **No file copying** to generated records

### Recommended Next Steps

1. **Immediate:** Add "Files" component to ImportRecord__c record page (15 min)
2. **Short-term:** Add file reference fields if tracking needed (1 hour)
3. **Long-term:** Implement bulk file attachment if business requires (12-24 hours)

### Answer to Your Question

**"Can Import Management include files during upload?"**

**Current:** ❌ **No** - Files must be attached manually after import

**Possible:** ✅ **Yes** - Can be enhanced with:
- Standard Files component (already available)
- Bulk file attachment logic (8-12 hours)
- File upload UI component (16-24 hours)
- Auto-copy to generated records (12-16 hours)

---

**Document Version:** 1.0  
**Date:** February 2026
