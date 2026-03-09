<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ page errorPage="error.jsp" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>About | BookBoard</title>
<%@ include file="base.jsp" %>

<style>

/* ================= PAGE BACKGROUND ================= */
body{
    background: linear-gradient(135deg,#eef2ff,#f8fafc);
    font-family: 'Segoe UI', sans-serif;
}

/* ================= HERO SECTION ================= */
.about-hero{
    background: linear-gradient(135deg,#4f46e5,#6366f1);
    color:white;
    padding:60px 30px;
    border-radius:14px;
    text-align:center;
    box-shadow:0 15px 40px rgba(79,70,229,0.35);
}

.about-hero h1{
    font-weight:700;
    letter-spacing:1px;
}

.about-hero p{
    opacity:0.9;
    font-size:16px;
}

/* ================= CONTENT CARD ================= */
.about-container{
    background:rgba(255,255,255,0.85);
    backdrop-filter:blur(12px);
    padding:40px;
    border-radius:14px;
    margin-top:-40px;
    box-shadow:0 20px 60px rgba(0,0,0,0.08);
}

/* ================= FEATURE BOX ================= */
.feature-box{
    padding:25px;
    border-radius:12px;
    background:white;
    transition:0.35s;
    height:100%;
    box-shadow:0 8px 25px rgba(0,0,0,0.05);
    border:1px solid #f1f5f9;
}

.feature-box:hover{
    transform:translateY(-8px);
    box-shadow:0 20px 40px rgba(0,0,0,0.12);
}

.feature-box h5{
    font-weight:600;
    color:#4f46e5;
}

/* ================= TECH BADGES ================= */
.tech-badge{
    display:inline-block;
    background:#eef2ff;
    color:#4338ca;
    padding:8px 14px;
    border-radius:30px;
    margin:6px;
    font-size:13px;
    font-weight:500;
}

/* ================= DEVELOPER CARDS ================= */
.dev-card{
    text-align:center;
    padding:25px;
    border-radius:16px;
    background:white;
    transition:0.35s;
    box-shadow:0 10px 30px rgba(0,0,0,0.08);
    border:1px solid #f1f5f9;
}

.dev-card:hover{
    transform:translateY(-10px);
    box-shadow:0 25px 60px rgba(0,0,0,0.15);
}

.dev-img{
    width:140px;
    height:140px;
    border-radius:50%;
    object-fit:cover;
    border:5px solid #eef2ff;
    margin-bottom:15px;
}

.role{
    color:#4f46e5;
    font-weight:600;
}

/* ================= SECTION HEADINGS ================= */
.section-title{
    font-weight:600;
    color:#111827;
    margin-bottom:15px;
}

/* ================= DIVIDER ================= */
.custom-hr{
    border:none;
    height:1px;
    background:#e5e7eb;
    margin:35px 0;
}

</style>
</head>

<body>

<%@ include file="navbar.jsp" %>

<div class="container mt-5 mb-5">

    <!-- HERO -->
    <div class="about-hero">
        <h1>About BookBoard</h1>
        <p>Your Digital Bookstore Experience</p>
    </div>

    <!-- MAIN CONTENT -->
    <div class="about-container">

        <p>
        <b>BookBoard</b> is an online bookstore designed to simplify discovering,
        selecting, and managing books. It provides readers with a smooth and
        intuitive digital experience without visiting physical stores.
        </p>

        <p>
        The system follows the <b>MVC architecture</b>, ensuring clean separation of
        business logic, presentation, and database handling for scalability.
        </p>

        <hr class="custom-hr">

        <h4 class="section-title">🎯 Objective</h4>
        <p>
        To provide students and readers with a platform where books can be explored
        anytime, anywhere with ease and accessibility.
        </p>

        <hr class="custom-hr">

        <h4 class="section-title">⚙ Technologies Used</h4>

        <div>
            <span class="tech-badge">Java (Servlet & JSP)</span>
            <span class="tech-badge">Spring Boot</span>
            <span class="tech-badge">Spring Data JPA</span>
            <span class="tech-badge">Spring Security</span>
            <span class="tech-badge">MySQL</span>
            <span class="tech-badge">Bootstrap</span>
            <span class="tech-badge">HTML & CSS</span>
            <span class="tech-badge">MVC Pattern</span>
        </div>

        <hr class="custom-hr">

        <h4 class="section-title">✨ Key Features</h4>

        <div class="row mt-4">

            <div class="col-md-4 mb-3">
                <div class="feature-box">
                    <h5>📚 Category-Based Browsing</h5>
                    <p>Explore books by genres like History, Poetry, Novels, and more.</p>
                </div>
            </div>

            <div class="col-md-4 mb-3">
                <div class="feature-box">
                    <h5>🛒 Cart Management</h5>
                    <p>Add books to cart and manage selections easily.</p>
                </div>
            </div>

            <div class="col-md-4 mb-3">
                <div class="feature-box">
                    <h5>💻 Responsive Interface</h5>
                    <p>Optimized UI for desktop, tablet, and mobile users.</p>
                </div>
            </div>

        </div>

        <hr class="custom-hr">

        <h5 class="text-center">
        Developed as an academic project to demonstrate Java Web Development
        using Spring Boot and MySQL.
        </h5>

    </div>
</div>

<!-- DEVELOPERS -->
<div class="container mb-5">
    <h3 class="text-center mb-4">Developed By</h3>

    <div class="row justify-content-center">

        <div class="col-md-3 m-3 dev-card">
            <img src="img/Adii_img.jpeg" class="dev-img">
            <h5>Adinath Chalwad</h5>
            <p class="text-muted">BSc Computer Management</p>
            <p class="role">Full Stack Developer</p>
        </div>

        <div class="col-md-3 m-3 dev-card">
            <img src="img/pavan_img.jpeg" class="dev-img">
            <h5>Pavankumar Banapure</h5>
            <p class="text-muted">BSc Computer Management</p>
            <p class="role">Frontend Developer</p>
        </div>

        <div class="col-md-3 m-3 dev-card">
            <img src="img/Bapu_img.jpeg" class="dev-img">
            <h5>Bapusaheb Deshmukh</h5>
            <p class="text-muted">BSc Computer Management</p>
            <p class="role">UI / Testing</p>
        </div>

    </div>
</div>

<%@ include file="footer.jsp" %>

</body>
</html>