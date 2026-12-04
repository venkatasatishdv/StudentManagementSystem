package com.example.controller;

import com.example.dao.StudentDAO;
import com.example.model.Student;
import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/students")
public class StudentServlet extends HttpServlet {
    private StudentDAO studentDAO;

    @Override
    public void init() {
        studentDAO = new StudentDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = valueOrDefault(request.getParameter("action"), "list");
        try {
            switch (action) {
                case "new":
                    request.getRequestDispatcher("/WEB-INF/views/student-form.jsp").forward(request, response);
                    break;
                case "edit":
                    Student student = studentDAO.findById(parseId(request));
                    if (student == null) {
                        response.sendError(HttpServletResponse.SC_NOT_FOUND, "Student not found");
                        return;
                    }
                    request.setAttribute("student", student);
                    request.getRequestDispatcher("/WEB-INF/views/student-form.jsp").forward(request, response);
                    break;
                default:
                    request.setAttribute("students", studentDAO.findAll());
                    request.getRequestDispatcher("/WEB-INF/views/student-list.jsp").forward(request, response);
            }
        } catch (SQLException e) {
            throw new ServletException("Unable to load student data. Check database settings.", e);
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid student ID");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        try {
            if ("create".equals(action) || "update".equals(action)) {
                String name = trim(request.getParameter("name"));
                String email = trim(request.getParameter("email"));
                String course = trim(request.getParameter("course"));
                int age = Integer.parseInt(request.getParameter("age"));

                if (name.isEmpty() || email.isEmpty() || course.isEmpty() || age < 1 || age > 120) {
                    request.setAttribute("error", "Enter a valid name, email, course and age (1–120).");
                    request.setAttribute("student", new Student(name, email, course, age));
                    request.getRequestDispatcher("/WEB-INF/views/student-form.jsp").forward(request, response);
                    return;
                }

                Student student = new Student(name, email, course, age);
                if ("create".equals(action)) {
                    studentDAO.insert(student);
                } else {
                    student.setId(parseId(request));
                    studentDAO.update(student);
                }
            } else if ("delete".equals(action)) {
                studentDAO.delete(parseId(request));
            } else {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Unknown action");
                return;
            }
            response.sendRedirect(request.getContextPath() + "/students");
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Please enter valid numeric values.");
        } catch (SQLException e) {
            throw new ServletException("Database operation failed. Check database settings.", e);
        }
    }

    private int parseId(HttpServletRequest request) {
        return Integer.parseInt(request.getParameter("id"));
    }

    private String valueOrDefault(String value, String fallback) {
        return value == null || value.trim().isEmpty() ? fallback : value;
    }

    private String trim(String value) {
        return value == null ? "" : value.trim();
    }
}
