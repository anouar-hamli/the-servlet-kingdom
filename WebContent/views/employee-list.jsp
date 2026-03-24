<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="ISO-8859-1">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee Directory | Modern HR Portal</title>
    
    <!-- Google Fonts + Bootstrap 5 + Icons + DataTables Bootstrap 5 -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,300;14..32,400;14..32,500;14..32,600;14..32,700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <!-- DataTables Bootstrap 5 integration -->
    <link rel="stylesheet" type="text/css" href="https://cdn.datatables.net/1.12.1/css/dataTables.bootstrap5.min.css">
    
    <style>
        body {
            background: #f4f7fc;
            font-family: 'Inter', sans-serif;
            padding: 2rem 0;
        }
        .directory-card {
            border: none;
            border-radius: 24px;
            box-shadow: 0 12px 28px rgba(0, 0, 0, 0.08), 0 2px 4px rgba(0, 0, 0, 0.02);
            overflow: hidden;
            transition: transform 0.2s ease;
        }
        .card-header-custom {
            background: white;
            border-bottom: 1px solid rgba(0, 0, 0, 0.08);
            padding: 1.25rem 1.5rem;
        }
        .card-header-custom h5 {
            font-weight: 600;
            margin: 0;
            color: #1a2c3e;
            letter-spacing: -0.2px;
        }
        .btn-add {
            border-radius: 40px;
            padding: 0.5rem 1.2rem;
            font-weight: 500;
            transition: all 0.2s;
            box-shadow: 0 1px 2px rgba(0,0,0,0.05);
        }
        .btn-add:hover {
            transform: translateY(-1px);
            box-shadow: 0 6px 12px rgba(0, 123, 255, 0.18);
        }
        .table-employee {
            margin-bottom: 0;
            font-size: 0.95rem;
        }
        .table-employee thead th {
            background: #1e2f3f;
            color: white;
            font-weight: 600;
            font-size: 0.9rem;
            letter-spacing: 0.3px;
            border-bottom: none;
            padding: 1rem 0.75rem;
        }
        .table-employee tbody tr {
            transition: background 0.2s;
        }
        .table-employee tbody tr:hover {
            background-color: #f1f9ff !important;
            cursor: default;
        }
        .action-buttons .btn {
            margin: 0 0.2rem;
            border-radius: 30px;
            padding: 0.3rem 0.9rem;
            font-size: 0.8rem;
            font-weight: 500;
            transition: all 0.2s;
        }
        .action-buttons .btn i {
            margin-right: 4px;
            font-size: 0.85rem;
        }
        .action-buttons .btn:hover {
            transform: translateY(-1px);
        }
        /* DataTables custom styling to match Bootstrap 5 card */
        .dataTables_wrapper .dataTables_length select,
        .dataTables_wrapper .dataTables_filter input {
            border-radius: 30px;
            border: 1px solid #dee2e6;
            padding: 0.4rem 0.8rem;
            font-size: 0.85rem;
        }
        .dataTables_wrapper .dataTables_filter input {
            padding-left: 2rem;
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' viewBox='0 0 24 24' fill='none' stroke='%236c757d' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Ccircle cx='11' cy='11' r='8'%3E%3C/circle%3E%3Cline x1='21' y1='21' x2='16.65' y2='16.65'%3E%3C/line%3E%3C/svg%3E");
            background-repeat: no-repeat;
            background-position: left 0.7rem center;
            background-size: 1rem;
        }
        .dataTables_wrapper .dataTables_paginate .paginate_button {
            border-radius: 30px !important;
            margin: 0 2px;
        }
        .dataTables_wrapper .dataTables_paginate .paginate_button.current {
            background: #0d6efd !important;
            border-color: #0d6efd !important;
            color: white !important;
            box-shadow: 0 2px 5px rgba(13,110,253,0.2);
        }
        .alert-notify {
            border-radius: 60px;
            font-weight: 500;
            border: none;
            padding: 0.8rem 1.2rem;
        }
        .logout-btn {
            border-radius: 40px;
            padding: 0.4rem 1.2rem;
            font-weight: 500;
            transition: all 0.2s;
        }
        .logout-btn:hover {
            background-color: #dc3545;
            color: white !important;
            border-color: #dc3545;
        }
        .page-header {
            margin-bottom: 1.8rem;
        }
        .page-header h1 {
            font-weight: 700;
            font-size: 1.9rem;
            color: #1a2c3e;
            letter-spacing: -0.5px;
            margin: 0;
        }
        @media (max-width: 768px) {
            body {
                padding: 1rem;
            }
            .action-buttons .btn {
                padding: 0.2rem 0.7rem;
                font-size: 0.75rem;
            }
            .table-employee thead th {
                font-size: 0.8rem;
                padding: 0.75rem 0.5rem;
            }
            .card-header-custom {
                flex-direction: column;
                align-items: flex-start !important;
                gap: 12px;
            }
        }
    </style>
