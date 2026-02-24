#!/usr/bin/env python3
"""
Script to analyze Net Zero Cloud object field definitions against Arrow HR Related Data.
Compares field definitions from NZC metadata against Arrow HR data requirements.
"""

import pandas as pd
import sys
from pathlib import Path

# Objects to analyze
OBJECTS_TO_ANALYZE = [
    'ClimateChgEmssnFincSummary',
    'ClimateChgRiskOppSummary',
    'PltnImpactRiskOppSummary',
    'SustnMaterialUseSummary',
    'TaxDisclosureSummary',
    'AntiCorruptionInitSum',
    'BiodiversitySummary',
    'DivrsEquityInclSum',
    'EconomicPerformanceSum',
    'EmpBenefitSummary',
    'EmployeeDemographicSum',
    'EmployeeDevelopmentSum',
    'EmploymentCompensationSummary',
    'GovtFinancialAsstSum',
    'ManagedCareProgramPrfm',
    'OrgIncidentSummary',
    'OrgPaymentPracSummary'
]

def read_nzc_metadata(file_path):
    """Read NZC Spring '26 sObject Field Metadata.xlsx"""
    print(f"Reading NZC metadata from: {file_path}")
    try:
        # Read the Excel file
        df = pd.read_excel(file_path)
        
        # Display column names to understand structure
        print(f"\nNZC Metadata columns: {list(df.columns)}")
        print(f"NZC Metadata shape: {df.shape}")
        print(f"\nFirst few rows:")
        print(df.head())
        
        return df
    except Exception as e:
        print(f"Error reading NZC metadata: {e}")
        return None

def read_arrow_hr_data(file_path):
    """Read ArrowHRRelatedData.xlsx"""
    print(f"\nReading Arrow HR data from: {file_path}")
    try:
        # Read the Excel file
        df = pd.read_excel(file_path)
        
        # Display column names to understand structure
        print(f"\nArrow HR columns: {list(df.columns)}")
        print(f"Arrow HR shape: {df.shape}")
        print(f"\nFirst few rows:")
        print(df.head())
        
        return df
    except Exception as e:
        print(f"Error reading Arrow HR data: {e}")
        return None

def analyze_fields(nzc_df, arrow_df, objects):
    """Analyze field comparisons for specified objects"""
    results = {}
    
    # Column names from actual data
    obj_name_col = 'Object Name'
    fullname_col = 'fullName'
    type_col = 'type'
    metric_col = 'Metric'
    unit_col = 'Unit'
    data_col = 'Data'
    
    print(f"\nUsing columns:")
    print(f"NZC - Object Name: {obj_name_col}, fullName: {fullname_col}, type: {type_col}")
    print(f"Arrow - Metric: {metric_col}, Unit: {unit_col}, Data: {data_col}")
    
    # Filter NZC data for each object
    for obj_name in objects:
        print(f"\n{'='*80}")
        print(f"Analyzing object: {obj_name}")
        print(f"{'='*80}")
        
        # Filter NZC fields for this object by Object Name
        obj_fields = nzc_df[nzc_df[obj_name_col] == obj_name].copy()
        print(f"\nFound {len(obj_fields)} fields in NZC metadata for {obj_name}")
        
        if len(obj_fields) > 0:
            print(f"\nFirst 10 NZC Fields for {obj_name}:")
            display_cols = [fullname_col, type_col]
            print(obj_fields[display_cols].head(10).to_string())
        
        # For Arrow HR, we'll compare all metrics against field names
        # Store all Arrow HR data for comparison
        arrow_all = arrow_df.copy()
        
        # Store results
        results[obj_name] = {
            'nzc_fields': obj_fields,
            'arrow_all': arrow_all
        }
    
    return results

