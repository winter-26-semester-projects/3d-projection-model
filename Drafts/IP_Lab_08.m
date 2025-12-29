% Edge Detection Algorithms in One File
% This script implements five edge detection algorithms: Sobel, Prewitt, Roberts, LoG, and Canny.
% It uses the Image Processing Toolbox. Run this in MATLAB.

% Load a grayscale image (replace with your image if needed)
I = imread('cameraman.tif');  % Built-in image, or use imread('your_image.jpg')
if size(I, 3) > 1
    I = rgb2gray(I);  % Convert to grayscale if RGB
end
I = im2double(I);  % Convert to double precision

% Apply each algorithm and display
figure;

% 1. Sobel
edges_sobel = sobel_edge(I, 0.1);  % Threshold = 0.1 (adjust as needed)
subplot(2,3,1); imshow(edges_sobel); title('Sobel');

% 2. Prewitt
edges_prewitt = prewitt_edge(I, 0.1);
subplot(2,3,2); imshow(edges_prewitt); title('Prewitt');

% 3. Roberts
edges_roberts = roberts_edge(I, 0.05);  % Lower threshold for Roberts
subplot(2,3,3); imshow(edges_roberts); title('Roberts');

% 4. LoG
edges_log = log_edge(I, 0.005, 2);  % Threshold and sigma
subplot(2,3,4); imshow(edges_log); title('LoG');

% 5. Canny
edges_canny = canny_edge(I, [0.1 0.2]);  % Low and high thresholds
subplot(2,3,5); imshow(edges_canny); title('Canny');

% Original image for reference
subplot(2,3,6); imshow(I); title('Original');

% Function Definitions Below (All in one file)

function edges = sobel_edge(I, thresh)
    % Sobel kernels
    Gx = [-1 0 1; -2 0 2; -1 0 1];
    Gy = [-1 -2 -1; 0 0 0; 1 2 1];
    
    % Convolve to get gradients
    Ix = conv2(I, Gx, 'same');
    Iy = conv2(I, Gy, 'same');
    
    % Magnitude
    G = sqrt(Ix.^2 + Iy.^2);
    
    % Normalize and threshold
    G = G / max(G(:));  % Normalize to [0,1]
    edges = G > thresh;  % Binary edges
end

function edges = prewitt_edge(I, thresh)
    % Prewitt kernels
    Gx = [-1 0 1; -1 0 1; -1 0 1];
    Gy = [-1 -1 -1; 0 0 0; 1 1 1];
    
    % Convolve to get gradients
    Ix = conv2(I, Gx, 'same');
    Iy = conv2(I, Gy, 'same');
    
    % Magnitude
    G = sqrt(Ix.^2 + Iy.^2);
    
    % Normalize and threshold
    G = G / max(G(:));
    edges = G > thresh;
end

function edges = roberts_edge(I, thresh)
    % Roberts kernels (2x2)
    Gx = [1 0; 0 -1];
    Gy = [0 1; -1 0];
    
    % Convolve to get gradients
    Ix = conv2(I, Gx, 'same');
    Iy = conv2(I, Gy, 'same');
    
    % Magnitude
    G = sqrt(Ix.^2 + Iy.^2);
    
    % Normalize and threshold
    G = G / max(G(:));
    edges = G > thresh;
end

function edges = log_edge(I, thresh, sigma)
    % Gaussian smoothing first
    h = fspecial('gaussian', [5 5], sigma);  % Size 5x5, adjust sigma
    I_smooth = conv2(I, h, 'same');
    
    % Laplacian kernel (8-neighbor)
    Lap = [-1 -1 -1; -1 8 -1; -1 -1 -1];
    
    % Apply Laplacian
    L = conv2(I_smooth, Lap, 'same');
    
    % Find zero-crossings (simple threshold on absolute value)
    edges = abs(L) > thresh;  % Or use edge(I, 'log', thresh, sigma) for built-in
end

function edges = canny_edge(I, thresholds)
    % Use built-in Canny for accuracy
    edges = edge(I, 'Canny', thresholds);  % thresholds = [low high]
end