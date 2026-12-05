% Bjontegaard VMAF Metric Calculation for ALL Classes (GOP=8)
clear;
clc;

QP = [37, 42, 47, 51];

% ==========================================================
% User Options / Figure Settings
% ==========================================================
save_individual_plots = false;   % Set true to save individual figures per sequence
save_group_plot       = true;    % Set true to save group figures per class
fig_format            = 'png';   % Image format: 'png', 'fig', 'pdf', etc.
fig_dir               = './figs/VMAF'; % Output directory for figures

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
classes(1).sequences(1).VMAF1 = [76.9538; 58.2455; 33.5940; 14.5954];
classes(1).sequences(1).R2    = [349.1850; 170.0250; 76.6800; 39.1500];
classes(1).sequences(1).VMAF2 = [75.9286; 57.8438; 33.5409; 14.7403];


% --- Class A1 ---
classes(2).className = 'Class A1';
classes(2).sequences = struct();
classes(2).sequences(1).name  = 'Campfire';
classes(2).sequences(1).R1    = [377.0775; 176.5050; 85.8000; 47.7600];
classes(2).sequences(1).VMAF1 = [85.8922; 69.4022; 49.8152; 33.8133];
classes(2).sequences(1).R2    = [292.3575; 138.2025; 67.9350; 38.3850];
classes(2).sequences(1).VMAF2 = [68.0063; 55.3977; 40.1819; 27.4394];


% --- Class A2 ---
classes(3).className = 'Class A2';
classes(3).sequences = struct();
classes(3).sequences(1).name  = 'CatRobot';
classes(3).sequences(1).R1    = [515.8350; 269.5050; 132.9000; 73.4400];
classes(3).sequences(1).VMAF1 = [79.7664; 64.4750; 43.6857; 24.0499];
classes(3).sequences(1).R2    = [485.2800; 255.9600; 127.1100; 70.0500];
classes(3).sequences(1).VMAF2 = [79.1612; 64.2927; 43.7600; 24.3080];

classes(3).sequences(2).name  = 'DaylightRoad2';
classes(3).sequences(2).R1    = [439.6050; 202.6950; 90.4650; 49.6500];
classes(3).sequences(2).VMAF1 = [77.1685; 58.2954; 32.9055; 16.6678];
classes(3).sequences(2).R2    = [394.2600; 182.7450; 82.0050; 45.0900];
classes(3).sequences(2).VMAF2 = [75.4444; 57.3868; 32.5775; 16.6478];


% --- Class B ---
classes(4).className = 'Class B';
classes(4).sequences = struct();
classes(4).sequences(1).name  = 'BasketballDrive';
classes(4).sequences(1).R1    = [396.9625; 215.5000; 108.4375; 61.9375];
classes(4).sequences(1).VMAF1 = [85.2754; 68.0315; 47.0472; 27.9281];
classes(4).sequences(1).R2    = [333.8250; 184.1750; 94.4125; 54.6500];
classes(4).sequences(1).VMAF2 = [78.0876; 62.8268; 44.2921; 26.8571];

classes(4).sequences(2).name  = 'BQTerrace';
classes(4).sequences(2).R1    = [606.8700; 293.1600; 139.7550; 77.0700];
classes(4).sequences(2).VMAF1 = [81.9271; 67.5410; 46.5488; 26.5416];
classes(4).sequences(2).R2    = [588.9450; 288.1950; 137.1900; 74.8200];
classes(4).sequences(2).VMAF2 = [81.2208; 67.2428; 46.4794; 26.6657];

classes(4).sequences(3).name  = 'Cactus';
classes(4).sequences(3).R1    = [525.4750; 257.9875; 115.0500; 60.5500];
classes(4).sequences(3).VMAF1 = [79.3618; 60.8979; 38.6972; 20.3698];
classes(4).sequences(3).R2    = [475.2125; 236.8625; 104.9500; 55.3625];
classes(4).sequences(3).VMAF2 = [76.5618; 59.0759; 37.8252; 20.1623];

