<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:if test="${empty productList}">
    <c:redirect url="ProductServlet"></c:redirect>
</c:if>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Quản lý Sản phẩm - Trang</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        table { width: 100%; border-collapse: collapse; margin-bottom: 20px; }
        th, td { border: 1px solid #ddd; padding: 12px; text-align: left; }
        th { background-color: #f4f4f4; }
        .btn-add { background-color: #28a745; color: white; padding: 10px 20px; text-decoration: none; border-radius: 4px; }
        .btn-edit { color: #007bff; text-decoration: none; margin-right: 10px; }
        .btn-delete { color: #dc3545; text-decoration: none; }
        .form-inline input { padding: 8px; margin-right: 5px; }
    </style>
</head>
<body>

    <h2>Danh sách Sản phẩm (Bảng: product)</h2>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Tên sản phẩm</th>
                <th>Thứ tự</th>
                <th>Trạng thái</th>
                <th>Hành động</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach items="${productList}" var="p">
                <tr>
                    <td>${p.productId}</td>
                    <td>${p.proName}</td>
                    <td>${p.order}</td>
                    <td>
                        <span style="color: ${p.isActive ? 'green' : 'red'}">
                            ${p.isActive ? "Đang bán" : "Tạm ẩn"}
                        </span>
                    </td>
                    <td>
                        <a href="update?pid=${p.productId}" class="btn-edit">Sửa</a>
                        <a href="delete?pid=${p.productId}" class="btn-delete" onclick="return confirm('Bạn có chắc muốn xóa?')">Xóa</a>
                    </td>
                </tr>
            </c:forEach>
            
            <tr style="background-color: #f9f9f9;">
                <form action="add" method="post">
                    <td>Auto</td>
                    <td><input type="text" name="name" placeholder="Tên sản phẩm mới..." required></td>
                    <td><input type="number" name="order" value="1" style="width: 50px;"></td>
                    <td>
                        <select name="active">
                            <option value="true">Hiện</option>
                            <option value="false">Ẩn</option>
                        </select>
                    </td>
                    <td><button type="submit" class="btn-add">Thêm nhanh</button></td>
                </form>
            </tr>
        </tbody>
    </table>

</body>
</html>