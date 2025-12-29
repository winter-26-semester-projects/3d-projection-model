% MATLAB Script for Testing 5 De-noising Techniques + Canny Edge Detection

% Load a sample image (grayscale for simplicity)
originalImage = imread('cameraman.tif'); % Use a built-in image or replace with your own
if size(originalImage, 3) > 1
    originalImage = rgb2gray(originalImage);
end
originalImage = im2double(originalImage); % Convert to double for processing

% Add noise: Let's add Gaussian noise and Salt & Pepper for testing
noisyGaussian = imnoise(originalImage, 'gaussian', 0, 0.02); % Mean 0, variance 0.02
noisySaltPepper = imnoise(originalImage, 'salt & pepper', 0.05); % 5% noise

% Display original and noisy images
figure(1);
subplot(2,3,1); imshow(originalImage); title('Original Image');
subplot(2,3,2); imshow(noisyGaussian); title('Gaussian Noisy');
subplot(2,3,3); imshow(noisySaltPepper); title('Salt & Pepper Noisy');

% Technique 1: Mean Filter (Average Filter, 3x3)
meanFilter = fspecial('average', [3 3]);
denoisedMeanG = imfilter(noisyGaussian, meanFilter);
denoisedMeanSP = imfilter(noisySaltPepper, meanFilter);

% Technique 2: Weighted Mean Filter (Gaussian Filter, sigma=1)
gaussianFilter = fspecial('gaussian', [5 5], 1);
denoisedGaussianG = imfilter(noisyGaussian, gaussianFilter);
denoisedGaussianSP = imfilter(noisySaltPepper, gaussianFilter);

% Technique 3: Median Filter (3x3)
denoisedMedianG = medfilt2(noisyGaussian, [3 3]);
denoisedMedianSP = medfilt2(noisySaltPepper, [3 3]);

% Technique 4: Wiener Filter (adaptive, 3x3 neighborhood)
denoisedWienerG = wiener2(noisyGaussian, [3 3]);
denoisedWienerSP = wiener2(noisySaltPepper, [3 3]);

% Technique 5: Frequency Domain LPF (Low-Pass Filter using Fourier Transform)
% Fourier Transform
fftNoisyG = fft2(noisyGaussian);
fftNoisySP = fft2(noisySaltPepper);
fftShiftG = fftshift(fftNoisyG);
fftShiftSP = fftshift(fftNoisySP);

% Create a simple ideal low-pass filter (circular, radius 30)
[rows, cols] = size(originalImage);
centerRow = floor(rows/2) + 1;
centerCol = floor(cols/2) + 1;
[X, Y] = meshgrid(1:cols, 1:rows);
radius = 30; % Adjust radius for filtering strength
lpfMask = sqrt((X - centerCol).^2 + (Y - centerRow).^2) <= radius;

% Apply LPF
filteredFFTG = fftShiftG .* lpfMask;
filteredFFTSP = fftShiftSP .* lpfMask;

% Inverse Fourier
denoisedLPFG = ifft2(ifftshift(filteredFFTG));
denoisedLPFG = abs(denoisedLPFG);
denoisedLPFSP = ifft2(ifftshift(filteredFFTSP));
denoisedLPFSP = abs(denoisedLPFSP);

% Display de-noised images for Gaussian noise
figure(2);
subplot(2,3,1); imshow(noisyGaussian); title('Gaussian Noisy');
subplot(2,3,2); imshow(denoisedMeanG); title('Mean Filter');
subplot(2,3,3); imshow(denoisedGaussianG); title('Gaussian Filter');
subplot(2,3,4); imshow(denoisedMedianG); title('Median Filter');
subplot(2,3,5); imshow(denoisedWienerG); title('Wiener Filter');
subplot(2,3,6); imshow(denoisedLPFG); title('Fourier LPF');

% Display de-noised images for Salt & Pepper noise
figure(3);
subplot(2,3,1); imshow(noisySaltPepper); title('Salt & Pepper Noisy');
subplot(2,3,2); imshow(denoisedMeanSP); title('Mean Filter');
subplot(2,3,3); imshow(denoisedGaussianSP); title('Gaussian Filter');
subplot(2,3,4); imshow(denoisedMedianSP); title('Median Filter');
subplot(2,3,5); imshow(denoisedWienerSP); title('Wiener Filter');
subplot(2,3,6); imshow(denoisedLPFSP); title('Fourier LPF');

% Now apply Canny Edge Detection on all de-noised images (using Gaussian noisy as example)
figure(4);
subplot(2,3,1); edgeCannyNoisy = edge(noisyGaussian, 'canny'); imshow(edgeCannyNoisy); title('Canny on Noisy');
subplot(2,3,2); edgeCannyMean = edge(denoisedMeanG, 'canny'); imshow(edgeCannyMean); title('Canny on Mean');
subplot(2,3,3); edgeCannyGaussian = edge(denoisedGaussianG, 'canny'); imshow(edgeCannyGaussian); title('Canny on Gaussian Filter');
subplot(2,3,4); edgeCannyMedian = edge(denoisedMedianG, 'canny'); imshow(edgeCannyMedian); title('Canny on Median');
subplot(2,3,5); edgeCannyWiener = edge(denoisedWienerG, 'canny'); imshow(edgeCannyWiener); title('Canny on Wiener');
subplot(2,3,6); edgeCannyLPF = edge(denoisedLPFG, 'canny'); imshow(edgeCannyLPF); title('Canny on Fourier LPF');

% You can repeat the Canny figure for Salt & Pepper if needed