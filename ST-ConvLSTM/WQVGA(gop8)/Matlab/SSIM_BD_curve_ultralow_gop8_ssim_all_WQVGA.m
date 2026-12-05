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
fig_dir               = '/Users/emonchowdhury/Desktop/WQVGA(gop8) 2/Matlab/figs/SSIM'; % Output directory for figures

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
classes(1).sequences(1).SSIM1 = [0.8472; 0.7431; 0.6240; 0.5255];
classes(1).sequences(1).R2    = [213.2625; 101.3100; 45.6600; 24.5850];
classes(1).sequences(1).SSIM2 = [0.8467; 0.7433; 0.6249; 0.5264];


% --- Class A1 ---
classes(2).className = 'Class A1';
classes(2).sequences = struct();
classes(2).sequences(1).name  = 'Campfire';
classes(2).sequences(1).R1    = [356.8575; 165.7950; 79.0725; 43.1775];
classes(2).sequences(1).SSIM1 = [0.8939; 0.8451; 0.8062; 0.7708];
classes(2).sequences(1).R2    = [315.0900; 147.4800; 70.5600; 38.5650];
classes(2).sequences(1).SSIM2 = [0.8789; 0.8347; 0.7986; 0.7653];


% --- Class A2 ---
classes(3).className = 'Class A2';
classes(3).sequences = struct();
classes(3).sequences(1).name  = 'CatRobot';
classes(3).sequences(1).R1    = [329.5350; 165.0600; 80.6550; 46.1700];
classes(3).sequences(1).SSIM1 = [0.8840; 0.8066; 0.7121; 0.6280];
classes(3).sequences(1).R2    = [312.5850; 156.9600; 76.9200; 43.5000];
classes(3).sequences(1).SSIM2 = [0.8833; 0.8065; 0.7127; 0.6284];

classes(3).sequences(2).name  = 'DaylightRoad2';
classes(3).sequences(2).R1    = [313.1250; 142.4850; 64.4550; 35.1000];
classes(3).sequences(2).SSIM1 = [0.8708; 0.7714; 0.6401; 0.5510];
classes(3).sequences(2).R2    = [287.3250; 131.2800; 59.2650; 32.7300];
classes(3).sequences(2).SSIM2 = [0.8683; 0.7701; 0.6395; 0.5508];


% --- Class B ---
classes(4).className = 'Class B';
classes(4).sequences = struct();
classes(4).sequences(1).name  = 'BasketballDrive';
classes(4).sequences(1).R1    = [321.0625; 169.9250; 84.1750; 46.3375];
classes(4).sequences(1).SSIM1 = [0.8991; 0.8486; 0.7885; 0.7269];
classes(4).sequences(1).R2    = [290.7250; 154.0625; 76.8125; 42.9875];
classes(4).sequences(1).SSIM2 = [0.8941; 0.8448; 0.7861; 0.7255];

classes(4).sequences(2).name  = 'BQTerrace';
classes(4).sequences(2).R1    = [337.4550; 158.3250; 75.0000; 44.1900];
classes(4).sequences(2).SSIM1 = [0.8952; 0.8096; 0.7141; 0.6283];
classes(4).sequences(2).R2    = [330.3450; 155.4300; 73.7250; 43.0500];
classes(4).sequences(2).SSIM2 = [0.8939; 0.8097; 0.7149; 0.6294];

classes(4).sequences(3).name  = 'Cactus';
classes(4).sequences(3).R1    = [366.3375; 176.3750; 79.1875; 41.0125];
classes(4).sequences(3).SSIM1 = [0.8546; 0.7604; 0.6532; 0.5700];
classes(4).sequences(3).R2    = [342.1125; 165.2000; 73.7000; 38.4250];
classes(4).sequences(3).SSIM2 = [0.8517; 0.7588; 0.6523; 0.5699];

classes(4).sequences(4).name  = 'MarketPlace';
classes(4).sequences(4).R1    = [238.0050; 110.4750; 50.9250; 30.0300];
classes(4).sequences(4).SSIM1 = [0.8244; 0.7549; 0.6818; 0.6343];
classes(4).sequences(4).R2    = [221.2800; 102.8700; 47.6850; 28.2000];
classes(4).sequences(4).SSIM2 = [0.8215; 0.7531; 0.6813; 0.6342];

classes(4).sequences(5).name  = 'Kimono';
classes(4).sequences(5).R1    = [173.7420; 64.9920; 25.6140; 13.4520];
classes(4).sequences(5).SSIM1 = [0.8112; 0.6958; 0.5961; 0.5388];
classes(4).sequences(5).R2    = [157.5180; 59.8680; 23.7000; 12.6660];
classes(4).sequences(5).SSIM2 = [0.8073; 0.6941; 0.5953; 0.5382];