classes(4).sequences(4).name  = 'MarketPlace';
classes(4).sequences(4).R1    = [340.6500; 161.6700; 74.6700; 44.1750];
classes(4).sequences(4).VMAF1 = [78.0107; 59.4139; 38.7564; 26.7313];
classes(4).sequences(4).R2    = [308.2350; 147.0300; 69.1950; 40.4250];
classes(4).sequences(4).VMAF2 = [74.1327; 56.8316; 37.7390; 26.1949];

classes(4).sequences(5).name  = 'Kimono';
classes(4).sequences(5).R1    = [213.9900; 84.9360; 34.6140; 18.5820];
classes(4).sequences(5).VMAF1 = [76.2403; 56.1843; 34.8608; 21.4699];
classes(4).sequences(5).R2    = [182.4180; 73.9440; 31.1880; 16.7820];
classes(4).sequences(5).VMAF2 = [71.4584; 52.9936; 33.1025; 20.6444];

classes(4).sequences(6).name  = 'ParkScene';
classes(4).sequences(6).R1    = [151.6920; 58.5420; 25.9620; 15.2760];
classes(4).sequences(6).VMAF1 = [68.6756; 46.6334; 25.6879; 9.0793];
classes(4).sequences(6).R2    = [142.0260; 55.1100; 24.5640; 14.2860];
classes(4).sequences(6).VMAF2 = [68.6054; 46.8093; 26.0646; 9.5842];


% --- Class C ---
classes(5).className = 'Class C';
classes(5).sequences = struct();
classes(5).sequences(1).name  = 'BasketballDrill';
classes(5).sequences(1).R1    = [461.2625; 247.2625; 108.8750; 55.2250];
classes(5).sequences(1).VMAF1 = [77.9366; 58.3929; 34.5687; 17.6878];
classes(5).sequences(1).R2    = [403.7375; 218.2750; 96.9750; 48.9250];
classes(5).sequences(1).VMAF2 = [70.1024; 53.1559; 32.1454; 16.6559];

classes(5).sequences(2).name  = 'BQMall';
classes(5).sequences(2).R1    = [648.1650; 340.2000; 166.6200; 88.7100];
classes(5).sequences(2).VMAF1 = [82.3015; 65.7235; 43.0184; 23.8939];
classes(5).sequences(2).R2    = [586.3800; 309.0300; 152.2650; 81.4500];
classes(5).sequences(2).VMAF2 = [79.5473; 63.8870; 41.9521; 23.4454];

classes(5).sequences(3).name  = 'PartyScene';
classes(5).sequences(3).R1    = [1012.5750; 416.6500; 144.8875; 67.5375];
classes(5).sequences(3).VMAF1 = [76.8271; 56.9747; 31.7347; 15.4223];
classes(5).sequences(3).R2    = [891.5125; 376.4625; 133.4125; 63.0000];
classes(5).sequences(3).VMAF2 = [73.7526; 55.3541; 31.3997; 15.6809];

classes(5).sequences(4).name  = 'RaceHorses';
classes(5).sequences(4).R1    = [435.7650; 221.7750; 107.7525; 59.6925];
classes(5).sequences(4).VMAF1 = [92.1453; 75.3374; 55.8325; 39.0705];
classes(5).sequences(4).R2    = [364.3575; 189.1950; 92.0625; 52.3800];
classes(5).sequences(4).VMAF2 = [79.3236; 66.0464; 49.9697; 35.8991];


% --- Class D ---
classes(6).className = 'Class D';
classes(6).sequences = struct();
classes(6).sequences(1).name  = 'BasketballPass';
classes(6).sequences(1).R1    = [307.9250; 164.2125; 79.8375; 45.9125];
classes(6).sequences(1).VMAF1 = [77.5377; 60.8439; 39.2608; 20.8117];
classes(6).sequences(1).R2    = [276.7000; 150.0875; 73.0000; 41.7375];
classes(6).sequences(1).VMAF2 = [74.2332; 58.4811; 37.9931; 20.0880];

classes(6).sequences(2).name  = 'RaceHorses';
classes(6).sequences(2).R1    = [394.3425; 208.0725; 103.9350; 59.2050];
classes(6).sequences(2).VMAF1 = [91.7228; 74.7423; 55.3173; 38.6587];
classes(6).sequences(2).R2    = [332.8725; 179.1000; 89.7975; 52.1625];
classes(6).sequences(2).VMAF2 = [79.3132; 65.8123; 49.8402; 35.6798];