def extract_keywords(text):
    """Extract meaningful keywords from field name or metric"""
    if pd.isna(text):
        return set()
    
    text_str = str(text).lower()
    
    # Remove common prefixes/suffixes and separators
    text_str = text_str.replace('_', ' ').replace('-', ' ')
    
    # Split camelCase - insert space before capital letters
    import re
    text_str = re.sub(r'([a-z])([A-Z])', r'\1 \2', str(text))
    text_str = text_str.lower()
    
    # Common stop words to exclude
    stop_words = {'the', 'a', 'an', 'and', 'or', 'but', 'in', 'on', 'at', 'to', 'for', 
                  'of', 'with', 'by', 'from', 'as', 'is', 'was', 'are', 'were', 'been',
                  'be', 'have', 'has', 'had', 'do', 'does', 'did', 'will', 'would',
                  'should', 'could', 'may', 'might', 'must', 'can', 'vs', 'out', 'up',
                  'this', 'that', 'these', 'those', 'number', '#', '+', 'date', 'last'}
    
    # Extract words
    words = re.findall(r'\b\w+\b', text_str)
    
    # Filter meaningful words (length > 2 and not stop words)
    keywords = {w for w in words if len(w) > 2 and w not in stop_words}
    
    return keywords

def normalize_field_name(name):
    """Normalize field name for comparison"""
    if pd.isna(name):
        return ""
    name_str = str(name).strip()
    # Remove object prefix if present (ObjectName.FieldName -> FieldName)
    if '.' in name_str:
        name_str = name_str.split('.')[-1]
    return name_str

def semantic_match(field_name, field_label, metric_text):
    """Check if field semantically matches metric text"""
    if not field_name or not metric_text:
        return False, 0
    
    # Skip standard Salesforce fields
    standard_fields = {'id', 'ownerid', 'isdeleted', 'name', 'createddate', 'createdbyid', 
                      'lastmodifieddate', 'lastmodifiedbyid', 'systemmodstamp', 'lastvieweddate',
                      'lastreferenceddate', 'description', 'disclsreportingperiodid',
                      'subsidiaryaccountid'}
    
    field_norm = normalize_field_name(field_name).lower()
    if field_norm in standard_fields:
        return False, 0
    
    # Extract keywords from field name and label
    field_keywords = extract_keywords(field_name)
    if field_label and pd.notna(field_label):
        label_keywords = extract_keywords(field_label)
        field_keywords = field_keywords.union(label_keywords)
    
    # Extract keywords from metric
    metric_keywords = extract_keywords(metric_text)
    
    # Define synonym groups for better matching
    synonym_groups = [
        {'employee', 'employees', 'staff', 'worker', 'workers', 'personnel'},
        {'count', 'number', 'total', 'quantity', 'amount'},
        {'headcount', 'head', 'count'},
        {'fte', 'full', 'time', 'equivalent'},
        {'male', 'males', 'men'},
        {'female', 'females', 'women'},
        {'training', 'development', 'learning', 'education'},
        {'expense', 'cost', 'expenditure', 'spending'},
        {'average', 'mean', 'avg'},
        {'turnover', 'attrition', 'leaving', 'departure'},
        {'voluntary', 'resign', 'resignation'},
        {'involuntary', 'termination', 'fired'},
        {'diversity', 'diverse', 'inclusion', 'inclusive'},
        {'incident', 'accident', 'injury', 'injuries'},
        {'benefit', 'benefits', 'compensation'},
        {'safety', 'health'},
        {'policy', 'policies'},
        {'corruption', 'bribery', 'fraud', 'crime'},
        {'whistleblowing', 'reporting', 'report'},
        {'tax', 'taxation', 'taxes'},
        {'absenteeism', 'absent', 'absence'},
        {'engagement', 'satisfaction', 'promoter', 'score'},
        {'demographic', 'demographics', 'composition'},
        {'board', 'director', 'directors', 'leadership', 'executive'},
        {'revenue', 'income', 'sales'},
        {'investment', 'invested', 'investing'},
        {'cyber', 'security', 'infosec', 'breach'},
        {'customer', 'customers', 'client', 'clients'}
    ]
    
    # Expand keywords with synonyms
    def expand_with_synonyms(keywords):
        expanded = set(keywords)
        for keyword in keywords:
            for group in synonym_groups:
                if keyword in group:
                    expanded.update(group)
        return expanded
    
    field_expanded = expand_with_synonyms(field_keywords)
    metric_expanded = expand_with_synonyms(metric_keywords)
    
    # Calculate match score based on common keywords
    common = field_expanded.intersection(metric_expanded)
    
    if not common:
        return False, 0
    
    # Calculate match score (percentage of matching keywords)
    score = len(common) / max(len(field_expanded), len(metric_expanded))
    
    # Require at least 2 matching keywords or a high score for single keyword
    if len(common) >= 2 or (len(common) == 1 and score > 0.3):
        return True, score
    
    return False, score

