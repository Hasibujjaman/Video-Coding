% Bjontegaard SSIM Metric Calculation for ALL Classes (GOP=8)
clear;
clc;

QP = [37, 42, 47, 51];

% ==========================================================
% User Options / Figure Settings
% ==========================================================
save_individual_plots = false;   % Set true to save individual figures per sequence
save_group_plot       = true;    % Set true to save group figures per class
fig_format            = 'png';   % Image format: 'png', 'fig', 'pdf', etc.
fig_dir               = './figs/SSIM'; % Output directory for figures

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
classes(1).sequences(1).SSIM1 = [0.8491; 0.7455; 0.6258; 0.5267];
classes(1).sequences(1).R2    = [349.1850; 170.0250; 76.6800; 39.1500];
classes(1).sequences(1).SSIM2 = [0.8472; 0.7452; 0.6264; 0.5272];


% --- Class A1 ---
classes(2).className = 'Class A1';
classes(2).sequences = struct();
classes(2).sequences(1).name  = 'Campfire';
classes(2).sequences(1).R1    = [377.0775; 176.5050; 85.8000; 47.7600];
classes(2).sequences(1).SSIM1 = [0.8947; 0.8458; 0.8065; 0.7713];
classes(2).sequences(1).R2    = [292.3575; 138.2025; 67.9350; 38.3850];
classes(2).sequences(1).SSIM2 = [0.8639; 0.8233; 0.7900; 0.7594];


% --- Class A2 ---
classes(3).className = 'Class A2';
classes(3).sequences = struct();
classes(3).sequences(1).name  = 'CatRobot';
classes(3).sequences(1).R1    = [515.8350; 269.5050; 132.9000; 73.4400];
classes(3).sequences(1).SSIM1 = [0.8857; 0.8085; 0.7143; 0.6290];
classes(3).sequences(1).R2    = [485.2800; 255.9600; 127.1100; 70.0500];
classes(3).sequences(1).SSIM2 = [0.8834; 0.8082; 0.7150; 0.6297];

classes(3).sequences(2).name  = 'DaylightRoad2';
classes(3).sequences(2).R1    = [439.6050; 202.6950; 90.4650; 49.6500];
classes(3).sequences(2).SSIM1 = [0.8716; 0.7709; 0.6389; 0.5512];
classes(3).sequences(2).R2    = [394.2600; 182.7450; 82.0050; 45.0900];
classes(3).sequences(2).SSIM2 = [0.8655; 0.7676; 0.6370; 0.5502];


% --- Class B ---
classes(4).className = 'Class B';
classes(4).sequences = struct();
classes(4).sequences(1).name  = 'BasketballDrive';
classes(4).sequences(1).R1    = [396.9625; 215.5000; 108.4375; 61.9375];
classes(4).sequences(1).SSIM1 = [0.8999; 0.8502; 0.7884; 0.7275];
classes(4).sequences(1).R2    = [333.8250; 184.1750; 94.4125; 54.6500];
classes(4).sequences(1).SSIM2 = [0.8879; 0.8413; 0.7824; 0.7240];

classes(4).sequences(2).name  = 'BQTerrace';
classes(4).sequences(2).R1    = [606.8700; 293.1600; 139.7550; 77.0700];
classes(4).sequences(2).SSIM1 = [0.8957; 0.8093; 0.7158; 0.6266];
classes(4).sequences(2).R2    = [588.9450; 288.1950; 137.1900; 74.8200];
classes(4).sequences(2).SSIM2 = [0.8928; 0.8091; 0.7169; 0.6280];

classes(4).sequences(3).name  = 'Cactus';
classes(4).sequences(3).R1    = [525.4750; 257.9875; 115.0500; 60.5500];
classes(4).sequences(3).SSIM1 = [0.8546; 0.7612; 0.6544; 0.5720];
classes(4).sequences(3).R2    = [475.2125; 236.8625; 104.9500; 55.3625];
classes(4).sequences(3).SSIM2 = [0.8483; 0.7577; 0.6523; 0.5710];

