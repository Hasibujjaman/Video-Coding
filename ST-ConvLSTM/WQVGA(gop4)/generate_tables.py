import re
from pathlib import Path
import pandas as pd
import numpy as np

# Load Matlab BD results
psnr = pd.read_csv('Matlab/bd_psnr_results_all.csv')
ssim = pd.read_csv('Matlab/bd_ssim_results_all.csv')
vmaf = pd.read_csv('Matlab/bd_vmaf_results_all.csv')

delta_t_data = {
    ('Class D', 'BasketballPass'): 10.22,
    ('Class D', 'BlowingBubbles'): 0.68,
    ('Class D', 'BQSquare'): 6.08,
    ('Class D', 'RaceHorses'): -9.91,
    ('Class C', 'BasketballDrill'): -0.10,
    ('Class C', 'BQMall'): -1.22,
    ('Class C', 'PartyScene'): -1.54,
    ('Class C', 'RaceHorses'): -10.75,
    ('Class B', 'BasketballDrive'): -7.40,
    ('Class B', 'BQTerrace'): 16.80,
    ('Class B', 'Cactus'): 0.82,
    ('Class B', 'MarketPlace'): 13.84,
    ('Class B', 'Kimono'): 6.09,
    ('Class B', 'ParkScene'): 19.23,
    ('Class A', 'Traffic'): 11.96,
    ('Class A1', 'Campfire'): -13.29,
    ('Class A2', 'CatRobot'): 15.15,
    ('Class A2', 'DaylightRoad2'): 10.69,
}

# Dynamically update delta_t_data from summary_delta_t_convlstm.csv files if present
for p in Path('.').glob('Class*/encoded/summary_delta_t_convlstm.csv'):
    class_dir = p.parent.parent.name
    m = re.match(r'Class([A-Za-z0-9]+)', class_dir)
    if m:
        c_name = f"Class {m.group(1)}"
        try:
            df_dt = pd.read_csv(p)
            for _, row in df_dt.iterrows():
                v_name = str(row.get('Video', ''))
                if v_name != 'Overall Average' and 'Average ΔT' in row:
                    clean_v = v_name.split('_')[0]
                    val = float(row['Average ΔT'])
                    if val != 0.0 or (c_name, clean_v) not in delta_t_data:
                        delta_t_data[(c_name, clean_v)] = val
        except Exception:
            pass

classes_def = [
    {
        'class_name': 'Class D',
        'has_rh': True,
        'sequences': [
            ('BasketballPass', 'BasketballPass', False, False),
            ('BlowingBubbles', 'BlowingBubbles', False, False),
            ('BQSquare', 'BQSquare', False, False),
            (r'RaceHorses ($416\times240$)', 'RaceHorses', True, False),
        ]
    },
    {
        'class_name': 'Class C',
        'has_rh': True,
        'sequences': [
            ('BasketballDrill', 'BasketballDrill', False, False),
            ('BQMall', 'BQMall', False, False),
            ('PartyScene', 'PartyScene', False, False),
            (r'RaceHorses ($832\times480$)', 'RaceHorses', True, False),
        ]
    },
    {
        'class_name': 'Class B',
        'has_rh': False,
        'sequences': [
            ('BasketballDrive', 'BasketballDrive', False, False),
            ('BQTerrace', 'BQTerrace', False, False),
            ('Cactus', 'Cactus', False, False),
            ('MarketPlace', 'MarketPlace', False, False),
            ('Kimono', 'Kimono', False, False),
            ('ParkScene', 'ParkScene', False, False),
        ]
    },
    {
        'class_name': 'Class A',
        'has_rh': False,
        'sequences': [
            ('Traffic', 'Traffic', False, False),
        ]
    },
    {
        'class_name': 'Class A1',
        'has_rh': False,
        'sequences': [
            ('Campfire', 'Campfire', False, True),
        ]
    },
    {
        'class_name': 'Class A2',
        'has_rh': False,
        'sequences': [
            ('CatRobot', 'CatRobot', False, False),
            ('DaylightRoad2', 'DaylightRoad2', False, False),
        ]
    },
]

