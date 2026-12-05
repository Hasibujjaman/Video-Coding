% Bjontegaard VMAF Metric Calculation for ALL Classes (GOP=8)
clear;
clc;

QP = [37, 42, 47, 51];

% ==========================================================
% User Options / Figure Settings
% ==========================================================
save_individual_plots = false;   % Set true to save individual figures per sequence
save_group_plot       = true;   % Set true to save group figures per class
fig_format            = 'png';  % Image format: 'png', 'fig', 'pdf', etc.
fig_dir               = '/Users/emonchowdhury/Desktop/WQVGA(gop8) 2/Matlab/figs/VMAF'; % Output directory for figures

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
classes(1).sequences(1).VMAF1 = [76.6041; 57.6516; 32.6339; 14.0905];
classes(1).sequences(1).R2    = [213.2625; 101.3100; 45.6600; 24.5850];
classes(1).sequences(1).VMAF2 = [76.3954; 57.6622; 32.7690; 14.3252];


% --- Class A1 ---
classes(2).className = 'Class A1';
classes(2).sequences = struct();
classes(2).sequences(1).name  = 'Campfire';
classes(2).sequences(1).R1    = [356.8575; 165.7950; 79.0725; 43.1775];
classes(2).sequences(1).VMAF1 = [85.9510; 68.7507; 49.9864; 33.3819];
classes(2).sequences(1).R2    = [315.0900; 147.4800; 70.5600; 38.5650];
classes(2).sequences(1).VMAF2 = [77.4312; 62.4093; 45.6162; 30.5185];


% --- Class A2 ---
classes(3).className = 'Class A2';
classes(3).sequences = struct();
classes(3).sequences(1).name  = 'CatRobot';
classes(3).sequences(1).R1    = [329.5350; 165.0600; 80.6550; 46.1700];
classes(3).sequences(1).VMAF1 = [79.5645; 63.9712; 43.1156; 23.6104];
classes(3).sequences(1).R2    = [312.5850; 156.9600; 76.9200; 43.5000];
classes(3).sequences(1).VMAF2 = [79.3682; 63.9622; 43.2994; 23.8115];

classes(3).sequences(2).name  = 'DaylightRoad2';
classes(3).sequences(2).R1    = [313.1250; 142.4850; 64.4550; 35.1000];
classes(3).sequences(2).VMAF1 = [77.0974; 57.9297; 32.4466; 16.4848];
classes(3).sequences(2).R2    = [287.3250; 131.2800; 59.2650; 32.7300];
classes(3).sequences(2).VMAF2 = [76.5041; 57.6877; 32.4675; 16.6310];


% --- Class B ---
classes(4).className = 'Class B';
classes(4).sequences = struct();
classes(4).sequences(1).name  = 'BasketballDrive';
classes(4).sequences(1).R1    = [321.0625; 169.9250; 84.1750; 46.3375];
classes(4).sequences(1).VMAF1 = [84.7780; 67.4968; 45.5688; 26.1496];
classes(4).sequences(1).R2    = [290.7250; 154.0625; 76.8125; 42.9875];
classes(4).sequences(1).VMAF2 = [82.2583; 65.7082; 44.7189; 25.9008];

classes(4).sequences(2).name  = 'BQTerrace';
classes(4).sequences(2).R1    = [337.4550; 158.3250; 75.0000; 44.1900];
classes(4).sequences(2).VMAF1 = [81.7864; 67.6537; 45.9552; 26.0113];
classes(4).sequences(2).R2    = [330.3450; 155.4300; 73.7250; 43.0500];
classes(4).sequences(2).VMAF2 = [81.6140; 67.6236; 46.1046; 26.2473];

classes(4).sequences(3).name  = 'Cactus';
classes(4).sequences(3).R1    = [366.3375; 176.3750; 79.1875; 41.0125];
classes(4).sequences(3).VMAF1 = [78.9479; 60.3946; 38.5163; 19.7224];
classes(4).sequences(3).R2    = [342.1125; 165.2000; 73.7000; 38.4250];
classes(4).sequences(3).VMAF2 = [78.0239; 59.6144; 38.1638; 19.7664];

classes(4).sequences(4).name  = 'MarketPlace';
classes(4).sequences(4).R1    = [238.0050; 110.4750; 50.9250; 30.0300];
classes(4).sequences(4).VMAF1 = [77.8003; 59.1783; 38.6244; 25.6329];
classes(4).sequences(4).R2    = [221.2800; 102.8700; 47.6850; 28.2000];
classes(4).sequences(4).VMAF2 = [76.1532; 58.2203; 38.1718; 25.4773];

