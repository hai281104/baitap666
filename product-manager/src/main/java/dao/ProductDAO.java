package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.Product;
import util.DBContext; // Import lớp DBContext của bạn

public class ProductDAO {
    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    public List<Product> getAll() {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT * FROM product";
        try {
            // Mở kết nối từ DBContext
            conn = new DBContext().getConnection();
            ps = conn.prepareStatement(sql);
            rs = ps.executeQuery();
            while (rs.next()) {
                Product p = new Product();
                p.setProductId(rs.getInt("productId"));
                p.setProName(rs.getString("proName"));
                p.setOrder(rs.getInt("order"));
                p.setIsActive(rs.getBoolean("isActive"));
                list.add(p);
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            // Luôn nhớ đóng kết nối sau khi dùng xong
            closeResources();
        }
        return list;
    }

    // Hàm phụ để đóng kết nối cho gọn code
    private void closeResources() {
        try {
            if (rs != null) rs.close();
            if (ps != null) ps.close();
            if (conn != null) conn.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
 // Xóa sản phẩm theo ID
    public void deleteProduct(int id) {
        String sql = "DELETE FROM product WHERE productId = ?";
        try (Connection conn = new DBContext().getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
    }

    // Lấy 1 sản phẩm theo ID (Dùng để hiển thị lên form Sửa)
    public Product getProductByID(int id) {
        String sql = "SELECT * FROM product WHERE productId = ?";
        try (Connection conn = new DBContext().getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return new Product(rs.getInt(1), rs.getString(2), rs.getInt(3), rs.getBoolean(4));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }

    // Cập nhật sản phẩm
    public void updateProduct(Product p) {
        String sql = "UPDATE product SET proName = ?, `order` = ?, isActive = ? WHERE productId = ?";
        try (Connection conn = new DBContext().getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, p.getProName());
            ps.setInt(2, p.getOrder());
            ps.setBoolean(3, p.isIsActive());
            ps.setInt(4, p.getProductId());
            ps.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
    }
 // Thêm sản phẩm mới
    public void addProduct(Product p) {
        String sql = "INSERT INTO product (proName, `order`, isActive) VALUES (?, ?, ?)";
        try (Connection conn = new DBContext().getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, p.getProName());
            ps.setInt(2, p.getOrder());
            ps.setBoolean(3, p.isIsActive());
            ps.executeUpdate();
        } catch (Exception e) { 
            e.printStackTrace(); 
        }
    }
}