# =============================================================================
# TABLE 1
# =============================================================================
t1_csv_rows = []
t1_latex_lines = [
    r"\begin{table*}[!t]",
    r"\centering",
    r"\caption{BD-Rate and BD-Quality Summary for ConvLSTM Under GOP-4 Configuration}",
    r"\label{tab:gop4_convlstm_bd}",
    r"\footnotesize",
    r"\setlength{\tabcolsep}{4.5pt}",
    r"\begin{tabular}{|c|>{\raggedright\arraybackslash}p{3.1cm}|r|r|r|r|r|r|}",
    r"\hline",
    r"\textbf{Class} & \textbf{Video Name} & \makecell{\textbf{BD-Rate} \\ \textbf{(PSNR \%)}} & \makecell{\textbf{BD-PSNR} \\ \textbf{(dB)}} & \makecell{\textbf{BD-Rate} \\ \textbf{(SSIM \%)}} & \makecell{\textbf{BD-SSIM} \\ \textbf{(dB)}} & \makecell{\textbf{BD-Rate} \\ \textbf{(VMAF \%)}} & \makecell{\textbf{BD-VMAF} \\ \textbf{(dB)}} \\",
    r"\hline",
]

all_t1_seqs = []

for c_info in classes_def:
    cls = c_info['class_name']
    seqs = c_info['sequences']
    n_seqs = len(seqs)
    
    cls_vals = []
    
    for idx, seq_item in enumerate(seqs):
        disp_name = seq_item[0]
        raw_name  = seq_item[1]
        is_rh     = seq_item[2] if len(seq_item) > 2 else False
        is_cf     = seq_item[3] if len(seq_item) > 3 else False

        p_row = psnr[(psnr['Class Name'] == cls) & (psnr['Sequence Name'] == raw_name)].iloc[0]
        s_row = ssim[(ssim['Class Name'] == cls) & (ssim['Sequence Name'] == raw_name)].iloc[0]
        v_row = vmaf[(vmaf['Class Name'] == cls) & (vmaf['Sequence Name'] == raw_name)].iloc[0]
        
        vals = [
            float(p_row['BD-BR(PSNR) (%%)']),
            float(p_row['BD-PSNR']),
            float(s_row['BD-BR(SSIM) (%%)']),
            float(s_row['BD-SSIM']),
            float(v_row['BD-BR(VMAF) (%%)']),
            float(v_row['BD-VMAF'])
        ]
        cls_vals.append((disp_name, vals, is_rh, is_cf))
        all_t1_seqs.append((cls, disp_name, vals, is_rh, is_cf))
        
        clean_disp = disp_name.replace(r' ($416\times240$)', ' (416x240)').replace(r' ($832\times480$)', ' (832x480)')
        t1_csv_rows.append({
            'Class': cls,
            'Video Name': clean_disp,
            'BD-Rate (PSNR %)': f"{vals[0]:.6f}",
            'BD-PSNR (dB)': f"{vals[1]:.6f}",
            'BD-Rate (SSIM %)': f"{vals[2]:.6f}",
            'BD-SSIM (dB)': f"{vals[3]:.6f}",
            'BD-Rate (VMAF %)': f"{vals[4]:.6f}",
            'BD-VMAF (dB)': f"{vals[5]:.6f}",
        })
        
        prefix = f"\\multirow{{{n_seqs}}}{{*}}{{{cls}}}" if idx == 0 else ""
        # Format numbers with exact padding like template
        val_strs = [f"{v:10.6f}" for v in vals]
        line = f" {prefix:15s}\n & {disp_name:28s} & " + " & ".join(val_strs) + r" \\" if idx == 0 else f" & {disp_name:28s} & " + " & ".join(val_strs) + r" \\"
        t1_latex_lines.append(line)
        if idx < n_seqs - 1:
            t1_latex_lines.append(r"\cline{2-8}")
        else:
            t1_latex_lines.append(r"\hline")
            
    # Class Average
    arr_all = np.array([v for _, v, _, _ in cls_vals])
    c_avg = arr_all.mean(axis=0)
    avg_strs = [f"{v:10.6f}" for v in c_avg]
    t1_latex_lines.append(f"\\multicolumn{{2}}{{|c|}}{{\\textbf{{{cls} Average}}}}            & " + " & ".join(avg_strs) + r" \\")
    t1_latex_lines.append(r"\hline")
    t1_csv_rows.append({
        'Class': cls,
        'Video Name': f"{cls} Average",
        'BD-Rate (PSNR %)': f"{c_avg[0]:.6f}",
        'BD-PSNR (dB)': f"{c_avg[1]:.6f}",
        'BD-Rate (SSIM %)': f"{c_avg[2]:.6f}",
        'BD-SSIM (dB)': f"{c_avg[3]:.6f}",
        'BD-Rate (VMAF %)': f"{c_avg[4]:.6f}",
        'BD-VMAF (dB)': f"{c_avg[5]:.6f}",
    })
    
    if c_info['has_rh']:
        arr_worh = np.array([v for _, v, is_rh, _ in cls_vals if not is_rh])
        c_avg_worh = arr_worh.mean(axis=0)
        avg_worh_strs = [f"{v:10.6f}" for v in c_avg_worh]
        t1_latex_lines.append(f"\\multicolumn{{2}}{{|c|}}{{\\textbf{{{cls} Average (w/o RH)}}}}   & " + " & ".join(avg_worh_strs) + r" \\")
        t1_latex_lines.append(r"\hline")
        t1_csv_rows.append({
            'Class': cls,
            'Video Name': f"{cls} Average (w/o RH)",
            'BD-Rate (PSNR %)': f"{c_avg_worh[0]:.6f}",
            'BD-PSNR (dB)': f"{c_avg_worh[1]:.6f}",
            'BD-Rate (SSIM %)': f"{c_avg_worh[2]:.6f}",
            'BD-SSIM (dB)': f"{c_avg_worh[3]:.6f}",
            'BD-Rate (VMAF %)': f"{c_avg_worh[4]:.6f}",
            'BD-VMAF (dB)': f"{c_avg_worh[5]:.6f}",
        })

