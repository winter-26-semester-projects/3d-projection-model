% Spatial Domain Sharpening Techniques
% This script demonstrates various sharpening methods in the spatial domain.
% Each section can be run independently by uncommenting the relevant parts.
% Assumes Image Processing Toolbox is available.
% Use a sample image like 'moon.tif' or replace with your own.

clear; clc; close all;

%% Common Image Loading
img = imread('moon.tif');  % Replace with your image
if size(img, 3) > 1
    img = rgb2gray(img);
end
img = im2double(img);  % Convert to double for processing

%% 1. Laplacian Sharpening
% Uses second derivative to enhance edges.
laplacian_mask = [0 -1 0; -1 4 -1; 0 -1 0];
laplacian_img = imfilter(img, laplacian_mask, 'replicate');
sharpened_lap = img + laplacian_img;
sharpened_lap = max(min(sharpened_lap, 1), 0);

figure(1);
subplot(1,2,1); imshow(img); title('Original');
subplot(1,2,2); imshow(sharpened_lap); title('Laplacian Sharpened');

%% 2. Sobel Gradient Sharpening
% Uses first derivative for edge enhancement.
sobel_x = [-1 0 1; -2 0 2; -1 0 1];
sobel_y = [-1 -2 -1; 0 0 0; 1 2 1];
gx = imfilter(img, sobel_x, 'replicate');
gy = imfilter(img, sobel_y, 'replicate');
gradient_mag = sqrt(gx.^2 + gy.^2);
k = 1;  % Strength
sharpened_sobel = img + k * gradient_mag;
sharpened_sobel = max(min(sharpened_sobel, 1), 0);

figure(2);
subplot(1,2,1); imshow(img); title('Original');
subplot(1,2,2); imshow(sharpened_sobel); title('Sobel Sharpened');

%% 3. Unsharp Masking
% Subtracts blurred image to create high-frequency mask.
sigma = 2;
blurred = imgaussfilt(img, sigma);
mask = img - blurred;
k = 1;  % Strength
sharpened_unsharp = img + k * mask;
sharpened_unsharp = max(min(sharpened_unsharp, 1), 0);

figure(3);
subplot(1,2,1); imshow(img); title('Original');
subplot(1,2,2); imshow(sharpened_unsharp); title('Unsharp Masked');

%% 4. High-Boost Filtering
% Extension of unsharp with amplification.
sigma = 2;
blurred = imgaussfilt(img, sigma);
A = 1.5;  % Amplification >1
sharpened_highboost = A * img - blurred;
sharpened_highboost = max(min(sharpened_highboost, 1), 0);

figure(4);
subplot(1,2,1); imshow(img); title('Original');
subplot(1,2,2); imshow(sharpened_highboost); title('High-Boost Sharpened');