<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8" />
<title>User Dashboard</title>
<meta name="viewport" content="width=device-width, initial-scale=1" />

<!-- Fonts -->
<link
	href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap"
	rel="stylesheet" />

<!-- Global Common CSS -->
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/common-style.css" />

<!-- Chart.js -->
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<style>
/* ==========================================
   HYBRID DASHBOARD — STYLES
   (Matches Admin + User Theme)
========================================== */




/* ========== WELCOME ========== */
.welcome {
	background: linear-gradient(180deg, rgba(255, 255, 255, 0.55),
		rgba(255, 255, 255, 0.45));
	padding: 20px;
	border-radius: 16px;
	backdrop-filter: blur(10px);
	box-shadow: var(--shadow);
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-bottom: 25px;
}

.avatar {
	width: 70px;
	height: 70px;
	background: var(--gradient);
	border-radius: 14px;
	display: flex;
	align-items: center;
	justify-content: center;
	color: #fff;
	font-size: 26px;
	font-weight: 700;
}

/* ========== SUMMARY CARDS ========== */
.summary-grid {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
	gap: 18px;
}

.summary-card {
	padding: 18px;
	border-radius: 16px;
	box-shadow: var(--shadow);
	color: #fff;
	transition: .25s;
}

.summary-card:hover {
	transform: translateY(-6px);
}

.sc-title {
	font-size: 13px;
	opacity: .9;
}

.sc-value {
	font-size: 34px;
	font-weight: 800;
	margin-top: 5px;
}

