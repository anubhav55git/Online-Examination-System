<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<!DOCTYPE html>
<html>
<head>
<title>My Results | Student Portal</title>
<meta charset="utf-8" />

<link
	href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap"
	rel="stylesheet" />
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/common-style.css" />
</head>

<body>

	<!-- SIDEBAR -->
	<jsp:include page="/WEB-INF/views/common/user/sidebar.jsp" />

	<div class="main">

		<!-- NAVBAR -->
		<jsp:include page="/WEB-INF/views/common/user/navbar.jsp" />

		<div class="page-content">

			<!-- Latest Result Card -->
			<c:if test="${not empty results}">
				<div class="welcome-box">
					<h3 class="page-title">${results[0].exam.examName}</h3>

					<p>
						<b>Exam Date:</b>
						<fmt:formatDate value="${results[0].exam.examDate}"
							pattern="dd MMM yyyy" />
					</p>


				</div>
			</c:if>

			<!-- If Empty -->
			<c:choose>
				<c:when test="${empty results}">
					<div class="empty-box">No exam results available.</div>
				</c:when>

				<c:otherwise>

					<div class="glass-card">
						<div class="table-wrap">
							<table>
								<thead>
									<tr>
										<th>Exam Name</th>

										<th>Exam Date</th>
										<th>Submitted At</th>
										<th>Marks</th>
										<th>Correct</th>
										<th>Attempted</th>
										<th>Total</th>
										<th>Time Taken</th>
										<th>Status</th>
									</tr>
								</thead>

								<tbody>
									<c:forEach var="r" items="${results}">
										<tr>
											<td>${r.exam.examName}</td>

											<td><fmt:formatDate value="${r.exam.examDate}"
													pattern="yyyy-MM-dd" /></td>

											<!-- NEW: Submitted Date & Time -->
											<td>${fn:substring(r.submittedAt, 0, 10)}
												${fn:substring(r.submittedAt, 11, 16)}</td>

											<td>${r.obtainedMarks}/${r.totalMarks}</td>
											<td>${r.correct}</td>
											<td>${r.attempted}</td>
											<td>${r.totalQuestions}</td>
											<td>${r.timeTakenSeconds / 60}min</td>

											<td><c:choose>
													<c:when test="${r.timedOut}">
														<span class="status-timeover">Time Over</span>
													</c:when>
													<c:otherwise>
														<span class="status-pass">Completed</span>
													</c:otherwise>
												</c:choose></td>
										</tr>
									</c:forEach>
								</tbody>


							</table>
						</div>
					</div>

				</c:otherwise>
			</c:choose>

		</div>

		<footer>User Dashboard | All Rights Reserved</footer>

	</div>

</body>
</html>
