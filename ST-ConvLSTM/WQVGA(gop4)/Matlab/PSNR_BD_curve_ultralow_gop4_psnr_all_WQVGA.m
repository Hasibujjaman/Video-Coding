% Bjontegaard PSNR Metric Calculation for ALL Classes (GOP=8)
clear;
clc;

QP = [37, 42, 47, 51];

% ==========================================================
% User Options / Figure Settings
% ==========================================================
save_individual_plots = false;   % Set true to save individual figures per sequence
save_group_plot       = true;    % Set true to save group figures per class
fig_format            = 'png';   % Image format: 'png', 'fig', 'pdf', etc.
fig_dir               = './figs/PSNR'; % Output directory for figures

if (save_individual_plots || save_group_plot) && ~exist(fig_dir, 'dir')
    mkdir(fig_dir);
end

% ==========================================================
% Define All Sequences Data
% ==========================================================
classes = struct();

% --- Class A ---
classes(1).className = 'Class A';
classes(1).sequences = struct();
classes(1).sequences(1).name  = 'Traffic';
classes(1).sequences(1).R1    = [366.0675; 177.0225; 80.2200; 41.4150];
classes(1).sequences(1).PSNR1 = [29.3913; 26.2504; 23.5870; 21.7313];
classes(1).sequences(1).SSIM1 = [0.8491; 0.7455; 0.6258; 0.5267];
classes(1).sequences(1).VMAF1 = [76.9538; 58.2455; 33.5940; 14.5954];
classes(1).sequences(1).R2    = [349.1850; 170.0250; 76.6800; 39.1500];
classes(1).sequences(1).PSNR2 = [29.1533; 26.1758; 23.5570; 21.7002];
classes(1).sequences(1).SSIM2 = [0.8472; 0.7452; 0.6264; 0.5272];
classes(1).sequences(1).VMAF2 = [75.9286; 57.8438; 33.5409; 14.7403];


% --- Class A1 ---
classes(2).className = 'Class A1';
classes(2).sequences = struct();
classes(2).sequences(1).name  = 'Campfire';
classes(2).sequences(1).R1    = [377.0775; 176.5050; 85.8000; 47.7600];
classes(2).sequences(1).PSNR1 = [33.1571; 30.2688; 27.8501; 25.9137];
classes(2).sequences(1).SSIM1 = [0.8947; 0.8458; 0.8065; 0.7713];
classes(2).sequences(1).VMAF1 = [85.8922; 69.4022; 49.8152; 33.8133];
classes(2).sequences(1).R2    = [292.3575; 138.2025; 67.9350; 38.3850];
classes(2).sequences(1).PSNR2 = [30.1516; 27.9649; 26.1095; 24.6070];
classes(2).sequences(1).SSIM2 = [0.8639; 0.8233; 0.7900; 0.7594];
classes(2).sequences(1).VMAF2 = [68.0063; 55.3977; 40.1819; 27.4394];


% --- Class A2 ---
classes(3).className = 'Class A2';
classes(3).sequences = struct();
classes(3).sequences(1).name  = 'CatRobot';
classes(3).sequences(1).R1    = [515.8350; 269.5050; 132.9000; 73.4400];
classes(3).sequences(1).PSNR1 = [30.8252; 27.9528; 25.4283; 23.5031];
classes(3).sequences(1).SSIM1 = [0.8857; 0.8085; 0.7143; 0.6290];
classes(3).sequences(1).VMAF1 = [79.7664; 64.4750; 43.6857; 24.0499];
classes(3).sequences(1).R2    = [485.2800; 255.9600; 127.1100; 70.0500];
classes(3).sequences(1).PSNR2 = [30.6342; 27.8863; 25.4028; 23.4858];
classes(3).sequences(1).SSIM2 = [0.8834; 0.8082; 0.7150; 0.6297];
classes(3).sequences(1).VMAF2 = [79.1612; 64.2927; 43.7600; 24.3080];

