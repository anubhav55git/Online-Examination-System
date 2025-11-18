<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <title>Login</title>
    <meta charset="utf-8"/>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap" rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
            margin: 0; padding: 0;
            font-family: "Poppins", sans-serif;
        }

        body {
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: linear-gradient(135deg, #2575fc, #6a11cb);
            padding: 20px;
        }

        /* MAIN WRAPPER */
        .login-wrapper {
            display: flex;
            background: rgba(255, 255, 255, 0.20);
            backdrop-filter: blur(12px);
            padding: 0;
            border-radius: 22px;
            overflow: hidden;
            max-width: 950px;
            width: 100%;
            box-shadow: 0 10px 40px rgba(0,0,0,0.15);
            animation: fadeIn 0.8s ease;
        }

        /* LEFT IMAGE PANEL */
        .login-left {
            width: 50%;
            background: url('https://cdn.pixabay.com/photo/2016/11/29/03/53/business-1867757_1280.jpg');
            background-size: cover;
            background-position: center;
        }

        /* RIGHT FORM PANEL */
        .login-right {
            width: 50%;
            background: #fff;
            padding: 40px 45px;
        }

        h2 {
            text-align: center;
            font-size: 28px;
            margin-bottom: 10px;
            background: linear-gradient(135deg, #6a11cb, #2575fc);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            font-weight: 700;
        }

        .subtitle {
            text-align: center;
            font-size: 14px;
            color: #555;
            margin-bottom: 25px;
        }

        label {
            display: block;
            margin-bottom: 6px;
            font-weight: 500;
            color: #444;
            margin-top: 12px;
        }

        input[type="text"],
        input[type="password"],
        select {
            width: 100%;
            padding: 12px 14px;
            border: 1px solid #ccc;
            border-radius: 10px;
            font-size: 14px;
            transition: 0.3s;
        }

        input:focus, select:focus {
            border-color: #6a11cb;
            background: #fafaff;
            outline: none;
            box-shadow: 0 0 6px rgba(106,17,203,0.15);
        }

        button {
            width: 100%;
            background: linear-gradient(135deg, #6a11cb, #2575fc);
            border: none;
            color: #fff;
            padding: 12px;
            border-radius: 10px;
            font-size: 15px;
            margin-top: 22px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.3s;
        }

        button:hover {
            transform: translateY(-3px);
            opacity: 0.95;
        }

        .error {
            color: red;
            text-align: center;
            margin-top: 15px;
        }

        /* FOOTER */
        .login-footer {
            margin-top: 20px;
            text-align: center;
            font-size: 13px;
            color: #777;
        }

        /* RESPONSIVE */
        @media(max-width: 850px) {
            .login-wrapper {
                flex-direction: column;
                width: 100%;
            }
            .login-left, .login-right {
                width: 100%;
            }
            .login-left {
                height: 220px;
            }
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>

<body>

<div class="login-wrapper">

    <!-- LEFT IMAGE SIDE -->
    <div class="login-left"></div>

    <!-- RIGHT FORM SIDE -->
    <div class="login-right">

        <h2>Welcome Back</h2>
        <p class="subtitle">Login to access your dashboard</p>

        <form action="login" method="post">

            <label>Email</label>
            <input type="text" name="email" placeholder="Enter your email" required>

            <label>Password</label>
            <input type="password" name="password" placeholder="Enter password" required>

            <label>Select Role</label>
            <select name="role" required>
                <option value="">-- Select Role --</option>
                <option value="admin">Admin</option>
                <option value="user">User</option>
            </select>

            <button type="submit">Login</button>
        </form>

        <c:if test="${not empty error}">
            <p class="error">${error}</p>
        </c:if>

        <div class="login-footer">
            © 2025 Exam Portal | Secure Login System
        </div>

    </div>
</div>

</body>
</html>
