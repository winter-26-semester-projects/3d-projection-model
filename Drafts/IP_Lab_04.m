% MATLAB program to display a grayscale image, compute its negative,
% and display the negative version

clc;
clear all;
close all;

% Read the input grayscale image (replace 'input_image.jpg' with your file name)
input_image = imread('/MATLAB Drive/card.png');

% Convert to grayscale if the image is RGB
if ndims(input_image) == 3
    input_image = rgb2gray(input_image);
end

% Assume 8-bit grayscale image, so L = 256
L = 256;

% Compute the negative image: S = L - 1 - r
negative_image = L - 1 - input_image;

% Display the original and negative images
figure;
subplot(1, 2, 1);
imshow(input_image);
title('Original Grayscale Image');

subplot(1, 2, 2);
imshow(negative_image);
title('Negative Image');

% Save the negative image (optional, replace 'negative_image.jpg' if needed)
imwrite(negative_image, 'negative_image.jpg');


=====

% MATLAB program to display a grayscale image, enhance its contrast,
% and display the enhanced version

clc;
clear all;
close all;

% Read the input grayscale image (replace 'input_image.jpg' with your file name)
input_image = imread('pout.tif');

% Convert to grayscale if the image is RGB
if ndims(input_image) == 3
    input_image = rgb2gray(input_image);
end

% Ensure the image is in the range [0, 255] for 8-bit grayscale
input_image = double(input_image);

% Find the minimum and maximum intensity values in the image
r_min = min(input_image(:));
r_max = max(input_image(:));

% Number of bits per pixel (assuming 8 bits for standard grayscale)
B = 8; % Change to 6 if your image is 6 bits per pixel
L = (2^B) - 1; % Maximum intensity level (255 for 8 bits, 63 for 6 bits)

% Enhance contrast using the equation: s = round((L * (r - r_min)) / (r_max - r_min))
enhanced_image = round((L * (input_image - r_min)) / (r_max - r_min));

% Clip values to ensure they stay within the valid range [0, L]
enhanced_image = max(0, min(enhanced_image, L));

% Convert back to uint8 for display (assuming 8-bit output)
enhanced_image = uint8(enhanced_image);

% Display the original and enhanced images
figure;
subplot(1, 2, 1);
imshow(uint8(input_image));
title('Original Grayscale Image');

subplot(1, 2, 2);
imshow(enhanced_image);
title('Enhanced Contrast Image');

% Save the enhanced image (optional, replace 'enhanced_image.jpg' if needed)
imwrite(enhanced_image, 'enhanced_image.jpg');
