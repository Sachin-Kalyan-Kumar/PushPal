<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en" data-bs-theme="dark">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>PUSHPAL Fitness</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">

    <style>
        :root {
            --brand-color: #00ff9d;
            --brand-color-dark: #002e1c;
        }
        body {
            font-family: 'Inter', sans-serif;
            background-color: #0a0a0a;
            background-image: 
                radial-gradient(at 10% 15%, hsla(158, 100%, 50%, 0.2) 0px, transparent 50%),
                radial-gradient(at 80% 20%, hsla(210, 100%, 50%, 0.2) 0px, transparent 50%),
                radial-gradient(at 20% 80%, hsla(300, 100%, 50%, 0.15) 0px, transparent 50%),
                radial-gradient(at 80% 85%, hsla(40, 100%, 50%, 0.15) 0px, transparent 50%);
            background-attachment: fixed;
            color: #f0f0f0;
        }
        .card, .list-group-item, .alert {
            background: rgba(20, 20, 20, 0.6); 
            backdrop-filter: blur(12px) saturate(150%);
            -webkit-backdrop-filter: blur(12px) saturate(150%);
            border-radius: 1rem; 
            border: 1px solid rgba(255, 255, 255, 0.1);
            box-shadow: 0 8px 32px 0 rgba(0, 0, 0, 0.3);
        }
        .navbar {
            background: rgba(10, 10, 10, 0.75);
            backdrop-filter: blur(12px) saturate(150%);
            -webkit-backdrop-filter: blur(12px) saturate(150%);
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }
        .navbar-brand {
            font-weight: 800;
            font-size: 1.5rem;
            color: var(--brand-color) !important;
        }
        .navbar-brand:hover { color: #fff !important; }
        .nav-link { font-weight: 500; }
        .nav-link.active { color: var(--brand-color) !important; font-weight: 700; }
        .btn-primary {
            background-color: var(--brand-color);
            border: none;
            color: #000;
            font-weight: 700;
            border-radius: 0.5rem; 
            transition: all 0.2s ease;
        }
        .btn-primary:hover {
            background-color: #fff;
            color: #000;
            transform: translateY(-2px);
            box-shadow: 0 4px 15px rgba(0, 255, 157, 0.3);
        }
        .btn-outline-primary {
            color: var(--brand-color);
            border-color: var(--brand-color);
            font-weight: 600;
            border-radius: 0.5rem;
            transition: all 0.2s ease;
        }
        .btn-outline-primary:hover {
            background-color: var(--brand-color);
            border-color: var(--brand-color);
            color: #000;
            transform: translateY(-2px);
            box-shadow: 0 4px 15px rgba(0, 255, 157, 0.3);
        }
        .form-control {
            background-color: rgba(0, 0, 0, 0.3);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 0.5rem;
        }
        .form-control:focus {
            background-color: rgba(0, 0, 0, 0.3);
            box-shadow: 0 0 0 3px var(--brand-color-dark);
            border-color: var(--brand-color);
        }
        a, .text-primary { color: var(--brand-color) !important; }
        .badge.bg-primary {
            background-color: var(--brand-color) !important;
            color: #000 !important;
            font-weight: 600;
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark sticky-top">
        <div class="container-fluid">
            <a class="navbar-brand" href="dashboard.jsp">PUSHPAL</a>
            <div class="collapse navbar-collapse">
                <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                    <li class="nav-item"><a class="nav-link" href="dashboard.jsp">Dashboard</a></li>
                    <li class="nav-item"><a class="nav-link" href="log_workout.jsp">Log Workout</a></li>
                    <li class="nav-item"><a class="nav-link" href="progress.jsp">My Progress</a></li>
                    <li class="nav-item"><a class="nav-link" href="partners.jsp">Find Partner</a></li>
                    <li class="nav-item"><a class="nav-link" href="challenges.jsp">Challenges</a></li>
                    <li class="nav-item"><a class="nav-link" href="gym_status.jsp">Gym Status</a></li>
                </ul>
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="btn btn-outline-primary" href="logout.jsp">Logout</a></li>
                </ul>
            </div>
        </div>
    </nav>
    
    <div class="container mt-4 mb-5">