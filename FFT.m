% Read the audio signal
[x, Fs] = audioread('./harvard.wav');
if size(x,2) > 1
x = mean(x,2);
end
% Normalize and time vector
x = x / max(abs(x));
N = length(x);
t = (0:N-1) / Fs;
% Plot time domai
figure;
plot(t, x);
xlabel('Time (s)');
ylabel('Amplitude');
title('Audio Signal (Time Domain)');
% FFT
nfft = 2^nextpow2(N);
X = fft(x, nfft);
% Positive frequencies only
half = 1:(nfft/2)+1;
f_pos = (half-1) * (Fs / nfft);
X_pos = X(half);
% Magnitude and phase
mag = abs(X_pos);
phase = angle(X_pos);
% Magnitude Spectrum
figure;
plot(f_pos, mag);
xlabel('Frequency (Hz)');
ylabel('Magnitude');
title('Magnitude Spectrum');
% Phase Spectrum
figure;
plot(f_pos, phase);
xlabel('Frequency (Hz)');
ylabel('Phase (radians)');
title('Phase Spectrum');
