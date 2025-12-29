% Image Segmentation Techniques
% This script demonstrates three basic image segmentation methods:
% 1. Thresholding-based (using Otsu's method)
% 2. Region-based (region growing)
% 3. Edge detection-based (Canny)
% Each section can be run independently by uncommenting the relevant parts.
% Assumes Image Processing Toolbox is available.
% Use a sample image like 'coins.png' or replace with your own.

clear; clc; close all;

%% Common Image Loading
img = imread('coins.png');  % Replace with your image (MATLAB sample)
if size(img, 3) > 1
    img = rgb2gray(img);
end
img = im2double(img);  % Convert to double for processing

%% 1. Thresholding-Based Segmentation
% Converts grayscale to binary using optimal threshold.
level = graythresh(img);
binary_img = imbinarize(img, level);

figure(1);
subplot(1,2,1); imshow(img); title('Original');
subplot(1,2,2); imshow(binary_img); title('Thresholded Segment');

%% 2. Region Growing Segmentation
% Groups pixels from a seed based on similarity.
seed_x = 100; seed_y = 100;  % Adjust seed point
thresh = 0.1;  % Similarity threshold

[rows, cols] = size(img);
visited = false(rows, cols);
region = false(rows, cols);
stack = [seed_y, seed_x];  % row, col
mean_val = img(seed_y, seed_x);

while ~isempty(stack)
    curr = stack(1, :);
    stack(1, :) = [];
    y = curr(1); x = curr(2);
    
    if visited(y, x), continue; end
    visited(y, x) = true;
    
    if abs(img(y, x) - mean_val) < thresh
        region(y, x) = true;
        
        % Add neighbors
        for dy = -1:1
            for dx = -1:1
                ny = y + dy; nx = x + dx;
                if ny >= 1 && ny <= rows && nx >= 1 && nx <= cols && ~visited(ny, nx)
                    stack = [stack; ny, nx];
                end
            end
        end
    end
end

figure(2);
subplot(1,2,1); imshow(img); title('Original');
subplot(1,2,2); imshow(region); title('Region Grown Segment');

%% 3. Edge Detection-Based Segmentation
% Detects edges using Canny detector.
edges = edge(img, 'canny');

% Optional: Dilate for better visualization
se = strel('disk', 1);
dilated_edges = imdilate(edges, se);

figure(3);
subplot(1,2,1); imshow(img); title('Original');
subplot(1,2,2); imshow(edges); title('Canny Edges');