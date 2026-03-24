<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <title>Employee Form | Directory</title>
    
    <!-- Bootstrap 5 CSS + Icons + Google Fonts (Inter) -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,300;14..32,400;14..32,500;14..32,600;14..32,700&display=swap" rel="stylesheet">
    
    <style>
        * {
            font-family: 'Inter', 'Segoe UI', system-ui, -apple-system, 'Roboto', sans-serif;
        }
        
        body {
            background: #f4f7fc;
            min-height: 100vh;
            display: flex;
            align-items: center;
            padding: 2rem 0;
        }
        
        /* custom focus effect with border and shadow */
        .form-control:focus {
            border-color: #4f46e5;
            box-shadow: 0 0 0 4px rgba(79, 70, 229, 0.2);
            outline: none;
        }
        
        /* gradient save button with smooth transitions */
        .btn-gradient {
            background: linear-gradient(105deg, #4f46e5 0%, #7c3aed 100%);
            border: none;
            color: white;
            font-weight: 600;
            letter-spacing: 0.3px;
            transition: all 0.25s ease-in-out;
            box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
        }
        
        .btn-gradient:hover {
            background: linear-gradient(105deg, #4338ca 0%, #6d28d9 100%);
            transform: translateY(-2px);
            box-shadow: 0 8px 18px rgba(79, 70, 229, 0.25);
            color: white;
        }
        
        .btn-gradient:active {
            transform: translateY(1px);
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
        }
        
        /* subtle card enhancements */
        .card-custom {
            border-radius: 1.25rem;
            transition: transform 0.2s;
        }
        
        /* spacing and modern line-heights */
        .input-group-text {
            background-color: #f8fafc;
            border: 1px solid #e2e8f0;
            color: #475569;
        }
        
        .form-control {
            border: 1px solid #e2e8f0;
            padding: 0.6rem 1rem;
            font-size: 0.95rem;
        }
        
        /* rounded edges for all inputs and groups */
        .input-group-text, .form-control {
            border-radius: 0.75rem;
        }
        
        /* fixes for input group double rounding — make it seamless */
        .input-group > :not(:first-child):not(.dropdown-menu):not(.valid-tooltip):not(.valid-feedback):not(.invalid-tooltip):not(.invalid-feedback) {
            border-top-left-radius: 0;
            border-bottom-left-radius: 0;
        }
        
        .input-group > :not(:last-child):not(.dropdown-toggle):not(.dropdown-menu):not(.valid-tooltip):not(.valid-feedback):not(.invalid-tooltip):not(.invalid-feedback) {
            border-top-right-radius: 0;
            border-bottom-right-radius: 0;
        }
        
        /* optional: better back button link style */
        .back-link {
            font-weight: 500;
            transition: color 0.2s;
            display: inline-flex;
            align-items: center;
            gap: 0.4rem;
        }
        
        .back-link:hover {
            color: #4f46e5;
            text-decoration: underline !important;
        }
        
        /* logout button modern style */
        .logout-btn {
            border-radius: 2rem;
            padding: 0.4rem 1.2rem;
            font-weight: 500;
            font-size: 0.85rem;
            transition: all 0.2s;
        }
        
        .logout-btn:hover {
            background-color: #dc2626;
            color: white;
            border-color: #dc2626;
            transform: translateY(-1px);
        }
        
        /* responsive spacing */
        @media (max-width: 768px) {
            body {
                padding: 1rem 0;
            }
            .card-body {
                padding: 1.5rem;
            }
        }
    </style>
</head>
<body>

<div class="container">
    <!-- header area: title + logout (top-right corner) -->
    <div class="d-flex flex-wrap justify-content-between align-items-center mb-4 pb-1">
        <h1 class="h2 fw-semibold" style="color: #1e293b;">
            <i class="bi bi-people-fill me-2" style="color: #4f46e5;"></i>Employee Directory
        </h1>
        <a href="${pageContext.request.contextPath}/logout.jsp" class="btn btn-outline-danger logout-btn">
            <i class="bi bi-box-arrow-right me-1"></i> Logout
        </a>
    </div>
    
    <!-- responsive form row: desktop 1/3 to 1/2 width, mobile full width -->
    <div class="row justify-content-center">
        <div class="col-12 col-md-8 col-lg-6 col-xl-5">
            
            <!-- MODERN CARD LAYOUT: rounded corners, subtle shadow, smooth padding -->
            <div class="card card-custom shadow-lg border-0 overflow-hidden">
                <!-- dynamic card header: "Add Employee" or "Edit Employee" based on existing employee id -->
                <div class="card-header bg-white border-0 pt-4 px-4 pb-0">
                    <h3 class="card-title fw-bold mb-0" style="color: #0f172a;">
                        <i class="bi bi-person-badge me-2" style="color: #4f46e5;"></i>
                        <!-- ternary logic: if id is null or 0 → Add Employee, else Edit -->
                        ${empty employee.id or employee.id == 0 ? 'Add Employee' : 'Edit Employee'}
                    </h3>
                    <hr class="my-3 opacity-25">
                </div>
                
                <div class="card-body px-4 pb-4 pt-2">
                    <!-- form: backend logic fully preserved (action, method, hidden fields, EL values) -->
                    <form action="${pageContext.request.contextPath}/EmployeeController" method="POST">
                        
                        <!-- FULL NAME field with icon + placeholder -->
                        <div class="mb-4">
                            <label class="form-label fw-semibold text-secondary mb-2">
                                <i class="bi bi-person-fill me-1"></i> Full name
                            </label>
                            <div class="input-group">
                                <span class="input-group-text bg-light border-end-0">
                                    <i class="bi bi-person text-primary"></i>
                                </span>
                                <input type="text" class="form-control bg-white" name="name" 
                                       placeholder="e.g. John Carter" value="${employee.name}" 
                                       aria-label="Employee name">
                            </div>
                        </div>
                        
                        <!-- DATE OF BIRTH field with calendar icon (subtle icon enhancement) -->
                        <div class="mb-4">
                            <label class="form-label fw-semibold text-secondary mb-2">
                                <i class="bi bi-calendar-heart me-1"></i> Date of birth
                            </label>
                            <div class="input-group">
                                <span class="input-group-text bg-light border-end-0">
                                    <i class="bi bi-calendar3 text-primary"></i>
                                </span>
                                <input type="date" class="form-control bg-white" name="dob" 
                                       value="${employee.dob}" aria-label="Date of birth">
                            </div>
                            <div class="form-text text-muted small mt-1">Select date of birth</div>
                        </div>
                        
                        <!-- DEPARTMENT field with building icon + placeholder -->
                        <div class="mb-4">
                            <label class="form-label fw-semibold text-secondary mb-2">
                                <i class="bi bi-building me-1"></i> Department
                            </label>
                            <div class="input-group">
                                <span class="input-group-text bg-light border-end-0">
                                    <i class="bi bi-briefcase-fill text-primary"></i>
                                </span>
                                <input type="text" class="form-control bg-white" name="department" 
                                       placeholder="e.g. Engineering, Sales, HR" value="${employee.department}"
                                       aria-label="Department name">
                            </div>
                        </div>
                        
                        <!-- hidden ID field: intact for update operations -->
                        <input type="hidden" name="id" value="${employee.id}">
                        
                        <!-- GRADIENT SAVE BUTTON with rounded edges and hover effects -->
                        <div class="d-grid gap-2 d-md-block mt-4 pt-2">
                            <button type="submit" class="btn btn-gradient px-5 py-2 rounded-pill fw-semibold shadow-sm">
                                <i class="bi bi-check2-circle me-2"></i> Save Employee
                            </button>
                        </div>
                    </form>
                </div>
            </div>
            
            <!-- BACK TO LIST link: styled as subtle text link with hover effect (below form) -->
            <div class="text-center mt-5">
                <a href="${pageContext.request.contextPath}/EmployeeController?action=LIST" 
                   class="back-link text-decoration-none text-secondary">
                    <i class="bi bi-arrow-left-circle-fill me-1"></i> Back to Employee List
                </a>
            </div>
        </div>
    </div>
</div>

<!-- Bootstrap 5 JS Bundle (includes Popper) -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>