<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8" />
<title>Available Exams</title>

<!-- Fonts & Styles -->
<link
	href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap"
	rel="stylesheet" />
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/common-style.css" />

<style>
/* Status badges */
.status-label {
	display: inline-block;
	padding: 6px 10px;
	border-radius: 999px;
	font-size: 13px;
	font-weight: 600;
}

.status-live {
	background: rgba(0, 200, 0, 0.12);
	color: #0f8a0f;
}

.status-upcoming {
	background: rgba(37, 117, 252, 0.12);
	color: #2565f5;
}

.status-ended {
	background: rgba(200, 0, 0, 0.12);
	color: #d32727;
}

.btn.disabled-btn {
	background: #ccc;
	color: #666;
	cursor: not-allowed;
	border: none;
}

/* Modal styles */
.modal-overlay {
	position: fixed;
	inset: 0;
	background: rgba(0, 0, 0, 0.55);
	display: none;
	justify-content: center;
	align-items: center;
	z-index: 999;
	padding: 18px;
}

.modal-content {
	background: rgba(255, 255, 255, 0.95);
	backdrop-filter: blur(12px);
	padding: 32px;
	border-radius: 14px;
	max-width: 600px;
	width: 100%;
	box-shadow: 0 18px 40px rgba(15, 23, 42, 0.25);
	font-size: 15px;
}