classes(3).sequences(2).name  = 'DaylightRoad2';
classes(3).sequences(2).R1    = [439.6050; 202.6950; 90.4650; 49.6500];
classes(3).sequences(2).PSNR1 = [31.0270; 28.1288; 25.5761; 23.9675];
classes(3).sequences(2).SSIM1 = [0.8716; 0.7709; 0.6389; 0.5512];
classes(3).sequences(2).VMAF1 = [77.1685; 58.2954; 32.9055; 16.6678];
classes(3).sequences(2).R2    = [394.2600; 182.7450; 82.0050; 45.0900];
classes(3).sequences(2).PSNR2 = [30.6715; 27.9634; 25.4876; 23.9119];
classes(3).sequences(2).SSIM2 = [0.8655; 0.7676; 0.6370; 0.5502];
classes(3).sequences(2).VMAF2 = [75.4444; 57.3868; 32.5775; 16.6478];


% --- Class B ---
classes(4).className = 'Class B';
classes(4).sequences = struct();
classes(4).sequences(1).name  = 'BasketballDrive';
classes(4).sequences(1).R1    = [396.9625; 215.5000; 108.4375; 61.9375];
classes(4).sequences(1).PSNR1 = [34.0787; 31.1460; 28.2041; 26.0427];
classes(4).sequences(1).SSIM1 = [0.8999; 0.8502; 0.7884; 0.7275];
classes(4).sequences(1).VMAF1 = [85.2754; 68.0315; 47.0472; 27.9281];
classes(4).sequences(1).R2    = [333.8250; 184.1750; 94.4125; 54.6500];
classes(4).sequences(1).PSNR2 = [32.8374; 30.3999; 27.8140; 25.8348];
classes(4).sequences(1).SSIM2 = [0.8879; 0.8413; 0.7824; 0.7240];
classes(4).sequences(1).VMAF2 = [78.0876; 62.8268; 44.2921; 26.8571];

classes(4).sequences(2).name  = 'BQTerrace';
classes(4).sequences(2).R1    = [606.8700; 293.1600; 139.7550; 77.0700];
classes(4).sequences(2).PSNR1 = [30.2353; 26.8419; 23.9850; 22.0157];
classes(4).sequences(2).SSIM1 = [0.8957; 0.8093; 0.7158; 0.6266];
classes(4).sequences(2).VMAF1 = [81.9271; 67.5410; 46.5488; 26.5416];
classes(4).sequences(2).R2    = [588.9450; 288.1950; 137.1900; 74.8200];
classes(4).sequences(2).PSNR2 = [30.0196; 26.7995; 23.9894; 22.0238];
classes(4).sequences(2).SSIM2 = [0.8928; 0.8091; 0.7169; 0.6280];
classes(4).sequences(2).VMAF2 = [81.2208; 67.2428; 46.4794; 26.6657];

classes(4).sequences(3).name  = 'Cactus';
classes(4).sequences(3).R1    = [525.4750; 257.9875; 115.0500; 60.5500];
classes(4).sequences(3).PSNR1 = [30.7237; 27.7473; 25.2092; 23.3898];
classes(4).sequences(3).SSIM1 = [0.8546; 0.7612; 0.6544; 0.5720];
classes(4).sequences(3).VMAF1 = [79.3618; 60.8979; 38.6972; 20.3698];
classes(4).sequences(3).R2    = [475.2125; 236.8625; 104.9500; 55.3625];
classes(4).sequences(3).PSNR2 = [30.2372; 27.5102; 25.0695; 23.3029];
classes(4).sequences(3).SSIM2 = [0.8483; 0.7577; 0.6523; 0.5710];
classes(4).sequences(3).VMAF2 = [76.5618; 59.0759; 37.8252; 20.1623];

classes(4).sequences(4).name  = 'MarketPlace';
classes(4).sequences(4).R1    = [340.6500; 161.6700; 74.6700; 44.1750];
classes(4).sequences(4).PSNR1 = [31.8352; 29.4182; 27.0322; 25.4331];
classes(4).sequences(4).SSIM1 = [0.8257; 0.7566; 0.6831; 0.6352];
classes(4).sequences(4).VMAF1 = [78.0107; 59.4139; 38.7564; 26.7313];
classes(4).sequences(4).R2    = [308.2350; 147.0300; 69.1950; 40.4250];
classes(4).sequences(4).PSNR2 = [31.2205; 29.0903; 26.8896; 25.3451];
classes(4).sequences(4).SSIM2 = [0.8187; 0.7528; 0.6817; 0.6347];
classes(4).sequences(4).VMAF2 = [74.1327; 56.8316; 37.7390; 26.1949];

