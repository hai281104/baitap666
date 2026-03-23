📝 Quản Lý Sản Phẩm (Java Web MVC)
Dự án xây dựng hệ thống quản lý sản phẩm cơ bản sử dụng mô hình MVC (Model - View - Controller), kết nối cơ sở dữ liệu MySQL.

🚀 Tính năng chính
Hiển thị: Xem danh sách sản phẩm từ database test1.

Thêm nhanh: Thêm sản phẩm mới trực tiếp tại dòng cuối của bảng.

Cập nhật: Chỉnh sửa thông tin sản phẩm (Tên, Thứ tự, Trạng thái).

Xóa: Xóa sản phẩm khỏi hệ thống với thông báo xác nhận.

Tự động điều hướng: Sử dụng JSTL để tự động gọi Servlet khi truy cập trang index.jsp.

🛠 Công nghệ sử dụng
Ngôn ngữ: Java 17+ (hoặc Java 8).

Web Server: Apache Tomcat v9.0 / v10.0.

Database: MySQL 8.0 / 9.0.

Thư viện:

jstl-1.2.jar (Xử lý logic trên giao diện).

mysql-connector-j.jar (Kết nối Database).

Công cụ: Eclipse IDE 2026 / VS Code.

📂 Cấu trúc thư mục (MVC)
Plaintext
product-manager/
├── src/main/java/
│   ├── controller/   # Điều hướng (ProductServlet, AddServlet, DeleteServlet...)
│   ├── dao/          # Truy vấn Database (ProductDAO)
│   ├── model/        # Thực thể đối tượng (Product)
│   └── util/         # Cấu hình kết nối (DBContext)
├── src/main/webapp/
│   ├── WEB-INF/
│   │   └── lib/      # Chứa các file .jar (MySQL, JSTL)
│   └── index.jsp     # Giao diện hiển thị chính
└── README.md
⚙️ Hướng dẫn cài đặt
1. Cơ sở dữ liệu
Import đoạn mã sau vào MySQL (phpMyAdmin):

SQL
CREATE DATABASE test1;
USE test1;
CREATE TABLE product (
    productId INT PRIMARY KEY AUTO_INCREMENT,
    proName VARCHAR(64) NOT NULL,
    `order` INT,
    isActive BIT(1)
);
2. Cấu hình kết nối
Mở file src/main/java/util/DBContext.java và chỉnh sửa thông tin tài khoản MySQL của bạn:

Java
String url = "jdbc:mysql://localhost:3306/test1";
String user = "root"; 
String pass = "your_password";
3. Chạy dự án
Chuột phải vào dự án trong Eclipse.

Chọn Run As > Run on Server.

Truy cập: http://localhost:8080/product-manager/