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
fig_dir               = '/Users/emonchowdhury/Desktop/WQVGA(gop8) 2/Matlab/figs/PSNR'; % Output directory for figures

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
classes(1).sequences(1).R1    = [223.5075; 105.5400; 47.7750; 25.8600];
classes(1).sequences(1).PSNR1 = [29.3047; 26.1936; 23.5163; 21.6861];
classes(1).sequences(1).R2    = [213.2625; 101.3100; 45.6600; 24.5850];
classes(1).sequences(1).PSNR2 = [29.2247; 26.1661; 23.5101; 21.6793];


% --- Class A1 ---
classes(2).className = 'Class A1';
classes(2).sequences = struct();
classes(2).sequences(1).name  = 'Campfire';
classes(2).sequences(1).R1    = [356.8575; 165.7950; 79.0725; 43.1775];
classes(2).sequences(1).PSNR1 = [33.1262; 30.2528; 27.8440; 25.9090];
classes(2).sequences(1).R2    = [315.0900; 147.4800; 70.5600; 38.5650];
classes(2).sequences(1).PSNR2 = [31.6956; 29.1840; 27.0438; 25.3178];


% --- Class A2 ---
classes(3).className = 'Class A2';
classes(3).sequences = struct();
classes(3).sequences(1).name  = 'CatRobot';
classes(3).sequences(1).R1    = [329.5350; 165.0600; 80.6550; 46.1700];
classes(3).sequences(1).PSNR1 = [30.7347; 27.8545; 25.3680; 23.4487];
classes(3).sequences(1).R2    = [312.5850; 156.9600; 76.9200; 43.5000];
classes(3).sequences(1).PSNR2 = [30.6668; 27.8287; 25.3579; 23.4356];

classes(3).sequences(2).name  = 'DaylightRoad2';
classes(3).sequences(2).R1    = [313.1250; 142.4850; 64.4550; 35.1000];
classes(3).sequences(2).PSNR1 = [31.0008; 28.1268; 25.5686; 23.9515];
classes(3).sequences(2).R2    = [287.3250; 131.2800; 59.2650; 32.7300];
classes(3).sequences(2).PSNR2 = [30.8390; 28.0482; 25.5273; 23.9280];


% --- Class B ---
classes(4).className = 'Class B';
classes(4).sequences = struct();
classes(4).sequences(1).name  = 'BasketballDrive';
classes(4).sequences(1).R1    = [321.0625; 169.9250; 84.1750; 46.3375];
classes(4).sequences(1).PSNR1 = [33.9840; 31.0363; 28.1760; 25.9296];
classes(4).sequences(1).R2    = [290.7250; 154.0625; 76.8125; 42.9875];
classes(4).sequences(1).PSNR2 = [33.4558; 30.7156; 27.9952; 25.8360];

classes(4).sequences(2).name  = 'BQTerrace';
classes(4).sequences(2).R1    = [337.4550; 158.3250; 75.0000; 44.1900];
classes(4).sequences(2).PSNR1 = [30.1572; 26.8362; 23.9379; 22.0358];
classes(4).sequences(2).R2    = [330.3450; 155.4300; 73.7250; 43.0500];
classes(4).sequences(2).PSNR2 = [30.0744; 26.8219; 23.9459; 22.0455];

classes(4).sequences(3).name  = 'Cactus';
classes(4).sequences(3).R1    = [366.3375; 176.3750; 79.1875; 41.0125];
classes(4).sequences(3).PSNR1 = [30.7237; 27.7023; 25.1674; 23.3210];
classes(4).sequences(3).R2    = [342.1125; 165.2000; 73.7000; 38.4250];
classes(4).sequences(3).PSNR2 = [30.4724; 27.5809; 25.0951; 23.2786];

classes(4).sequences(4).name  = 'MarketPlace';
classes(4).sequences(4).R1    = [238.0050; 110.4750; 50.9250; 30.0300];
classes(4).sequences(4).PSNR1 = [31.7750; 29.3670; 27.0060; 25.3808];
classes(4).sequences(4).R2    = [221.2800; 102.8700; 47.6850; 28.2000];
classes(4).sequences(4).PSNR2 = [31.5133; 29.2192; 26.9436; 25.3495];

classes(4).sequences(5).name  = 'Kimono';
classes(4).sequences(5).R1    = [173.7420; 64.9920; 25.6140; 13.4520];
classes(4).sequences(5).PSNR1 = [30.8833; 28.2643; 26.1103; 24.6643];
classes(4).sequences(5).R2    = [157.5180; 59.8680; 23.7000; 12.6660];
classes(4).sequences(5).PSNR2 = [30.6359; 28.1413; 26.0391; 24.6248];

