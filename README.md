# Hanzi Class — Cài đặt
1. Tạo project tại https://supabase.com/dashboard.
2. Authentication > Users > Add user: tạo tài khoản giáo viên và copy User UID. Tắt đăng ký công khai nếu không cần.
3. SQL Editor: dán setup.sql, thay REPLACE_WITH_ADMIN_UID bằng UID, chạy một lần.
4. Trong Connect hoặc API Keys, lấy Project URL và publishable key (hoặc anon key). Sửa config.js. KHÔNG dùng service_role hoặc secret key.
5. Tạo repo Public mới tại https://github.com/new. Upload index.html, config.js, .nojekyll vào root.
6. Settings > Pages > Deploy from a branch > main > /(root) > Save. Mở URL Pages cấp.
7. Bấm Giáo viên, đăng nhập, tạo bộ rồi nhập từ bằng Tab: Hán tự, nghĩa, pinyin. Học sinh mở URL để học, không cần đăng nhập. Tải lại trang để thấy cập nhật.
8. Kiểm tra cửa sổ ẩn danh: thấy bộ từ nhưng không có quyền chỉnh sửa.
9. Từ web cũ: xuất danh sách trên đúng trình duyệt đã dùng; chuyển CSV sang TSV nếu cần. Không thể tự đọc LocalStorage khác domain.
Lưu ý: từ vựng công khai, ai biết URL/API đều có thể đọc. Không đưa thông tin cá nhân hoặc tài liệu mật vào web. Không theo dõi tiến độ học sinh.
