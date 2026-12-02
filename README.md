# 🗄️ Farmly Database Design (`farmly-db`)

Tài liệu thiết kế cơ sở dữ liệu quan hệ **PostgreSQL (Supabase)** cho hệ thống **Farmly**, bao gồm cấu trúc **24 bảng đạt chuẩn 3NF**, các hàm xử lý nghiệp vụ nguyên tử (_Atomic PL/pgSQL Functions_), chính sách bảo mật dòng (**Row-Level Security**) và dữ liệu mẫu khởi tạo.

---

### 📐 Sơ đồ Thực thể Kết hợp (ERD)

![Farmly Database ERD](./erd.svg)

---

### 🧩 Kiến trúc 24 Bảng theo 6 Phân nhóm Nghiệp vụ

1. **Nhóm Người dùng & Phân quyền (4 bảng):** `profiles`, `addresses`, `notifications`, `settings`.
2. **Nhóm Danh mục & Sản phẩm (3 bảng):** `categories`, `products`, `flash_sales` (kèm `flash_sale_items`).
3. **Nhóm Nông trại & Truy xuất Nguồn gốc (3 bảng):** `batches`, `farming_logs`, `inventory_disposals`.
4. **Nhóm Giỏ hàng & Đơn hàng (4 bảng):** `carts`, `cart_items`, `orders`, `order_items`, `order_batch_allocations`.
5. **Nhóm Gói Định kỳ (3 bảng):** `subscriptions`, `subscription_items`, `delivery_schedules`.
6. **Nhóm Thanh toán, Khiếu nại & Đánh giá (4 bảng):** `payments`, `complaints`, `complaint_media`, `reviews`.

---

### 🛡️ Các Ràng buộc & Tối ưu Hóa Tầng CSDL

- **Tính toàn vẹn dữ liệu (Data Integrity):** Áp dụng đầy đủ khóa ngoại (`FOREIGN KEY`), ràng buộc miền giá trị (`CHECK` cho số lượng $\ge 0$, trạng thái hợp lệ), ràng buộc duy nhất (`UNIQUE` cho mã lô, mã đơn, slug) và cơ chế xóa mềm (`deleted_at` Soft Delete) cho các thực thể quan trọng.
- **Khóa giao dịch chống Race Condition (`allocate_fefo`):** Hàm PL/pgSQL sử dụng `SELECT ... FOR UPDATE` khóa trực tiếp các bản ghi lô hàng khả dụng theo thứ tự `expiry_date ASC`, tự động tách lô nếu một lô không đủ số lượng và ghi nhận vết phân bổ vào bảng `order_batch_allocations`.
- **Tối ưu hiệu năng truy vấn:** Thiết lập các **Composite Index** trên những cột thường xuyên lọc và sắp xếp như `(product_id, status, expiry_date)` trên bảng `batches` và `(customer_id, created_at DESC)` trên bảng `orders`.
- **Phân quyền mức dòng (Row-Level Security - RLS):** Kích hoạt RLS bảo vệ dữ liệu cá nhân của khách hàng, giới hạn quyền ghi nhật ký canh tác và phân tách rõ quyền thao tác giữa `customer`, `sales`, `farm_staff` và `admin`.

---

### 📂 Cấu trúc Thư mục & Hướng dẫn Khởi tạo

```text
farmly-db/
├── schema.sql      # Toàn bộ DDL: Bảng, Enum, Index, Trigger, Hàm allocate_fefo và RLS Policies
├── seed.sql        # Dữ liệu mẫu (Danh mục, Sản phẩm, Lô thu hoạch & Tài khoản trải nghiệm)
├── erd.svg         # Sơ đồ ERD trực quan 24 bảng
└── README.md
```

**Khởi tạo nhanh trên PostgreSQL / Supabase:**

```bash
# 1. Nạp cấu trúc bảng và hàm nghiệp vụ
psql "YOUR_POSTGRES_CONNECTION_URI" -f schema.sql

# 2. Nạp dữ liệu mẫu để kiểm thử
psql "YOUR_POSTGRES_CONNECTION_URI" -f seed.sql
```
