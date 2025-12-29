%% Robust SEM 3D Reconstruction 
% Fixes the 'DegreeOfSmoothing' error and adds advanced sharpening

clear; clc; close all;

% 1. Load the Image
filename = 'set3_cex_noise_007_contrast_100.tiff';
try
    img = imread(filename);
catch
    error('File not found. Place the .tiff in the same folder.');
end



% 2. Convert to Grayscale & Double
if size(img, 3) == 3, img = rgb2gray(img); end
img = double(img);




% 4. ROBUST DE-NOISING
% Using a fixed smoothing factor to avoid the "Expected DegreeOfSmoothing to be nonempty" error
img_denoised = medfilt2(img, [3 3]);

threshold = graythresh(mat2gray(img_denoised)); 
bw_mask = imbinarize(mat2gray(img_denoised), threshold);

bw_mask_cleaned = bwareafilt(bw_mask, [40 inf]);

img_masked = img_denoised .* double(bw_mask_cleaned);

% Define smoothing: 0.01 is subtle, 0.1 is strong.
smoothFactor = 75 * (max(img_masked(:)) - min(img_masked(:)));
if isempty(smoothFactor) || smoothFactor == 0
    smoothFactor = 10; % Fallback value
end

img_smooth = imguidedfilter(img_masked, 'DegreeOfSmoothing', smoothFactor);


% 3. SHARPENING & DETAIL EXTRACTION
% Top-hat filtering extracts the bright features (the sample) from the background
se = strel('disk', 15);
img_peaks = imtophat(img, se); 
img_sharp = imsharpen(img_peaks, 'Radius', 2, 'Amount', 2);



% 5. NORMALIZE (Contrast Stretching)
img_final = mat2gray(img_smooth);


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


% 8. Plot the Surface
% 'magma' or 'hot' colormaps emphasize height effectively
s = surf(X, Y, img_final, 'EdgeColor', 'none', 'FaceColor', 'interp');
colormap(gray); 
view(-45, 60);
axis tight;
grid on;

% 9. Set the Height (Z) Scale
% Adjust 0.1 to make it flatter (0.02) or peakier (0.3)
daspect([1 1 0.03]); 

% 10. Lighting (Creates the 3D depth)
%camlight('right'); 
%lighting gouraud;
%material shiny; 


title('Advanced 3D SEM Reconstruction', 'Color', 'w');
fprintf('Visualization successful. Use mouse to rotate.\n');