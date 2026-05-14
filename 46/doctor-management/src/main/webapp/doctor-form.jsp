<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.vnrvjiet.doctor.Doctor" %>
<%
    Doctor doctor = (Doctor) request.getAttribute("doctor");
    if (doctor == null) {
        doctor = new Doctor();
    }
    String pageTitle = (String) request.getAttribute("pageTitle");
    if (pageTitle == null) {
        pageTitle = "Add New Doctor";
    }
    java.util.Map<String, String> errors = (java.util.Map<String, String>) request.getAttribute("errors");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title><%= pageTitle %> | Doctor Management</title>
    <link rel="stylesheet" href="assets/css/style.css" />
</head>
<body>
<header class="site-header">
    <div class="brand">
        <img src="assets/images/logo.svg" alt="VNRVJIET Logo" class="brand-logo" />
        <div>
            <h1><%= pageTitle %></h1>
            <p>Complete the form to manage doctor details with validation and database integrity.</p>
        </div>
    </div>
</header>
<main class="page-shell form-shell">
    <section class="form-card">
        <form action="DoctorServlet" method="post" onsubmit="return validateForm()">
            <input type="hidden" name="action" value="<%= doctor.getId() > 0 ? "update" : "insert" %>" />
            <% if (doctor.getId() > 0) { %>
                <input type="hidden" name="id" value="<%= doctor.getId() %>" />
            <% } %>
            <div class="form-field">
                <label for="name">Doctor Name</label>
                <input type="text" id="name" name="name" value="<%= doctor.getName() != null ? doctor.getName() : "" %>" required />
                <span class="error"><%= errors != null && errors.get("name") != null ? errors.get("name") : "" %></span>
            </div>
            <div class="form-field">
                <label for="specialization">Specialization</label>
                <input type="text" id="specialization" name="specialization" value="<%= doctor.getSpecialization() != null ? doctor.getSpecialization() : "" %>" required />
                <span class="error"><%= errors != null && errors.get("specialization") != null ? errors.get("specialization") : "" %></span>
            </div>
            <div class="form-field">
                <label for="phone">Phone Number</label>
                <input type="text" id="phone" name="phone" maxlength="10" value="<%= doctor.getPhone() != null ? doctor.getPhone() : "" %>" required />
                <span class="error"><%= errors != null && errors.get("phone") != null ? errors.get("phone") : "" %></span>
            </div>
            <div class="form-field">
                <label for="email">Email Address</label>
                <input type="email" id="email" name="email" value="<%= doctor.getEmail() != null ? doctor.getEmail() : "" %>" required />
                <span class="error"><%= errors != null && errors.get("email") != null ? errors.get("email") : "" %></span>
            </div>
            <div class="form-field">
                <label for="workingHours">Working Hours</label>
                <input type="text" id="workingHours" name="workingHours" placeholder="e.g. 9:00 AM - 5:00 PM" value="<%= doctor.getWorkingHours() != null ? doctor.getWorkingHours() : "" %>" required />
                <span class="error"><%= errors != null && errors.get("workingHours") != null ? errors.get("workingHours") : "" %></span>
            </div>
            <div class="form-actions">
                <button type="submit" class="submit-button"><%= doctor.getId() > 0 ? "Update Doctor" : "Save Doctor" %></button>
                <a class="secondary-button" href="DoctorServlet?action=list">Cancel</a>
            </div>
        </form>
    </section>
</main>
<footer class="site-footer">
    <div>
        <p>Doctor Management System | VNRVJIET</p>
    </div>
</footer>
<script>
    function validateForm() {
        const phone = document.getElementById('phone').value.trim();
        const email = document.getElementById('email').value.trim();
        const phoneRegex = /^[0-9]{10}$/;
        const emailRegex = /^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$/;
        if (!phoneRegex.test(phone)) {
            alert('Enter a valid 10-digit phone number.');
            return false;
        }
        if (!emailRegex.test(email)) {
            alert('Enter a valid email address.');
            return false;
        }
        return true;
    }
</script>
</body>
</html>
