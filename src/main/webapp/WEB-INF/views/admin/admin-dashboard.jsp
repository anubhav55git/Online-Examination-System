<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8" />
<title>Admin Dashboard</title>
<meta name="viewport" content="width=device-width, initial-scale=1" />

<!-- Fonts -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">

<!-- Global Common CSS -->
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/common-style.css" />

<!-- Chart.js -->
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<style>
/* ===================================================================
   ADMIN DASHBOARD — MINIMAL PAGE-SPECIFIC
===================================================================*/

/* Welcome Box */
.welcome-box {
	background: linear-gradient(135deg, rgba(106,17,203,0.10), rgba(37,117,252,0.10));
	padding: 25px;
	border-radius: 14px;
	margin-bottom: 25px;
	box-shadow: var(--shadow-sm);
	border-left: 5px solid var(--primary-1);
	backdrop-filter: blur(8px);
}
.welcome-box h2 { font-size: 26px; font-weight: 700; color: var(--primary-1); }
.welcome-box p { color: #555; margin-top: 5px; }

/* Summary Cards */
.card-container {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
	gap: 20px;
}
.card {
	padding: 20px; border-radius: var(--radius); min-height: 110px;
	color: #fff; display: flex; flex-direction: column; justify-content: center;
	box-shadow: var(--shadow); cursor: pointer; transition: 0.25s ease;
}
.card:hover { transform: translateY(-6px); opacity: 0.95; }
.card h3 { margin: 0; font-size: 34px; font-weight: 700; }
.card p { margin: 6px 0 0; font-size: 15px; }

.card.students { background: linear-gradient(135deg,#6a11cb,#2575fc); }
.card.departments { background: linear-gradient(135deg,#43cea2,#185a9d); }
.card.years { background: linear-gradient(135deg,#f7971e,#ffd200); color:#222; }
.card.questions { background: linear-gradient(135deg,#ff5f6d,#ffc371); }
.card.exams { background: linear-gradient(135deg,#7f00ff,#e100ff); }

/* 2 Column Layout */
.grid-main {
	display: grid;
	grid-template-columns: 1fr 380px;
	gap: 22px;
	margin-top: 25px;
}
@media(max-width:1100px) { .grid-main { grid-template-columns: 1fr; } }

/* Glass Container */
.glass {
	background: rgba(255,255,255,0.58);
	backdrop-filter: blur(8px);
	padding: 16px;
	border-radius: var(--radius);
	box-shadow: var(--shadow);
}

/* Chart Cards */
.chart-card, .bar-card {
	background: #fff; padding: 10px; border-radius: var(--radius);
}
.chart-card { height: 300px; }
.bar-card { height: 250px; }

/* System Health */
.health-grid {
	display: grid; grid-template-columns: repeat(2,1fr);
	gap: 10px; margin-top: 10px;
}
.health-item {
	background: rgba(255,255,255,0.7);
	text-align: center; padding: 12px; border-radius: 8px;
}
</style>

</head>
<body>

<!-- Sidebar -->
<jsp:include page="/WEB-INF/views/common/admin/admin-sidebar.jsp" />

<div class="main">

	<!-- Navbar -->
	<jsp:include page="/WEB-INF/views/common/admin/admin-navbar.jsp" />

	<div class="page-content">

		<!-- Welcome -->
		<div class="welcome-box">
			<h2>Dashboard Overview</h2>
			<p>A unified view of your platform with key metrics and insights.</p>
		</div>

		<!-- Summary Cards -->
		<div class="card-container">
			<div class="card students" onclick="location.href='${pageContext.request.contextPath}/admin/students'">
				<h3>${fn:length(students)}</h3>
				<p>Students</p>
			</div>
			<div class="card departments" onclick="location.href='${pageContext.request.contextPath}/admin/departments'">
				<h3>${fn:length(departments)}</h3>
				<p>Departments</p>
			</div>
			<div class="card years" onclick="location.href='${pageContext.request.contextPath}/admin/years'">
				<h3>${fn:length(years)}</h3>
				<p>Years</p>
			</div>
			<div class="card questions" onclick="location.href='${pageContext.request.contextPath}/admin/questions'">
				<h3>${fn:length(questions)}</h3>
				<p>Questions</p>
			</div>
			<div class="card exams" onclick="location.href='${pageContext.request.contextPath}/admin/exams'">
				<h3>${fn:length(exams)}</h3>
				<p>Exams</p>
			</div>
		</div>

		<!-- Main Grid -->
		<div class="grid-main">

			<!-- LEFT SIDE -->
			<div>

				<!-- Analytics -->
				<div class="glass">
					<h3 class="section-title" style="margin:0; padding:12px; background:#fff;">System Analytics</h3>
					<div class="chart-card">
						<canvas id="analyticsChart"></canvas>
					</div>
				</div>

				<!-- Upcoming Exams -->
				<div class="table-card" style="margin-top:16px;">
					<h3 class="section-title" style="margin:0; padding:12px; background:#fff;">Upcoming Exams</h3>
					<table>
						<thead>
							<tr>
								<th>Exam Name</th>
								<th>Year</th>
								<th>Department</th>
								<th>Date</th>
								<th>Total Questions</th>
							</tr>
						</thead>
						<tbody>
							<c:forEach var="e" items="${upcomingExams}">
								<tr>
									<td>${e.examName}</td>
									<td>${e.year.yearName}</td>
									<td>${e.department.name}</td>
									<td>${e.examDate}</td>
									<td>${fn:length(e.questions)}</td>
								</tr>
							</c:forEach>
						</tbody>
					</table>
				</div>

			</div>

			<!-- RIGHT SIDE -->
			<div>

				<!-- System Health -->
				<div class="glass">
					<h3 class="section-title" style="margin:0; padding:12px; background:#fff;">System Health</h3>
					<div class="health-grid">
						<div class="health-item"><div>Active Sessions</div><b>${activeSessions}</b></div>
						<div class="health-item"><div>Server Uptime</div><b>${serverUptime}</b></div>
						<div class="health-item"><div>API Calls Today</div><b>${apiCalls}</b></div>
						<div class="health-item"><div>Errors</div><b style="color:#b91c1c">${errorCount}</b></div>
					</div>
				</div>

				<!-- Department Strength -->
				<div class="glass" style="margin-top:16px;">
					<h3 class="section-title" style="margin:0; padding:12px; background:#fff;">Department Strength</h3>
					<div class="bar-card">
						<canvas id="deptChart"></canvas>
					</div>
				</div>

			</div>

		</div>

	</div>

	<footer>Admin Dashboard | All Rights Reserved</footer>
</div>

<!-- Charts -->
<script>
new Chart(document.getElementById('analyticsChart'), {
	type:'line',
	data:{
		labels:[ <c:forEach var="l" items="${analyticsLabels}">"${l}",</c:forEach> ],
		datasets:[
			{label:'Exams',data:[<c:forEach var="x" items="${analyticsExams}">${x},</c:forEach>],borderColor:'#6a11cb',tension:0.3},
			{label:'Students',data:[<c:forEach var="x" items="${analyticsStudents}">${x},</c:forEach>],borderColor:'#2575fc',tension:0.3},
			{label:'Questions',data:[<c:forEach var="x" items="${analyticsQuestions}">${x},</c:forEach>],borderColor:'#43cea2',tension:0.3}
		]
	},
	options:{responsive:true,maintainAspectRatio:false}
});

new Chart(document.getElementById('deptChart'), {
	type:'bar',
	data:{
		labels:[ <c:forEach var="l" items="${deptLabels}">"${l}",</c:forEach> ],
		datasets:[{data:[<c:forEach var="n" items="${deptCounts}">${n},</c:forEach>],
		backgroundColor:['#6a11cb','#2575fc','#43cea2','#ff8a00','#7f00ff']}]
	},
	options:{responsive:true,maintainAspectRatio:false,plugins:{legend:{display:false}}}
});
</script>

</body>
</html>
