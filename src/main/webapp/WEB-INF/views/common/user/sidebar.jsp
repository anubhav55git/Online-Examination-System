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
		<h2>Student Portal</h2>
		<div class="nav-links">
			<a href="/user/dashboard"
				class="${pageTitle == 'Home' ? 'active' : ''}">Dashboard</a> <a
				href="/user/profile"
				class="${pageTitle == 'Profile' ? 'active' : ''}">Edit Profile</a> <a
				href="/user/exams" class="${pageTitle == 'Exams' ? 'active' : ''}">
				Exam</a> <a href="/user/results"
				class="${pageTitle == 'Results' ? 'active' : ''}">Results</a> 
		</div>
	</div>
	<div class="sidebar-footer">Tuition Portal</div>
</div>
