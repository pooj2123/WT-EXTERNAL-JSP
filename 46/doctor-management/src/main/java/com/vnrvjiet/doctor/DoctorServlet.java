package com.vnrvjiet.doctor;

import java.io.IOException;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/DoctorServlet")
public class DoctorServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private DoctorDAO doctorDAO;

    @Override
    public void init() {
        try {
            doctorDAO = new DoctorDAO();
            System.out.println("DoctorServlet initialized successfully");
        } catch (Exception e) {
            System.err.println("Failed to initialize DoctorServlet: " + e.getMessage());
            throw new RuntimeException("Database initialization failed", e);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) {
            action = "list";
        }

        // Add a simple test endpoint
        if ("test".equals(action)) {
            response.setContentType("text/plain");
            response.getWriter().write("Doctor Management System is working!");
            return;
        }

        try {
            switch (action) {
                case "new":
                    showNewForm(request, response);
                    break;
                case "edit":
                    showEditForm(request, response);
                    break;
                case "delete":
                    deleteDoctor(request, response);
                    break;
                case "search":
                    searchDoctors(request, response);
                    break;
                default:
                    listDoctors(request, response);
                    break;
            }
        } catch (SQLException ex) {
            throw new ServletException("Database error: " + ex.getMessage(), ex);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) {
            action = "insert";
        }
        try {
            if ("insert".equals(action)) {
                insertDoctor(request, response);
            } else if ("update".equals(action)) {
                updateDoctor(request, response);
            } else {
                listDoctors(request, response);
            }
        } catch (SQLException ex) {
            throw new ServletException(ex);
        }
    }

    private void listDoctors(HttpServletRequest request, HttpServletResponse response) throws SQLException, ServletException, IOException {
        List<Doctor> doctors = doctorDAO.listAll();
        request.setAttribute("doctorList", doctors);
        request.getRequestDispatcher("index.jsp").forward(request, response);
    }

    private void showNewForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setAttribute("pageTitle", "Add New Doctor");
        request.setAttribute("doctor", new Doctor());
        request.getRequestDispatcher("doctor-form.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response) throws SQLException, ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Doctor existingDoctor = doctorDAO.get(id);
        request.setAttribute("pageTitle", "Update Doctor Details");
        request.setAttribute("doctor", existingDoctor);
        request.getRequestDispatcher("doctor-form.jsp").forward(request, response);
    }

    private void insertDoctor(HttpServletRequest request, HttpServletResponse response) throws SQLException, ServletException, IOException {
        Doctor doctor = readDoctorFromRequest(request);
        Map<String, String> errors = validateDoctor(doctor);
        if (!errors.isEmpty()) {
            request.setAttribute("errors", errors);
            request.setAttribute("doctor", doctor);
            request.setAttribute("pageTitle", "Add New Doctor");
            request.getRequestDispatcher("doctor-form.jsp").forward(request, response);
            return;
        }
        doctorDAO.save(doctor);
        response.sendRedirect("DoctorServlet?action=list&success=created");
    }

    private void updateDoctor(HttpServletRequest request, HttpServletResponse response) throws SQLException, ServletException, IOException {
        Doctor doctor = readDoctorFromRequest(request);
        doctor.setId(Integer.parseInt(request.getParameter("id")));
        Map<String, String> errors = validateDoctor(doctor);
        if (!errors.isEmpty()) {
            request.setAttribute("errors", errors);
            request.setAttribute("doctor", doctor);
            request.setAttribute("pageTitle", "Update Doctor Details");
            request.getRequestDispatcher("doctor-form.jsp").forward(request, response);
            return;
        }
        doctorDAO.update(doctor);
        response.sendRedirect("DoctorServlet?action=list&success=updated");
    }

    private void deleteDoctor(HttpServletRequest request, HttpServletResponse response) throws SQLException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        doctorDAO.delete(id);
        response.sendRedirect("DoctorServlet?action=list&success=deleted");
    }

    private void searchDoctors(HttpServletRequest request, HttpServletResponse response) throws SQLException, ServletException, IOException {
        String keyword = request.getParameter("keyword");
        if (keyword == null || keyword.trim().isEmpty()) {
            response.sendRedirect("DoctorServlet?action=list");
            return;
        }
        List<Doctor> doctors = doctorDAO.search(keyword);
        request.setAttribute("doctorList", doctors);
        request.setAttribute("searchKeyword", keyword);
        request.getRequestDispatcher("index.jsp").forward(request, response);
    }

    private Doctor readDoctorFromRequest(HttpServletRequest request) {
        Doctor doctor = new Doctor();
        doctor.setName(request.getParameter("name"));
        doctor.setSpecialization(request.getParameter("specialization"));
        doctor.setPhone(request.getParameter("phone"));
        doctor.setEmail(request.getParameter("email"));
        doctor.setWorkingHours(request.getParameter("workingHours"));
        return doctor;
    }

    private Map<String, String> validateDoctor(Doctor doctor) {
        Map<String, String> errors = new HashMap<>();
        if (doctor.getName() == null || doctor.getName().trim().isEmpty()) {
            errors.put("name", "Doctor name is required.");
        }
        if (doctor.getSpecialization() == null || doctor.getSpecialization().trim().isEmpty()) {
            errors.put("specialization", "Specialization is required.");
        }
        if (doctor.getPhone() == null || !doctor.getPhone().matches("^[0-9]{10}$")) {
            errors.put("phone", "Enter a valid 10-digit phone number.");
        }
        if (doctor.getEmail() == null || !doctor.getEmail().matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$")) {
            errors.put("email", "Enter a valid email address.");
        }
        if (doctor.getWorkingHours() == null || doctor.getWorkingHours().trim().isEmpty()) {
            errors.put("workingHours", "Working hours are required.");
        }
        return errors;
    }
}
