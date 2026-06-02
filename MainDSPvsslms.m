clc; clear; close all;

rng(1);  % for consistent results

%% Load Speech
[s, fs] = audioread('demoTune.wav');

% Preprocessing
s = s(:,1);                
s = s - mean(s);           
s = s / max(abs(s));       

N = length(s);

%% Generate Noise
v = 0.2 * randn(N,1);

% Noisy signal
d = s + v;

% Reference noise (correlated)
x = filter([1 0.5], 1, v);

%% VSS-LMS Parameters
M = 32;                    
w = zeros(M,1);
e = zeros(N,1);

beta = 0.05;

%% Adaptive Filtering
for n = M:N
    x_vec = x(n:-1:n-M+1);
    
    y = w' * x_vec;     
    e(n) = d(n) - y;    
    
    % Variable Step Size
    mu = beta * (e(n)^2);
    mu = min(mu, 0.1);     
    
    % Weight update
    w = w + mu * x_vec * e(n);
end

%% ----------- BLOCK AVERAGED MSE (CORRECT POSITION) -----------

mse = e.^2;

block_size = 1000;
num_blocks = floor(length(mse)/block_size);

mse_block = zeros(num_blocks,1);

for i = 1:num_blocks
    idx = (i-1)*block_size + 1 : i*block_size;
    mse_block(i) = mean(mse(idx));
end

%% ----------- ENHANCED VISUAL PLOTS -----------

t_full = (0:N-1)/fs;

%% 1. Signals
figure;

subplot(3,1,1);
plot(t_full, s, 'Color',[0 0.6 0], 'LineWidth',1.2);
title('Original Speech'); xlabel('Time (s)'); grid on;

subplot(3,1,2);
plot(t_full, d, 'Color',[0.8 0 0], 'LineWidth',1.2);
title('Noisy Speech'); xlabel('Time (s)'); grid on;

subplot(3,1,3);
plot(t_full, e, 'Color',[0 0.3 0.8], 'LineWidth',1.2);
title('Filtered Output'); xlabel('Time (s)'); grid on;

%% 2. Zoomed View
figure;
t = 1:1000;

subplot(2,1,1);
plot(t/fs, s(t), 'k', 'LineWidth',1.5);
title('Original Signal');
grid on;

subplot(2,1,2);
plot(t/fs, e(t), 'Color',[0.2 0.2 1], 'LineWidth',1.5);
title('Filtered Signal');
grid on;

%% 3. Spectrogram
figure;

subplot(2,1,1);
spectrogram(d,256,200,256,fs,'yaxis');
title('Noisy Signal Spectrogram');
colormap jet; colorbar;

subplot(2,1,2);
spectrogram(e,256,200,256,fs,'yaxis');
title('Filtered Signal Spectrogram');
colormap jet; colorbar;

%% 4. MSE Plot
figure;

plot(10*log10(mse_block), 'LineWidth',2);
hold on;
scatter(1:length(mse_block), 10*log10(mse_block), 40, ...
    10*log10(mse_block), 'filled');

colormap turbo;
colorbar;

title('Block Averaged MSE Convergence');
xlabel('Block Index'); ylabel('MSE (dB)');
grid on;

%% 5. 3D MSE Plot (FIXED)

figure;

Z = repmat(10*log10(mse_block)', 20, 1);  % make it 2D (20 rows)

[X,Y] = meshgrid(1:length(mse_block), 1:20);

surf(X,Y,Z);

shading interp;
colormap turbo;
colorbar;

title('3D View of MSE Convergence');
xlabel('Block Index');
ylabel('Artificial Depth');
zlabel('MSE (dB)');

view(45,30);

%% ----------- SNR CALCULATION -----------

snr_before = 10*log10(sum(s.^2)/sum((d - s).^2));
snr_after  = 10*log10(sum(s.^2)/sum((e - s).^2));
snr_improvement = snr_after - snr_before;

fprintf('SNR before filtering = %.2f dB\n', snr_before);
fprintf('SNR after filtering  = %.2f dB\n', snr_after);
fprintf('SNR improvement      = %.2f dB\n', snr_improvement);

%% ----------- PLAYBACK -----------

%sound(s, fs); pause(6);
sound(d, fs); pause(6);
sound(e, fs);