# Overall Averages
# 1. Overall Average
arr_all_ov = np.array([v for _, _, v, _, _ in all_t1_seqs])
ov_avg = arr_all_ov.mean(axis=0)
ov_strs = [f"\\textbf{{{v:.6f}}}" for v in ov_avg]
t1_latex_lines.append(r"\multicolumn{2}{|c|}{\textbf{Overall Average}}            & " + " & ".join(ov_strs) + r" \\")
t1_latex_lines.append(r"\hline")
t1_csv_rows.append({
    'Class': 'Overall',
    'Video Name': 'Overall Average',
    'BD-Rate (PSNR %)': f"{ov_avg[0]:.6f}",
    'BD-PSNR (dB)': f"{ov_avg[1]:.6f}",
    'BD-Rate (SSIM %)': f"{ov_avg[2]:.6f}",
    'BD-SSIM (dB)': f"{ov_avg[3]:.6f}",
    'BD-Rate (VMAF %)': f"{ov_avg[4]:.6f}",
    'BD-VMAF (dB)': f"{ov_avg[5]:.6f}",
})

# 2. Overall Average (w/o RH)
arr_all_ov_worh = np.array([v for _, _, v, is_rh, _ in all_t1_seqs if not is_rh])
ov_avg_worh = arr_all_ov_worh.mean(axis=0)
ov_worh_strs = [f"\\textbf{{{v:.6f}}}" for v in ov_avg_worh]
t1_latex_lines.append(r"\multicolumn{2}{|c|}{\textbf{Overall Average (w/o RH)}}   & " + " & ".join(ov_worh_strs) + r" \\")
t1_latex_lines.append(r"\hline")
t1_csv_rows.append({
    'Class': 'Overall',
    'Video Name': 'Overall Average (w/o RH)',
    'BD-Rate (PSNR %)': f"{ov_avg_worh[0]:.6f}",
    'BD-PSNR (dB)': f"{ov_avg_worh[1]:.6f}",
    'BD-Rate (SSIM %)': f"{ov_avg_worh[2]:.6f}",
    'BD-SSIM (dB)': f"{ov_avg_worh[3]:.6f}",
    'BD-Rate (VMAF %)': f"{ov_avg_worh[4]:.6f}",
    'BD-VMAF (dB)': f"{ov_avg_worh[5]:.6f}",
})

# 3. Overall Average (w/o CF) -- without Campfire
arr_all_ov_wocf = np.array([v for _, _, v, _, is_cf in all_t1_seqs if not is_cf])
ov_avg_wocf = arr_all_ov_wocf.mean(axis=0)
ov_wocf_strs = [f"\\textbf{{{v:.6f}}}" for v in ov_avg_wocf]
t1_latex_lines.append(r"\multicolumn{2}{|c|}{\textbf{Overall Average (w/o CF)}}   & " + " & ".join(ov_wocf_strs) + r" \\")
t1_latex_lines.append(r"\hline")
t1_csv_rows.append({
    'Class': 'Overall',
    'Video Name': 'Overall Average (w/o CF)',
    'BD-Rate (PSNR %)': f"{ov_avg_wocf[0]:.6f}",
    'BD-PSNR (dB)': f"{ov_avg_wocf[1]:.6f}",
    'BD-Rate (SSIM %)': f"{ov_avg_wocf[2]:.6f}",
    'BD-SSIM (dB)': f"{ov_avg_wocf[3]:.6f}",
    'BD-Rate (VMAF %)': f"{ov_avg_wocf[4]:.6f}",
    'BD-VMAF (dB)': f"{ov_avg_wocf[5]:.6f}",
})

