<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<html>
<head>
    <title>Students Results</title>
    <meta charset="utf-8"/>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/common-style.css"/>

   
</head>

<body>

    <!-- SIDEBAR -->
    <jsp:include page="/WEB-INF/views/common/admin/admin-sidebar.jsp" />

    <!-- MAIN AREA -->
    <div class="main">

        <!-- NAVBAR -->
        <jsp:include page="/WEB-INF/views/common/admin/admin-navbar.jsp" />

        <!-- CONTENT -->
        <div class="page-content">

            

            <div class="glass-card">

                <!-- FILTER FORM -->
                <form method="get" id="filterForm" class="filter-bar">

                    <input type="text" name="studentName"
                           placeholder="Student Name"
                           value="${fn:escapeXml(studentName)}"
                           onkeypress="submitOnEnter(event)"
                    />

                    <input type="text" name="examName"
                           placeholder="Exam Name"
                           value="${fn:escapeXml(examName)}"
                           onkeypress="submitOnEnter(event)"
                    />

                    <select name="yearId" onchange="document.getElementById('filterForm').submit()">
                        <option value="">All Years</option>
                        <c:forEach var="y" items="${years}">
                            <option value="${y.id}" ${yearId == y.id ? "selected" : ""}>
                                ${y.yearName}
                            </option>
                        </c:forEach>
                    </select>

                    <select name="departmentId" onchange="document.getElementById('filterForm').submit()">
                        <option value="">All Departments</option>
                        <c:forEach var="d" items="${departments}">
                            <option value="${d.id}" ${departmentId == d.id ? "selected" : ""}>
                                ${d.name}
                            </option>
                        </c:forEach>
                    </select>

                    <input type="date" name="dateFrom"
                           value="${dateFrom}"
                           onchange="document.getElementById('filterForm').submit()"
                    />

                    <input type="date" name="dateTo"
                           value="${dateTo}"
                           onchange="document.getElementById('filterForm').submit()"
                    />

                    <button type="submit" class="btn add-btn">Search</button>

                    <a href="${pageContext.request.contextPath}/admin/results"
                       class="btn clear-btn">Reset</a>

                </form>

                <!-- TABLE -->
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Student Name</th>
                            <th>Exam Name</th>
                            <th>Correct</th>
                            <th>Attempted</th>
                            <th>Total</th>
                            <th>Marks</th>
                            <th>Time (sec)</th>
                            <th>Submitted</th>
                        </tr>
                    </thead>

                    <tbody>
                        <c:forEach var="r" items="${results}" varStatus="i">
                            <tr>
                                <td>${i.index + 1}</td>
                                <td>${r.student.name}</td>
                                <td>${r.exam.examName}</td>
                                <td>${r.correct}</td>
                                <td>${r.attempted}</td>
                                <td>${r.totalQuestions}</td>
                                <td>${r.obtainedMarks}/${r.totalMarks}</td>
                                <td>${r.timeTakenSeconds}</td>
                                <td>
                                    <fmt:formatDate value="${r.convertedDate}" pattern="dd MMM yyyy HH:mm"/>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>

                </table>

            </div>

        </div>

        <footer>Admin Dashboard | All Rights Reserved</footer>
    </div>


<script>
function submitOnEnter(event){
    if(event.key === "Enter"){
        document.getElementById("filterForm").submit();
    }
}
</script>

</body>
</html>
