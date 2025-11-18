<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<html>
<head>
    <title>Manage Questions</title>
    <meta charset="utf-8"/>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/common-style.css"/>
   
</head>

<body>

    <!-- SIDEBAR -->
    <jsp:include page="/WEB-INF/views/common/admin/admin-sidebar.jsp" />

    <!-- MAIN -->
    <div class="main">


        <!-- NAVBAR -->
        <jsp:include page="/WEB-INF/views/common/admin/admin-navbar.jsp" />

        <!-- PAGE CONTENT -->
        <div class="page-content">
            
            <!-- ADD QUESTION -->
            <div class="glass-card">
                <h2 class="section-title">Add New Question</h2>

                <form action="${pageContext.request.contextPath}/admin/question/add" method="post" class="form-grid">

                    <input type="text" name="questionText" placeholder="Question" required>
                    <input type="text" name="optionA" placeholder="Option A" required>
                    <input type="text" name="optionB" placeholder="Option B" required>
                    <input type="text" name="optionC" placeholder="Option C" required>
                    <input type="text" name="optionD" placeholder="Option D" required>
                    <input type="text" name="correctAnswer" placeholder="Correct Answer" required>

                    <select name="yearId" required>
                        <option value="">Select Year</option>
                        <c:forEach var="y" items="${years}">
                            <option value="${y.id}">${y.yearName}</option>
                        </c:forEach>
                    </select>

                    <select name="departmentId" required>
                        <option value="">Select Department</option>
                        <c:forEach var="d" items="${departments}">
                            <option value="${d.id}">${d.name}</option>
                        </c:forEach>
                    </select>

                    <button type="submit" class="btn add-btn">Add Question</button>
                </form>

            </div>

            <!-- FILTER BAR -->
            <div class="filter-bar">
                <input type="text" id="searchText" placeholder="Search question or answer..." oninput="filterQuestions()">

                <select id="filterYear" onchange="filterQuestions()">
                    <option value="">All Years</option>
                    <c:forEach var="y" items="${years}">
                        <option value="${fn:toLowerCase(y.yearName)}">${y.yearName}</option>
                    </c:forEach>
                </select>

                <select id="filterDept" onchange="filterQuestions()">
                    <option value="">All Departments</option>
                    <c:forEach var="d" items="${departments}">
                        <option value="${fn:toLowerCase(d.name)}">${d.name}</option>
                    </c:forEach>
                </select>

                <button id="toggleAnswersBtn" class="btn clear-btn" type="button" onclick="toggleAnswers()">Hide Answers</button>

                <button class="btn clear-btn" type="button" onclick="resetFilters()">Reset</button>
            </div>

            <div class="glass-card">
                <div class="table-wrap">
                    <table id="questionTable">
                        <thead>
                            <tr>
                                <th style="width:60px">ID</th>
                                <th>Question</th>
                                <th class="answer-col">Answer</th>
                                <th>Year</th>
                                <th>Department</th>
                                <th style="width:160px">Actions</th>
                            </tr>
                        </thead>

                        <tbody>

                            <c:forEach var="q" items="${questions}" varStatus="i">
                                <tr>
                                    <td>${i.index + 1}</td>
                                    <td>${fn:escapeXml(q.questionText)}</td>
                                    <td class="answer-col">${fn:escapeXml(q.correctAnswer)}</td>
                                    <td>${q.year.yearName}</td>
                                    <td>${q.department.name}</td>

                                    <td>
                                        <button class="btn edit-btn " type="button"
                                            onclick="openEdit(
                                                ${q.id},
                                                '${fn:escapeXml(q.questionText)}',
                                                '${fn:escapeXml(q.optionA)}',
                                                '${fn:escapeXml(q.optionB)}',
                                                '${fn:escapeXml(q.optionC)}',
                                                '${fn:escapeXml(q.optionD)}',
                                                '${fn:escapeXml(q.correctAnswer)}',
                                                ${q.year.id},
                                                ${q.department.id}
                                            )">
                                            Edit
                                        </button>

                                        <a href="${pageContext.request.contextPath}/admin/question/delete/${q.id}">
                                            <button class="btn del-btn" type="button" >Delete</button>
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>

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

            <h3 class="section-title">Edit Question</h3>

            <form action="${pageContext.request.contextPath}/admin/question/edit" method="post">

                <input type="hidden" name="id" id="edit_id">

                <input type="text" id="edit_text" name="questionText" required>
                <input type="text" id="edit_a" name="optionA" required>
                <input type="text" id="edit_b" name="optionB" required>
                <input type="text" id="edit_c" name="optionC" required>
                <input type="text" id="edit_d" name="optionD" required>
                <input type="text" id="edit_ans" name="correctAnswer" required>

                <select name="yearId" id="edit_year">
                    <c:forEach var="y" items="${years}">
                        <option value="${y.id}">${y.yearName}</option>
                    </c:forEach>
                </select>

                <select name="departmentId" id="edit_dept">
                    <c:forEach var="d" items="${departments}">
                        <option value="${d.id}">${d.name}</option>
                    </c:forEach>
                </select>

                <button class="btn add-btn" type="submit">Save Changes</button>
                <button type="button" class="btn clear-btn" onclick="closeModal()">Cancel</button>
            </form>

        </div>
    </div>

