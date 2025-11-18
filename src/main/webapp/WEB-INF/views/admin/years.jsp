<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<html>
<head>
    <title>Manage Years</title>
    <meta charset="utf-8"/>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/common-style.css"/>
  
</head>

<body>

    <!-- SIDEBAR -->
    <jsp:include page="/WEB-INF/views/common/admin/admin-sidebar.jsp"/>

    <!-- MAIN -->
    <div class="main">

        <!-- NAVBAR -->
        <jsp:include page="/WEB-INF/views/common/admin/admin-navbar.jsp"/>

        <!-- PAGE CONTENT -->
        <div class="page-content">

            

            <!-- ADD YEAR FORM -->
            <div class="glass-card">
                <h3 class="section-title">Add New Year</h3>

                <form action="${pageContext.request.contextPath}/admin/year/add"
                      method="post"
                      class="form-grid">

                    <input type="text" name="yearName" placeholder="Year Name" required>

                    <button type="submit" class="btn add-btn" style="width:15%;" >Add</button>
                </form>
            </div>

            <!-- LIST OF YEARS -->
            

            <div class="glass-card">
            <h3 class="section-title" >All Years</h3>
                <div class="table-wrap">
                    <table>
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Year Name</th>
                                <th>Actions</th>
                            </tr>
                        </thead>

                        <tbody>
                            <c:forEach var="y" items="${years}" varStatus="i">
                                <tr>
                                    <td>${i.index + 1}</td>
                                    <td>${y.yearName}</td>

                                    <td>
                                        <button class="btn edit-btn"
                                            onclick="openEdit(${y.id},'${y.yearName}')">
                                            Edit
                                        </button>

                                        <a href="${pageContext.request.contextPath}/admin/year/delete/${y.id}">
                                            <button class="btn del-btn" type="button">Delete</button>
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>

                    </table>
                </div>
            </div>

        </div>

        <footer>Admin Dashboard | All Rights Reserved</footer>
    </div>

    <!-- EDIT MODAL -->
    <div id="editModal" class="modal">
        <div class="modal-content">

            <h3>Edit Year</h3>

            <form action="${pageContext.request.contextPath}/admin/year/edit" method="post">

                <input type="hidden" name="id" id="edit_id">

                <input type="text" name="yearName" id="edit_name" required>

                <button class="btn add-btn" type="submit">Save</button>
                <button class="btn clear-btn" type="button" onclick="closeModal()">Cancel</button>

            </form>
        </div>
    </div>

<script>
function openEdit(id, name){
    document.getElementById("edit_id").value = id;
    document.getElementById("edit_name").value = name;
    document.getElementById("editModal").style.display = "flex";
}

function closeModal(){
    document.getElementById("editModal").style.display = "none";
}
</script>

</body>
</html>
