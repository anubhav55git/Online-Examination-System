<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<html>
<head>
<title>Manage Departments</title>
<meta charset="utf-8" />

<!-- Fonts -->
<link
	href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap"
	rel="stylesheet">

<!-- Common Standardized CSS -->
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

		<!-- PAGE CONTENT -->
		<div class="page-content">

			

			<!-- ADD NEW -->
			<div class="glass-card">
				<h3 class="section-title">Add New Department</h3>

				<form
					action="${pageContext.request.contextPath}/admin/department/add"
					method="post" class="form-grid">

					<input type="text" name="name" placeholder="Department Name"
						required>

					<button type="submit" class="btn add-btn" style="width: 15%;">Add
					</button>
				</form>
			</div>

			<!-- TABLE -->
			<div class="glass-card">
				<h3 class="section-title">All Departments</h3>

				<table>
					<thead>
						<tr>
							<th>ID</th>
							<th>Department Name</th>
							<th>Actions</th>
						</tr>
					</thead>

					<tbody>
						<c:forEach var="d" items="${departments}" varStatus="i">
							<tr>
								<td>${i.index + 1}</td>
								<td>${d.name}</td>

								<td>
									<button type="button" class="btn edit-btn"
										onclick="openEdit(${d.id}, '${d.name}')">Edit</button> <a
									href="${pageContext.request.contextPath}/admin/department/delete/${d.id}">
										<button class="btn del-btn" type="button">Delete</button>
								</a>
								</td>
							</tr>
						</c:forEach>
					</tbody>
				</table>
			</div>

		</div>

		<footer>Admin Dashboard | All Rights Reserved</footer>
	</div>

	<!-- EDIT MODAL -->
	<div id="editModal" class="modal">
		<div class="modal-content">

			<h3 class="section-title">Edit Department</h3>

			<form
				action="${pageContext.request.contextPath}/admin/department/edit"
				method="post">

				<input type="hidden" name="id" id="edit_id"> <input
					type="text" name="name" id="edit_name"
					placeholder="Department Name" required>

				<button type="submit" class="btn add-btn">Save</button>
				<button type="button" class="btn clear-btn" onclick="closeModal()">Cancel</button>
			</form>

		</div>
	</div>

	<script>
function openEdit(id, name){
    document.getElementById("edit_id").value = id;
    document.getElementById("edit_name").value = name;
    document.getElementById("editModal").style.display = "flex";
}

function closeModal(){
    document.getElementById("editModal").style.display = "none";
}
</script>

</body>
</html>
