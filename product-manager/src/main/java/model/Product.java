package model;

public class Product {
    private int productId;
    private String proName;
    private int order;
    private boolean isActive;

    // Constructors
    public Product() {}

    public Product(int productId, String proName, int order, boolean isActive) {
        this.productId = productId;
        this.proName = proName;
        this.order = order;
        this.isActive = isActive;
    }

    // Getter và Setter
    public int getProductId() { return productId; }
    public void setProductId(int productId) { this.productId = productId; }

    public String getProName() { return proName; }
    public void setProName(String proName) { this.proName = proName; }

    public int getOrder() { return order; }
    public void setOrder(int order) { this.order = order; }

    public boolean isIsActive() { return isActive; }
    public void setIsActive(boolean isActive) { this.isActive = isActive; }
}