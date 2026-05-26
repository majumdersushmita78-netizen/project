package servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/SubmitServlet")
public class SubmitServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        String ageStr = request.getParameter("age");
        String examDate = request.getParameter("examDate");
        
        // Server-side validation
        if (name == null || name.trim().isEmpty() || 
            ageStr == null || ageStr.trim().isEmpty() ||
            examDate == null || examDate.trim().isEmpty()) {
            
            request.setAttribute("errorMsg", "All fields are required. Please try again.");
            request.getRequestDispatcher("enter_data.jsp").forward(request, response);
            return;
        }

        try {
            int age = Integer.parseInt(ageStr);
            if (age <= 0) {
                request.setAttribute("errorMsg", "Age must be a positive number.");
                request.getRequestDispatcher("enter_data.jsp").forward(request, response);
                return;
            }

            // Database insertion
            try (Connection conn = DBConnection.getConnection()) {
                String sql = "INSERT INTO student_exam (name, age, exam_date) VALUES (?, ?, ?)";
                try (PreparedStatement stmt = conn.prepareStatement(sql)) {
                    stmt.setString(1, name);
                    stmt.setInt(2, age);
                    // assuming the date from HTML5 input type="date" is in "yyyy-MM-dd" format which is compatible with java.sql.Date
                    stmt.setDate(3, java.sql.Date.valueOf(examDate));
                    
                    int rowsInserted = stmt.executeUpdate();
                    if (rowsInserted > 0) {
                        // Redirect to DisplayServlet to show all data including the new one
                        request.getSession().setAttribute("successMsg", "Data Submitted Successfully!");
                        response.sendRedirect("DisplayServlet");
                    } else {
                        request.setAttribute("errorMsg", "Failed to insert data into the database.");
                        request.getRequestDispatcher("enter_data.jsp").forward(request, response);
                    }
                }
            } catch (ClassNotFoundException | SQLException e) {
                e.printStackTrace();
                request.setAttribute("errorMsg", "Database error occurred: " + e.getMessage());
                request.getRequestDispatcher("enter_data.jsp").forward(request, response);
            }
            
        } catch (NumberFormatException e) {
            request.setAttribute("errorMsg", "Invalid format for age.");
            request.getRequestDispatcher("enter_data.jsp").forward(request, response);
        }
    }
}
