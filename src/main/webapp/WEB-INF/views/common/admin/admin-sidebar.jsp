
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<style>
/* ==========================================================
   SIDEBAR
   ========================================================== */
.sidebar {
	width: var(--sidebar-width);
	height: 100vh;
	background: linear-gradient(180deg, var(--primary-1), var(--primary-2));
	color: white;
	position: fixed;
	left: 0;
	top: 0;
	padding: 25px 18px;
	display: flex;
	flex-direction: column;
	justify-content: space-between;
	border-top-right-radius: 15px;
	border-bottom-right-radius: 15px;
	box-shadow: 3px 0 15px rgba(0, 0, 0, 0.15);
	z-index: 200;
}

.sidebar h2 {
	text-align: center;
	font-size: 20px;
	margin-bottom: 35px;
	font-weight: 600;
}

.nav-links a {
	color: white;
	text-decoration: none;
	padding: 10px 14px;
	border-radius: 8px;
	margin-bottom: 10px;
	font-weight: 500;
	display: block;
	transition: .3s;
	font-size: 14px;
}

.nav-links a:hover, .nav-links a.active {
	background: rgba(255, 255, 255, 0.25);
	transform: translateX(6px);
	box-shadow: 0 0 10px rgba(255, 255, 255, 0.3);
}

.sidebar-footer {
	text-align: center;
	opacity: .8;
	margin-top: 30px;
	font-size: 12px;
}
</style>

<div class="sidebar">
	<div>
		<h2>Admin Panel</h2>
          <div class="nav-links">
		<a href="${pageContext.request.contextPath}/admin/dashboard"
			class="${pageContext.request.requestURI.contains('/dashboard') ? 'active' : ''}">
			Dashboard </a> <a
			href="${pageContext.request.contextPath}/admin/students"
			class="${pageContext.request.requestURI.contains('/students') ? 'active' : ''}">
			Students </a> <a
			href="${pageContext.request.contextPath}/admin/departments"
			class="${pageContext.request.requestURI.contains('/departments') ? 'active' : ''}">
			Departments </a> <a href="${pageContext.request.contextPath}/admin/years"
			class="${pageContext.request.requestURI.contains('/years') ? 'active' : ''}">
			Years </a> <a href="${pageContext.request.contextPath}/admin/questions"
			class="${pageContext.request.requestURI.contains('/questions') ? 'active' : ''}">
			Questions </a> <a href="${pageContext.request.contextPath}/admin/exams"
			class="${pageContext.request.requestURI.contains('/exams') ? 'active' : ''}">
			Exams </a> <a href="${pageContext.request.contextPath}/admin/results"
			class="${pageContext.request.requestURI.contains('/exams') ? 'active' : ''}">
			Results </a>
	</div>
	</div>
</div>
