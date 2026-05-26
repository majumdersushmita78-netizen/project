
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<jsp:include page="header.jsp" />
<jsp:include page="menu.jsp" />

<!-- CONTENT DIVISION -->
<main class="content-division">
    <div class="card data-display">
        <%
            String successMsg = (String) request.getSession().getAttribute("successMsg");
            if (successMsg != null) {
        %>
            <div class="success-banner"><%= successMsg %></div>
        <%
                request.getSession().removeAttribute("successMsg");
            }
        %>
        
        <h2 style="color: var(--primary-color); margin-bottom: 1.5rem; text-align: center;">All Submitted Students</h2>
        
        <%
            List<Map<String, String>> studentList = (List<Map<String, String>>) request.getAttribute("studentList");
            if (studentList != null && !studentList.isEmpty()) {
        %>
        <div style="overflow-x: auto;">
            <table class="modern-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Age</th>
                        <th>Exam Date</th>
                    </tr>
                </thead>
                <tbody>
                <% for (Map<String, String> student : studentList) { %>
                    <tr>
                        <td><%= student.get("id") %></td>
                        <td><strong><%= student.get("name") %></strong></td>
                        <td><%= student.get("age") %></td>
                        <td><span class="badge date-badge"><%= student.get("examDate") %></span></td>
                    </tr>
                <% } %>
                </tbody>
            </table>
        </div>
        <% } else { %>
            <div class="empty-state">
                <p>No student records found in the database.</p>
                <a href="enter_data.jsp" class="btn-submit" style="display: inline-block; width: auto; margin-top: 1rem; text-decoration: none;">Add Your First Record</a>
            </div>
        <% } %>
        
    </div>
</main>

<jsp:include page="footer.jsp" />