classes(4).sequences(4).name  = 'MarketPlace';
classes(4).sequences(4).R1    = [340.6500; 161.6700; 74.6700; 44.1750];
classes(4).sequences(4).SSIM1 = [0.8257; 0.7566; 0.6831; 0.6352];
classes(4).sequences(4).R2    = [308.2350; 147.0300; 69.1950; 40.4250];
classes(4).sequences(4).SSIM2 = [0.8187; 0.7528; 0.6817; 0.6347];

classes(4).sequences(5).name  = 'Kimono';
classes(4).sequences(5).R1    = [213.9900; 84.9360; 34.6140; 18.5820];
classes(4).sequences(5).SSIM1 = [0.8139; 0.6986; 0.5989; 0.5400];
classes(4).sequences(5).R2    = [182.4180; 73.9440; 31.1880; 16.7820];
classes(4).sequences(5).SSIM2 = [0.8038; 0.6937; 0.5968; 0.5386];

classes(4).sequences(6).name  = 'ParkScene';
classes(4).sequences(6).R1    = [151.6920; 58.5420; 25.9620; 15.2760];
classes(4).sequences(6).SSIM1 = [0.8115; 0.7060; 0.6282; 0.5767];
classes(4).sequences(6).R2    = [142.0260; 55.1100; 24.5640; 14.2860];
classes(4).sequences(6).SSIM2 = [0.8103; 0.7063; 0.6286; 0.5772];


% --- Class C ---
classes(5).className = 'Class C';
classes(5).sequences = struct();
classes(5).sequences(1).name  = 'BasketballDrill';
classes(5).sequences(1).R1    = [461.2625; 247.2625; 108.8750; 55.2250];
classes(5).sequences(1).SSIM1 = [0.8663; 0.7969; 0.6985; 0.6200];
classes(5).sequences(1).R2    = [403.7375; 218.2750; 96.9750; 48.9250];
classes(5).sequences(1).SSIM2 = [0.8521; 0.7862; 0.6916; 0.6159];

classes(5).sequences(2).name  = 'BQMall';
classes(5).sequences(2).R1    = [648.1650; 340.2000; 166.6200; 88.7100];
classes(5).sequences(2).SSIM1 = [0.8977; 0.8165; 0.7070; 0.6003];
classes(5).sequences(2).R2    = [586.3800; 309.0300; 152.2650; 81.4500];
classes(5).sequences(2).SSIM2 = [0.8910; 0.8122; 0.7051; 0.5994];

classes(5).sequences(3).name  = 'PartyScene';
classes(5).sequences(3).R1    = [1012.5750; 416.6500; 144.8875; 67.5375];
classes(5).sequences(3).SSIM1 = [0.8444; 0.6861; 0.5038; 0.4091];
classes(5).sequences(3).R2    = [891.5125; 376.4625; 133.4125; 63.0000];
classes(5).sequences(3).SSIM2 = [0.8304; 0.6790; 0.5022; 0.4090];

classes(5).sequences(4).name  = 'RaceHorses';
classes(5).sequences(4).R1    = [435.7650; 221.7750; 107.7525; 59.6925];
classes(5).sequences(4).SSIM1 = [0.8387; 0.7669; 0.6919; 0.6246];
classes(5).sequences(4).R2    = [364.3575; 189.1950; 92.0625; 52.3800];
classes(5).sequences(4).SSIM2 = [0.8042; 0.7413; 0.6756; 0.6153];


% --- Class D ---
classes(6).className = 'Class D';
classes(6).sequences = struct();
classes(6).sequences(1).name  = 'BasketballPass';
classes(6).sequences(1).R1    = [307.9250; 164.2125; 79.8375; 45.9125];
classes(6).sequences(1).SSIM1 = [0.8779; 0.8208; 0.7490; 0.6926];
classes(6).sequences(1).R2    = [276.7000; 150.0875; 73.0000; 41.7375];
classes(6).sequences(1).SSIM2 = [0.8740; 0.8182; 0.7475; 0.6912];

classes(6).sequences(2).name  = 'RaceHorses';
classes(6).sequences(2).R1    = [394.3425; 208.0725; 103.9350; 59.2050];
classes(6).sequences(2).SSIM1 = [0.8528; 0.7822; 0.7068; 0.6400];
classes(6).sequences(2).R2    = [332.8725; 179.1000; 89.7975; 52.1625];
classes(6).sequences(2).SSIM2 = [0.8194; 0.7574; 0.6910; 0.6304];