classes(4).sequences(5).name  = 'Kimono';
classes(4).sequences(5).R1    = [213.9900; 84.9360; 34.6140; 18.5820];
classes(4).sequences(5).PSNR1 = [30.9648; 28.3273; 26.2042; 24.7528];
classes(4).sequences(5).SSIM1 = [0.8139; 0.6986; 0.5989; 0.5400];
classes(4).sequences(5).VMAF1 = [76.2403; 56.1843; 34.8608; 21.4699];
classes(4).sequences(5).R2    = [182.4180; 73.9440; 31.1880; 16.7820];
classes(4).sequences(5).PSNR2 = [30.3661; 28.0132; 26.0462; 24.6570];
classes(4).sequences(5).SSIM2 = [0.8038; 0.6937; 0.5968; 0.5386];
classes(4).sequences(5).VMAF2 = [71.4584; 52.9936; 33.1025; 20.6444];

classes(4).sequences(6).name  = 'ParkScene';
classes(4).sequences(6).R1    = [151.6920; 58.5420; 25.9620; 15.2760];
classes(4).sequences(6).PSNR1 = [30.3750; 27.8870; 26.1793; 24.9252];
classes(4).sequences(6).SSIM1 = [0.8115; 0.7060; 0.6282; 0.5767];
classes(4).sequences(6).VMAF1 = [68.6756; 46.6334; 25.6879; 9.0793];
classes(4).sequences(6).R2    = [142.0260; 55.1100; 24.5640; 14.2860];
classes(4).sequences(6).PSNR2 = [30.2260; 27.8246; 26.1493; 24.9105];
classes(4).sequences(6).SSIM2 = [0.8103; 0.7063; 0.6286; 0.5772];
classes(4).sequences(6).VMAF2 = [68.6054; 46.8093; 26.0646; 9.5842];


% --- Class C ---
classes(5).className = 'Class C';
classes(5).sequences = struct();
classes(5).sequences(1).name  = 'BasketballDrill';
classes(5).sequences(1).R1    = [461.2625; 247.2625; 108.8750; 55.2250];
classes(5).sequences(1).PSNR1 = [32.4471; 29.3367; 26.2746; 24.3025];
classes(5).sequences(1).SSIM1 = [0.8663; 0.7969; 0.6985; 0.6200];
classes(5).sequences(1).VMAF1 = [77.9366; 58.3929; 34.5687; 17.6878];
classes(5).sequences(1).R2    = [403.7375; 218.2750; 96.9750; 48.9250];
classes(5).sequences(1).PSNR2 = [31.1813; 28.5964; 25.8992; 24.0823];
classes(5).sequences(1).SSIM2 = [0.8521; 0.7862; 0.6916; 0.6159];
classes(5).sequences(1).VMAF2 = [70.1024; 53.1559; 32.1454; 16.6559];

classes(5).sequences(2).name  = 'BQMall';
classes(5).sequences(2).R1    = [648.1650; 340.2000; 166.6200; 88.7100];
classes(5).sequences(2).PSNR1 = [31.1971; 27.9921; 25.1190; 22.9586];
classes(5).sequences(2).SSIM1 = [0.8977; 0.8165; 0.7070; 0.6003];
classes(5).sequences(2).VMAF1 = [82.3015; 65.7235; 43.0184; 23.8939];
classes(5).sequences(2).R2    = [586.3800; 309.0300; 152.2650; 81.4500];
classes(5).sequences(2).PSNR2 = [30.6373; 27.7332; 25.0030; 22.8895];
classes(5).sequences(2).SSIM2 = [0.8910; 0.8122; 0.7051; 0.5994];
classes(5).sequences(2).VMAF2 = [79.5473; 63.8870; 41.9521; 23.4454];

