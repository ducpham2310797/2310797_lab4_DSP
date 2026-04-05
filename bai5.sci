// 1. Khoi tao anh gia lap (nhieu ngau nhien) va nhan loc 5x5
img_original = rand(256, 256);
blur_kernel = ones(5, 5) / 25;

// 2. Thuc hien lam mo bang phep chap 2D (conv2)
img_blurred = conv2(img_original, blur_kernel, "same");

// 3. VE DO THI (Phan nay rat quan trong de hien ra hinh)
scf(0); clf();
grayplot(1:256, 1:256, img_original);
xtitle("Anh goc");

scf(1); clf();
grayplot(1:256, 1:256, img_blurred);
xtitle("Anh sau khi lam mo");