classes(4).sequences(5).name  = 'Kimono';
classes(4).sequences(5).R1    = [173.7420; 64.9920; 25.6140; 13.4520];
classes(4).sequences(5).VMAF1 = [75.6604; 54.9288; 34.1005; 20.8666];
classes(4).sequences(5).R2    = [157.5180; 59.8680; 23.7000; 12.6660];
classes(4).sequences(5).VMAF2 = [73.9444; 53.7696; 33.5171; 20.5818];

classes(4).sequences(6).name  = 'ParkScene';
classes(4).sequences(6).R1    = [97.1640; 36.1620; 16.3200; 10.0320];
classes(4).sequences(6).VMAF1 = [67.4840; 45.5212; 25.3271; 8.0880];
classes(4).sequences(6).R2    = [92.0940; 34.2060; 15.4860; 9.4920];
classes(4).sequences(6).VMAF2 = [67.6799; 45.8043; 25.6801; 8.3782];


% --- Class C ---
classes(5).className = 'Class C';
classes(5).sequences = struct();
classes(5).sequences(1).name  = 'BasketballDrill';
classes(5).sequences(1).R1    = [339.4875; 178.0875; 78.7750; 40.6375];
classes(5).sequences(1).VMAF1 = [77.6406; 57.8889; 34.9146; 16.7795];
classes(5).sequences(1).R2    = [312.4125; 164.1125; 72.8625; 37.3375];
classes(5).sequences(1).VMAF2 = [74.3428; 55.6994; 33.9707; 16.4887];

classes(5).sequences(2).name  = 'BQMall';
classes(5).sequences(2).R1    = [450.7500; 231.9450; 112.4550; 61.5000];
classes(5).sequences(2).VMAF1 = [82.5177; 65.4423; 43.5127; 23.5901];
classes(5).sequences(2).R2    = [418.1550; 214.9350; 105.1200; 56.8200];
classes(5).sequences(2).VMAF2 = [81.6192; 64.7939; 43.1772; 23.4621];

classes(5).sequences(3).name  = 'PartyScene';
classes(5).sequences(3).R1    = [740.0625; 288.7875; 96.1500; 43.5125];
classes(5).sequences(3).VMAF1 = [76.4000; 56.0343; 31.1984; 15.0587];
classes(5).sequences(3).R2    = [676.5250; 265.9875; 89.4750; 41.1625];
classes(5).sequences(3).VMAF2 = [75.1495; 55.3966; 31.1156; 15.3035];

classes(5).sequences(4).name  = 'RaceHorses';
classes(5).sequences(4).R1    = [361.4850; 176.7300; 83.5575; 45.3750];
classes(5).sequences(4).VMAF1 = [92.1518; 74.9662; 55.9682; 38.7672];
classes(5).sequences(4).R2    = [325.9200; 161.0550; 76.4100; 41.5650];
classes(5).sequences(4).VMAF2 = [86.4266; 70.9524; 53.4797; 37.4484];


% --- Class D ---
classes(6).className = 'Class D';
classes(6).sequences = struct();
classes(6).sequences(1).name  = 'BasketballPass';
classes(6).sequences(1).R1    = [220.6375; 113.3125; 53.5375; 31.5875];
classes(6).sequences(1).VMAF1 = [77.1712; 59.5924; 37.7196; 20.0419];
classes(6).sequences(1).R2    = [203.8750; 105.6500; 50.6375; 29.5875];
classes(6).sequences(1).VMAF2 = [76.2350; 58.9200; 37.4819; 20.0013];

classes(6).sequences(2).name  = 'RaceHorses';
classes(6).sequences(2).R1    = [316.8600; 161.4075; 78.2625; 44.1600];
classes(6).sequences(2).VMAF1 = [90.9849; 73.9307; 54.8263; 38.8351];
classes(6).sequences(2).R2    = [286.5675; 147.4650; 71.9550; 40.7850];
classes(6).sequences(2).VMAF2 = [85.5181; 70.0082; 52.4783; 37.5829];

classes(6).sequences(3).name  = 'BlowingBubbles';
classes(6).sequences(3).R1    = [392.9500; 180.9125; 76.1625; 40.1250];
classes(6).sequences(3).VMAF1 = [76.3150; 56.4701; 32.1075; 13.4306];
classes(6).sequences(3).R2    = [362.3625; 167.4125; 70.6125; 37.3875];
classes(6).sequences(3).VMAF2 = [74.1339; 55.1090; 31.4916; 13.1658];

classes(6).sequences(4).name  = 'BQSquare';
classes(6).sequences(4).R1    = [529.3950; 278.2650; 136.9950; 74.9850];
classes(6).sequences(4).VMAF1 = [84.5044; 71.6071; 52.2073; 30.7957];
classes(6).sequences(4).R2    = [506.2350; 267.6900; 133.0650; 72.8250];
classes(6).sequences(4).VMAF2 = [84.0128; 71.2951; 52.1036; 30.8846];