classes(5).sequences(3).name  = 'PartyScene';
classes(5).sequences(3).R1    = [1012.5750; 416.6500; 144.8875; 67.5375];
classes(5).sequences(3).PSNR1 = [28.7324; 25.3788; 22.8492; 21.4765];
classes(5).sequences(3).SSIM1 = [0.8444; 0.6861; 0.5038; 0.4091];
classes(5).sequences(3).VMAF1 = [76.8271; 56.9747; 31.7347; 15.4223];
classes(5).sequences(3).R2    = [891.5125; 376.4625; 133.4125; 63.0000];
classes(5).sequences(3).PSNR2 = [28.1985; 25.1840; 22.7845; 21.4429];
classes(5).sequences(3).SSIM2 = [0.8304; 0.6790; 0.5022; 0.4090];
classes(5).sequences(3).VMAF2 = [73.7526; 55.3541; 31.3997; 15.6809];

classes(5).sequences(4).name  = 'RaceHorses';
classes(5).sequences(4).R1    = [435.7650; 221.7750; 107.7525; 59.6925];
classes(5).sequences(4).PSNR1 = [30.4011; 27.9230; 25.4676; 23.5189];
classes(5).sequences(4).SSIM1 = [0.8387; 0.7669; 0.6919; 0.6246];
classes(5).sequences(4).VMAF1 = [92.1453; 75.3374; 55.8325; 39.0705];
classes(5).sequences(4).R2    = [364.3575; 189.1950; 92.0625; 52.3800];
classes(5).sequences(4).PSNR2 = [28.6994; 26.7631; 24.7836; 23.1401];
classes(5).sequences(4).SSIM2 = [0.8042; 0.7413; 0.6756; 0.6153];
classes(5).sequences(4).VMAF2 = [79.3236; 66.0464; 49.9697; 35.8991];


% --- Class D ---
classes(6).className = 'Class D';
classes(6).sequences = struct();
classes(6).sequences(1).name  = 'BasketballPass';
classes(6).sequences(1).R1    = [307.9250; 164.2125; 79.8375; 45.9125];
classes(6).sequences(1).PSNR1 = [33.3670; 30.5493; 27.7374; 25.8591];
classes(6).sequences(1).SSIM1 = [0.8779; 0.8208; 0.7490; 0.6926];
classes(6).sequences(1).VMAF1 = [77.5377; 60.8439; 39.2608; 20.8117];
classes(6).sequences(1).R2    = [276.7000; 150.0875; 73.0000; 41.7375];
classes(6).sequences(1).PSNR2 = [32.7493; 30.2353; 27.5900; 25.7572];
classes(6).sequences(1).SSIM2 = [0.8740; 0.8182; 0.7475; 0.6912];
classes(6).sequences(1).VMAF2 = [74.2332; 58.4811; 37.9931; 20.0880];

classes(6).sequences(2).name  = 'RaceHorses';
classes(6).sequences(2).R1    = [394.3425; 208.0725; 103.9350; 59.2050];
classes(6).sequences(2).PSNR1 = [31.0739; 28.4148; 25.8088; 23.7681];
classes(6).sequences(2).SSIM1 = [0.8528; 0.7822; 0.7068; 0.6400];
classes(6).sequences(2).VMAF1 = [91.7228; 74.7423; 55.3173; 38.6587];
classes(6).sequences(2).R2    = [332.8725; 179.1000; 89.7975; 52.1625];
classes(6).sequences(2).PSNR2 = [29.3026; 27.2277; 25.1165; 23.3673];
classes(6).sequences(2).SSIM2 = [0.8194; 0.7574; 0.6910; 0.6304];
classes(6).sequences(2).VMAF2 = [79.3132; 65.8123; 49.8402; 35.6798];

classes(6).sequences(3).name  = 'BlowingBubbles';
classes(6).sequences(3).R1    = [543.0625; 258.4125; 111.0375; 58.1125];
classes(6).sequences(3).PSNR1 = [30.6913; 27.9333; 25.4444; 23.7410];
classes(6).sequences(3).SSIM1 = [0.8377; 0.7478; 0.6392; 0.5578];
classes(6).sequences(3).VMAF1 = [76.9142; 57.1214; 32.9189; 13.4335];
classes(6).sequences(3).R2    = [482.0875; 231.6625; 100.7750; 53.0500];
classes(6).sequences(3).PSNR2 = [29.9098; 27.4741; 25.1843; 23.5713];
classes(6).sequences(3).SSIM2 = [0.8274; 0.7409; 0.6351; 0.5552];
classes(6).sequences(3).VMAF2 = [72.6406; 54.2665; 31.7429; 12.9415];

