<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<jsp:include page="header.jsp" />
<jsp:include page="menu.jsp" />

<!-- CONTENT DIVISION -->
<main class="content-division">
    <div class="card">
        <h2 style="color: var(--primary-color); margin-bottom: 2rem;">Enter Student Data</h2>
        
        <%
            String errorMsg = (String) request.getAttribute("errorMsg");
            if (errorMsg != null) {
        %>
            <div style="color: var(--accent-color); margin-bottom: 1rem; padding: 0.5rem; border: 1px solid var(--accent-color); border-radius: 4px;">
                <%= errorMsg %>
            </div>
        <% } %>

        <form id="dataForm" action="SubmitServlet" method="POST">
            <div class="form-group">
                <label for="name">Name</label>
                <input type="text" id="name" name="name" class="form-control" placeholder="Enter full name">
                <div id="nameError" class="error-message"></div>
            </div>
            
            <div class="form-group">
                <label for="age">Age (in years)</label>
                <input type="number" id="age" name="age" class="form-control" placeholder="Enter age" min="1">
                <div id="ageError" class="error-message"></div>
            </div>
            
            <div class="form-group">
                <label for="examDate">Exam Date</label>
                <input type="date" id="examDate" name="examDate" class="form-control">
                <div id="dateError" class="error-message"></div>
            </div>
            
            <button type="submit" class="btn-submit">Submit Data</button>
        </form>
    </div>
</main>

<jsp:include page="footer.jsp" />
