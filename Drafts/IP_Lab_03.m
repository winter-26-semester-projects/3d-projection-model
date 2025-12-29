% Clear workspace and command window
clear; clc; close all;

% --- Task 1: Display each RGB matrix ---
% Read the image
A = imread('your_image.jpg');   % Change to your image file name

% Display the original image
figure(1);
imshow(A);
title('Original RGB Image');

% Extract and display the Red channel
R = A(:,:,1);
red_only = cat(3, R, zeros(size(R)), zeros(size(R)));
figure(2);
imshow(uint8(red_only));
title('Red Channel Image');

% Extract and display the Green channel
G = A(:,:,2);
green_only = cat(3, zeros(size(G)), G, zeros(size(G)));
figure(3);
imshow(uint8(green_only));
title('Green Channel Image');

% Extract and display the Blue channel
B = A(:,:,3);
blue_only = cat(3, zeros(size(B)), zeros(size(B)), B);
figure(4);
imshow(uint8(blue_only));
title('Blue Channel Image');

% --- Task 2: Convert to Grayscale using NTSC standard ---
% Formula: 0.2989*R + 0.5870*G + 0.1140*B
gray_img = 0.2989 * double(R) + 0.5870 * double(G) + 0.1140 * double(B);

% Convert back to uint8 for display
gray_img = uint8(gray_img);

figure(5);
imshow(gray_img);
title('Grayscale Image (NTSC Standard)');


% --- Task 3: Brightness and Contrast ---

% Brightness adjustment
bright_img = gray_img + 50;     % Increase brightness
dark_img   = gray_img - 50;     % Decrease brightness

% Contrast adjustment
% Formula: new_pixel = (old_pixel - mean) * factor + mean
mean_val = mean(gray_img(:));

low_contrast  = (gray_img - mean_val) * 0.5 + mean_val;  % reduce contrast
high_contrast = (gray_img - mean_val) * 1.5 + mean_val;  % enhance contrast

% Ensure values remain in [0, 255]
low_contrast  = uint8(max(min(low_contrast, 255), 0));
high_contrast = uint8(max(min(high_contrast, 255), 0));
bright_img    = uint8(max(min(bright_img, 255), 0));
dark_img      = uint8(max(min(dark_img, 255), 0));

% Display results
figure(6);
subplot(2,2,1); imshow(dark_img); title('Dark Image');
subplot(2,2,2); imshow(bright_img); title('Bright Image');
subplot(2,2,3); imshow(low_contrast); title('Low Contrast Image');
subplot(2,2,4); imshow(high_contrast); title('High Contrast Image');