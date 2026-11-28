<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Add New Product" scope="request"/>
<%@ include file="../includes/admin-header.jsp" %>

<div class="container" style="max-width:800px;">
    <div style="background:#ffffff;border:1px solid #e2e8f0;border-radius:8px;padding:32px;box-shadow:0 1px 3px rgba(0,0,0,0.06);">
        <h1 style="font-size:1.4rem;font-weight:700;margin-bottom:8px;">Add Product to Flipkart Marketplace</h1>
        <p style="color:#64748b;font-size:0.88rem;margin-bottom:24px;">List a new inventory item under certified categories</p>

        <form action="${ctx}/admin/add-product" method="post">
            <div class="fk-form-group">
                <label style="font-size:0.85rem;font-weight:600;display:block;margin-bottom:6px;">Product Name *</label>
                <input type="text" name="name" class="fk-form-input" placeholder="e.g. Apple iPhone 15 Pro (Natural Titanium, 256 GB)" required>
            </div>

            <div style="display:grid;grid-template-columns:1fr 1fr;gap:16px;margin-bottom:18px;">
                <div>
                    <label style="font-size:0.85rem;font-weight:600;display:block;margin-bottom:6px;">Category *</label>
                    <select name="category" class="fk-form-input" required>
                        <option value="Mobiles">Mobiles &amp; Tablets</option>
                        <option value="Electronics">Electronics &amp; Laptops</option>
                        <option value="TVs & Appliances">TVs &amp; Appliances</option>
                        <option value="Fashion">Fashion &amp; Lifestyle</option>
                        <option value="Home & Kitchen">Home &amp; Kitchen</option>
                        <option value="Beauty & Personal">Beauty &amp; Grooming</option>
                    </select>
                </div>
                <div>
                    <label style="font-size:0.85rem;font-weight:600;display:block;margin-bottom:6px;">Brand Name</label>
                    <input type="text" name="brand" class="fk-form-input" placeholder="e.g. Apple, Sony, Samsung, Nike">
                </div>
            </div>

            <div style="display:grid;grid-template-columns:1fr 1fr 1fr;gap:16px;margin-bottom:18px;">
                <div>
                    <label style="font-size:0.85rem;font-weight:600;display:block;margin-bottom:6px;">Selling Price (₹) *</label>
                    <input type="number" step="0.01" name="price" class="fk-form-input" placeholder="49999" required>
                </div>
                <div>
                    <label style="font-size:0.85rem;font-weight:600;display:block;margin-bottom:6px;">MRP / Original Price (₹)</label>
                    <input type="number" step="0.01" name="originalPrice" class="fk-form-input" placeholder="59999">
                </div>
                <div>
                    <label style="font-size:0.85rem;font-weight:600;display:block;margin-bottom:6px;">Initial Stock Qty</label>
                    <input type="number" name="stock" class="fk-form-input" value="50" min="1">
                </div>
            </div>

            <div class="fk-form-group">
                <label style="font-size:0.85rem;font-weight:600;display:block;margin-bottom:6px;">Product Image URL *</label>
                <input type="url" name="imageUrl" class="fk-form-input" placeholder="https://images.unsplash.com/photo-..." required>
            </div>

            <div class="fk-form-group">
                <label style="font-size:0.85rem;font-weight:600;display:block;margin-bottom:6px;">Detailed Specifications & Highlights</label>
                <textarea name="description" class="fk-form-input" rows="4" placeholder="Enter key specifications, warranty details, display, battery, etc."></textarea>
            </div>

            <div style="display:flex;gap:14px;margin-top:24px;">
                <button type="submit" class="fk-btn-buy-lg" style="padding:12px 32px;font-size:0.95rem;">
                    <i class="fa-solid fa-cloud-arrow-up"></i> Publish Product
                </button>
                <a href="${ctx}/admin/products" class="fk-login-btn" style="padding:12px 24px;font-size:0.95rem;">
                    Cancel
                </a>
            </div>
        </form>
    </div>
</div>

<%@ include file="../includes/admin-footer.jsp" %>