# 4. Overall Average (w/o RH & CF) -- without RaceHorses and Campfire
arr_all_ov_worh_cf = np.array([v for _, _, v, is_rh, is_cf in all_t1_seqs if not is_rh and not is_cf])
ov_avg_worh_cf = arr_all_ov_worh_cf.mean(axis=0)
ov_worh_cf_strs = [f"\\textbf{{{v:.6f}}}" for v in ov_avg_worh_cf]
t1_latex_lines.append(r"\multicolumn{2}{|c|}{\textbf{Overall Average (w/o RH \& CF)}} & " + " & ".join(ov_worh_cf_strs) + r" \\")
t1_latex_lines.append(r"\hline")
t1_latex_lines.append(r"\end{tabular}")
t1_latex_lines.append(r"\end{table*}")
t1_csv_rows.append({
    'Class': 'Overall',
    'Video Name': 'Overall Average (w/o RH & CF)',
    'BD-Rate (PSNR %)': f"{ov_avg_worh_cf[0]:.6f}",
    'BD-PSNR (dB)': f"{ov_avg_worh_cf[1]:.6f}",
    'BD-Rate (SSIM %)': f"{ov_avg_worh_cf[2]:.6f}",
    'BD-SSIM (dB)': f"{ov_avg_worh_cf[3]:.6f}",
    'BD-Rate (VMAF %)': f"{ov_avg_worh_cf[4]:.6f}",
    'BD-VMAF (dB)': f"{ov_avg_worh_cf[5]:.6f}",
})

# =============================================================================
# TABLE 2
# =============================================================================
t2_csv_rows = []
t2_latex_lines = [
    r"\begin{table*}[!t]",
    r"\centering",
    r"\caption{Average Delta Bitrate, Quality Differences, and Encoding Time Savings for ConvLSTM Under GOP-4 Configuration}",
    r"\label{tab:gop4_convlstm_deltas}",
    r"\footnotesize",
    r"\setlength{\tabcolsep}{6pt}",
    r"\begin{tabular}{|c|>{\raggedright\arraybackslash}p{3.1cm}|r|r|r|r|r|}",
    r"\hline",
    r"\textbf{Class} & \textbf{Video Name} & \textbf{$\Delta$BR (\%)} & \makecell{\textbf{Avg PSNR} \\ \textbf{Diff (dB)}} & \makecell{\textbf{Avg SSIM} \\ \textbf{Diff (dB)}} & \makecell{\textbf{Avg VMAF} \\ \textbf{Diff}} & \textbf{$\Delta$T (\%)} \\",
    r"\hline",
]

all_t2_seqs = []

