<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Cập nhật Sản phẩm</title>
    <style>
        .container { width: 300px; margin: 50px auto; padding: 20px; border: 1px solid #ccc; border-radius: 8px; }
        .group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input[type="text"], input[type="number"] { width: 100%; padding: 8px; box-sizing: border-box; }
        .btns { display: flex; justify-content: space-between; margin-top: 20px; }
        .save { background: #007bff; color: white; border: none; padding: 10px 20px; border-radius: 4px; cursor: pointer; }
        .cancel { background: #6c757d; color: white; text-decoration: none; padding: 10px 20px; border-radius: 4px; }
    </style>
</head>
<body>

<div class="container">
    <h3>Chỉnh sửa Sản phẩm</h3>
    <form action="update" method="post">
        <div class="group">
            <label>Mã sản phẩm (ID):</label>
            <input type="text" name="id" value="${detail.productId}" readonly style="background: #eee;">
        </div>
        
        <div class="group">
            <label>Tên sản phẩm:</label>
            <input type="text" name="name" value="${detail.proName}" required>
        </div>
        
        <div class="group">
            <label>Thứ tự hiển thị:</label>
            <input type="number" name="order" value="${detail.order}">
        </div>
        
        <div class="group">
            <label>Trạng thái:</label>
            <input type="checkbox" name="active" ${detail.isActive ? "checked" : ""}> Kích hoạt
        </div>
        
        <div class="btns">
            <a href="ProductServlet" class="cancel">Hủy</a>
            <button type="submit" class="save">Lưu thay đổi</button>
        </div>
    </form>
</div>

</body>
</html>