def generate_report(results, output_file):
    """Generate a detailed analysis report"""
    report_lines = []
    report_lines.append("="*100)
    report_lines.append("NET ZERO CLOUD OBJECT FIELD COMPARISON ANALYSIS")
    report_lines.append("="*100)
    report_lines.append("")
    report_lines.append(f"Generated: {pd.Timestamp.now()}")
    report_lines.append("")
    report_lines.append("This analysis compares NZC object field definitions (fullName and type)")
    report_lines.append("against Arrow HR Related Data metrics (Metric, Unit, Data).")
    report_lines.append("")
    
    for obj_name, data in results.items():
        report_lines.append("="*100)
        report_lines.append(f"OBJECT: {obj_name}")
        report_lines.append("="*100)
        report_lines.append("")
        
        nzc_fields = data['nzc_fields']
        arrow_all = data['arrow_all']
        
        # NZC Fields Summary
        report_lines.append(f"NZC Metadata Fields Found: {len(nzc_fields)}")
        if len(nzc_fields) > 0:
            report_lines.append("\nNZC Field Definitions (fullName, type):")
            report_lines.append("-" * 100)
            for idx, row in nzc_fields.iterrows():
                fullname = row['fullName'] if 'fullName' in row else "N/A"
                field_type = row['type'] if 'type' in row else "N/A"
                label = row['label'] if 'label' in row and pd.notna(row['label']) else ""
                report_lines.append(f"  - {fullname} ({field_type})" + (f" - {label}" if label else ""))
        else:
            report_lines.append("\n⚠️  WARNING: No fields found in NZC metadata for this object!")
            report_lines.append("   This object may not exist in the NZC Spring '26 metadata.")
        
        # Arrow HR Data Summary - show all metrics for reference
        report_lines.append(f"\nArrow HR Related Data Available: {len(arrow_all)} total metrics")
        report_lines.append("(All Arrow HR metrics shown below for comparison)")
        
        # Extract field names from NZC
        nzc_field_info = {}
        if len(nzc_fields) > 0:
            for idx, row in nzc_fields.iterrows():
                fullname = row['fullName'] if 'fullName' in row else ""
                field_type = row['type'] if 'type' in row else ""
                if pd.notna(fullname):
                    # Extract field name (remove object prefix)
                    field_name = str(fullname)
                    if '.' in field_name:
                        field_name = field_name.split('.')[-1]
                    nzc_field_info[field_name.lower()] = {
                        'fullname': str(fullname),
                        'type': str(field_type) if pd.notna(field_type) else ""
                    }
        
        # Compare with Arrow HR metrics
        report_lines.append("\n" + "-" * 100)
        report_lines.append("FIELD COMPARISON ANALYSIS:")
        report_lines.append("-" * 100)
        
        # Find potential matches
        matches = []
        missing_fields = []
        
        # Check each Arrow HR metric against NZC fields
        for idx, arrow_row in arrow_all.iterrows():
            metric = arrow_row['Metric'] if 'Metric' in arrow_row else ""
            unit = arrow_row['Unit'] if 'Unit' in arrow_row else ""
            data_val = arrow_row['Data'] if 'Data' in arrow_row else ""
            
            if pd.isna(metric):
                continue
            
            metric_str = str(metric)
            matched = False
            best_match = None
            best_score = 0
            
            # Try to match metric with field names using semantic matching
            for idx_field, field_row in nzc_fields.iterrows():
                field_name = field_row['fullName'] if 'fullName' in field_row else ""
                field_label = field_row['label'] if 'label' in field_row else ""
                field_type = field_row['type'] if 'type' in field_row else ""
                
                is_match, score = semantic_match(field_name, field_label, metric_str)
                
                if is_match and score > best_score:
                    best_score = score
                    best_match = {
                        'metric': str(metric),
                        'unit': str(unit) if pd.notna(unit) else "",
                        'data': str(data_val) if pd.notna(data_val) else "",
                        'field': str(field_name),
                        'label': str(field_label) if pd.notna(field_label) else "",
                        'type': str(field_type),
                        'score': score
                    }
                    matched = True
            
            if matched and best_match:
                matches.append(best_match)
            elif len(nzc_fields) > 0:
                # This metric doesn't match any field - potential missing field
                missing_fields.append({
                    'metric': str(metric),
                    'unit': str(unit) if pd.notna(unit) else "",
                    'data': str(data_val) if pd.notna(data_val) else ""
                })
        
        # Report matches (sorted by score descending)
        matches_sorted = sorted(matches, key=lambda x: x.get('score', 0), reverse=True)
        report_lines.append(f"\n✓ MATCHING FIELDS/METRICS: {len(matches_sorted)}")
        if matches_sorted:
            for match in matches_sorted:
                score_pct = int(match.get('score', 0) * 100)
                report_lines.append(f"\n  Metric: {match['metric']}")
                report_lines.append(f"    Unit: {match['unit']}")
                report_lines.append(f"    Data: {match['data']}")
                report_lines.append(f"    → Matches NZC Field: {match['field']} ({match['type']})")
                if match.get('label'):
                    report_lines.append(f"       Label: {match['label']}")
                report_lines.append(f"       Match Confidence: {score_pct}%")
        else:
            report_lines.append("  No semantic matches found.")
        
        # Report missing fields
        report_lines.append(f"\n✗ POTENTIALLY MISSING FIELDS (in Arrow HR but not matching NZC): {len(missing_fields)}")
        if missing_fields:
            for missing in missing_fields:
                report_lines.append(f"\n  Metric: {missing['metric']}")
                report_lines.append(f"    Unit: {missing['unit']}")
                report_lines.append(f"    Data: {missing['data']}")
        else:
            report_lines.append("  All Arrow HR metrics have potential matches in NZC fields.")
        
        # Report all NZC fields
        report_lines.append(f"\n+ ALL NZC FIELDS FOR {obj_name}: {len(nzc_field_info)}")
        if nzc_field_info:
            for field_name, field_info in sorted(nzc_field_info.items()):
                report_lines.append(f"  - {field_info['fullname']} ({field_info['type']})")
        
        report_lines.append("")
    
    # Write report
    report_text = "\n".join(report_lines)
    with open(output_file, 'w') as f:
        f.write(report_text)
    
    print(f"\n\nReport saved to: {output_file}")
    return report_text

