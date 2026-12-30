
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<jsp:useBean id="serverTime" class="java.util.Date" />

<!DOCTYPE html>
<html>
<head>
    <title>Student Result</title>
</head>
<body>

    <h2>Student Result</h2>

    Student Name:
    <c:out value="${param.studentName}" />

    <br><br>

    <c:set var="total" value="0" />

    <table border="1" cellpadding="10">

        <tr>
            <th>Subject</th>
            <th>Marks</th>
            <th>Result</th>
        </tr>

        <c:forEach var="mark" items="${paramValues.marks}"
                   varStatus="status">

            <c:set var="total" value="${total + mark}" />

            <tr>
                <td>Subject ${status.count}</td>

                <td>
                    <c:out value="${mark}" />
                </td>

                <td>
                    <c:if test="${mark >= 50}">
                        Pass
                    </c:if>

                    <c:if test="${mark < 50}">
                        Fail
                    </c:if>
                </td>
            </tr>

        </c:forEach>

    </table>

    <br>

    <b>Total Marks:</b>
    <c:out value="${total}" />

    <br><br>

    <c:set var="average" value="${total / 3}" />

    <b>Average:</b>
    <c:out value="${average}" />

    <br><br>

    <b>Grade:</b>

    <c:choose>

        <c:when test="${average >= 85}">
            Grade A
        </c:when>

        <c:when test="${average >= 70}">
            Grade B
        </c:when>

        <c:when test="${average >= 50}">
            Grade C
        </c:when>

        <c:otherwise>
            Grade F
        </c:otherwise>

    </c:choose>

    <footer>
        <hr>
        Register Number: 721225ITDA14
        <br>
        Server Time: <c:out value="${serverTime}" />
    </footer>

</body>
</html>
