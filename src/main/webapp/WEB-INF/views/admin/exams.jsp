<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<html>
<head>
<title>Manage Exams</title>
<meta charset="utf-8" />

<link
	href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap"
	rel="stylesheet">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/common-style.css" />
</head>

<body>

	<!-- Sidebar -->
	<jsp:include page="/WEB-INF/views/common/admin/admin-sidebar.jsp" />

	<div class="main">

		<!-- Navbar -->
		<jsp:include page="/WEB-INF/views/common/admin/admin-navbar.jsp" />

		<div class="page-content">

			<!-- ADD EXAM FORM -->
			<div class="glass-card">
				<h3 class="section-title">Add New Exam</h3>

				<form action="${pageContext.request.contextPath}/admin/exam/add"
					method="post" class="form-grid">

					<div class="form-group">
						<input type="text" name="examName" required
							placeholder="Enter exam name">
					</div>

					<div class="form-group">
						<input type="date" name="examDate" required>
					</div>
					<div class="form-group">
						<input type="time" name="startTime" required>
					</div>

					<div class="form-group">
						<input type="number" name="duration" min="1" required
							placeholder="Minutes">
					</div>

					<div class="form-group">
						<input type="number" name="totalMarks" min="1" required
							placeholder="Marks">
					</div>

					<div class="form-group">
						<select name="yearId" required>
							<option value="">Select Year</option>
							<c:forEach var="y" items="${years}">
								<option value="${y.id}">${y.yearName}</option>
							</c:forEach>
						</select>
					</div>

					<div class="form-group">
						<select name="departmentId" required>
							<option value="">Select Department</option>
							<c:forEach var="d" items="${departments}">
								<option value="${d.id}">${d.name}</option>
							</c:forEach>
						</select>
					</div>

					<div style="grid-column: span 2; text-align: left;">
						<button class="btn add-btn" type="submit">Add</button>
					</div>

				</form>
			</div>

			<!-- FILTER BAR -->
			<div class="filter-bar">
				<input type="text" id="searchInput" placeholder="Search exam..."
					oninput="applyFilters()" /> <select id="filterYear"
					onchange="applyFilters()">
					<option value="">All Years</option>
					<c:forEach var="y" items="${years}">
						<option value="${y.yearName}">${y.yearName}</option>
					</c:forEach>
				</select> <select id="filterDept" onchange="applyFilters()">
					<option value="">All Departments</option>
					<c:forEach var="d" items="${departments}">
						<option value="${d.name}">${d.name}</option>
					</c:forEach>
				</select>

				<button class="btn clear-btn" onclick="clearFilters()">Clear</button>
			</div>

			<!-- EXAM TABLE -->
			<div class="glass-card">
				<table id="examsTable">
					<thead>
						<tr>
							<th>ID</th>
							<th>Exam Name</th>
							<th>Time</th>
							<th>Date</th>
							
							<th>Duration</th>
							
							<th>Marks</th>
							<th>Year</th>
							<th>Depart.</th>
							<th>Action</th>
						</tr>
					</thead>

					<tbody>
						<c:forEach var="e" items="${exams}" varStatus="i">
							<tr>
								<td>${i.index + 1}</td>
								<td class="col-name">${e.examName}</td>
								<td>${e.startTime}</td>
								<td>${e.examDate}</td>
								
								<td>${e.duration}</td>
								<td>${e.totalMarks}</td>
								<td class="col-year">${e.year.yearName}</td>
								<td class="col-dept">${e.department.name}</td>

								<td>
									<!-- Edit -->
									<button class="btn edit-btn"
    onclick="openEdit(
        ${e.id},
        '${e.examName}',
        '${e.examDate}',
        ${e.duration},
        ${e.totalMarks},
        ${e.year.id},
        ${e.department.id},
        '${e.startTime}'
    )">
    Edit
</button>
										</button> <!-- Delete --> <a
									href="${pageContext.request.contextPath}/admin/exam/delete/${e.id}"
									onclick="return confirm('Delete this exam?');">
										<button class="btn del-btn" type="button">Delete</button>
								</a> <!-- ADD QUESTION BUTTON --> <a
									href="${pageContext.request.contextPath}/admin/exam/${e.id}/questions">
										<button class="btn add-btn" type="button"
											style="margin-top: 6px;">Add Questions</button>
								</a>
								</td>

							</tr>
						</c:forEach>
					</tbody>

				</table>

			</div>

			<footer>Admin Dashboard | All Rights Reserved</footer>


			<!-- EDIT MODAL -->
			<div id="examModal" class="modal">
				<div class="modal-content">
					<h3>Edit Exam</h3>

					<form id="examForm"
						action="${pageContext.request.contextPath}/admin/exam/edit"
						method="post">

						<input type="hidden" name="id" id="examId" /> <label>Exam
							Name</label> <input id="examName" name="examName" required /> <label>Date</label>
						<input type="date" id="examDate" name="examDate" required /> <label>Start
							Time</label> <input type="time" id="examStartTime" name="startTime"
							required /> <label>Duration</label> <input type="number"
							id="examDuration" name="duration" required /> <label>Total
							Marks</label> <input type="number" id="examMarks" name="totalMarks"
							required /> <label>Year</label> <select id="examYear"
							name="yearId" required>
							<c:forEach var="y" items="${years}">
								<option value="${y.id}">${y.yearName}</option>
							</c:forEach>
						</select> <label>Department</label> <select id="examDept"
							name="departmentId" required>
							<c:forEach var="d" items="${departments}">
								<option value="${d.id}">${d.name}</option>
							</c:forEach>
						</select>

						<button class="btn add-btn" type="submit">Save</button>
						<button class="btn clear-btn" type="button" onclick="closeModal()">Cancel</button>
					</form>

				</div>

			</div>

			<script>
function openEdit(id, name, date, duration, marks, year, dept, startTime) {
    examModal.style.display = "flex";
    examId.value = id;
    examName.value = name;
    examDate.value = date;
    examDuration.value = duration;
    examMarks.value = marks;
    examYear.value = year;
    examDept.value = dept;
    examStartTime.value = startTime;
}


function closeModal() {
    examModal.style.display = "none";
}

function toggleOptions() {
    const t = document.getElementById("questionType").value;
    document.getElementById("mcqOptions").style.display = t === "MCQ" ? "block" : "none";
}

function applyFilters() {
    const search = searchInput.value.toLowerCase();
    const fy = filterYear.value.toLowerCase();
    const fd = filterDept.value.toLowerCase();

    document.querySelectorAll("#examsTable tbody tr").forEach(row => {
        const n = row.querySelector(".col-name").innerText.toLowerCase();
        const y = row.querySelector(".col-year").innerText.toLowerCase();
        const d = row.querySelector(".col-dept").innerText.toLowerCase();

        row.style.display =
            (!search || n.includes(search)) &&
            (!fy || y === fy) &&
            (!fd || d === fd)
            ? "" : "none";
    });
}

function clearFilters() {
    searchInput.value = "";
    filterYear.value = "";
    filterDept.value = "";
    applyFilters();
}
</script>
</body>
</html>