.sc-purple {
	background: linear-gradient(135deg, #6a11cb, #2575fc);
}

.sc-green {
	background: linear-gradient(135deg, #43cea2, #185a9d);
}

.sc-yellow {
	background: linear-gradient(135deg, #f7971e, #ffd200);
	color: #222;
}

/* ========== GLASS SECTIONS ========== */
.glass {
	background: var(--glass);
	padding: 18px;
	border-radius: 14px;
	box-shadow: var(--shadow);
	backdrop-filter: blur(10px);
}

/* ========== GRID LAYOUT ========== */
.content-grid {
	margin-top: 20px;
	display: grid;
	grid-template-columns: 1fr 380px;
	gap: 22px;
}

/* ========== PERFORMANCE LIST ========== */
.metric-row {
	padding: 10px;
	background: rgba(255, 255, 255, 0.55);
	border-radius: 10px;
	display: flex;
	justify-content: space-between;
}

/* ========== CHART ========== */
.chart-card {
	background: #fff;
	border-radius: 16px;
	padding: 12px;
	height: 280px;
	box-shadow: var(--shadow);
}

/* ========== QUICK ACTIONS ========== */
.quick-actions {
	margin-top: 18px;
	display: flex;
	gap: 12px;
	flex-wrap: wrap;
}

.btn {
	padding: 10px 16px;
	border-radius: 10px;
	border: none;
	font-weight: 600;
	cursor: pointer;
}

.btn-primary {
	background: var(--gradient);
	color: #fff;
}

.btn-outline {
	background: transparent;
	border: 1px solid #d0d7e2;
}

/* RESPONSIVE */
@media ( max-width : 880px) {
	.main {
		margin-left: 0;
		padding: 18px;
	}
	.content-grid {
		grid-template-columns: 1fr;
	}
}
</style>
</head>

<body>

	<!-- SIDEBAR -->
	<jsp:include page="/WEB-INF/views/common/user/sidebar.jsp" />

	<div class="main">

		<!-- NAVBAR -->
		<jsp:include page="/WEB-INF/views/common/user/navbar.jsp" />

		<!-- WELCOME -->
		<div class="welcome">
			<div style="display: flex; gap: 12px; align-items: center;">
				<div class="avatar">${fn:substring(student.name,0,1)}</div>
				<div>
					<h2 style="margin: 0;">Welcome back, ${student.name}</h2>
					<p style="color: var(--muted); margin: 0;">
						<c:choose>
							<c:when test="${not empty upcomingExams}">You have ${fn:length(upcomingExams)} upcoming exam(s).</c:when>
							<c:otherwise>No upcoming exams.</c:otherwise>
						</c:choose>
					</p>
				</div>
			</div>
		</div>

		<!-- SUMMARY CARDS -->
		<div class="summary-grid">

			<div class="summary-card sc-purple">
				<div class="sc-title">Completed Exams</div>
				<div class="sc-value">${completedCount != null ? completedCount : 6}</div>
			</div>

			<div class="summary-card sc-green">
				<div class="sc-title">Average Score</div>
				<div class="sc-value">${avgScore != null ? avgScore : '88'}%</div>
			</div>

			<div class="summary-card sc-yellow">
				<div class="sc-title">Rank</div>
				<div class="sc-value">${rank != null ? rank : 12}</div>
			</div>

		</div>

		<!-- MAIN GRID -->
		<div class="content-grid">

			<!-- LEFT SIDE -->
			<div>

				<!-- PERFORMANCE -->
				<div class="glass">
					<h3>Weekly Performance</h3>

					<div class="metric-row">
						<span>Accuracy</span> <strong>${performanceAccuracy != null ? performanceAccuracy : '89%'}</strong>
					</div>
					<div class="metric-row">
						<span>Speed</span> <strong>${performanceSpeed != null ? performanceSpeed : 'Good'}</strong>
					</div>
					<div class="metric-row">
						<span>Rank Change</span> <strong>${rankChange != null ? rankChange : '+3'}</strong>
					</div>
				</div>

				

				<!-- UPCOMING EXAMS -->
				<div class="table-card">

					<h3 style="padding: 12px 14px; margin: 0; background: #fff;">Upcoming
						Exams</h3>

					<table>
						<thead>
							<tr>
								<th>Exam</th>
								<th>Date</th>
								<th>Time</th>
								<th>Action</th>
							</tr>
						</thead>

						<tbody>
							<c:choose>

								<c:when test="${not empty upcomingExams}">
									<c:forEach var="e" items="${upcomingExams}">
										<tr>
											<td>${e.examName}</td>
											<td>${e.examDate}</td>
											<td>${e.examTime}</td>
											<td><a
												href="${pageContext.request.contextPath}/user/exam/${e.id}"
												style="color: var(--accent-2); font-weight: 600;">Start</a>
											</td>
										</tr>
									</c:forEach>
								</c:when>



							</c:choose>
						</tbody>
					</table>

				</div>



			</div>

			<!-- RIGHT SIDE -->
			<div>

				<div class="glass">
					<h3>Profile</h3>
					<div style="display: flex; gap: 12px; align-items: center;">
						<div class="avatar">${fn:substring(student.name,0,1)}</div>
						<div>
							<strong>${student.name}</strong><br> <span
								style="color: var(--muted); font-size: 13px;">${student.email}</span><br>
								<span
								style="color: var(--muted); font-size: 13px;">${student.department.name}</span><br>
								<span
								style="color: var(--muted); font-size: 13px;">${student.year.yearName}</span>
						</div>
					</div>

					
				</div>
				
            <!-- SCORE CHART -->
				<div class="glass" style="margin-top: 20px;">
					<h3>Score Trend</h3>
					<div class="chart-card">
						<canvas id="scoreChart"></canvas>
					</div>
				</div>
			</div>

		</div>

		<footer
			style="margin-top: 22px; text-align: center; color: var(--muted); font-size: 13px;">
			User Dashboard | All Rights Reserved </footer>

	</div>


	<!-- CHART SCRIPT -->
	<script>
    const labels = [
        <c:choose>
            <c:when test="${not empty scoreLabels}">
            <c:forEach var="x" items="${scoreLabels}">"${x}",</c:forEach>
            </c:when>
            <c:otherwise>"Week 1","Week 2","Week 3","Week 4","Week 5"</c:otherwise>
        </c:choose>
    ];

    const dataPoints = [
        <c:choose>
            <c:when test="${not empty scoreValues}">
            <c:forEach var="y" items="${scoreValues}">${y},</c:forEach>
            </c:when>
            <c:otherwise>78,85,92,88,90</c:otherwise>
        </c:choose>
    ];

    new Chart(document.getElementById('scoreChart'), {
        type: 'line',
        data: {
            labels: labels,
            datasets: [{
                data: dataPoints,
                borderColor: "#2575fc",
                backgroundColor: "rgba(37,117,252,0.12)",
                borderWidth: 2,
                tension: .28,
                fill: true,
                pointRadius: 4,
                pointBackgroundColor: "#fff",
                pointBorderColor: "#2575fc"
            }]
        },
        options: { responsive: true, maintainAspectRatio: false }
    });
</script>

</body>
</html>
