clear
A=imread('Land.jpeg');
size(A)
imshow(A)
B=zeros(450,450,3);
imshow(B)
imshow(A(:,:,1))
figure(2)
imshow(A(:,:,2))
figure(3)
imshow(A(:,:,3))
close all
B(:,:,1)=A(:,:,1);
imshow(B)
imshow(B/256)
B(:,:,2)=A(:,:,2);
imshow(B/256)
B=zeros(450,450,3);
B(:,:,2)=A(:,:,2);
imshow(B/256)
B=zeros(450,450,3);
B(:,:,3)=A(:,:,3);
imshow(B/256)
B(:,:,2)=A(:,:,2);
imshow(B/256)
clear
close all