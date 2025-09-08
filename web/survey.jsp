<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Survey Results</title>
</head>
<body>
    <h2 style="color: teal;">Thanks for taking our survey!</h2>
    <p>Here is the information that you entered:</p>

    <table>
        <tr>
            <td><b>Email:</b></td>
            <td>${user.email}</td>
        </tr>
        <tr>
            <td><b>First Name:</b></td>
            <td>${user.firstName}</td>
        </tr>
        <tr>
            <td><b>Last Name:</b></td>
            <td>${user.lastName}</td>
        </tr>
        <tr>
            <td><b>Heard From:</b></td>
            <td>${user.heardFrom}</td>
        </tr>
        <tr>
            <td><b>Updates:</b></td>
            <td>${user.wantsUpdates}</td>
        </tr>

        <!-- Chỉ hiện khi muốn nhận Updates -->
        <c:if test="${user.wantsUpdates eq 'Yes'}">
            <tr>
                <td><b>Contact Via:</b></td>
                <td>${user.contactVia}</td>
            </tr>
        </c:if>
    </table>
</body>
</html>
