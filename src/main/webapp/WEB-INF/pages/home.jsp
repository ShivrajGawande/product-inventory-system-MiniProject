<%@ page isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Product Inventory Management System</title>
</head>
<body style="font-family: Arial, sans-serif; background-color: #f4f6f8; margin: 0; padding: 0; text-align: center;">

    <h1 style="background-color: #007bff; color: white; margin: 0; padding: 20px;">
        Product Inventory Management System
    </h1>

    <div style="margin-top: 50px;">
        <a href="<c:url value='/view' />"
           style="display: inline-block; margin: 10px; padding: 12px 24px; text-decoration: none; color: white; background-color: #28a745; border-radius: 5px;">
            View Products
        </a>
        <a href="<c:url value='/add' />"
           style="display: inline-block; margin: 10px; padding: 12px 24px; text-decoration: none; color: white; background-color: #17a2b8; border-radius: 5px;">
            Add Product
        </a>
    </div>

</body>
</html>
