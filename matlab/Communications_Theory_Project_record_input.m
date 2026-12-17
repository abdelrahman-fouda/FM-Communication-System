% Define simulation parameters
fs = 48000;        % Sampling frequency (Hz)
fc = 10000;         % Carrier frequency (Hz)
kf = 0.1;           % Frequency deviation sensitivity 

% Read audio file
[input_signal, fs_audio] = audioread('myrecording.wav');
 %sound(input_signal, fs_audio); 

% Resample if necessary
if fs_audio ~= fs
    input_signal = resample(input_signal, fs, fs_audio);
end
% sound(input_signal, fs); 

% Normalize input signal
input_signal = input_signal / max(abs(input_signal));
%sound(input_signal, fs); 

% Generate time vector
t_audio = (0:length(input_signal)-1) / fs;

% FM Modulation (without noise)
modulated_signal = fmmod(input_signal, fc, fs, kf*fs);

% Adding noise to the modulated signal
SNR_dB = 20;  % Signal-to-Noise Ratio in dB 
noisy_signal = awgn(modulated_signal, SNR_dB, 'measured');

% FM Demodulation
demodulated_signal = fmdemod(noisy_signal, fc, fs, kf*fs);
demodulated_clean_signal = fmdemod(modulated_signal, fc, fs, kf*fs);

% sound(demodulated_signal, fs); 
% sound(demodulated_clean_signal, fs); 

% Calculate Root Mean Squared Error 
erro_no_noise = sqrt(mean((input_signal - demodulated_clean_signal).^2));
erro_with_noise = sqrt(mean((input_signal - demodulated_signal).^2));

disp(['RMSE without noise: ', num2str(erro_no_noise)]);
disp(['RMSE with noise: ', num2str(erro_with_noise)]);

% Plotting
figure;
subplot(1,1,1);
plot(t_audio, input_signal);
title('Original Audio Signal');
xlabel('Time (s)');
ylabel('Amplitude');

figure;
subplot(2,1,1);
plot(t_audio, modulated_signal);
title('FM Modulated Signal (No Noise)');
xlabel('Time (s)');
ylabel('Amplitude');

subplot(2,1,2);
plot(t_audio, noisy_signal);
title('FM Modulated Signal (With Noise)');
xlabel('Time (s)');
ylabel('Amplitude');

figure;
subplot(2,1,1);
plot(t_audio, demodulated_clean_signal);
title('Demodulated Signal (No Noise)');
xlabel('Time (s)');
ylabel('Amplitude');

subplot(2,1,2);
plot(t_audio, demodulated_signal);
title('Demodulated Signal (With Noise)');
xlabel('Time (s)');
ylabel('Amplitude');