def main():
    project_dir = Path(__file__).parent
    nzc_file = project_dir / "NZC Spring '26 sObject Field Metadata.xlsx"
    arrow_file = project_dir / "ArrowHRRelatedData.xlsx"
    
    if not nzc_file.exists():
        print(f"Error: NZC metadata file not found: {nzc_file}")
        return 1
    
    if not arrow_file.exists():
        print(f"Error: Arrow HR data file not found: {arrow_file}")
        return 1
    
    # Read files
    nzc_df = read_nzc_metadata(nzc_file)
    arrow_df = read_arrow_hr_data(arrow_file)
    
    if nzc_df is None or arrow_df is None:
        print("Error: Failed to read one or both files")
        return 1
    
    # Analyze fields
    results = analyze_fields(nzc_df, arrow_df, OBJECTS_TO_ANALYZE)
    
    # Generate report
    output_file = project_dir / "field_comparison_analysis.txt"
    report_text = generate_report(results, output_file)
    
    # Print summary
    print("\n" + "="*100)
    print("ANALYSIS COMPLETE")
    print("="*100)
    print(f"\nFull report saved to: {output_file}")
    print("\nSummary:")
    for obj_name, data in results.items():
        nzc_count = len(data['nzc_fields'])
        status = "✓ Found" if nzc_count > 0 else "✗ Not Found"
        print(f"  {status} {obj_name}: {nzc_count} fields")
    
    return 0

if __name__ == "__main__":
    sys.exit(main())