classes(6).sequences(3).name  = 'BlowingBubbles';
classes(6).sequences(3).R1    = [543.0625; 258.4125; 111.0375; 58.1125];
classes(6).sequences(3).SSIM1 = [0.8377; 0.7478; 0.6392; 0.5578];
classes(6).sequences(3).R2    = [482.0875; 231.6625; 100.7750; 53.0500];
classes(6).sequences(3).SSIM2 = [0.8274; 0.7409; 0.6351; 0.5552];

classes(6).sequences(4).name  = 'BQSquare';
classes(6).sequences(4).R1    = [874.4850; 482.1600; 240.6600; 128.1600];
classes(6).sequences(4).SSIM1 = [0.8788; 0.8261; 0.7385; 0.6440];
classes(6).sequences(4).R2    = [830.7150; 465.0900; 231.4050; 123.4050];
classes(6).sequences(4).SSIM2 = [0.8753; 0.8239; 0.7378; 0.6446];


% ==========================================================
% Loop through ALL Classes and Sequences
% ==========================================================
csv_filename = 'bd_ssim_results_all.csv';
fid = fopen(csv_filename, 'w');
fprintf(fid, 'Class Name,Sequence Name,BD-BR(SSIM) (%%%%),BD-SSIM,Avg. SSIM diff.,Avg. Bitrate Increase (%%%%)\n');

fprintf('%-10s | %-20s | %-16s | %-12s | %-15s | %-24s', 'Class Name', 'Sequence Name', 'BD-BR(SSIM) (%)', 'BD-SSIM', 'Avg. SSIM diff.', 'Avg. Bitrate Increase (%)');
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
        
        bd_metric = bjontegaard2(seq.R1, seq.SSIM1, seq.R2, seq.SSIM2, 'dsnr');
        bd_br     = bjontegaard2(seq.R1, seq.SSIM1, seq.R2, seq.SSIM2, 'rate');
        avg_diff  = mean(seq.SSIM2 - seq.SSIM1);
        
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
            plot(seq.R1, seq.SSIM1, 'b-o', 'LineWidth', 2, 'MarkerSize', 8, 'DisplayName', 'VVC Baseline');
            hold on;
            plot(seq.R2, seq.SSIM2, 'r--s', 'LineWidth', 2, 'MarkerSize', 8, 'DisplayName', 'ML-Based Model');
            grid on;
            xlabel('Bitrate (kbps)', 'FontSize', 12, 'FontWeight', 'bold');
            ylabel('SSIM', 'FontSize', 12, 'FontWeight', 'bold');
            title(sprintf('RD Curve (SSIM vs Bitrate) - %s', seq.name), 'FontSize', 13, 'FontWeight', 'bold');
            legend('Location', 'southeast', 'FontSize', 11);
            
            fig_path = fullfile(fig_dir, sprintf('%s_BD_curve_SSIM.%s', seq.name, fig_format));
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
            plot(seq.R1, seq.SSIM1, 'b-o', 'LineWidth', 1.8, 'MarkerSize', 6, 'DisplayName', 'VVC Baseline');
            hold on;
            plot(seq.R2, seq.SSIM2, 'r--s', 'LineWidth', 1.8, 'MarkerSize', 6, 'DisplayName', 'ML-Based Model');
            grid on;
            xlabel('Bitrate (kbps)', 'FontSize', 10, 'FontWeight', 'bold');
            ylabel('SSIM', 'FontSize', 10, 'FontWeight', 'bold');
            title(seq.name, 'FontSize', 11, 'FontWeight', 'bold');
            legend('Location', 'southeast', 'FontSize', 9);
        end
        
        if exist('sgtitle', 'file') || exist('sgtitle', 'builtin')
            sgtitle(sprintf('RD Curves (SSIM vs Bitrate) - %s', cls_name), 'FontSize', 16, 'FontWeight', 'bold');
        end
        
        cls_tag = strrep(cls_name, ' ', '_');
        group_fig_path = fullfile(fig_dir, sprintf('%s_Group_BD_curves_SSIM.%s', cls_tag, fig_format));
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
