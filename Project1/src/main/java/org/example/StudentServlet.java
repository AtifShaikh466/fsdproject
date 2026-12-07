package org.example;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

public class StudentServlet extends HttpServlet {

    private final StudentService studentService;

    public StudentServlet(StudentService studentService) {
        this.studentService = studentService;
    }

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws ServletException, IOException {

        String path = request.getPathInfo();

        if (path == null || path.equals("/")) {
            request.setAttribute("students", studentService.findAll());
            request.getRequestDispatcher("/WEB-INF/jsp/students.jsp")
                    .forward(request, response);
            return;
        }

        if (path.equals("/new")) {
            request.setAttribute("student", new Student());
            request.getRequestDispatcher("/WEB-INF/jsp/student-form.jsp")
                    .forward(request, response);
            return;
        }

        if (path.startsWith("/edit/")) {
            Long id = Long.parseLong(path.substring("/edit/".length()));

            Student student = studentService.findById(id).orElse(null);
            if (student == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
                return;
            }

            request.setAttribute("student", student);
            request.getRequestDispatcher("/WEB-INF/jsp/student-form.jsp")
                    .forward(request, response);
            return;
        }

        if (path.startsWith("/delete/")) {
            Long id = Long.parseLong(path.substring("/delete/".length()));
            studentService.deleteById(id);

            response.sendRedirect(request.getContextPath() + "/students");
            return;
        }

        response.sendError(HttpServletResponse.SC_NOT_FOUND);
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws IOException {

        request.setCharacterEncoding("UTF-8");

        String idValue = request.getParameter("id");

        Student student = new Student();

        if (idValue != null && !idValue.isBlank()) {
            student.setId(Long.parseLong(idValue));
        }

        student.setName(request.getParameter("name"));
        student.setEmail(request.getParameter("email"));
        student.setCourse(request.getParameter("course"));

        studentService.save(student);

        response.sendRedirect(request.getContextPath() + "/students");
    }
}