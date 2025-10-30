<%@ page isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>View Products</title>
</head>
<body style="font-family: Arial, sans-serif; background-color: #f4f6f8; margin: 0; padding: 0; text-align: center;">

    <h1 style="background-color: #007bff; color: white; margin: 0; padding: 20px;">
        Product List
    </h1>

    <!-- Display flash message if available -->
    <c:if test="${not empty resultMsg}">
        <p style="color: green; font-weight: bold; margin-top: 20px;">
            ${resultMsg}
        </p>
    </c:if>

    <div style="margin: 30px auto; width: 85%; overflow-x: auto;">
        <table border="1" cellpadding="8" cellspacing="0" 
               style="width: 100%; border-collapse: collapse; background-color: #ffffff;">
            <thead style="background-color: #007bff; color: white;">
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Supplier</th>
                    <th>Cost Price</th>
                    <th>Selling Price</th>
                    <th>Profit (%)</th>
                    <th>Quantity</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="product" items="${prodList}">
                    <tr>
                        <td>${product.id}</td>
                        <td>${product.name}</td>
                        <td>${product.supplier}</td>
                        <td>${product.costPrice}</td>
                        <td>${product.sellingPrice}</td>
                        <td>${product.profit} %</td>
                        <td>${product.quantity}</td>
                        <td>
                            <!-- Edit link (button-style) -->
                            <a href="<c:url value='/edit?id=${product.id}' />" 
                               style="text-decoration: none; background-color: #17a2b8; color: white; padding: 5px 10px; border-radius: 4px; margin-right: 5px; display: inline-block;">
                                Edit
                            </a>

                            <!-- Delete link (button-style) -->
                            <a href="<c:url value='/delete?id=${product.id}' />"
                               onclick="return confirm('Are you sure you want to delete this product?');"
                               style="text-decoration: none; background-color: #dc3545; color: white; padding: 5px 10px; border-radius: 4px; display: inline-block;">
                                Delete
                            </a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>

    <div style="margin-top: 20px;">
        <a href="<c:url value='/add' />" 
           style="text-decoration: none; color: white; background-color: #28a745; padding: 10px 20px; border-radius: 5px;">
            Add New Product
        </a>
    </div>

</body>
</html>
