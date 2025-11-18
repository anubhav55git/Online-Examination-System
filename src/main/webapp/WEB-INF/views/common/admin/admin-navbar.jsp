<style>.navbar {
	background: linear-gradient(135deg, var(--primary-1), var(--primary-2));
	color: white;
	padding: 15px 25px;
	margin-bottom: 25px;
	border-radius: 12px;
	box-shadow: var(--shadow-sm);
	position: relative;
	overflow: hidden;
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.navbar::before {
	content: "";
	position: absolute;
	top: 0;
	left: -50px;
	width: 150%;
	height: 100%;
	background: radial-gradient(circle at top left, rgba(255, 255, 255, 0.25),
		transparent 55%);
}

.navbar h3 {
	font-size: 18px;
	font-weight: 600;
	z-index: 2;
}

.navbar-right {
	display: flex;
	align-items: center;
	gap: 20px;
	z-index: 2;
}

.time-box {
	background: rgba(255, 255, 255, 0.15);
	padding: 6px 12px;
	border-radius: 8px;
	font-weight: 500;
	font-size: 14px;
}

.logout-btn {
	background: white;
	color: var(--primary-2);
	padding: 8px 16px;
	border-radius: 8px;
	text-decoration: none;
	font-weight: 500;
	transition: .3s;
}

.logout-btn:hover {
	background: #f0f4ff;
}
</style>
<div class="navbar">
	<h3>Welcome, Admin</h3>

	<div class="navbar-right">
		<div class="time-box" id="timeBox">--:-- --</div>
		<a href="${pageContext.request.contextPath}/login" class="logout-btn">Logout</a>
	</div>
</div>

<script>
	function updateTime() {
		const timeBox = document.getElementById("timeBox");
		const now = new Date();
		const options = {
			weekday : 'short',
			year : 'numeric',
			month : 'short',
			day : 'numeric',
			hour : '2-digit',
			minute : '2-digit',
			second : '2-digit'
		};
		timeBox.textContent = now.toLocaleDateString('en-US', options);
	}
	setInterval(updateTime, 1000);
	updateTime();
</script>
