<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<html>
<head>
    <title>Manage Exam Questions</title>
    <meta charset="utf-8"/>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/common-style.css"/>
  <style>
/* =========================================================================
   TABLE
=========================================================================== */
table {
	width: 100%;
	border-collapse: collapse;
	background: #fff;
	border-radius: var(--radius);
	overflow: hidden;
	box-shadow: var(--shadow);
}

thead {
	background: var(--gradient);
	color: #fff;
}

th, td {
	padding: 14px;
	font-size: 14px;
	border-bottom: 1px solid #eee;
	text-align: left;
}

tr:hover {
	background: rgba(37, 117, 252, 0.07);
}

/* =========================================================================
   RESPONSIVE
=========================================================================== */
@media ( max-width : 768px) {
	.sidebar {
		left: -220px;
	}
	.main {
		margin-left: 0;
		width: 100%;
	}
	.filter-bar {
		flex-direction: column;
	}
}
</style>
</head>

<body>

    <!-- SIDEBAR -->
    <jsp:include page="/WEB-INF/views/common/admin/admin-sidebar.jsp"/>

    <!-- MAIN -->
    <div class="main">

        <!-- NAVBAR -->
        <jsp:include page="/WEB-INF/views/common/admin/admin-navbar.jsp"/>

        <!-- PAGE CONTENT -->
        <div class="page-content">

<div class="welcome-box">
                 <h2 class="page-title">Manage Questions For Exams</h2>
                    <p class="page-sub">
                        Exam: <strong style="color:#2575fc">${exam.examName}</strong> |
                        Year: ${exam.year.yearName} |
                        Dept: ${exam.department.name}
                    </p>
                 
            </div>
            
            
            <!-- AVAILABLE QUESTIONS -->
            <div class="glass-card">

                <h3 class="section-title">Available Questions</h3>

                <div class="filter-bar">
                    <input type="text" id="searchInput"
                           placeholder="Search question..."
                           onkeyup="filterAvailable()">
                </div>

                <form id="addForm"
                      method="post"
                      action="${pageContext.request.contextPath}/admin/exam/${exam.id}/add-questions">

                    <div class="table-wrap" style="max-height:420px;overflow-y:auto;">
                        <table id="availableTable">
                            <thead>
                                <tr>
                                    <th>Select</th>
                                    <th>Question</th>
                                </tr>
                            </thead>

                            <tbody>
                                <c:forEach var="q" items="${allQuestions}">
                                    <c:set var="isAssigned" value="false"/>

                                    <c:forEach var="aq" items="${assignedQuestions}">
                                        <c:if test="${aq.id == q.id}">
                                            <c:set var="isAssigned" value="true"/>
                                        </c:if>
                                    </c:forEach>

                                    <c:if test="${!isAssigned}">
                                        <tr>
                                            <td>
                                                <label class="custom-checkbox">
                                                    <input type="checkbox" name="questionIds" value="${q.id}">
                                                    
                                                </label>
                                            </td>

                                            <td class="question-text">${fn:escapeXml(q.questionText)}</td>
                                        </tr>
                                    </c:if>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>

                    <button class="btn add-btn" type="submit" style="margin-top:10px;">
                        Add Selected
                    </button>

                </form>

            </div>

            <!-- ASSIGNED QUESTIONS -->
            <div class="glass-card">

                <h3 class="section-title">Assigned Questions</h3>

                <div class="table-wrap" style="max-height:420px;overflow-y:auto;">

                    <table>
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Question</th>
                                <th>Actions</th>
                            </tr>
                        </thead>

                        <tbody>
                            <c:forEach var="aq" items="${assignedQuestions}" varStatus="i">
                                <tr>
                                    <td>${i.index + 1}</td>
                                    <td class="question-text">${fn:escapeXml(aq.questionText)}</td>

                                    <td>
                                        <button class="btn edit-btn"
                                                type="button"
                                                data-id="${aq.id}"
                                                data-question="${fn:escapeXml(aq.questionText)}"
                                                onclick="openEditModal(this)">
                                            Edit
                                        </button>

                                        <a href="${pageContext.request.contextPath}/admin/exam/${exam.id}/remove-question/${aq.id}">
                                            <button class="btn del-btn" type="button">Delete</button>
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>

                            <c:if test="${empty assignedQuestions}">
                                <tr><td colspan="3" style="text-align:center;">No questions assigned.</td></tr>
                            </c:if>
                        </tbody>
                    </table>

                </div>

            </div>

        </div>

        <footer>Admin Dashboard | All Rights Reserved</footer>

    </div>

    <!-- EDIT MODAL -->
    <div id="editModal" class="modal">
        <div class="modal-content">

            <h3>Edit Question</h3>

            <form method="post"
                  action="${pageContext.request.contextPath}/admin/exam/question/edit">

                <input type="hidden" name="questionId" id="editQuestionId">
                <input type="hidden" name="examId" value="${exam.id}">

                <textarea name="questionText"
                          id="editQuestionText"
                          class="modal-textarea"
                          required></textarea>

                <button class="btn add-btn" type="submit">Save</button>
                <button class="btn clear-btn" type="button" onclick="closeEditModal()">Cancel</button>
            </form>

        </div>
    </div>


<script>
function filterAvailable(){
    const v = document.getElementById('searchInput').value.toLowerCase();

    document.querySelectorAll('#availableTable tbody tr').forEach(r => {
        const t = r.querySelector('.question-text').innerText.toLowerCase();
        r.style.display = t.includes(v) ? '' : 'none';
    });
}

function openEditModal(btn){
    document.getElementById('editQuestionId').value = btn.dataset.id;
    document.getElementById('editQuestionText').value = btn.dataset.question;
    document.getElementById('editModal').style.display = 'flex';
}

function closeEditModal(){
    document.getElementById('editModal').style.display = 'none';
}

document.getElementById('editModal').addEventListener("click", function(e){
    if(e.target === this){ closeEditModal(); }
});
</script>

</body>
</html>
