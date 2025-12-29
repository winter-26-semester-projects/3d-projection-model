% MATLAB Code for Applying Mean, Gaussian, and Median Filters on Noisy Images

% Step 1: Load a grayscale image (you can replace with your own image path)
img = imread('cameraman.tif');  % Built-in MATLAB image, or use imread('your_image.jpg')
if size(img, 3) > 1
    img = rgb2gray(img);  % Convert to grayscale if it's color
end
img = im2double(img);  % Convert to double for processing (0-1 range)

% Step 2: Add Gaussian Noise
gaussian_noisy = imnoise(img, 'gaussian', 0, 0.01);  % Mean=0, Variance=0.01

% Step 3: Add Salt & Pepper Noise
salt_pepper_noisy = imnoise(img, 'salt & pepper', 0.05);  % Noise density=0.05

% Step 4: Define filter size
filter_size = [3 3];  % 3x3 kernel

% --- Mean Filter (Averaging Filter) ---
mean_kernel = ones(filter_size) / prod(filter_size);  % Average kernel
mean_filtered_gaussian = imfilter(gaussian_noisy, mean_kernel, 'replicate');
mean_filtered_sp = imfilter(salt_pepper_noisy, mean_kernel, 'replicate');

% --- Gaussian Filter ---
sigma = 1;  % Standard deviation
gaussian_kernel = fspecial('gaussian', filter_size, sigma);
gaussian_filtered_gaussian = imfilter(gaussian_noisy, gaussian_kernel, 'replicate');
gaussian_filtered_sp = imfilter(salt_pepper_noisy, gaussian_kernel, 'replicate');

% --- Median Filter ---
median_filtered_gaussian = medfilt2(gaussian_noisy, filter_size, 'symmetric');
median_filtered_sp = medfilt2(salt_pepper_noisy, filter_size, 'symmetric');

% Step 5: Display Results
figure('Name', 'Filter Comparison on Gaussian Noisy Image');
subplot(2, 3, 1); imshow(img); title('Original Image');
subplot(2, 3, 2); imshow(gaussian_noisy); title('Gaussian Noisy');
subplot(2, 3, 3); imshow(mean_filtered_gaussian); title('Mean Filtered');
subplot(2, 3, 4); imshow(gaussian_filtered_gaussian); title('Gaussian Filtered');
subplot(2, 3, 5); imshow(median_filtered_gaussian); title('Median Filtered');

figure('Name', 'Filter Comparison on Salt & Pepper Noisy Image');
subplot(2, 3, 1); imshow(img); title('Original Image');
subplot(2, 3, 2); imshow(salt_pepper_noisy); title('Salt & Pepper Noisy');
subplot(2, 3, 3); imshow(mean_filtered_sp); title('Mean Filtered');
subplot(2, 3, 4); imshow(gaussian_filtered_sp); title('Gaussian Filtered');
subplot(2, 3, 5); imshow(median_filtered_sp); title('Median Filtered');