<script>
/* initial state: answers are visible */
let answersHidden = false;

function openEdit(id, txt, a, b, c, d, ans, year, dept){
    document.getElementById('edit_id').value = id;
    document.getElementById('edit_text').value = txt;
    document.getElementById('edit_a').value = a;
    document.getElementById('edit_b').value = b;
    document.getElementById('edit_c').value = c;
    document.getElementById('edit_d').value = d;
    document.getElementById('edit_ans').value = ans;
    document.getElementById('edit_year').value = year;
    document.getElementById('edit_dept').value = dept;

    document.getElementById('editModal').style.display = 'flex';
}

function closeModal(){
    document.getElementById('editModal').style.display = 'none';
}

/* filter function */
function filterQuestions(){
    const text = (document.getElementById("searchText").value || "").trim().toLowerCase();
    const year = (document.getElementById("filterYear").value || "").trim().toLowerCase();
    const dept = (document.getElementById("filterDept").value || "").trim().toLowerCase();

    document.querySelectorAll("#questionTable tbody tr").forEach(row=>{
        const q = (row.cells[1].innerText || "").toLowerCase();
        const ans = (row.cells[2].innerText || "").toLowerCase();
        const y = (row.cells[3].innerText || "").toLowerCase();
        const d = (row.cells[4].innerText || "").toLowerCase();

        const matchesText = text === "" || q.includes(text) || ans.includes(text);
        const matchesYear = year === "" || y === year;
        const matchesDept = dept === "" || d === dept;

        row.style.display = (matchesText && matchesYear && matchesDept) ? "" : "none";
    });
}

/* toggle answers column visibility and update button text */
function toggleAnswers(){
    answersHidden = !answersHidden;
    // header cells
    document.querySelectorAll("#questionTable thead th.answer-col").forEach(th=>{
        th.style.display = answersHidden ? "none" : "";
    });
    // body cells
    document.querySelectorAll("#questionTable tbody td.answer-col").forEach(td=>{
        td.style.display = answersHidden ? "none" : "";
    });

    const btn = document.getElementById("toggleAnswersBtn");
    btn.textContent = answersHidden ? "Show Answers" : "Hide Answers";
}

/* reset filters */
function resetFilters(){
    document.getElementById("searchText").value = "";
    document.getElementById("filterYear").selectedIndex = 0;
    document.getElementById("filterDept").selectedIndex = 0;
    filterQuestions();
}

/* initialize: ensure answer column visible and button label correct */
(function init(){
    // normalize option values for year & dept from server side were set lowercase already
    // ensure answers visible on initial load
    answersHidden = false;
    toggleAnswers(); // toggles to hidden
    toggleAnswers(); // toggles back to visible and sets button text properly

    // optional: filter on page load if there are preset selects/inputs
    filterQuestions();
})();
</script>

</body>
</html>
