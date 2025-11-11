clear; close all; clc;


[x,Fs] = audioread('harvard.wav'); % wav file e convert korte hobe 
% fs: sampling rate


if size(x,2)>1
    x = mean(x,2); % dual channel ke average kore single channel e niye asa
end 

x = x/max(abs(x));
N = length(x);
duration = N/Fs;
t = (0:N-1/Fs);
figure();
plot(t,x);



nfft = 2^nextpow2(N);
X =  fft(x,nfft);
half = 1:(nfft/2)+1;
f_pos = (half-1) * (Fs/nfft);
x_pos = X(half);
mag = abs(x_pos);
phase = angle(x_pos);

figure();
plot(f_pos, mag);

hold on;
plot(domi);