% ==========================================================
% Loop through ALL Classes and Sequences
% ==========================================================
csv_filename = 'bd_vmaf_results_all.csv';
fid = fopen(csv_filename, 'w');
fprintf(fid, 'Class Name,Sequence Name,BD-BR(VMAF) (%%),BD-VMAF,Avg. VMAF diff.,Avg. Bitrate Increase (%%)\n');

fprintf('\n%-10s | %-20s | %-16s | %-12s | %-15s | %-24s\n', 'Class Name', 'Sequence Name', 'BD-BR(VMAF) (%)', 'BD-VMAF', 'Avg. VMAF diff.', 'Avg. Bitrate Increase (%)');
fprintf('%s\n', repmat('-', 1, 112));

all_bd_br = [];
all_bd_vmaf = [];
all_vmaf_diff = [];
all_br_inc = [];

for c = 1:length(classes)
    cls_name = classes(c).className;
    seqs = classes(c).sequences;
    num_seqs = length(seqs);
    
    cls_bd_br = [];
    cls_bd_vmaf = [];
    cls_vmaf_diff = [];
    cls_br_inc = [];
    
    for s = 1:num_seqs
        seq = seqs(s);
        
        if isempty(seq.R1) || isempty(seq.R2)
            continue;
        end
        
        bd_vmaf  = bjontegaard2(seq.R1, seq.VMAF1, seq.R2, seq.VMAF2, 'dsnr');
        bd_br    = bjontegaard2(seq.R1, seq.VMAF1, seq.R2, seq.VMAF2, 'rate');
        avg_diff = mean(seq.VMAF2 - seq.VMAF1);
        
        % Bitrate Increase (%) calculation
        temp = 0;
        for i = 1:length(seq.R1)
            s_inc = (seq.R2(i) - seq.R1(i))/seq.R1(i)*100;
            temp = temp + s_inc;
        end
        avg_br_inc = temp / length(seq.R1);
        
        cls_bd_br     = [cls_bd_br; bd_br];
        cls_bd_vmaf   = [cls_bd_vmaf; bd_vmaf];
        cls_vmaf_diff = [cls_vmaf_diff; avg_diff];
        cls_br_inc    = [cls_br_inc; avg_br_inc];
        
        all_bd_br     = [all_bd_br; bd_br];
        all_bd_vmaf   = [all_bd_vmaf; bd_vmaf];
        all_vmaf_diff = [all_vmaf_diff; avg_diff];
        all_br_inc    = [all_br_inc; avg_br_inc];
        
        fprintf(fid, '%s,%s,%.6f,%.6f,%.6f,%.6f\n', cls_name, seq.name, bd_br, bd_vmaf, avg_diff, avg_br_inc);
        fprintf('%-10s | %-20s | %16.6f | %12.6f | %15.6f | %24.6f\n', cls_name, seq.name, bd_br, bd_vmaf, avg_diff, avg_br_inc);
        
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
            
            fig_path = fullfile(fig_dir, sprintf('%s_BD_curve.%s', seq.name, fig_format));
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
        c_avg_br   = mean(cls_bd_br);
        c_avg_vmaf = mean(cls_bd_vmaf);
        c_avg_diff = mean(cls_vmaf_diff);
        c_avg_br_inc = mean(cls_br_inc);
        
        fprintf(fid, '%s,Class Average,%.6f,%.6f,%.6f,%.6f\n', cls_name, c_avg_br, c_avg_vmaf, c_avg_diff, c_avg_br_inc);
        fprintf('%-10s | %-20s | %16.6f | %12.6f | %15.6f | %24.6f\n', cls_name, 'Class Average', c_avg_br, c_avg_vmaf, c_avg_diff, c_avg_br_inc);
        fprintf('%s\n', repmat('-', 1, 112));
    end
end

% Overall Average row
if ~isempty(all_bd_br)
    ov_avg_br   = mean(all_bd_br);
    ov_avg_vmaf = mean(all_bd_vmaf);
    ov_avg_diff = mean(all_vmaf_diff);
    ov_avg_br_inc = mean(all_br_inc);

    fprintf(fid, 'Overall,Overall Average,%.6f,%.6f,%.6f,%.6f\n', ov_avg_br, ov_avg_vmaf, ov_avg_diff, ov_avg_br_inc);
    fclose(fid);

    fprintf('%-10s | %-20s | %16.6f | %12.6f | %15.6f | %24.6f\n', 'Overall', 'Overall Average', ov_avg_br, ov_avg_vmaf, ov_avg_diff, ov_avg_br_inc);
else
    fclose(fid);
end

fprintf('\nMaster results successfully saved to: %s\n', csv_filename);
if save_individual_plots || save_group_plot
    fprintf('Figures saved in directory: %s/\n', fig_dir);
end
