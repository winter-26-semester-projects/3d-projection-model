clear
[B]=imread('cameraman.tif');
imshow(B)

clear
[B]=imread('cameraman.tif');
B(200:230,100:150)=0.5*B(200:230,100:150);
imshow(B)
[A]=imread('Land.jpeg');
imshow(A)
A(50:100,40:240,1)=0.5*A(50:100,40:240,1);
A(50:100,40:240,1)=0.5*A(50:100,40:240,1)
A(150:200,140:240,2)=0.5*A(150:200,140:240,2);
A(230:250,240:280,3)=0.5*A(230:250,240:280,3);
figure(2)
imshow(A)