classes(6).sequences(4).name  = 'BQSquare';
classes(6).sequences(4).R1    = [874.4850; 482.1600; 240.6600; 128.1600];
classes(6).sequences(4).PSNR1 = [29.9133; 26.5341; 23.1273; 20.7114];
classes(6).sequences(4).SSIM1 = [0.8788; 0.8261; 0.7385; 0.6440];
classes(6).sequences(4).VMAF1 = [84.6711; 72.0073; 51.8375; 30.1456];
classes(6).sequences(4).R2    = [830.7150; 465.0900; 231.4050; 123.4050];
classes(6).sequences(4).PSNR2 = [29.4230; 26.3403; 23.0776; 20.6977];
classes(6).sequences(4).SSIM2 = [0.8753; 0.8239; 0.7378; 0.6446];
classes(6).sequences(4).VMAF2 = [83.1303; 70.9342; 51.1185; 29.9115];


% ==========================================================
% Loop through ALL Classes and Sequences
% ==========================================================
csv_filename = 'bd_psnr_results_all.csv';
fid = fopen(csv_filename, 'w');
fprintf(fid, 'Class Name,Sequence Name,BD-BR(PSNR) (%%%%),BD-PSNR,Avg. PSNR diff.,Avg. Bitrate Increase (%%%%)\n');

fprintf('%-10s | %-20s | %-16s | %-12s | %-15s | %-24s', 'Class Name', 'Sequence Name', 'BD-BR(PSNR) (%)', 'BD-PSNR', 'Avg. PSNR diff.', 'Avg. Bitrate Increase (%)');
fprintf('%s\n', repmat('-', 1, 112));

all_bd_br     = [];
all_bd_metric = [];
all_metric_diff = [];
all_br_inc    = [];

