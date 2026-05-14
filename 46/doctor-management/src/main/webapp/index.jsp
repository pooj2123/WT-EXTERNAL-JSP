<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.vnrvjiet.doctor.Doctor" %>
<%
    List<Doctor> doctorList = (List<Doctor>) request.getAttribute("doctorList");
    String success = request.getParameter("success");
    String searchKeyword = (String) request.getAttribute("searchKeyword");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Doctor Records | VNRVJIET</title>
    <link rel="stylesheet" href="assets/css/style.css" />
</head>
<body>
<header class="site-header">
    <div class="brand">
        <img src="assets/images/logo.svg" alt="VNRVJIET Logo" class="brand-logo" />
        <div>
            <h1>VNRVJIET Doctor Management</h1>
            <p>Manage doctor profiles, search records, update details, and maintain clinic data.</p>
        </div>
    </div>
</header>
<main class="page-shell">
    <section class="hero-card">
        <div>
            <h2>Feel-Good UI for Medical Records</h2>
            <p>Powerful CRUD with validation, responsive layout, and MySQL continuity.</p>
        </div>
        <a class="cta-button" href="DoctorServlet?action=new">Add New Doctor</a>
    </section>

    <section class="search-panel">
        <form method="get" action="DoctorServlet">
            <input type="hidden" name="action" value="search" />
            <input type="search" name="keyword" placeholder="Search by name, specialization, email or phone"
                   value="<%= searchKeyword != null ? searchKeyword : "" %>" required />
            <button type="submit">Search</button>
        </form>
    </section>

    <section class="message-bar">
        <% if (success != null) { %>
            <div class="success-message">
                <%= "created".equals(success) ? "Doctor profile created successfully." :
                    "updated".equals(success) ? "Doctor profile updated successfully." :
                    "deleted".equals(success) ? "Doctor profile deleted successfully." : "" %>
            </div>
        <% } %>
    </section>

    <section class="table-card">
        <h2>Doctor Records</h2>
        <table>
            <thead>
            <tr>
                <th>#</th>
                <th>Name</th>
                <th>Specialization</th>
                <th>Phone</th>
                <th>Email</th>
                <th>Working Hours</th>
                <th>Actions</th>
            </tr>
            </thead>
            <tbody>
            <% if (doctorList != null && !doctorList.isEmpty()) {
                for (Doctor doctor : doctorList) {
            %>
            <tr>
                <td><%= doctor.getId() %></td>
                <td><%= doctor.getName() %></td>
                <td><%= doctor.getSpecialization() %></td>
                <td><%= doctor.getPhone() %></td>
                <td><%= doctor.getEmail() %></td>
                <td><%= doctor.getWorkingHours() %></td>
                <td>
                    <a class="action-button edit" href="DoctorServlet?action=edit&id=<%= doctor.getId() %>">Edit</a>
                    <a class="action-button delete" href="DoctorServlet?action=delete&id=<%= doctor.getId() %>"
                       onclick="return confirm('Delete this doctor record?');">Delete</a>
                </td>
            </tr>
            <%   }
            } else { %>
            <tr>
                <td colspan="7" class="empty-row">No doctor records found.</td>
            </tr>
            <% } %>
            </tbody>
        </table>
    </section>
</main>
<footer class="site-footer">
    <div>
        <p>Developed for VNRVJIET | JSP &amp; MySQL Doctor CRUD System</p>
    </div>
</footer>
</body>
</html>