classes(4).sequences(6).name  = 'ParkScene';
classes(4).sequences(6).R1    = [97.1640; 36.1620; 16.3200; 10.0320];
classes(4).sequences(6).SSIM1 = [0.8071; 0.7028; 0.6258; 0.5749];
classes(4).sequences(6).R2    = [92.0940; 34.2060; 15.4860; 9.4920];
classes(4).sequences(6).SSIM2 = [0.8070; 0.7031; 0.6262; 0.5753];


% --- Class C ---
classes(5).className = 'Class C';
classes(5).sequences = struct();
classes(5).sequences(1).name  = 'BasketballDrill';
classes(5).sequences(1).R1    = [339.4875; 178.0875; 78.7750; 40.6375];
classes(5).sequences(1).SSIM1 = [0.8667; 0.7987; 0.7006; 0.6177];
classes(5).sequences(1).R2    = [312.4125; 164.1125; 72.8625; 37.3375];
classes(5).sequences(1).SSIM2 = [0.8605; 0.7942; 0.6979; 0.6161];

classes(5).sequences(2).name  = 'BQMall';
classes(5).sequences(2).R1    = [450.7500; 231.9450; 112.4550; 61.5000];
classes(5).sequences(2).SSIM1 = [0.8976; 0.8162; 0.7079; 0.6003];
classes(5).sequences(2).R2    = [418.1550; 214.9350; 105.1200; 56.8200];
classes(5).sequences(2).SSIM2 = [0.8948; 0.8142; 0.7075; 0.5998];

classes(5).sequences(3).name  = 'PartyScene';
classes(5).sequences(3).R1    = [740.0625; 288.7875; 96.1500; 43.5125];
classes(5).sequences(3).SSIM1 = [0.8420; 0.6832; 0.5026; 0.4081];
classes(5).sequences(3).R2    = [676.5250; 265.9875; 89.4750; 41.1625];
classes(5).sequences(3).SSIM2 = [0.8361; 0.6802; 0.5020; 0.4083];

classes(5).sequences(4).name  = 'RaceHorses';
classes(5).sequences(4).R1    = [361.4850; 176.7300; 83.5575; 45.3750];
classes(5).sequences(4).SSIM1 = [0.8390; 0.7685; 0.6925; 0.6260];
classes(5).sequences(4).R2    = [325.9200; 161.0550; 76.4100; 41.5650];
classes(5).sequences(4).SSIM2 = [0.8230; 0.7569; 0.6853; 0.6218];


% --- Class D ---
classes(6).className = 'Class D';
classes(6).sequences = struct();
classes(6).sequences(1).name  = 'BasketballPass';
classes(6).sequences(1).R1    = [220.6375; 113.3125; 53.5375; 31.5875];
classes(6).sequences(1).SSIM1 = [0.8773; 0.8205; 0.7478; 0.6927];
classes(6).sequences(1).R2    = [203.8750; 105.6500; 50.6375; 29.5875];
classes(6).sequences(1).SSIM2 = [0.8762; 0.8201; 0.7480; 0.6926];

classes(6).sequences(2).name  = 'RaceHorses';
classes(6).sequences(2).R1    = [316.8600; 161.4075; 78.2625; 44.1600];
classes(6).sequences(2).SSIM1 = [0.8502; 0.7800; 0.7056; 0.6393];
classes(6).sequences(2).R2    = [286.5675; 147.4650; 71.9550; 40.7850];
classes(6).sequences(2).SSIM2 = [0.8351; 0.7690; 0.6988; 0.6352];

classes(6).sequences(3).name  = 'BlowingBubbles';
classes(6).sequences(3).R1    = [392.9500; 180.9125; 76.1625; 40.1250];
classes(6).sequences(3).SSIM1 = [0.8357; 0.7464; 0.6370; 0.5563];
classes(6).sequences(3).R2    = [362.3625; 167.4125; 70.6125; 37.3875];
classes(6).sequences(3).SSIM2 = [0.8305; 0.7432; 0.6352; 0.5553];

classes(6).sequences(4).name  = 'BQSquare';
classes(6).sequences(4).R1    = [529.3950; 278.2650; 136.9950; 74.9850];
classes(6).sequences(4).SSIM1 = [0.8779; 0.8250; 0.7384; 0.6461];
classes(6).sequences(4).R2    = [506.2350; 267.6900; 133.0650; 72.8250];
classes(6).sequences(4).SSIM2 = [0.8764; 0.8240; 0.7384; 0.6470];


% ==========================================================
% Loop through ALL Classes and Sequences
% ==========================================================
csv_filename = 'bd_ssim_results_all.csv';
fid = fopen(csv_filename, 'w');
fprintf(fid, 'Class Name,Sequence Name,BD-BR(SSIM) (%%),BD-SSIM,Avg. SSIM diff.,Avg. Bitrate Increase (%%)\n');

fprintf('\n%-10s | %-20s | %-16s | %-12s | %-15s | %-24s', 'Class Name', 'Sequence Name', 'BD-BR(SSIM) (%)', 'BD-SSIM', 'Avg. SSIM diff.', 'Avg. Bitrate Increase (%)');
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