for c = 1:length(classes)
    cls_name = classes(c).className;
    seqs = classes(c).sequences;
    num_seqs = length(seqs);
    
    cls_bd_br     = [];
    cls_bd_metric = [];
    cls_metric_diff = [];
    cls_br_inc    = [];
    
    for s = 1:num_seqs
        seq = seqs(s);
        
        if isempty(seq.R1) || isempty(seq.R2)
            continue;
        end
        
        bd_metric = bjontegaard2(seq.R1, seq.PSNR1, seq.R2, seq.PSNR2, 'dsnr');
        bd_br     = bjontegaard2(seq.R1, seq.PSNR1, seq.R2, seq.PSNR2, 'rate');
        avg_diff  = mean(seq.PSNR2 - seq.PSNR1);
        
        % Bitrate Increase (%) calculation
        temp = 0;
        for i = 1:length(seq.R1)
            s_inc = (seq.R2(i) - seq.R1(i))/seq.R1(i)*100;
            temp = temp + s_inc;
        end
        avg_br_inc = temp / length(seq.R1);
        
        cls_bd_br       = [cls_bd_br; bd_br];
        cls_bd_metric   = [cls_bd_metric; bd_metric];
        cls_metric_diff = [cls_metric_diff; avg_diff];
        cls_br_inc      = [cls_br_inc; avg_br_inc];
        
        all_bd_br       = [all_bd_br; bd_br];
        all_bd_metric   = [all_bd_metric; bd_metric];
        all_metric_diff = [all_metric_diff; avg_diff];
        all_br_inc      = [all_br_inc; avg_br_inc];
        
        fprintf(fid, '%s,%s,%.6f,%.6f,%.6f,%.6f\n', cls_name, seq.name, bd_br, bd_metric, avg_diff, avg_br_inc);
        fprintf('%-10s | %-20s | %16.6f | %12.6f | %15.6f | %24.6f\n', cls_name, seq.name, bd_br, bd_metric, avg_diff, avg_br_inc);
        
        % Individual plot per sequence
        if save_individual_plots
            fig = figure('Visible', 'off', 'Position', [100, 100, 700, 500]);
            plot(seq.R1, seq.PSNR1, 'b-o', 'LineWidth', 2, 'MarkerSize', 8, 'DisplayName', 'VVC Baseline');
            hold on;
            plot(seq.R2, seq.PSNR2, 'r--s', 'LineWidth', 2, 'MarkerSize', 8, 'DisplayName', 'ML-Based Model');
            grid on;
            xlabel('Bitrate (kbps)', 'FontSize', 12, 'FontWeight', 'bold');
            ylabel('PSNR (dB)', 'FontSize', 12, 'FontWeight', 'bold');
            title(sprintf('RD Curve (PSNR vs Bitrate) - %s', seq.name), 'FontSize', 13, 'FontWeight', 'bold');
            legend('Location', 'southeast', 'FontSize', 11);
            
            fig_path = fullfile(fig_dir, sprintf('%s_BD_curve_PSNR.%s', seq.name, fig_format));
            saveas(fig, fig_path);
            close(fig);
        end
    end
    
    % Group plot per class
    if save_group_plot && ~isempty(cls_bd_br)
        group_fig = figure('Visible', 'off', 'Position', [100, 100, 1000, 800]);
        cols = ceil(sqrt(num_seqs));
        rows = ceil(num_seqs / cols);
        
        for s = 1:num_seqs
            seq = seqs(s);
            if isempty(seq.R1) || isempty(seq.R2)
                continue;
            end
            subplot(rows, cols, s);
            plot(seq.R1, seq.PSNR1, 'b-o', 'LineWidth', 1.8, 'MarkerSize', 6, 'DisplayName', 'VVC Baseline');
            hold on;
            plot(seq.R2, seq.PSNR2, 'r--s', 'LineWidth', 1.8, 'MarkerSize', 6, 'DisplayName', 'ML-Based Model');
            grid on;
            xlabel('Bitrate (kbps)', 'FontSize', 10, 'FontWeight', 'bold');
            ylabel('PSNR', 'FontSize', 10, 'FontWeight', 'bold');
            title(seq.name, 'FontSize', 11, 'FontWeight', 'bold');
            legend('Location', 'southeast', 'FontSize', 9);
        end
        
        if exist('sgtitle', 'file') || exist('sgtitle', 'builtin')
            sgtitle(sprintf('RD Curves (PSNR vs Bitrate) - %s', cls_name), 'FontSize', 16, 'FontWeight', 'bold');
        end
        
        cls_tag = strrep(cls_name, ' ', '_');
        group_fig_path = fullfile(fig_dir, sprintf('%s_Group_BD_curves_PSNR.%s', cls_tag, fig_format));
        saveas(group_fig, group_fig_path);
        close(group_fig);
    end
    
    % Class summary row
    if ~isempty(cls_bd_br)
        c_avg_br     = mean(cls_bd_br);
        c_avg_metric = mean(cls_bd_metric);
        c_avg_diff   = mean(cls_metric_diff);
        c_avg_br_inc = mean(cls_br_inc);
        
        fprintf(fid, '%s,Class Average,%.6f,%.6f,%.6f,%.6f\n', cls_name, c_avg_br, c_avg_metric, c_avg_diff, c_avg_br_inc);
        fprintf('%-10s | %-20s | %16.6f | %12.6f | %15.6f | %24.6f\n', cls_name, 'Class Average', c_avg_br, c_avg_metric, c_avg_diff, c_avg_br_inc);
        fprintf('%s\n', repmat('-', 1, 112));
    end
end

% Overall Average row
if ~isempty(all_bd_br)
    ov_avg_br     = mean(all_bd_br);
    ov_avg_metric = mean(all_bd_metric);
    ov_avg_diff   = mean(all_metric_diff);
    ov_avg_br_inc = mean(all_br_inc);

    fprintf(fid, 'Overall,Overall Average,%.6f,%.6f,%.6f,%.6f\n', ov_avg_br, ov_avg_metric, ov_avg_diff, ov_avg_br_inc);
    fclose(fid);

    fprintf('%-10s | %-20s | %16.6f | %12.6f | %15.6f | %24.6f\n', 'Overall', 'Overall Average', ov_avg_br, ov_avg_metric, ov_avg_diff, ov_avg_br_inc);
else
    fclose(fid);
end

fprintf('\nMaster results successfully saved to: %s\n', csv_filename);
if save_individual_plots || save_group_plot
    fprintf('Figures saved in directory: %s/\n', fig_dir);
end
