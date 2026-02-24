#!/usr/bin/env python3
"""
Generate Excel summary of field comparison analysis
"""

import pandas as pd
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

def main():
    project_dir = Path(__file__).parent
    nzc_file = project_dir / "NZC Spring '26 sObject Field Metadata.xlsx"
    arrow_file = project_dir / "ArrowHRRelatedData.xlsx"
    
    # Read files
    nzc_df = pd.read_excel(nzc_file)
    arrow_df = pd.read_excel(arrow_file)
    
    # Create Excel writer
    output_file = project_dir / "Field_Comparison_Summary.xlsx"
    with pd.ExcelWriter(output_file, engine='openpyxl') as writer:
        
        # Sheet 1: Summary by Object
        summary_data = []
        for obj_name in OBJECTS_TO_ANALYZE:
            obj_fields = nzc_df[nzc_df['Object Name'] == obj_name]
            summary_data.append({
                'Object Name': obj_name,
                'Total Fields in NZC': len(obj_fields),
                'Status': 'Found' if len(obj_fields) > 0 else 'Not Found'
            })
        
        summary_df = pd.DataFrame(summary_data)
        summary_df.to_excel(writer, sheet_name='Summary', index=False)
        
        # Sheet 2: All Arrow HR Metrics
        arrow_df.to_excel(writer, sheet_name='Arrow HR Metrics', index=False)
        
        # Individual sheets for each object
        for obj_name in OBJECTS_TO_ANALYZE:
            obj_fields = nzc_df[nzc_df['Object Name'] == obj_name].copy()
            
            if len(obj_fields) > 0:
                # Select relevant columns
                obj_fields_display = obj_fields[['fullName', 'label', 'type', 'description']].copy()
                obj_fields_display.columns = ['Field Name (fullName)', 'Label', 'Type', 'Description']
                
                # Write to sheet
                sheet_name = obj_name[:31]  # Excel sheet name limit
                obj_fields_display.to_excel(writer, sheet_name=sheet_name, index=False)
    
    print(f"Summary Excel file created: {output_file}")
    return 0

if __name__ == "__main__":
    import sys
    sys.exit(main())
