<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Manage Inventory" scope="request"/>

<%
    if (request.getAttribute("products") == null) {
        com.shopping.dao.ProductDAO pDao = new com.shopping.dao.ProductDAO();
        request.setAttribute("products", pDao.getAll());
    }
%>

<%@ include file="../includes/admin-header.jsp" %>

<div class="container">
    <div style="display:flex;align-items:center;justify-content:space-between;margin-bottom:20px;flex-wrap:wrap;gap:12px;">
        <div>
            <h1 style="font-size:1.5rem;font-weight:700;">Catalog Inventory</h1>
            <p style="color:#64748b;font-size:0.88rem;">Manage live product listings, stock status, and pricing</p>
        </div>
        <a href="${ctx}/admin/add-product" class="fk-btn-buy-lg" style="padding:10px 22px;font-size:0.9rem;">
            <i class="fa-solid fa-plus"></i> Add New Product
        </a>
    </div>

    <div style="background:#ffffff;border:1px solid #e2e8f0;border-radius:8px;padding:24px;box-shadow:0 1px 3px rgba(0,0,0,0.06);">
        <div style="overflow-x:auto;">
            <table style="width:100%;border-collapse:collapse;font-size:0.9rem;">
                <thead>
                    <tr style="border-bottom:2px solid #e2e8f0;text-align:left;color:#64748b;">
                        <th style="padding:10px;">ID</th>
                        <th style="padding:10px;">Image</th>
                        <th style="padding:10px;">Product Name</th>
                        <th style="padding:10px;">Category</th>
                        <th style="padding:10px;">Price</th>
                        <th style="padding:10px;">Stock</th>
                        <th style="padding:10px;">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="p" items="${products}">
                        <tr style="border-bottom:1px solid #f1f5f9;">
                            <td style="padding:12px 10px;font-weight:600;color:#64748b;">#${p.id}</td>
                            <td style="padding:12px 10px;">
                                <img src="<c:out value='${p.imageUrl}'/>" alt="" style="width:48px;height:48px;object-fit:contain;border-radius:4px;">
                            </td>
                            <td style="padding:12px 10px;font-weight:600;max-width:280px;">
                                <a href="${ctx}/products?id=${p.id}" target="_blank" style="color:#0f172a;" title="View on storefront">
                                    <c:out value="${p.name}"/> <i class="fa-solid fa-arrow-up-right-from-square" style="font-size:0.75rem;color:var(--fk-blue);"></i>
                                </a>
                            </td>
                            <td style="padding:12px 10px;color:#64748b;"><c:out value="${p.category}"/></td>
                            <td style="padding:12px 10px;font-weight:700;">₹<fmt:formatNumber value="${p.price}" pattern="#,##0"/></td>
                            <td style="padding:12px 10px;">
                                <span style="background:#e2e8f0;font-size:0.8rem;font-weight:600;padding:2px 8px;border-radius:4px;">
                                    ${p.stock} in stock
                                </span>
                            </td>
                            <td style="padding:12px 10px;">
                                <a href="${ctx}/admin/products?action=delete&id=${p.id}" 
                                   onclick="return confirm('Are you sure you want to delete this product?');"
                                   style="color:#ef4444;font-weight:600;display:inline-flex;align-items:center;gap:4px;">
                                    <i class="fa-regular fa-trash-can"></i> Delete
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>

<%@ include file="../includes/admin-footer.jsp" %>
