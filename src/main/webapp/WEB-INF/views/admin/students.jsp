<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<html>
<head>
<title>Manage Students</title>
<meta charset="utf-8" />

<link
	href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap"
	rel="stylesheet">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/common-style.css" />
</head>

<body>

	<!-- SIDEBAR -->
	<jsp:include page="/WEB-INF/views/common/admin/admin-sidebar.jsp" />

	<!-- MAIN AREA -->
	<div class="main">

		<!-- NAVBAR -->
		<jsp:include page="/WEB-INF/views/common/admin/admin-navbar.jsp" />

		
			

			<!-- ADD NEW STUDENT -->
			<div class="glass-card">
				<h3 class="section-title">Add New Student</h3>

				<form action="${pageContext.request.contextPath}/admin/student/add"
					method="post" class="form-grid">

					<input type="text" name="name" placeholder="Full Name" required>
					<input type="email" name="email" placeholder="Email" required>
					<input type="password" name="password" placeholder="Password"
						required> <select name="yearId" required>
						<option value="">Select Year</option>
						<c:forEach var="y" items="${years}">
							<option value="${y.id}">${y.yearName}</option>
						</c:forEach>
					</select> <select name="departmentId" required>
						<option value="">Select Department</option>
						<c:forEach var="d" items="${departments}">
							<option value="${d.id}">${d.name}</option>
						</c:forEach>
					</select>

					<button type="submit" class="btn add-btn">Add Student</button>
				</form>
			</div>

			<!-- FILTER BAR -->
			<div class="filter-bar">

				<select id="filterYear" onchange="filterStudents()">
					<option value="">Search by Year</option>
					<c:forEach var="y" items="${years}">
						<option value="${y.yearName}">${y.yearName}</option>
					</c:forEach>
				</select> <select id="filterDept" onchange="filterStudents()">
					<option value="">Seacrh by Department</option>
					<c:forEach var="d" items="${departments}">
						<option value="${d.name}">${d.name}</option>
					</c:forEach>
				</select> <input type="text" id="searchInput" onkeyup="filterStudents()"
					placeholder="Search by name or email...">
			</div>

			<!-- STUDENT TABLE -->
			<div class="glass-card">

				<table id="studentsTable">
					<thead>
						<tr>
							<th>ID</th>
							<th>Name</th>
							<th>Email</th>
							<th>Year</th>
							<th>Department</th>
							<th>Actions</th>
						</tr>
					</thead>

					<tbody>
						<c:forEach var="s" items="${students}" varStatus="i">
							<tr>
								<td>${i.index + 1}</td>
								<td>${s.name}</td>
								<td>${s.email}</td>
								<td>${s.year.yearName}</td>
								<td>${s.department.name}</td>

								<td>
									<button class="btn edit-btn"
										onclick="openEdit(
                                            ${s.id},
                                            '${fn:escapeXml(s.name)}',
                                            '${fn:escapeXml(s.email)}',
                                            '${fn:escapeXml(s.password)}',
                                            ${s.year.id},
                                            ${s.department.id}
                                        )">Edit</button>

									<a
									href="${pageContext.request.contextPath}/admin/student/delete/${s.id}">
										<button class="btn del-btn" type="button">Delete</button>
								</a>
								</td>
							</tr>
						</c:forEach>
					</tbody>
				</table>
			</div>
<footer>Admin Dashboard | All Rights Reserved</footer>
		</div>

	</div>


	<!-- MODAL -->
	<div id="editModal" class="modal">
		<div class="modal-content">

			<h3 class="section-title">Edit Student</h3>

			<form action="${pageContext.request.contextPath}/admin/student/edit"
				method="post">

				<input type="hidden" name="id" id="edit_id"> <input
					type="text" name="name" id="edit_name" required> <input
					type="email" name="email" id="edit_email" required> <input
					type="password" name="password" id="edit_password" required>

				<select name="yearId" id="edit_year">
					<c:forEach var="y" items="${years}">
						<option value="${y.id}">${y.yearName}</option>
					</c:forEach>
				</select> <select name="departmentId" id="edit_department">
					<c:forEach var="d" items="${departments}">
						<option value="${d.id}">${d.name}</option>
					</c:forEach>
				</select>

				<button class="btn add-btn"  type="submit">Save</button>
				<button type="button" class="btn clear-btn" onclick="closeModal()">Cancel</button>

			</form>

		</div>
	</div>

	<script>
function openEdit(id,name,email,pass,year,dept){
    document.getElementById("edit_id").value=id;
    document.getElementById("edit_name").value=name;
    document.getElementById("edit_email").value=email;
    document.getElementById("edit_password").value=pass;
    document.getElementById("edit_year").value=year;
    document.getElementById("edit_department").value=dept;
    document.getElementById("editModal").style.display="flex";
}

function closeModal(){
    document.getElementById("editModal").style.display="none";
}

function filterStudents(){
    const year=document.getElementById("filterYear").value.toLowerCase();
    const dept=document.getElementById("filterDept").value.toLowerCase();
    const text=document.getElementById("searchInput").value.toLowerCase();

    document.querySelectorAll("#studentsTable tbody tr").forEach(row=>{
        const name=row.cells[1].innerText.toLowerCase();
        const email=row.cells[2].innerText.toLowerCase();
        const y=row.cells[3].innerText.toLowerCase();
        const d=row.cells[4].innerText.toLowerCase();

        row.style.display =
            (!year || y===year) &&
            (!dept || d===dept) &&
            (!text || name.includes(text) || email.includes(text))
            ? "" : "none";
    });
}
</script>

</body>
</html>
