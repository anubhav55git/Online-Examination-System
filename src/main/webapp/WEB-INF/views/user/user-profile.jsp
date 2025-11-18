<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<html>
<head>
    <title>My Profile</title>
    <meta charset="utf-8"/>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap" rel="stylesheet"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/common-style.css"/>

    <style>
        .profile-header {
            text-align: center;
            margin-bottom: 25px;
        }

        .profile-header img {
            width: 110px;
            height: 110px;
            border-radius: 50%;
            margin-bottom: 12px;
            border: 4px solid #fff;
            box-shadow: 0 4px 16px rgba(0,0,0,0.18);
        }

        .profile-header h2 {
            font-size: 26px;
            font-weight: 700;
            background: var(--gradient);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 6px;
        }

        .profile-header p {
            color: #666;
            font-size: 14px;
        }

        .profile-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 40px;
        }

        @media(max-width: 850px) {
            .profile-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>

</head>

<body>

    <!-- SIDEBAR -->
    <jsp:include page="/WEB-INF/views/common/user/sidebar.jsp" />

    <!-- MAIN -->
    <div class="main">

        <!-- NAVBAR -->
        <jsp:include page="/WEB-INF/views/common/user/navbar.jsp" />

        <!-- PAGE CONTENT -->
        <div class="page-content">

            <!-- HEADER + AVATAR -->
            <div class="profile-header">
                <img src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png" />

                <h2>My Profile</h2>
                <p>Manage your personal information and update your password securely.</p>
            </div>

            <!-- GLASS CARD WRAPPER -->
            <div class="glass-card">

                <!-- GRID -->
                <div class="profile-grid">

                    <!-- LEFT SIDE: PROFILE INFORMATION -->
                    <div>
                        <h3 class="section-title">Profile Information</h3>

                        <form action="${pageContext.request.contextPath}/user/profile/update" method="post">

                            <input type="hidden" name="id" value="${student.id}"/>

                            <label>Name</label>
                            <input type="text" name="name" value="${student.name}" required/>

                            <label>Email</label>
                            <input type="email" name="email" value="${student.email}" required/>

                            <label>Department</label>
                            <input type="text" value="${student.department.name}" readonly/>

                            <label>Year</label>
                            <input type="text" value="${student.year.yearName}" readonly/>

                            <button class="btn add-btn" type="submit" style="width:100%; margin-top:12px;">
                                Save Changes
                            </button>

                        </form>
                    </div>

                    <!-- RIGHT SIDE: PASSWORD CHANGE -->
                    <div>
                        <h3 class="section-title">Change Password</h3>

                        <form action="${pageContext.request.contextPath}/user/profile/change-password" method="post">

                            <input type="hidden" name="id" value="${student.id}"/>

                            <label>Current Password</label>
                            <input type="password" name="currentPassword" required/>

                            <label>New Password</label>
                            <input type="password" name="newPassword" required/>

                            <label>Confirm Password</label>
                            <input type="password" name="confirmPassword" required/>

                            <button class="btn add-btn" type="submit" style="width:100%; margin-top:12px;">
                                Update Password
                            </button>

                        </form>
                    </div>

                </div>

            </div>

        </div>

        <!-- FOOTER -->
        <footer>User Dashboard | All Rights Reserved</footer>

    </div>

</body>
</html>
