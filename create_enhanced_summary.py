#!/usr/bin/env python3
"""
Create enhanced summary with matching statistics
"""

import pandas as pd
from pathlib import Path
import re

# Import the analyze_fields functions
import sys
sys.path.insert(0, str(Path(__file__).parent))
from analyze_fields import OBJECTS_TO_ANALYZE, semantic_match

def main():
    project_dir = Path(__file__).parent
    nzc_file = project_dir / "NZC Spring '26 sObject Field Metadata.xlsx"
    arrow_file = project_dir / "ArrowHRRelatedData.xlsx"
    
    # Read files
    print("Reading data files...")
    nzc_df = pd.read_excel(nzc_file)
    arrow_df = pd.read_excel(arrow_file)
    
    # Create detailed mapping
    all_matches = []
    
    print("\nAnalyzing field matches across all objects...")
    
    for obj_name in OBJECTS_TO_ANALYZE:
        obj_fields = nzc_df[nzc_df['Object Name'] == obj_name].copy()
        
        if len(obj_fields) == 0:
            continue
        
        print(f"Processing {obj_name}...")
        
        # Check each Arrow HR metric against this object's fields
        for idx, arrow_row in arrow_df.iterrows():
            metric = arrow_row['Metric'] if 'Metric' in arrow_row else ""
            unit = arrow_row['Unit'] if 'Unit' in arrow_row else ""
            data_val = arrow_row['Data'] if 'Data' in arrow_row else ""
            category = arrow_row['Category'] if 'Category' in arrow_row else ""
            
            if pd.isna(metric):
                continue
            
            metric_str = str(metric)
            best_match = None
            best_score = 0
            
            # Try to match metric with field names
            for idx_field, field_row in obj_fields.iterrows():
                field_name = field_row['fullName'] if 'fullName' in field_row else ""
                field_label = field_row['label'] if 'label' in field_row else ""
                field_type = field_row['type'] if 'type' in field_row else ""
                
                is_match, score = semantic_match(field_name, field_label, metric_str)
                
                if is_match and score > best_score:
                    best_score = score
                    best_match = {
                        'Object': obj_name,
                        'Arrow Metric': metric_str,
                        'Arrow Category': str(category) if pd.notna(category) else "",
                        'Arrow Unit': str(unit) if pd.notna(unit) else "",
                        'Arrow Data': str(data_val) if pd.notna(data_val) else "",
                        'NZC Field Name': str(field_name),
                        'NZC Field Label': str(field_label) if pd.notna(field_label) else "",
                        'NZC Field Type': str(field_type),
                        'Match Score': f"{int(score * 100)}%"
                    }
            
            if best_match:
                all_matches.append(best_match)
    
    # Create DataFrame and save to Excel
    matches_df = pd.DataFrame(all_matches)
    
    # Sort by match score (descending) and object name
    matches_df['sort_score'] = matches_df['Match Score'].str.rstrip('%').astype(int)
    matches_df = matches_df.sort_values(['Object', 'sort_score'], ascending=[True, False])
    matches_df = matches_df.drop('sort_score', axis=1)
    
    # Save to Excel
    output_file = project_dir / "Enhanced_Field_Mapping.xlsx"
    
    with pd.ExcelWriter(output_file, engine='openpyxl') as writer:
        # All matches
        matches_df.to_excel(writer, sheet_name='All Matches', index=False)
        
        # High confidence matches (>50%)
        high_conf = matches_df[matches_df['Match Score'].str.rstrip('%').astype(int) >= 50]
        high_conf.to_excel(writer, sheet_name='High Confidence Matches', index=False)
        
        # Group by object
        summary_data = []
        for obj_name in OBJECTS_TO_ANALYZE:
            obj_matches = matches_df[matches_df['Object'] == obj_name]
            high_conf_matches = obj_matches[obj_matches['Match Score'].str.rstrip('%').astype(int) >= 50]
            
            obj_fields = nzc_df[nzc_df['Object Name'] == obj_name]
            
            summary_data.append({
                'Object Name': obj_name,
                'Total NZC Fields': len(obj_fields),
                'Total Matches Found': len(obj_matches),
                'High Confidence Matches (≥50%)': len(high_conf_matches),
                'Match Rate': f"{int(len(obj_matches) / 55 * 100)}%" if len(obj_matches) > 0 else "0%"
            })
        
        summary_df = pd.DataFrame(summary_data)
        summary_df.to_excel(writer, sheet_name='Summary by Object', index=False)
        
        # Group by Arrow metric category
        category_summary = []
        for category in arrow_df['Category'].unique():
            if pd.notna(category):
                cat_metrics = arrow_df[arrow_df['Category'] == category]
                cat_matches = matches_df[matches_df['Arrow Category'] == str(category)]
                
                category_summary.append({
                    'Category': str(category),
                    'Total Metrics': len(cat_metrics),
                    'Matched Metrics': len(cat_matches['Arrow Metric'].unique()),
                    'Total Matches Across Objects': len(cat_matches)
                })
        
        cat_summary_df = pd.DataFrame(category_summary)
        cat_summary_df.to_excel(writer, sheet_name='Summary by Category', index=False)
    
    print(f"\n✓ Enhanced mapping file created: {output_file}")
    print(f"\n Summary Statistics:")
    print(f"  Total matches found: {len(matches_df)}")
    print(f"  High confidence matches (≥50%): {len(high_conf)}")
    print(f"  Unique metrics matched: {len(matches_df['Arrow Metric'].unique())} out of {len(arrow_df)}")
    
    return 0

if __name__ == "__main__":
    sys.exit(main())