for c_info in classes_def:
    cls = c_info['class_name']
    seqs = c_info['sequences']
    n_seqs = len(seqs)
    
    cls_vals = []
    
    for idx, seq_item in enumerate(seqs):
        disp_name = seq_item[0]
        raw_name  = seq_item[1]
        is_rh     = seq_item[2] if len(seq_item) > 2 else False
        is_cf     = seq_item[3] if len(seq_item) > 3 else False

        p_row = psnr[(psnr['Class Name'] == cls) & (psnr['Sequence Name'] == raw_name)].iloc[0]
        s_row = ssim[(ssim['Class Name'] == cls) & (ssim['Sequence Name'] == raw_name)].iloc[0]
        v_row = vmaf[(vmaf['Class Name'] == cls) & (vmaf['Sequence Name'] == raw_name)].iloc[0]
        dt = delta_t_data.get((cls, raw_name), 0.0)
        
        delta_br = float(p_row['Avg. Bitrate Increase (%%)'])
        avg_psnr = float(p_row['Avg. PSNR diff.'])
        avg_ssim = float(s_row['Avg. SSIM diff.'])
        avg_vmaf = float(v_row['Avg. VMAF diff.'])
        delta_t = float(dt)
        
        vals = [delta_br, avg_psnr, avg_ssim, avg_vmaf, delta_t]
        cls_vals.append((disp_name, vals, is_rh, is_cf))
        all_t2_seqs.append((cls, disp_name, vals, is_rh, is_cf))
        
        clean_disp = disp_name.replace(r' ($416\times240$)', ' (416x240)').replace(r' ($832\times480$)', ' (832x480)')
        t2_csv_rows.append({
            'Class': cls,
            'Video Name': clean_disp,
            'ΔBR (%)': f"{delta_br:.2f}",
            'Avg PSNR Diff (dB)': f"{avg_psnr:.2f}",
            'Avg SSIM Diff (dB)': f"{avg_ssim:.4f}",
            'Avg VMAF Diff': f"{avg_vmaf:.2f}",
            'ΔT (%)': f"{delta_t:.2f}",
        })
        
        prefix = f"\\multirow{{{n_seqs}}}{{*}}{{{cls}}}" if idx == 0 else ""
        line = f" {prefix:15s}\n & {disp_name:28s} & {delta_br:6.2f} & {avg_psnr:5.2f} & {avg_ssim:7.4f} & {avg_vmaf:6.2f} & {delta_t:6.2f} \\\\" if idx == 0 else f" & {disp_name:28s} & {delta_br:6.2f} & {avg_psnr:5.2f} & {avg_ssim:7.4f} & {avg_vmaf:6.2f} & {delta_t:6.2f} \\\\"
        t2_latex_lines.append(line)
        if idx < n_seqs - 1:
            t2_latex_lines.append(r"\cline{2-7}")
        else:
            t2_latex_lines.append(r"\hline")
            
    # Class Average
    arr_all = np.array([v for _, v, _, _ in cls_vals])
    c_avg = arr_all.mean(axis=0)
    t2_latex_lines.append(f"\\multicolumn{{2}}{{|c|}}{{\\textbf{{{cls} Average}}}}          & {c_avg[0]:6.2f} & {c_avg[1]:5.2f} & {c_avg[2]:7.4f} & {c_avg[3]:6.2f} & {c_avg[4]:6.2f} \\\\")
    t2_latex_lines.append(r"\hline")
    t2_csv_rows.append({
        'Class': cls,
        'Video Name': f"{cls} Average",
        'ΔBR (%)': f"{c_avg[0]:.2f}",
        'Avg PSNR Diff (dB)': f"{c_avg[1]:.2f}",
        'Avg SSIM Diff (dB)': f"{c_avg[2]:.4f}",
        'Avg VMAF Diff': f"{c_avg[3]:.2f}",
        'ΔT (%)': f"{c_avg[4]:.2f}",
    })
    
    if c_info['has_rh']:
        arr_worh = np.array([v for _, v, is_rh, _ in cls_vals if not is_rh])
        c_avg_worh = arr_worh.mean(axis=0)
        t2_latex_lines.append(f"\\multicolumn{{2}}{{|c|}}{{\\textbf{{{cls} Average (w/o RH)}}}} & {c_avg_worh[0]:6.2f} & {c_avg_worh[1]:5.2f} & {c_avg_worh[2]:7.4f} & {c_avg_worh[3]:6.2f} & {c_avg_worh[4]:6.2f} \\\\")
        t2_latex_lines.append(r"\hline")
        t2_csv_rows.append({
            'Class': cls,
            'Video Name': f"{cls} Average (w/o RH)",
            'ΔBR (%)': f"{c_avg_worh[0]:.2f}",
            'Avg PSNR Diff (dB)': f"{c_avg_worh[1]:.2f}",
            'Avg SSIM Diff (dB)': f"{c_avg_worh[2]:.4f}",
            'Avg VMAF Diff': f"{c_avg_worh[3]:.2f}",
            'ΔT (%)': f"{c_avg_worh[4]:.2f}",
        })

