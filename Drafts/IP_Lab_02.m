% ===============================
% Task 1: Read and Display an Image
% ===============================
img = imread('/MATLAB Drive/Land.jpg');   % Read the image file
figure;
imshow(img);                 % Display the image
title('Original Image');

% ===============================
% Task 2: Convert RGB to CMY and Back
% ===============================
rgb = imread('/MATLAB Drive/Land.jpg');
rgb = im2double(rgb);  % Convert to double for calculation

cmy = 1 - rgb;         % RGB to CMY
rgb_back = 1 - cmy;    % CMY to RGB

figure;
subplot(1,3,1), imshow(rgb), title('Original RGB Image');
subplot(1,3,2), imshow(cmy), title('CMY Image');
subplot(1,3,3), imshow(rgb_back), title('Converted Back to RGB');

% ===============================
% Task 3: Convert RGB to YIQ and Display
% ===============================
rgb = imread('/MATLAB Drive/Land.jpg');
rgb = im2double(rgb);

% Conversion matrix
M = [0.299 0.587 0.114;
     0.596 -0.274 -0.322;
     0.211 -0.523 0.312];

% Extract R, G, B components
r = rgb(:,:,1);
g = rgb(:,:,2);
b = rgb(:,:,3);

% Apply RGB -> YIQ conversion
yiq(:,:,1) = M(1,1)*r + M(1,2)*g + M(1,3)*b; % Y
yiq(:,:,2) = M(2,1)*r + M(2,2)*g + M(2,3)*b; % I
yiq(:,:,3) = M(3,1)*r + M(3,2)*g + M(3,3)*b; % Q

figure;
subplot(1,2,1), imshow(rgb), title('Original RGB Image');
subplot(1,2,2), imshow(yiq(:,:,1)), title('Y Component (YIQ Image)');
