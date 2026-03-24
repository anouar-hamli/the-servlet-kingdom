<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>Login System | Modern Access</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,300;14..32,400;14..32,500;14..32,600;14..32,700&family=Roboto:wght@300;400;500;700&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Roboto', 'Segoe UI', 'Inter', system-ui, -apple-system, 'Helvetica Neue', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            background-attachment: fixed;
        }

        .modern-card {
            border: none;
            border-radius: 28px;
            background-color: #ffffff;
            box-shadow: 0 20px 35px -12px rgba(0, 0, 0, 0.2), 0 1px 3px rgba(0, 0, 0, 0.05);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
            overflow: hidden;
        }

        .modern-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 25px 40px -14px rgba(0, 0, 0, 0.25);
        }

        .card-header-custom {
            background: transparent;
            border-bottom: 1px solid rgba(0, 0, 0, 0.08);
            padding: 1.5rem 2rem 0.75rem 2rem;
        }

        .card-header-custom h3 {
            font-weight: 700;
            font-size: 1.85rem;
            letter-spacing: -0.3px;
            color: #1e293b;
            margin: 0;
            background: linear-gradient(120deg, #1e293b, #2d3a4e);
            background-clip: text;
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .card-body-custom {
            padding: 1.5rem 2rem 1.8rem 2rem;
        }

        .input-group-text {
            background-color: #f8fafc;
            border: 1px solid #e2e8f0;
            border-right: none;
            color: #4b5563;
            font-size: 1.1rem;
            padding: 0.75rem 1rem;
            border-radius: 16px 0 0 16px;
        }

        .form-control {
            border: 1px solid #e2e8f0;
            border-left: none;
            padding: 0.75rem 1rem;
            font-size: 1rem;
            font-weight: 500;
            color: #0f172a;
            background-color: #ffffff;
            transition: all 0.2s ease;
            border-radius: 0 16px 16px 0;
        }

        .form-control:focus {
            border-color: #8b5cf6;
            box-shadow: 0 0 0 3px rgba(139, 92, 246, 0.2);
            outline: none;
            background-color: #ffffff;
        }

        .form-control:focus + .input-group-text,
        .input-group:focus-within .input-group-text {
            border-color: #8b5cf6;
        }

        .form-control::placeholder {
            color: #94a3b8;
            font-weight: 400;
            font-size: 0.95rem;
        }

        .btn-login {
            background: linear-gradient(98deg, #6366f1 0%, #8b5cf6 100%);
            border: none;
            padding: 0.85rem 1rem;
            font-weight: 600;
            font-size: 1.05rem;
            letter-spacing: 0.3px;
            border-radius: 40px;
            transition: all 0.25s ease-in-out;
            box-shadow: 0 4px 10px rgba(99, 102, 241, 0.25);
            color: white;
            width: 100%;
        }

        .btn-login:hover {
            background: linear-gradient(98deg, #5b21b6 0%, #7c3aed 100%);
            transform: translateY(-2px);
            box-shadow: 0 12px 22px -10px rgba(99, 102, 241, 0.5);
        }

        .btn-login:active {
            transform: translateY(1px);
            transition: 0.05s;
        }

        .alert-custom {
            border-radius: 20px;
            font-size: 0.9rem;
            font-weight: 500;
            padding: 0.85rem 1.25rem;
            margin-bottom: 1.5rem;
            border: none;
            background-color: #fee2e2;
            color: #b91c1c;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .alert-custom .btn-close {
            filter: brightness(0.8);
            font-size: 0.7rem;
        }

        @media (max-width: 576px) {
            .card-header-custom {
                padding: 1.2rem 1.5rem 0.5rem 1.5rem;
            }
            .card-header-custom h3 {
                font-size: 1.6rem;
            }
            .card-body-custom {
                padding: 1.2rem 1.5rem 1.6rem 1.5rem;
            }
            .input-group-text {
                padding: 0.6rem 0.9rem;
            }
            .form-control {
                padding: 0.6rem 0.9rem;
                font-size: 0.95rem;
            }
            .btn-login {
                padding: 0.75rem 1rem;
                font-size: 1rem;
            }
        }

        @media (max-width: 380px) {
            .card-body-custom {
                padding: 1rem 1.2rem 1.4rem 1.2rem;
            }
        }

        .input-group {
            border-radius: 20px;
        }

        .card-wrapper {
            width: 100%;
            max-width: 460px;
            margin: 1rem;
        }

        .small-link {
            font-size: 0.85rem;
            font-weight: 500;
            color: #6c63ff;
            text-decoration: none;
            transition: color 0.2s;
        }

        .small-link:hover {
            color: #4338ca;
            text-decoration: underline;
        }

        .demo-hint {
            font-size: 0.75rem;
            color: #6c757d;
            text-align: center;
            margin-top: 1rem;
            opacity: 0.8;
        }
    </style>
</head>
<body>

    <div class="d-flex align-items-center justify-content-center min-vh-100 p-3">
        <div class="card-wrapper">
            <div class="card modern-card">
                <div class="card-header-custom">
                    <h3>Welcome back</h3>
                    <p class="text-muted mt-1 mb-0" style="font-size: 0.9rem; font-weight: 450;">Sign in to your account</p>
                </div>

                <div class="card-body-custom">
                    <div id="loginErrorAlert" class="alert alert-danger alert-dismissible fade" role="alert" style="display: none; border-radius: 20px; background: #ffe3e3; color: #b91c1c; border-left: 4px solid #dc2626;">
                        <i class="bi bi-exclamation-triangle-fill me-2"></i>
                        <span id="errorMessageText">Invalid login credentials</span>
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>

                    <form action="loginprocess" method="post" id="loginForm" novalidate>
                        <div class="input-group mb-4">
                            <span class="input-group-text" id="emailIcon">
                                <i class="bi bi-envelope-fill"></i>
                            </span>
                            <input type="email" name="email" id="email" class="form-control" 
                                   placeholder="Email address" aria-label="Email" 
                                   aria-describedby="emailIcon" required autofocus>
                        </div>

                        <div class="input-group mb-4">
                            <span class="input-group-text" id="passwordIcon">
                                <i class="bi bi-lock-fill"></i>
                            </span>
                            <input type="password" name="password" id="password" class="form-control" 
                                   placeholder="Password" aria-label="Password" 
                                   aria-describedby="passwordIcon" required>
                        </div>

                        <button type="submit" class="btn btn-login mt-2">
                            <i class="bi bi-box-arrow-in-right me-2"></i> Sign in
                        </button>

                        <div class="text-center mt-3">
                            <a href="#" class="small-link" tabindex="-1">Forgot password?</a>
                        </div>
                    </form>
                    
                    <div class="demo-hint">
                        <i class="bi bi-shield-lock"></i> Secure access · Enterprise ready
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
        (function() {
            function getUrlParameter(name) {
                const params = new URLSearchParams(window.location.search);
                return params.get(name);
            }

            const errorAlertDiv = document.getElementById('loginErrorAlert');
            const errorMessageSpan = document.getElementById('errorMessageText');

            const statusParam = getUrlParameter('status');
            
            let errorMessage = '';
            let showAlert = false;
            
            if (statusParam !== null && statusParam !== undefined) {
                showAlert = true;
                if (statusParam === 'false') {
                    errorMessage = 'Incorrect login details! Please check your email and password.';
                } 
                else {
                    errorMessage = 'Some error occurred! Unable to process your request. Please try again later.';
                }
            }
            
            const errorParam = getUrlParameter('error');
            if (!showAlert && errorParam !== null && errorParam !== undefined) {
                showAlert = true;
                errorMessage = 'Authentication failed. Invalid email or password.';
                if (statusParam !== null) {
                } else {
                    errorMessage = 'Login error: ' + decodeURIComponent(errorParam);
                }
            }
            
            if (showAlert && errorAlertDiv && errorMessageSpan) {
                errorMessageSpan.innerHTML = errorMessage;
                errorAlertDiv.style.display = 'flex';
                errorAlertDiv.classList.add('show');
                errorAlertDiv.classList.add('alert-dismissible');
                
                setTimeout(() => {
                    if (errorAlertDiv) {
                        errorAlertDiv.scrollIntoView({ behavior: 'smooth', block: 'center' });
                    }
                }, 100);
            } else {
                if (errorAlertDiv) {
                    errorAlertDiv.style.display = 'none';
                }
            }
            
            const emailPrefill = getUrlParameter('email');
            if (emailPrefill && document.getElementById('email')) {
                document.getElementById('email').value = emailPrefill;
            }
            
            if (showAlert) {
                console.log('[Login] Error message displayed: ' + errorMessage);
            }
        })();
    </script>
</body>
</html>