</head>
<body>

<%
    String email = (String) session.getAttribute("email");
    // Redirect to login if not authenticated
    if (email == null) {
        response.sendRedirect("index.jsp");
    }
%>

<div class="container py-2 py-md-3">
    <!-- Header row with title + logout -->
    <div class="page-header d-flex flex-wrap justify-content-between align-items-center">
        <div>
            <h1><i class="bi bi-people-fill me-2" style="color: #0d6efd;"></i>Employee Directory</h1>
            <p class="text-muted mt-1 mb-0">Manage your workforce · View, edit, or add team members</p>
        </div>
        <div class="mt-2 mt-sm-0">
            <a href="${pageContext.request.contextPath}/logout.jsp" class="btn btn-outline-danger logout-btn">
                <i class="bi bi-box-arrow-right me-1"></i> Logout
            </a>
        </div>
    </div>

    <!-- NOTIFICATION alert (styled with Bootstrap) -->
    <c:if test="${not empty NOTIFICATION}">
        <div class="alert alert-success alert-dismissible fade show alert-notify mt-3 mb-4 shadow-sm" role="alert">
            <i class="bi bi-check-circle-fill me-2"></i> ${NOTIFICATION}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    </c:if>

    <!-- Main Card Container for Directory Table -->
    <div class="card directory-card">
        <div class="card-header-custom d-flex flex-wrap justify-content-between align-items-center">
            <h5 class="mb-0"><i class="bi bi-table me-2"></i> All Employees</h5>
            <button class="btn btn-primary btn-add" onclick="window.location.href = 'views/employee-form.jsp'">
                <i class="bi bi-plus-circle me-1"></i> Add Employee
            </button>
        </div>
        <div class="card-body p-0 p-md-1">
            <div class="p-3 p-md-4">
                <!-- Responsive table wrapper -->
                <div class="table-responsive">
                    <table class="table table-striped table-hover table-employee align-middle" id="employeeTable">
                        <thead>
                            <tr>
                                <th>Full Name</th>
                                <th>Department</th>
                                <th>Date of Birth</th>
                                <th style="width: 140px;">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${list}" var="employee">
                                <tr>
                                    <td class="fw-semibold">${employee.name}</td>
                                    <td><span class="badge bg-light text-dark px-3 py-2 rounded-pill">${employee.department}</span></td>
                                    <td>${employee.dob}</td>
                                    <td class="action-buttons">
                                        <a href="${pageContext.request.contextPath}/EmployeeController?action=EDIT&id=${employee.id}" 
                                           class="btn btn-sm btn-outline-primary">
                                            <i class="bi bi-pencil-square"></i> Edit
                                        </a>
                                        <a href="${pageContext.request.contextPath}/EmployeeController?action=DELETE&id=${employee.id}" 
                                           class="btn btn-sm btn-outline-danger"
                                           onclick="return confirm('Delete this employee? This action cannot be undone.');">
                                            <i class="bi bi-trash3"></i> Delete
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Optional footer hint (just design polish) -->
    <div class="text-center text-muted mt-4 small">
        <i class="bi bi-database"></i> Secured HR directory · ${fn:length(list)} employee(s) listed
    </div>
</div>

<!-- Scripts: jQuery + Bootstrap 5 + DataTables with Bootstrap 5 integration -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
<script type="text/javascript" src="https://cdn.datatables.net/1.12.1/js/jquery.dataTables.min.js"></script>
<script type="text/javascript" src="https://cdn.datatables.net/1.12.1/js/dataTables.bootstrap5.min.js"></script>

<script>
    $(document).ready(function() {
        // Initialize DataTable with enhanced styling, search box, and pagination
        $('#employeeTable').DataTable({
            pageLength: 10,
            lengthMenu: [[5, 10, 25, 50, -1], [5, 10, 25, 50, "All"]],
            language: {
                search: "Filter records:",
                lengthMenu: "Show _MENU_ entries",
                info: "Showing _START_ to _END_ of _TOTAL_ employees",
                paginate: {
                    first: "First",
                    last: "Last",
                    next: "→",
                    previous: "←"
                }
            },
            dom: '<"row mb-3"<"col-sm-12 col-md-6"l><"col-sm-12 col-md-6"f>>' +
                 '<"row"<"col-sm-12"tr>>' +
                 '<"row mt-3"<"col-sm-12 col-md-5"i><"col-sm-12 col-md-7"p>>',
            responsive: true,
            autoWidth: false
        });
        
        // Optional: add custom placeholder to search input
        $('.dataTables_filter input').attr('placeholder', 'Search by name, dept...').css('width', '250px');
    });
</script>

<!-- Ensure that any existing JSTL functions (like fn:length) are available -->
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
</body>
</html>