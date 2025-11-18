<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <title>${exam.examName} | Student Portal</title>
    <meta charset="utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap" rel="stylesheet"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/common-style.css"/>

    <style>
        /* Loading Overlay */
        .loading-overlay {
            display: none;
            position: fixed;
            inset: 0;
            background: rgba(0,0,0,0.65);
            color: white;
            text-align: center;
            font-size: 18px;
            font-weight: 600;
            padding-top: 20%;
            z-index: 9999;
        }
        .spinner {
            margin: 0 auto 12px;
            border: 6px solid rgba(255,255,255,0.4);
            border-top: 6px solid #fff;
            width: 50px;
            height: 50px;
            border-radius: 50%;
            animation: spin 1s infinite linear;
        }
        @keyframes spin { to { transform: rotate(360deg); } }

        /* Toast Notification */
        .warning-toast {
            position: fixed;
            bottom: 20px;
            right: 20px;
            background: #e91e63;
            color: white;
            padding: 12px 18px;
            border-radius: 8px;
            font-size: 15px;
            z-index: 999999;
            display: none;
            opacity: 0;
            animation: fadeInOut 4s ease-in-out forwards;
        }

        @keyframes fadeInOut {
            0% { opacity: 0; transform: translateY(20px); }
            10%, 90% { opacity: 1; transform: translateY(0); }
            100% { opacity: 0; transform: translateY(20px); }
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

        <!-- Exam Info -->
        <div class="glass-card" style="margin-bottom: 20px;">
            <div class="form-grid">
                <div><p style="font-weight: 600;">${exam.examName}</p></div>
                <div><p style="font-weight: 600;">Total Questions: ${exam.totalQuestions}</p></div>
                <div><p style="font-weight: 600;">Duration: ${exam.duration} mins</p></div>
                <div><p style="font-weight: 600;">Total Marks: ${exam.totalMarks}</p></div>
            </div>
        </div>

        <!-- Questions -->
        <div class="glass-card">
            <form id="examForm" action="${pageContext.request.contextPath}/user/exam/${exam.id}/submit" method="post">
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />

                <c:forEach var="q" items="${questions}" varStatus="loop">
                    <div class="question-box">
                        <div class="question-text">
                            <b>Q${loop.index + 1}.</b> ${q.questionText}
                        </div>
                        <div class="options">
                            <label>${q.optionA}<input type="radio" name="q${q.id}" value="${q.optionA}" /> </label>
                            <label> ${q.optionB}<input type="radio" name="q${q.id}" value="${q.optionB}" /></label>
                            <label>${q.optionC}<input type="radio" name="q${q.id}" value="${q.optionC}" /> </label>
                            <label>${q.optionD}<input type="radio" name="q${q.id}" value="${q.optionD}" /> </label>
                        </div>
                    </div>
                </c:forEach>

                <button type="submit" id="submitBtn" class="btn add-btn submit-btn">Submit Exam</button>
            </form>
        </div>

    </div>

    <!-- FOOTER -->
    <footer>User Dashboard | All Rights Reserved</footer>

</div>

<!-- Loading Overlay -->
<div id="loadingOverlay" class="loading-overlay">
    <div class="spinner"></div>
    <p>Submitting your exam... please wait</p>
</div>

<!-- Warning Toast -->
<div id="warningToast" class="warning-toast"></div>

<script>
    const examForm = document.getElementById("examForm");
    const submitBtn = document.getElementById("submitBtn");
    const loadingOverlay = document.getElementById("loadingOverlay");
    const warningToast = document.getElementById("warningToast");

    let warningCount = 0;
    const maxWarnings = 2;
    let switchTimer = null;
    let toastActive = false;

    // 🔔 Non-blocking toast notification
    function showToast(message) {
        if (toastActive) return;
        toastActive = true;

        warningToast.textContent = message;
        warningToast.style.display = "block";

        setTimeout(() => {
            warningToast.style.display = "none";
            toastActive = false;
        }, 4000);
    }

    // 🚨Submit the exam immediately
    function submitExam(reason) {
        showToast(reason + " Submitting exam...");
        loadingOverlay.style.display = "block";
        submitBtn.disabled = true;
        setTimeout(() => examForm.submit(), 1000);
    }

    // ⚠️ Trigger warning on quick return
    function triggerWarning() {
        warningCount++;
        if (warningCount >= maxWarnings) {
            submitExam("You exceeded the maximum number of warnings.");
        } else {
            showToast(`Warning: Do not switch tabs,if you switch again examination is submitted automatically.`);
        }
        switchTimer = null;
    }

    // ⏱️ Start timeout if away more than 5 seconds
    function startSwitchTimer() {
        if (!switchTimer) {
            switchTimer = setTimeout(() => {
                submitExam("You were inactive for 2+ seconds.");
            }, 2000);
        }
    }

    // ⛔ Cancel and raise warning if came back before 5s
    function cancelSwitchTimer() {
        if (switchTimer) {
            clearTimeout(switchTimer);
            triggerWarning();
        }
    }

    // Detect tab or window switch
    document.addEventListener("visibilitychange", () => {
        if (document.hidden) startSwitchTimer();
        else cancelSwitchTimer();
    });

    window.addEventListener("blur", startSwitchTimer);
    window.addEventListener("focus", cancelSwitchTimer);

    // Normal submit
    examForm.addEventListener("submit", () => {
        submitBtn.disabled = true;
        loadingOverlay.style.display = "block";
    });
</script>

</body>
</html>
