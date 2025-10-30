<%@ page isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Product</title>
</head>
<body style="font-family: Arial, sans-serif; background-color: #f4f6f8; margin: 0; padding: 0; text-align: center;">

    <h1 style="background-color: #007bff; color: white; margin: 0; padding: 20px;">
        Edit Product
    </h1>

    <div style="margin-top: 50px;">
        <form action="<c:url value='/edit' />" method="post">

            <table style="margin: 0 auto; border-collapse: collapse;">
                <tr>
                    <td style="padding: 8px; text-align: right;">Product ID:</td>
                    <td style="padding: 8px;">
                        <input type="text" name="id" value="${productVo.id}" readonly />
                    </td>
                </tr>
                <tr>
                    <td style="padding: 8px; text-align: right;">Product Name:</td>
                    <td style="padding: 8px;">
                        <input type="text" name="name" value="${productVo.name}" required />
                    </td>
                </tr>
                <tr>
                    <td style="padding: 8px; text-align: right;">Supplier:</td>
                    <td style="padding: 8px;">
                        <input type="text" name="supplier" value="${productVo.supplier}" required />
                    </td>
                </tr>
                <tr>
                    <td style="padding: 8px; text-align: right;">Cost Price:</td>
                    <td style="padding: 8px;">
                        <input type="number" step="0.01" name="costPrice" value="${productVo.costPrice}" required />
                    </td>
                </tr>
                <tr>
                    <td style="padding: 8px; text-align: right;">Selling Price:</td>
                    <td style="padding: 8px;">
                        <input type="number" step="0.01" name="sellingPrice" value="${productVo.sellingPrice}" required />
                    </td>
                </tr>
                <tr>
                    <td style="padding: 8px; text-align: right;">Quantity:</td>
                    <td style="padding: 8px;">
                        <input type="number" name="quantity" value="${productVo.quantity}" required />
                    </td>
                </tr>
                <tr>
                    <td colspan="2" style="padding: 15px; text-align: center;">
                        <input type="submit" value="Update Product"
                               style="padding: 10px 20px; background-color: #007bff; color: white; border: none; border-radius: 5px; cursor: pointer;" />
                    </td>
                </tr>
            </table>
        </form>

        <div style="margin-top: 20px;">
            <a href="<c:url value='/view' />"
               style="text-decoration: none; color: #007bff;">Back to Product List</a>
        </div>
    </div>

</body>
</html>
