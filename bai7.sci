x_seq = [1, 2, -3, 2, 1];
h_seq = [1, 0, -1, -1, 1];
N = length(x_seq);

// ====================================================
// PP 1: Phep nhan Ma tran vong (Circulant Matrix)
// ====================================================
H_circ = zeros(N, N);
for row = 1:N
    for col = 1:N
        idx = modulo((row - 1) - (col - 1) + N, N) + 1;
        H_circ(row, col) = h_seq(idx);
    end
end
y_matrix_res = H_circ * x_seq';

// ====================================================
// PP 2: Dich vong (Folding & Shifting)
// ====================================================
y_fold_res = zeros(1, N);
for n = 0:N-1
    sum_val = 0;
    for k = 0:N-1
        idx = modulo(n - k + N, N) + 1;
        sum_val = sum_val + h_seq(k+1) * x_seq(idx);
    end
    y_fold_res(n+1) = sum_val;
end

// ====================================================
// Truc quan hoa tin hieu va Muc nang luong
// ====================================================
n_axis = 0:N-1;
E_total = sum(y_fold_res.^2); 
E_plot = ones(1, N) * E_total;

scf(0); clf();
plot(n_axis, y_fold_res, 'b-o');
plot(n_axis, E_plot, 'r--');
xtitle("Danh gia Tin hieu y(n) va Nang luong", "Chi so (n)", "Gia tri / Muc nang luong");
legend("Tin hieu y(n)", "Nang luong he thong E = 50");
xgrid();