.exam-info-box {
	background: rgba(255, 255, 255, 0.8);
	padding: 16px 20px;
	border-radius: 12px;
	border: 1px solid rgba(0, 0, 0, 0.08);
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(160px, 1fr));
	gap: 12px;
	margin-bottom: 20px;
}
</style>
</head>
<body>

	<!-- SIDEBAR -->
	<jsp:include page="/WEB-INF/views/common/user/sidebar.jsp" />

	<div class="main">

		<!-- NAVBAR -->
		<jsp:include page="/WEB-INF/views/common/user/navbar.jsp" />

		<div class="page-content">
			<div class="glass-card">

				<h2 class="page-title">Available Exams</h2>

				<!-- Flash error -->
				<c:if test="${not empty error}">
					<div class="alert error-alert">${error}</div>
				</c:if>

				<c:choose>
					<c:when test="${not empty exams}">
						<div class="table-wrap">
							<table>
								<thead>
									<tr>
										<th>Exam Name</th>
										<th>Time</th>
										<th>Date</th>
										<th>Duration</th>
										<th>Total Marks</th>
										<th>Total Questions</th>
										<th>Status</th>
										<th>Action</th>
									</tr>
								</thead>
								<tbody>
									<c:forEach var="exam" items="${exams}">
										<tr>
											<td>${exam.examName}</td>
											<td>${exam.startTime}</td>
											<td><fmt:formatDate value="${exam.examDate}"
													pattern="dd MMM yyyy" /></td>
											<td>${exam.duration}min</td>
											<td>${exam.totalMarks}</td>
											<td>${exam.totalQuestions}</td>

											<td><span
												class="status-label status-${exam.status.toLowerCase()}">${exam.status}</span>
											</td>

											<td><c:choose>
													<c:when test="${exam.status == 'LIVE'}">
														<form class="start-exam-form"
															action="${pageContext.request.contextPath}/user/exam/${exam.id}/begin"
															method="POST">
															<input type="hidden" name="${_csrf.parameterName}"
																value="${_csrf.token}" />
															<button type="button"
																class="btn add-btn open-instruction-btn"
																data-exam-name="${exam.examName}"
																data-exam-duration="${exam.duration}"
																data-exam-questions="${exam.totalQuestions}"
																data-exam-marks="${exam.totalMarks}">Start Exam
															</button>
														</form>
													</c:when>
													<c:otherwise>
														<button class="btn disabled-btn" disabled>
															${exam.status == 'UPCOMING' ? 'Not Started' : 'Expired'}
														</button>
													</c:otherwise>
												</c:choose></td>
										</tr>
									</c:forEach>
								</tbody>
							</table>
						</div>
					</c:when>
					<c:otherwise>
						<div class="empty-box">No exams available for your
							department and year.</div>
					</c:otherwise>
				</c:choose>

			</div>
		</div>

		<footer>User Dashboard | All Rights Reserved</footer>
	</div>

	<!-- === INSTRUCTIONS MODAL === -->
	<div id="instructionModal" class="modal-overlay">
		<div class="modal-content">
			<h2
				style="text-align: center; font-weight: 600; margin-bottom: 18px; color: #1b2a47;">
				Exam Instructions</h2>

			<!-- Exam Details -->
			<div class="exam-info-box">
				<p>
					<strong>Exam Name:</strong> <span id="modalExamName">—</span>
				</p>
				<p>
					<strong>Duration:</strong> <span id="modalExamDuration">—</span>
					min
				</p>
				<p>
					<strong>Questions:</strong> <span id="modalExamQuestions">—</span>
				</p>
				<p>
					<strong>Total Marks:</strong> <span id="modalTotalMarks">—</span>
				</p>
			</div>

			<p style="margin-bottom: 10px;">
				<strong>Please read the instructions carefully:</strong>
			</p>
			<ul style="line-height: 1.6; margin-left: 15px;">
				
				
				
				

				<li>Review all questions carefully before submitting your
					answers.</li>

				<li>Once the exam begins, the timer will start automatically.
					You cannot pause or reset the timer.</li>

				<li>Do not refresh or close the browser window during the exam
					— doing so may result in auto-submission.</li>

				<li>Switching tabs, minimizing the window, or leaving the exam
					page may result in disqualification or auto-submit.</li>

				

				<li>Your answers will be submitted automatically once the timer
					expires, even if the exam is incomplete.</li>

				<li>Make sure you have a stable internet connection throughout
					the exam.</li>

				<li>If you face any technical issues, contact the administrator
					immediately.</li>
			</ul>

			<div
				style="display: flex; justify-content: center; gap: 16px; margin-top: 20px;">
				<button type="button" id="confirmStartBtn" class="btn add-btn">Start</button>
				<button type="button" id="closeInstructionBtn" class="btn clear-btn">Cancel</button>
			</div>
		</div>
	</div>

	<script>
    let refreshInterval;

    // Start auto-refresh (every 10 seconds)
    function startAutoRefresh() {
        refreshInterval = setInterval(function() {
            location.reload();
        }, 10000); 
    }

    // Stop auto-refresh
    function stopAutoRefresh() {
        clearInterval(refreshInterval);
    }

    (function () {
        const modal = document.getElementById("instructionModal");
        const closeBtn = document.getElementById("closeInstructionBtn");
        const confirmBtn = document.getElementById("confirmStartBtn");

        const modalExamName = document.getElementById("modalExamName");
        const modalExamDuration = document.getElementById("modalExamDuration");
        const modalExamQuestions = document.getElementById("modalExamQuestions");
        const modalExamMarks = document.getElementById("modalTotalMarks");

        let activeForm = null;

        document.querySelectorAll(".open-instruction-btn").forEach(btn => {
            btn.addEventListener("click", function () {
                activeForm = this.closest("form");

                modalExamName.textContent = this.dataset.examName;
                modalExamDuration.textContent = this.dataset.examDuration;
                modalExamQuestions.textContent = this.dataset.examQuestions;
                modalExamMarks.textContent = this.dataset.examMarks;

                modal.style.display = "flex";

                // Stop refresh while modal is open
                stopAutoRefresh();
            });
        });

        confirmBtn.addEventListener("click", function () {
            if (activeForm) activeForm.submit();
        });

        closeBtn.addEventListener("click", function () {
            modal.style.display = "none";

            // Resume refresh once modal is closed
            startAutoRefresh();
        });

        modal.addEventListener("click", function (e) {
            if (e.target === modal) {
                modal.style.display = "none";
                startAutoRefresh();
            }
        });

        // Start refresh on page load
        startAutoRefresh();
    })();
</script>

</body>
</html>