classes(4).sequences(6).name  = 'ParkScene';
classes(4).sequences(6).R1    = [97.1640; 36.1620; 16.3200; 10.0320];
classes(4).sequences(6).PSNR1 = [30.2235; 27.7972; 26.1098; 24.8760];
classes(4).sequences(6).R2    = [92.0940; 34.2060; 15.4860; 9.4920];
classes(4).sequences(6).PSNR2 = [30.1754; 27.7704; 26.0971; 24.8712];


% --- Class C ---
classes(5).className = 'Class C';
classes(5).sequences = struct();
classes(5).sequences(1).name  = 'BasketballDrill';
classes(5).sequences(1).R1    = [339.4875; 178.0875; 78.7750; 40.6375];
classes(5).sequences(1).PSNR1 = [32.4440; 29.3408; 26.2751; 24.2385];
classes(5).sequences(1).R2    = [312.4125; 164.1125; 72.8625; 37.3375];
classes(5).sequences(1).PSNR2 = [31.8491; 28.9973; 26.1083; 24.1392];

classes(5).sequences(2).name  = 'BQMall';
classes(5).sequences(2).R1    = [450.7500; 231.9450; 112.4550; 61.5000];
classes(5).sequences(2).PSNR1 = [31.1706; 27.9635; 25.1228; 22.9366];
classes(5).sequences(2).R2    = [418.1550; 214.9350; 105.1200; 56.8200];
classes(5).sequences(2).PSNR2 = [30.9293; 27.8469; 25.0737; 22.8975];

classes(5).sequences(3).name  = 'PartyScene';
classes(5).sequences(3).R1    = [740.0625; 288.7875; 96.1500; 43.5125];
classes(5).sequences(3).PSNR1 = [28.6306; 25.3205; 22.8077; 21.4400];
classes(5).sequences(3).R2    = [676.5250; 265.9875; 89.4750; 41.1625];
classes(5).sequences(3).PSNR2 = [28.4019; 25.2317; 22.7758; 21.4264];

classes(5).sequences(4).name  = 'RaceHorses';
classes(5).sequences(4).R1    = [361.4850; 176.7300; 83.5575; 45.3750];
classes(5).sequences(4).PSNR1 = [30.3815; 27.9349; 25.4835; 23.5236];
classes(5).sequences(4).R2    = [325.9200; 161.0550; 76.4100; 41.5650];
classes(5).sequences(4).PSNR2 = [29.5668; 27.3920; 25.1561; 23.3324];


% --- Class D ---
classes(6).className = 'Class D';
classes(6).sequences = struct();
classes(6).sequences(1).name  = 'BasketballPass';
classes(6).sequences(1).R1    = [220.6375; 113.3125; 53.5375; 31.5875];
classes(6).sequences(1).PSNR1 = [33.3102; 30.4711; 27.6682; 25.7857];
classes(6).sequences(1).R2    = [203.8750; 105.6500; 50.6375; 29.5875];
classes(6).sequences(1).PSNR2 = [33.0941; 30.3742; 27.6351; 25.7545];

classes(6).sequences(2).name  = 'RaceHorses';
classes(6).sequences(2).R1    = [316.8600; 161.4075; 78.2625; 44.1600];
classes(6).sequences(2).PSNR1 = [30.9549; 28.3184; 25.7396; 23.7205];
classes(6).sequences(2).R2    = [286.5675; 147.4650; 71.9550; 40.7850];
classes(6).sequences(2).PSNR2 = [30.1126; 27.7615; 25.4213; 23.5261];

classes(6).sequences(3).name  = 'BlowingBubbles';
classes(6).sequences(3).R1    = [392.9500; 180.9125; 76.1625; 40.1250];
classes(6).sequences(3).PSNR1 = [30.6007; 27.8831; 25.3773; 23.6982];
classes(6).sequences(3).R2    = [362.3625; 167.4125; 70.6125; 37.3875];
classes(6).sequences(3).PSNR2 = [30.1851; 27.6401; 25.2283; 23.6032];

classes(6).sequences(4).name  = 'BQSquare';
classes(6).sequences(4).R1    = [529.3950; 278.2650; 136.9950; 74.9850];
classes(6).sequences(4).PSNR1 = [29.7563; 26.4255; 23.1068; 20.7427];
classes(6).sequences(4).R2    = [506.2350; 267.6900; 133.0650; 72.8250];
classes(6).sequences(4).PSNR2 = [29.5503; 26.3475; 23.0978; 20.7494];



% ==========================================================
% Loop through ALL Classes and Sequences
% ==========================================================
csv_filename = 'bd_psnr_results_all.csv';
fid = fopen(csv_filename, 'w');
fprintf(fid, 'Class Name,Sequence Name,BD-BR(PSNR) (%%),BD-PSNR,Avg. PSNR diff.,Avg. Bitrate Increase (%%)\n');

fprintf('\n%-10s | %-20s | %-16s | %-12s | %-15s | %-24s', 'Class Name', 'Sequence Name', 'BD-BR(PSNR) (%)', 'BD-PSNR', 'Avg. PSNR diff.', 'Avg. Bitrate Increase (%)');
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
