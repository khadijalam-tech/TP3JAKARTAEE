<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>

<sql:setDataSource var="db" driver="com.mysql.cj.jdbc.Driver"
                   url="jdbc:mysql://localhost:3306/TestDB"
                   user="root" password=""/>

<sql:query var="result" dataSource="${db}">
    SELECT * FROM utilisateurs;
</sql:query>

<h2>Liste des utilisateurs</h2>

<c:choose>
    <c:when test="${result.rowCount > 0}">
        <table border="1">
            <tr><th>ID</th><th>Nom</th><th>Email</th></tr>
            <c:forEach var="u" items="${result.rows}">
                <tr>
                    <td>${u.id}</td>
                    <td>${u.nom}</td>
                    <td>${u.email}</td>
                </tr>
            </c:forEach>
        </table>
    </c:when>
    <c:otherwise>
        <p>Aucun utilisateur trouvé.</p>
    </c:otherwise>
</c:choose>
