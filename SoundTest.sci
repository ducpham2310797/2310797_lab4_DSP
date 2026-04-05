// 1. Tao tin hieu am thanh nốt La (440Hz) trong 2 giay
fs = 44100;                // Tan so lay mau (Hz)
t = 0:1/fs:2;              // Truc thoi gian 2 giay
f = 440;                   // Tan so am thanh (Hz)
sig = 0.5 * sin(2*%pi*f*t); // Tin hieu am thanh hinh sin

// 2. Ghi vao file WAV
wavwrite(sig, fs, "example.wav");

// 3. Doc nguoc lai file vua tao
[sig_read, fs_read] = wavread("example.wav");

// 4. Ve mot doan ngan (5ms) de thay ro dang song
start_time = 0;     // 0 ms
end_time = 0.005;   // 5 ms
start_index = floor(start_time * fs_read) + 1;
end_index = floor(end_time * fs_read);

sig_zoom = sig_read(start_index:end_index);
t_zoom = t(start_index:end_index);

clf();
plot(t_zoom, sig_zoom);
xtitle("Phong to tin hieu song am thanh hinh sin 440Hz (0ms-5ms)", "Thoi gian (s)", "Bien do");
xgrid();

// Phat am thanh de kiem tra
sound(sig_read, fs_read);