# Overall Averages
# 1. Overall Average
arr_all_ov = np.array([v for _, _, v, _, _ in all_t2_seqs])
ov_avg = arr_all_ov.mean(axis=0)
t2_latex_lines.append(f"\\multicolumn{{2}}{{|c|}}{{\\textbf{{Overall Average}}}}          & \\textbf{{{ov_avg[0]:.2f}}} & \\textbf{{{ov_avg[1]:.2f}}} & \\textbf{{{ov_avg[2]:.4f}}} & \\textbf{{{ov_avg[3]:.2f}}} & \\textbf{{{ov_avg[4]:.2f}}} \\\\")
t2_latex_lines.append(r"\hline")
t2_csv_rows.append({
    'Class': 'Overall',
    'Video Name': 'Overall Average',
    'ΔBR (%)': f"{ov_avg[0]:.2f}",
    'Avg PSNR Diff (dB)': f"{ov_avg[1]:.2f}",
    'Avg SSIM Diff (dB)': f"{ov_avg[2]:.4f}",
    'Avg VMAF Diff': f"{ov_avg[3]:.2f}",
    'ΔT (%)': f"{ov_avg[4]:.2f}",
})

# 2. Overall Average (w/o RH)
arr_all_ov_worh = np.array([v for _, _, v, is_rh, _ in all_t2_seqs if not is_rh])
ov_avg_worh = arr_all_ov_worh.mean(axis=0)
t2_latex_lines.append(f"\\multicolumn{{2}}{{|c|}}{{\\textbf{{Overall Average (w/o RH)}}}} & \\textbf{{{ov_avg_worh[0]:.2f}}} & \\textbf{{{ov_avg_worh[1]:.2f}}} & \\textbf{{{ov_avg_worh[2]:.4f}}} & \\textbf{{{ov_avg_worh[3]:.2f}}} & \\textbf{{{ov_avg_worh[4]:.2f}}} \\\\")
t2_latex_lines.append(r"\hline")
t2_csv_rows.append({
    'Class': 'Overall',
    'Video Name': 'Overall Average (w/o RH)',
    'ΔBR (%)': f"{ov_avg_worh[0]:.2f}",
    'Avg PSNR Diff (dB)': f"{ov_avg_worh[1]:.2f}",
    'Avg SSIM Diff (dB)': f"{ov_avg_worh[2]:.4f}",
    'Avg VMAF Diff': f"{ov_avg_worh[3]:.2f}",
    'ΔT (%)': f"{ov_avg_worh[4]:.2f}",
})

# 3. Overall Average (w/o RH & CF) -- without RaceHorses and Campfire
arr_all_ov_worh_cf = np.array([v for _, _, v, is_rh, is_cf in all_t2_seqs if not is_rh and not is_cf])
ov_avg_worh_cf = arr_all_ov_worh_cf.mean(axis=0)
t2_latex_lines.append(f"\\multicolumn{{2}}{{|c|}}{{\\textbf{{Overall Average (w/o RH \\& CF)}}}} & \\textbf{{{ov_avg_worh_cf[0]:.2f}}} & \\textbf{{{ov_avg_worh_cf[1]:.2f}}} & \\textbf{{{ov_avg_worh_cf[2]:.4f}}} & \\textbf{{{ov_avg_worh_cf[3]:.2f}}} & \\textbf{{{ov_avg_worh_cf[4]:.2f}}} \\\\")
t2_latex_lines.append(r"\hline")
t2_latex_lines.append(r"\end{tabular}")
t2_latex_lines.append(r"\end{table*}")
t2_csv_rows.append({
    'Class': 'Overall',
    'Video Name': 'Overall Average (w/o RH & CF)',
    'ΔBR (%)': f"{ov_avg_worh_cf[0]:.2f}",
    'Avg PSNR Diff (dB)': f"{ov_avg_worh_cf[1]:.2f}",
    'Avg SSIM Diff (dB)': f"{ov_avg_worh_cf[2]:.4f}",
    'Avg VMAF Diff': f"{ov_avg_worh_cf[3]:.2f}",
    'ΔT (%)': f"{ov_avg_worh_cf[4]:.2f}",
})

# Save outputs to current dir and Journal/tables/gop4/ if it exists
output_dirs = [Path('.')]
j_dir = Path('Journal/tables/gop4')
if j_dir.exists():
    output_dirs.append(j_dir)

for out_d in output_dirs:
    with open(out_d / 'table1_bd_summary_gop4.tex', 'w') as f:
        f.write('\n'.join(t1_latex_lines) + '\n')
    pd.DataFrame(t1_csv_rows).to_csv(out_d / 'table1_bd_summary_gop4.csv', index=False)

    with open(out_d / 'table2_delta_metrics_gop4.tex', 'w') as f:
        f.write('\n'.join(t2_latex_lines) + '\n')
    pd.DataFrame(t2_csv_rows).to_csv(out_d / 'table2_delta_metrics_gop4.csv', index=False)

print("Both tables successfully written to disk!")

