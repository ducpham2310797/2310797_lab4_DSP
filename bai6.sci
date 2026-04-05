// Khai bao tin hieu
x_val = [1, 2, -3, 2, 1];
h_val = [1, 0, -1];

// ==========================================
// PHAN 1: Tinh tich chap bang Ma tran (Matrix Method)
// ==========================================
N = length(x_val);
M = length(h_val);
L = N + M - 1;

// Khoi tao ma tran Toeplitz H
H_matrix = zeros(L, N);
for col = 1:N
    for row = 1:M
        H_matrix(row + col - 1, col) = h_val(row);
    end
end

// Nhan ma tran de tim y(n)
y_matrix_result = H_matrix * x_val';
disp("Ket qua y(n) tinh theo phuong phap Ma tran:");
disp(y_matrix_result');

// ==========================================
// PHAN 2: Ve do thi tin hieu va nang luong
// ==========================================
y_conv = conv(x_val, h_val); // Tich chap tu dong
n_idx = 0:L-1;               // Truc thoi gian n

// Tinh toan nang luong he thong E = sum(|y|^2)
E_total = sum(y_conv.^2);
E_line = ones(1, L) * E_total; // Duong thang bieu dien nang luong

// Hien thi do thi
scf(0); clf();
plot(n_idx, y_conv, 'b-o'); // Ve y(n) voi diem cham
plot(n_idx, E_line, 'r--'); // Ve duong nang luong net dut
xtitle("Truc quan hoa tin hieu y(n) va Tong nang luong", "Chi so thoi gian n", "Gia tri");
legend("Tin hieu y(n)", "Nang luong E = 42");
xgrid();
