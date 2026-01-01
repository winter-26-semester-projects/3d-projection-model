%% Robust SEM 3D Reconstruction 
% Fixes the 'DegreeOfSmoothing' error and adds advanced sharpening

clear; clc; close all;

% 1. Load the Image
filename = 'set2_cex_noise_007_contrast_100.tiff';


img = imread(filename);

figure('Name', 'Original SEM Image', 'Color', 'w');
imshow(img, []);

% 2. Convert to Grayscale & Double
if size(img, 3) == 3, img = rgb2gray(img); end
img = double(img);

figure('Name', 'Grayscale SEM Image', 'Color', 'w');
imshow(mat2gray(img), []);

%denoising

img_denoised = medfilt2(img, [3 3]);
figure('Name', 'Denoised SEM Image', 'Color', 'w');
imshow(mat2gray(img_denoised), []);

img_sharp = imsharpen(img_denoised, 'Radius', 2, 'Amount', 0.1);
figure('Name', 'Sharpened SEM Image', 'Color', 'w');
imshow(mat2gray(img_sharp), []);


% Black and white
threshold = graythresh(mat2gray(img_denoised)); 
bw_mask = imbinarize(mat2gray(img_denoised), threshold);

bw_mask_cleaned = bwareafilt(bw_mask, [40 inf]);



img_masked = img_denoised .* double(bw_mask_cleaned);

figure('Name', 'Masked SEM Image', 'Color', 'w');
imshow(mat2gray(img_masked), []);


% Define smoothing
smoothFactor = 100 * (max(img_masked(:)) - min(img_masked(:)));
if isempty(smoothFactor) || smoothFactor == 0
    smoothFactor = 10; % Fallback value
end

img_smooth = imguidedfilter(img_masked, 'DegreeOfSmoothing', smoothFactor);

figure('Name', 'Smoothed SEM Image', 'Color', 'w');
imshow(mat2gray(img_smooth), []);

img_final = mat2gray(img_smooth);

% Apply 2D FFT to enhance image details
img_fft = fft2(img_final);
img_fft_shift = fftshift(img_fft);


% Simple histogram of img_final
figure('Name', 'Histogram of img_final', 'Color', 'w');
histogram(img_final(:), 256, 'EdgeColor', 'none', 'FaceColor', 'white', 'FaceAlpha', 0.7);
xlabel('Intensity Value');
ylabel('Pixel Count');
title('Histogram of Processed Image (img\_final)');
grid on;

Fs = 1000;            % Sampling frequency (Hz)
L = 512;             % Length of signal (Match this to your data length)
T = 1/Fs;             % Sampling period
t = (0:L-1)*T;        % Time vector

% Assuming your data is a single row slice from your image
% Replace 'img_final(mid, :)' with your actual variable
y = double(img_final(round(end/2), 1:L)); 

% Compute the FFT
% Compute the Fourier Transform
Y = fft(y);

% Compute the two-sided spectrum P2. Then compute the single-sided 
% spectrum P1 based on P2 and the even-valued signal length L.
P2 = abs(Y/L);
P1 = P2(1:L/2+1);
P1(2:end-1) = 2*P1(2:end-1);

% Define the frequency domain f
f = Fs*(0:(L/2))/L;

%Visualization
figure('Name', 'Spectrum of Processed Image', 'Color', 'k');
ax = axes('Color', 'k', 'XColor', 'w', 'YColor', 'w');
hold on;

% Plot the spectrum with a neon aesthetic
plot(f, P1, 'LineWidth', 1.5, 'Color', [0, 1, 0.8]);

% 6. Create the Coordinate System
[rows, cols] = size(img_final);
[X, Y] = meshgrid(1:cols, 1:rows);

figure('Name', '2D Cleaned SEM Image', 'Color', 'w');
imshow(img_final, []);
colormap(gray);
title('Processed 2D Intensity Map (De-noised & Masked)');
colorbar;

% 7. Generate the Figure
figure('Color', 'k', 'Position', [100, 100, 1000, 700]); 
ax = axes('Color', 'k', 'XColor', 'w', 'YColor', 'w', 'ZColor', 'w');
s = surf(X, Y, img_final, 'EdgeColor', 'none', 'FaceColor', 'interp');
colormap(gray); 
view(-45, 60);
axis tight;
grid on;

% 9. Set the Height (Z) Scale
% Adjust 0.1 to make it flatter (0.02) or peakier (0.3)
daspect([1 1 0.02]); 



title('Advanced 3D SEM Reconstruction', 'Color', 'w');
fprintf('Visualization successful. Use mouse to rotate.\n');




%{


THIS IS ALL DRAFTED CODES AND FAILED ATTEMPTS 


                                                                    %img_edge = edge(img_smooth, 'Canny');
                                                                    %figure('Name', 'Edge Detected SEM Image', 'Color', 'w');
                                                                    %imshow(mat2gray(img_edge), []);

                                                                    % 3. SHARPENING & DETAIL EXTRACTION
                                                                    %se = strel('disk', 15);
                                                                    %img_peaks = imtophat(img, se); 
                                                                    %img_sharp = imsharpen(img_peaks, 'Radius', 2, 'Amount', 2);

                                                                    %figure('Name', 'Sharpened SEM Image', 'Color', 'w');
                                                                    %imshow(mat2gray(img_sharp), []);

                                                                    % 5. NORMALIZE (Contrast Stretching)

%bw_filled = imfill(img_smooth, 'holes');


% 10. Lighting (Creates the 3D depth)
%camlight('right'); 
%lighting gouraud;
%material shiny; 

%T = adaptthresh(img_edge, 0.4);

%img_equalized = histeq(img_smooth);
%figure('Name', 'Equalized SEM Image', 'Color', 'w');
% imshow(mat2gray(img_equalized), []);


% Create high-pass filter to enhance details
    [rows, cols] = size(img_final);
    [X, Y] = meshgrid(1:cols, 1:rows);
    centerX = cols/2;
    centerY = rows/2;
    radius = 20; % Adjust for different enhancement levels
    distance = sqrt((X - centerX).^2 + (Y - centerY).^2);
    highpass_filter = 1 - exp(-(distance.^2) / (2 * radius^2));

    % Apply filter and inverse FFT
    img_fft_filtered = img_fft_shift .* highpass_filter;
    %img_enhanced = ifft2(ifftshift(img_fft_filtered));
    %img_enhanced = mat2gray(real(img_enhanced));

    %figure('Name', 'FFT Enhanced Image', 'Color', 'w');
    %imshow(img_enhanced, []);
    %title('FFT Enhanced Image (High-Pass Filtered)');
    %colorbar;

%}