classes(6).sequences(3).name  = 'BlowingBubbles';
classes(6).sequences(3).R1    = [543.0625; 258.4125; 111.0375; 58.1125];
classes(6).sequences(3).VMAF1 = [76.9142; 57.1214; 32.9189; 13.4335];
classes(6).sequences(3).R2    = [482.0875; 231.6625; 100.7750; 53.0500];
classes(6).sequences(3).VMAF2 = [72.6406; 54.2665; 31.7429; 12.9415];

classes(6).sequences(4).name  = 'BQSquare';
classes(6).sequences(4).R1    = [874.4850; 482.1600; 240.6600; 128.1600];
classes(6).sequences(4).VMAF1 = [84.6711; 72.0073; 51.8375; 30.1456];
classes(6).sequences(4).R2    = [830.7150; 465.0900; 231.4050; 123.4050];
classes(6).sequences(4).VMAF2 = [83.1303; 70.9342; 51.1185; 29.9115];



% ==========================================================
% Loop through ALL Classes and Sequences
% ==========================================================
csv_filename = 'bd_vmaf_results_all.csv';
fid = fopen(csv_filename, 'w');
fprintf(fid, 'Class Name,Sequence Name,BD-BR(VMAF) (%%%%),BD-VMAF,Avg. VMAF diff.,Avg. Bitrate Increase (%%%%)\n');

fprintf('%-10s | %-20s | %-16s | %-12s | %-15s | %-24s', 'Class Name', 'Sequence Name', 'BD-BR(VMAF) (%)', 'BD-VMAF', 'Avg. VMAF diff.', 'Avg. Bitrate Increase (%)');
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
        
        bd_metric = bjontegaard2(seq.R1, seq.VMAF1, seq.R2, seq.VMAF2, 'dsnr');
        bd_br     = bjontegaard2(seq.R1, seq.VMAF1, seq.R2, seq.VMAF2, 'rate');
        avg_diff  = mean(seq.VMAF2 - seq.VMAF1);
        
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
            plot(seq.R1, seq.VMAF1, 'b-o', 'LineWidth', 2, 'MarkerSize', 8, 'DisplayName', 'VVC Baseline');
            hold on;
            plot(seq.R2, seq.VMAF2, 'r--s', 'LineWidth', 2, 'MarkerSize', 8, 'DisplayName', 'ML-Based Model');
            grid on;
            xlabel('Bitrate (kbps)', 'FontSize', 12, 'FontWeight', 'bold');
            ylabel('VMAF', 'FontSize', 12, 'FontWeight', 'bold');
            title(sprintf('RD Curve (VMAF vs Bitrate) - %s', seq.name), 'FontSize', 13, 'FontWeight', 'bold');
            legend('Location', 'southeast', 'FontSize', 11);
            
            fig_path = fullfile(fig_dir, sprintf('%s_BD_curve_VMAF.%s', seq.name, fig_format));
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
            plot(seq.R1, seq.VMAF1, 'b-o', 'LineWidth', 1.8, 'MarkerSize', 6, 'DisplayName', 'VVC Baseline');
            hold on;
            plot(seq.R2, seq.VMAF2, 'r--s', 'LineWidth', 1.8, 'MarkerSize', 6, 'DisplayName', 'ML-Based Model');
            grid on;
            xlabel('Bitrate (kbps)', 'FontSize', 10, 'FontWeight', 'bold');
            ylabel('VMAF', 'FontSize', 10, 'FontWeight', 'bold');
            title(seq.name, 'FontSize', 11, 'FontWeight', 'bold');
            legend('Location', 'southeast', 'FontSize', 9);
        end
        
        if exist('sgtitle', 'file') || exist('sgtitle', 'builtin')
            sgtitle(sprintf('RD Curves (VMAF vs Bitrate) - %s', cls_name), 'FontSize', 16, 'FontWeight', 'bold');
        end
        
        cls_tag = strrep(cls_name, ' ', '_');
        group_fig_path = fullfile(fig_dir, sprintf('%s_Group_BD_curves_VMAF.%s', cls_tag, fig_format));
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
