        <!-- MENU DIVISION -->
        <nav class="menu-division">
            <% 
               String currentPage = request.getRequestURI();
               boolean isEnterData = currentPage.contains("enter_data.jsp");
               boolean isDisplayData = currentPage.contains("DisplayServlet") || currentPage.contains("display_data.jsp");
               boolean isHome = !isEnterData && !isDisplayData;
            %>
            <a href="index.jsp" class="<%= isHome ? "active" : "" %>">Home</a>
            <a href="enter_data.jsp" class="<%= isEnterData ? "active" : "" %>">Enter Data</a>
            <a href="DisplayServlet" class="<%= isDisplayData ? "active" : "" %>">Display Data</a>
        </nav>
