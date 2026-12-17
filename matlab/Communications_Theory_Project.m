% Define simulation parameters
fs = 100000;        % Sampling frequency (Hz)
fc = 10000;         % Carrier frequency (Hz)
fm = 300;           % Modulating frequency (Hz)
kf = 0.1;           % Frequency deviation sensitivity 
Am = 1;             % Amplitude of the modulating signal
duration = 0.02;       % Duration of the signals (seconds)

% Time vector
t = 0:1/fs:duration-1/fs;

% Generate modulating signal (sine wave)
original_signal = Am * sin(2*pi*fm*t);

% sound(original_signal, fs); 

% FM Modulation (without noise)
modulated_signal = fmmod(original_signal, fc, fs, kf*fs);

% Adding noise to the modulated signal
SNR_dB = 20;  % Signal-to-Noise Ratio in dB 
noisy_signal = awgn(modulated_signal, SNR_dB, 'measured');

% FM Demodulation
demodulated_signal1 = fmdemod(noisy_signal, fc, fs, kf*fs);
demodulated_clean_signal = fmdemod(modulated_signal, fc, fs, kf*fs);

% sound(demodulated_signal, fs);
 sound(demodulated_clean_signal, fs);

% Calculate Root Mean Squared Error 
erro_no_noise = sqrt(mean((original_signal - demodulated_clean_signal).^2));
erro_with_noise = sqrt(mean((original_signal - demodulated_signal1).^2));

disp(['RMSE without noise: ', num2str(erro_no_noise)]);
disp(['RMSE with noise: ', num2str(erro_with_noise)]);

% Initialize arrays for RMSE and SNR values
snr_values = 1:100;  % SNR values from 1 dB to 100 dB
rmse_values = zeros(size(snr_values));  % Array to store RMSE values

% Loop over SNR values
for i = 1:length(snr_values)
    % Add noise to the modulated signal
    noisy_signal = awgn(modulated_signal, snr_values(i), 'measured');

    % FM Demodulation
    demodulated_signal = fmdemod(noisy_signal, fc, fs, kf*fs);

    % Calculate RMSE for the current SNR
    rmse_values(i) = sqrt(mean((original_signal - demodulated_signal).^2));
end

% Display and analyze results
figure;
subplot(1,1,1);
plot(t, original_signal);
title('Original Signal');
xlabel('Time (s)');
ylabel('Amplitude');

figure;
subplot(2,1,1);
plot(t, modulated_signal);
title('FM Modulated Signal (No Noise)');
xlabel('Time (s)');
ylabel('Amplitude');

subplot(2,1,2);
plot(t, noisy_signal);
title('FM Modulated Signal (With Noise)');
xlabel('Time (s)');
ylabel('Amplitude');

figure;
subplot(2,1,1);
plot(t, demodulated_clean_signal);
title('Demodulated Signal (No Noise)');
xlabel('Time (s)');
ylabel('Amplitude');

subplot(2,1,2);
plot(t, demodulated_signal1);
title('Demodulated Signal (With Noise)');
xlabel('Time (s)');
ylabel('Amplitude');

% Plot SNR vs RMSE
figure;
plot(snr_values, rmse_values);
title('SNR vs RMSE for FM Demodulation');
xlabel('SNR (dB)');
ylabel('RMSE');
grid on;