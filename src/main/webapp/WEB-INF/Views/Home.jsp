<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="description"
          content="Rajdhani Super Speciality Hospital - Oncology. Cancer care with compassion, led by Dr. Manoj Srivastava.">

    <title>Rajdhani Super Speciality Hospital - Oncology</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
          rel="stylesheet">

    <!-- Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&family=Playfair+Display:wght@600;700;800&display=swap"
          rel="stylesheet">

    <script>
        function showLoginAlert() {
            alert("Please login first!");
            window.location.href = "${pageContext.request.contextPath}/login";
        }
    </script>

    <style>

        :root{
            --navy:#0a1530;
            --navy-2:#0f2147;
            --gold:#d4af37;
            --gold-soft:#f0d98a;
            --ribbon:#7b4bd6;
            --ink:#1c2540;
            --muted:#6b7590;
            --soft:#f5f7fb;
        }

        html{ scroll-behavior:smooth; }

        body{
            font-family:'Inter',sans-serif;
            color:var(--ink);
            background:#fff;
            overflow-x:hidden;
        }

        h1,h2,h3,.serif{
            font-family:'Playfair Display',serif;
        }

        .gold{ color:var(--gold); }

        /* ---------- NAVBAR ---------- */

        .site-nav{
            background:rgba(10,21,48,.55);
            backdrop-filter:blur(10px);
            transition:.3s;
            padding:14px 0;
        }

        .site-nav.scrolled{
            background:rgba(10,21,48,.97);
            padding:8px 0;
            box-shadow:0 4px 20px rgba(0,0,0,.3);
        }

        .site-nav .navbar-brand{
            font-family:'Playfair Display',serif;
            font-weight:700;
            line-height:1.1;
        }

        .site-nav .navbar-brand small{
            display:block;
            font-family:'Inter',sans-serif;
            font-size:11px;
            letter-spacing:3px;
            color:var(--gold);
            text-transform:uppercase;
        }

        .site-nav .nav-link{
            color:#e8ecf7;
            font-weight:500;
        }

        .site-nav .nav-link:hover{ color:var(--gold); }
        .site-nav .dropdown-menu{ border:0; border-radius:14px; box-shadow:0 18px 40px rgba(0,0,0,.25); padding:8px; }
        .site-nav .dropdown-item{ border-radius:10px; padding:9px 14px; }
        .site-nav .dropdown-item:hover{ background:#efe6ff; color:var(--navy); }
        .doc-card{ background:#fff; border:1px solid #e8ecf5; border-radius:22px; padding:30px; height:100%; transition:.35s; }
        .doc-card:hover{ transform:translateY(-8px); box-shadow:0 22px 45px rgba(15,33,71,.15); }
        .doc-card .avatar{ width:84px; height:84px; border-radius:50%; object-fit:cover; border:3px solid var(--gold); }
        .doc-card .mono{ width:84px; height:84px; border-radius:50%; background:linear-gradient(135deg,#1b2f66,#4b2c9a); color:var(--gold-soft); display:flex; align-items:center; justify-content:center; font-family:'Playfair Display',serif; font-size:32px; font-weight:800; border:3px solid var(--gold); }
        .scheme-pill{ display:inline-flex; align-items:center; gap:8px; background:#fff; border:1px solid #e8ecf5; border-radius:50px; padding:10px 18px; margin:6px; font-weight:600; font-size:14px; }
        .scheme-pill i{ color:var(--ribbon); }
        .post-mini{ background:#fff; border:1px solid #e8ecf5; border-radius:18px; padding:24px; height:100%; transition:.3s; }
        .post-mini:hover{ transform:translateY(-6px); box-shadow:0 18px 40px rgba(15,33,71,.12); }
        .post-mini .meta{ font-size:12px; letter-spacing:1px; text-transform:uppercase; color:var(--ribbon); font-weight:600; }
        .post-mini a{ color:var(--ink); text-decoration:none; }

        .btn-gold{
            background:linear-gradient(135deg,#f0d98a,#d4af37);
            color:#1a1a1a;
            font-weight:600;
            border:none;
            border-radius:50px;
            padding:12px 30px;
            transition:.3s;
        }

        .btn-gold:hover{
            color:#000;
            transform:translateY(-3px);
            box-shadow:0 10px 25px rgba(212,175,55,.45);
        }

        .btn-ghost{
            color:#fff;
            border:1.5px solid rgba(255,255,255,.6);
            border-radius:50px;
            padding:12px 30px;
            font-weight:500;
            transition:.3s;
        }

        .btn-ghost:hover{
            background:#fff;
            color:var(--navy);
        }

        /* ---------- HERO ---------- */

        .hero{
            position:relative;
            min-height:100vh;
            padding:130px 0 90px;
            color:#fff;
            display:flex;
            align-items:center;
            background:
                radial-gradient(circle at 80% 20%, rgba(123,75,214,.35), transparent 45%),
                radial-gradient(circle at 10% 90%, rgba(212,175,55,.18), transparent 40%),
                linear-gradient(135deg,#050c1f 0%,#0a1530 50%,#12295a 100%);
            overflow:hidden;
        }

        .hero::before{
            content:"";
            position:absolute;
            inset:0;
            background-image:radial-gradient(rgba(255,255,255,.08) 1px, transparent 1px);
            background-size:34px 34px;
            opacity:.5;
        }

        .hero .container{ position:relative; z-index:2; }

        .ribbon-pill{
            display:inline-flex;
            align-items:center;
            gap:8px;
            background:rgba(123,75,214,.25);
            border:1px solid rgba(123,75,214,.7);
            color:#e6d9ff;
            padding:7px 18px;
            border-radius:50px;
            font-size:14px;
            letter-spacing:1px;
        }

        .hero h1{
            font-size:clamp(38px,5.2vw,68px);
            font-weight:800;
            line-height:1.1;
            margin:22px 0;
        }

        .hero h1 .grad{
            background:linear-gradient(90deg,#f0d98a,#d4af37,#f0d98a);
            -webkit-background-clip:text;
            -webkit-text-fill-color:transparent;
        }

        .hero p.lead{
            color:#c9d3ec;
            max-width:540px;
        }

        .tagline{
            letter-spacing:4px;
            font-size:13px;
            color:var(--gold-soft);
            text-transform:uppercase;
        }

        .hero-stats{
            display:flex;
            gap:34px;
            margin-top:44px;
            flex-wrap:wrap;
        }

        .hero-stats h3{
            font-size:40px;
            margin:0;
            color:var(--gold);
        }

        .hero-stats span{
            font-size:13px;
            color:#aab6d6;
            text-transform:uppercase;
            letter-spacing:1px;
        }

        .photo-wrap{
            position:relative;
            max-width:440px;
            margin:auto;
        }

        .photo-wrap::before{
            content:"";
            position:absolute;
            inset:-14px;
            border:2px solid var(--gold);
            border-radius:26px;
            transform:rotate(3deg);
            opacity:.7;
        }

        .photo-wrap img{
            position:relative;
            width:100%;
            border-radius:22px;
            box-shadow:0 30px 60px rgba(0,0,0,.55);
        }

        .float-badge{
            position:absolute;
            background:#fff;
            color:var(--ink);
            border-radius:14px;
            padding:10px 16px;
            box-shadow:0 12px 30px rgba(0,0,0,.35);
            font-size:13px;
            font-weight:600;
            display:flex;
            align-items:center;
            gap:10px;
            animation:floaty 5s ease-in-out infinite;
            z-index:3;
        }

        .float-badge i{
            font-size:22px;
            color:var(--ribbon);
        }

        .float-badge.b1{ top:8%; left:-40px; }
        .float-badge.b2{ bottom:14%; right:-36px; animation-delay:1.5s; }

        @keyframes floaty{
            0%,100%{ transform:translateY(0); }
            50%{ transform:translateY(-12px); }
        }

        /* ---------- TRUST STRIP ---------- */

        .trust{
            background:var(--navy);
            color:#aab6d6;
            padding:22px 0;
            border-top:1px solid rgba(212,175,55,.3);
            text-align:center;
        }

        .trust span{
            margin:0 22px;
            font-weight:600;
            letter-spacing:1px;
        }

        .trust i{ color:var(--gold); margin-right:6px; }

        /* ---------- SECTIONS ---------- */

        section.block{ padding:90px 0; }

        .eyebrow{
            color:var(--ribbon);
            font-weight:600;
            letter-spacing:3px;
            font-size:13px;
            text-transform:uppercase;
        }

        .section-title{
            font-size:clamp(30px,4vw,44px);
            font-weight:700;
            margin:10px 0 14px;
        }

        .section-sub{
            color:var(--muted);
            max-width:620px;
            margin:auto;
        }

        /* MD */

        .md-card-big{
            background:linear-gradient(135deg,#0a1530,#12295a);
            color:#fff;
            border-radius:26px;
            padding:50px;
            position:relative;
            overflow:hidden;
            box-shadow:0 25px 60px rgba(10,21,48,.35);
        }

        .md-card-big::after{
            content:"\201C";
            position:absolute;
            top:-40px;
            right:30px;
            font-family:'Playfair Display',serif;
            font-size:260px;
            color:rgba(212,175,55,.15);
        }

        .md-photo{
            width:100%;
            border-radius:20px;
            border:3px solid var(--gold);
            box-shadow:0 20px 40px rgba(0,0,0,.4);
        }

        .md-quote{
            border-left:4px solid var(--gold);
            padding-left:18px;
            font-style:italic;
            color:#dbe3f0;
            font-size:18px;
        }

        .chip{
            display:inline-block;
            background:rgba(255,255,255,.1);
            border:1px solid rgba(212,175,55,.5);
            color:var(--gold-soft);
            border-radius:50px;
            padding:6px 16px;
            font-size:13px;
            margin:0 8px 8px 0;
        }

        /* specialties */

        .spec-card{
            background:#fff;
            border-radius:20px;
            padding:34px 26px;
            height:100%;
            border:1px solid #e8ecf5;
            transition:.35s;
            position:relative;
            overflow:hidden;
        }

        .spec-card::before{
            content:"";
            position:absolute;
            left:0; top:0;
            height:4px; width:0;
            background:linear-gradient(90deg,var(--gold),var(--ribbon));
            transition:.4s;
        }

        .spec-card:hover{
            transform:translateY(-10px);
            box-shadow:0 22px 45px rgba(15,33,71,.15);
        }

        .spec-card:hover::before{ width:100%; }

        .spec-icon{
            width:68px;
            height:68px;
            border-radius:18px;
            background:linear-gradient(135deg,#efe6ff,#fff4d1);
            color:var(--ribbon);
            font-size:32px;
            display:flex;
            align-items:center;
            justify-content:center;
            margin-bottom:18px;
        }

        .spec-card h5{ font-weight:700; }
        .spec-card p{ color:var(--muted); font-size:15px; margin:0; }

        /* why us */

        .why{
            background:var(--soft);
        }

        .why-card{
            text-align:center;
            padding:34px 24px;
        }

        .why-card .ring{
            width:90px;
            height:90px;
            margin:0 auto 18px;
            border-radius:50%;
            border:2px dashed var(--gold);
            display:flex;
            align-items:center;
            justify-content:center;
            font-size:38px;
            color:var(--navy);
            background:#fff;
            transition:.4s;
        }

        .why-card:hover .ring{
            transform:rotate(12deg) scale(1.08);
            background:var(--gold-soft);
        }

        /* journey */

        .journey{
            position:relative;
            display:flex;
            flex-wrap:wrap;
            justify-content:space-between;
            gap:20px;
            margin-top:50px;
        }

        .journey::before{
            content:"";
            position:absolute;
            top:36px;
            left:8%;
            right:8%;
            height:2px;
            background:repeating-linear-gradient(90deg,var(--gold) 0 8px,transparent 8px 16px);
        }

        .step{
            flex:1 1 150px;
            text-align:center;
            position:relative;
        }

        .step .dot{
            width:72px;
            height:72px;
            margin:0 auto 14px;
            border-radius:50%;
            background:linear-gradient(135deg,var(--navy),var(--navy-2));
            color:var(--gold);
            font-size:28px;
            display:flex;
            align-items:center;
            justify-content:center;
            box-shadow:0 10px 25px rgba(10,21,48,.3);
            border:4px solid #fff;
        }

        .step h6{ font-weight:700; }
        .step p{ font-size:13px; color:var(--muted); }

        /* platform */

        .platform{
            background:linear-gradient(135deg,#050c1f,#0f2147);
            color:#fff;
        }

        .plat-card{
            background:rgba(255,255,255,.06);
            border:1px solid rgba(255,255,255,.14);
            border-radius:20px;
            padding:34px 26px;
            height:100%;
            text-align:center;
            transition:.35s;
        }

        .plat-card:hover{
            transform:translateY(-8px);
            background:rgba(255,255,255,.1);
            border-color:var(--gold);
        }

        .plat-card i.big{
            font-size:52px;
            color:var(--gold);
        }

        .plat-card p{ color:#b9c4e0; }

        /* CTA */

        .cta{
            background:linear-gradient(120deg,var(--ribbon),#4b2c9a);
            color:#fff;
            text-align:center;
            padding:80px 0;
        }

        /* footer */

        footer{
            background:#050c1f;
            color:#8d99b8;
            padding:50px 0 20px;
        }

        footer h6{ color:#fff; }
        footer a{ color:#8d99b8; text-decoration:none; }
        footer a:hover{ color:var(--gold); }

        /* reveal animation */

        .reveal{
            opacity:0;
            transform:translateY(40px);
            transition:all .8s ease;
        }

        .reveal.show{
            opacity:1;
            transform:none;
        }

        @media(max-width:991px){
            .float-badge.b1{ left:0; }
            .float-badge.b2{ right:0; }
            .md-card-big{ padding:28px; }
            .journey::before{ display:none; }
        }

    </style>

</head>

<body>

<!-- ================= NAVBAR ================= -->

<nav class="navbar navbar-expand-xl navbar-dark fixed-top site-nav" id="mainNav">

    <div class="container">

        <a class="navbar-brand"
           href="${pageContext.request.contextPath}/">

            <i class="bi bi-hospital gold"></i>
            Rajdhani Super Speciality Hospital
            <small>Oncology</small>

        </a>

        <button class="navbar-toggler"
                type="button"
                data-bs-toggle="collapse"
                data-bs-target="#navbarNav">

            <span class="navbar-toggler-icon"></span>

        </button>

        <div class="collapse navbar-collapse" id="navbarNav">

            <ul class="navbar-nav ms-auto align-items-lg-center">

                <li class="nav-item">
                    <a class="nav-link" href="#managing-director">Managing Director</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="#specialities">Specialities</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="#journey">Care Journey</a>
                </li>

                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" data-bs-toggle="dropdown">Our Doctors</a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/dr-manoj-kumar-srivastava-cancer-surgeon-lucknow">Dr. Manoj Kumar Srivastava</a></li>
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/dr-nishee-srivastava-radiation-oncologist-lucknow">Dr. Nishee Srivastava</a></li>
                    </ul>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/centres-and-schemes">Centres &amp; Schemes</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/blog">Health Articles</a>
                </li>

                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" data-bs-toggle="dropdown">For Patients</a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/request-callback">Request a Call Back</a></li>
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/consultation-booking">Consultation Booking Form</a></li>
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/testimonial-consent">Testimonial Consent Form</a></li>
                    </ul>
                </li>

                <!-- DASHBOARD / LOGIN / LOGOUT (session attribute is loggedInUser, set by LoginController) -->

                <c:choose>

                    <c:when test="${not empty sessionScope.loggedInUser}">

                        <li class="nav-item">
                            <c:choose>
                                <c:when test="${sessionScope.loggedInUser.role == 'ADMIN'}">
                                    <a class="nav-link" href="${pageContext.request.contextPath}/admin/dashboard">Admin</a>
                                </c:when>
                                <c:when test="${sessionScope.loggedInUser.role == 'DOCTOR'}">
                                    <a class="nav-link" href="${pageContext.request.contextPath}/doctors/dashboard">Dashboard</a>
                                </c:when>
                                <c:otherwise>
                                    <a class="nav-link" href="${pageContext.request.contextPath}/patient/dashboard">Dashboard</a>
                                </c:otherwise>
                            </c:choose>
                        </li>

                        <li class="nav-item ms-lg-2">
                            <a class="btn btn-danger btn-sm rounded-pill px-3"
                               href="${pageContext.request.contextPath}/logout">Logout</a>
                        </li>

                    </c:when>

                    <c:otherwise>

                        <li class="nav-item ms-lg-3">
                            <a class="btn btn-outline-light btn-sm rounded-pill px-3"
                               href="${pageContext.request.contextPath}/login">Login</a>
                        </li>

                        <li class="nav-item ms-lg-2">
                            <a class="btn btn-gold btn-sm px-3 py-1"
                               href="${pageContext.request.contextPath}/register">Register</a>
                        </li>

                    </c:otherwise>

                </c:choose>

            </ul>

        </div>

    </div>

</nav>

<!-- ================= HERO ================= -->

<section class="hero">

    <div class="container">

        <div class="row align-items-center g-5">

            <div class="col-lg-7">

                <span class="ribbon-pill">
                    <i class="bi bi-suit-heart-fill"></i>
                    Cancer Care With Compassion
                </span>

                <h1>
                    Rajdhani Super Speciality Hospital
                    <span class="grad">Oncology</span>
                </h1>

                <p class="tagline">
                    Expert Care &nbsp;•&nbsp; Precise Surgery &nbsp;•&nbsp; Better Outcomes
                </p>

                <p class="lead fs-5">
                    A dedicated cancer centre led by <strong>Dr. Manoj Srivastava</strong>,
                    Managing Director and Senior Oncology Surgeon, bringing
                    Tata Memorial, RGCI and KGMU-trained expertise to every patient.
                </p>

                <div class="mt-4 d-flex flex-wrap gap-3">

                    <c:choose>

                        <c:when test="${not empty sessionScope.loggedInPatient}">

                            <a href="${pageContext.request.contextPath}/appointments"
                               class="btn btn-gold btn-lg">
                                <i class="bi bi-calendar-check me-2"></i>Book Appointment
                            </a>

                        </c:when>

                        <c:otherwise>

                            <a href="${pageContext.request.contextPath}/consultation-booking"
                               class="btn btn-gold btn-lg">
                                <i class="bi bi-calendar-check me-2"></i>Book Consultation
                            </a>

                        </c:otherwise>

                    </c:choose>

                    <a href="${pageContext.request.contextPath}/request-callback" class="btn btn-ghost btn-lg">
                        Request a Call Back
                    </a>

                </div>

                <div class="hero-stats">

                    <div>
                        <h3><span class="counter" data-target="6">0</span></h3>
                        <span>Cancer Specialities</span>
                    </div>

                    <div>
                        <h3><span class="counter" data-target="3">0</span></h3>
                        <span>Premier Institutes</span>
                    </div>

                    <div>
                        <h3>MCh</h3>
                        <span>Surgical Oncology</span>
                    </div>

                </div>

            </div>

            <div class="col-lg-5">

                <div class="photo-wrap">

                    <div class="float-badge b1">
                        <i class="bi bi-patch-check-fill"></i>
                        MCh Surgical Oncology
                    </div>

                    <img src="${pageContext.request.contextPath}/resources/images/dr-manoj-srivastava.jpeg"
                         alt="Dr. Manoj Srivastava - Managing Director">

                    <div class="float-badge b2">
                        <i class="bi bi-shield-check"></i>
                        Advanced Technology
                    </div>

                </div>

            </div>

        </div>

    </div>

</section>

<!-- ================= TRUST STRIP ================= -->

<div class="trust">

    <div class="container">

        <span><i class="bi bi-award"></i>Tata Memorial Hospital, Mumbai</span>
        <span><i class="bi bi-award"></i>Rajiv Gandhi Cancer Institute, New Delhi</span>
        <span><i class="bi bi-award"></i>KGMU, Lucknow</span>

    </div>

</div>

<!-- ================= MANAGING DIRECTOR ================= -->

<section class="block" id="managing-director">

    <div class="container">

        <div class="text-center mb-5 reveal">

            <div class="eyebrow">Leadership</div>

            <h2 class="section-title">A Steady Hand. A Doctor Who Listens.</h2>

            <p class="section-sub">
                Meet the surgeon and Managing Director guiding every
                patient and family through their cancer journey.
            </p>

        </div>

        <div class="md-card-big reveal">

            <div class="row align-items-center g-5">

                <div class="col-lg-4">

                    <img src="${pageContext.request.contextPath}/resources/images/dr-manoj-srivastava.jpeg"
                         alt="Dr. Manoj Srivastava"
                         class="md-photo">

                </div>

                <div class="col-lg-8">

                    <div class="gold fw-bold" style="letter-spacing:3px;">MANAGING DIRECTOR</div>

                    <h2 class="display-5 fw-bold mb-1">Dr. Manoj Srivastava</h2>

                    <p class="gold mb-2">Managing Director &amp; Senior Oncology Surgeon</p>

                    <div class="mb-3">
                        <span class="chip">MBBS</span>
                        <span class="chip">MS (General Surgery)</span>
                        <span class="chip">MCh (Surgical Oncology)</span>
                        <span class="chip">Former Asst. Professor, KGMU</span>
                    </div>

                    <p style="color:#d3dcf0;">
                        Dr. Manoj Srivastava is a distinguished Senior Surgical Oncologist whose career
                        brings together rigorous academic leadership and vast frontline surgical
                        experience at <strong>Tata Memorial Hospital (Mumbai)</strong>,
                        <strong>Rajiv Gandhi Cancer Institute &amp; Research Centre (New Delhi)</strong>
                        and <strong>King George's Medical University (Lucknow)</strong>.
                        He has guided thousands of patients and families through complex cancer
                        diagnoses with clarity, surgical precision and deep empathy &mdash; focusing not
                        merely on removing disease, but on preserving dignity, organ function and
                        quality of life long after recovery.
                    </p>

                    <p class="md-quote">
                        Behind every scan, biopsy report and surgical plan is a human being with loved
                        ones waiting outside the consultation room. You will never be rushed, and your
                        questions will always be answered in plain, honest language.
                    </p>

                    <a href="${pageContext.request.contextPath}/consultation-booking" class="btn btn-gold mt-2">
                        Book a Consultation <i class="bi bi-arrow-right ms-1"></i>
                    </a>
                    <a href="${pageContext.request.contextPath}/dr-manoj-kumar-srivastava-cancer-surgeon-lucknow" class="btn btn-ghost mt-2 ms-2">
                        Full profile
                    </a>

                </div>

            </div>

        </div>

    </div>

</section>

<!-- ================= SPECIALITIES ================= -->

<section class="block why" id="specialities">

    <div class="container">

        <div class="text-center mb-5 reveal">

            <div class="eyebrow">Areas of Expertise</div>

            <h2 class="section-title">Comprehensive Cancer Surgery</h2>

            <p class="section-sub">
                Organ-preserving and minimally invasive surgeries tailored
                to each patient's exact stage and medical profile.
            </p>

        </div>

        <div class="row g-4">

            <div class="col-md-6 col-lg-4 reveal">
                <div class="spec-card">
                    <div class="spec-icon"><i class="bi bi-activity"></i></div>
                    <h5>GI &amp; Hepatobiliary Cancers</h5>
                    <p>Stomach, colorectal, oesophageal, pancreatic and liver cancers using modern, evidence-driven techniques.</p>
                </div>
            </div>

            <div class="col-md-6 col-lg-4 reveal">
                <div class="spec-card">
                    <div class="spec-icon"><i class="bi bi-balloon-heart"></i></div>
                    <h5>Breast Cancer</h5>
                    <p>Breast-conserving surgery, sentinel node biopsy and oncoplastic reconstruction that preserves confidence.</p>
                </div>
            </div>

            <div class="col-md-6 col-lg-4 reveal">
                <div class="spec-card">
                    <div class="spec-icon"><i class="bi bi-person-bounding-box"></i></div>
                    <h5>Head &amp; Neck Cancers</h5>
                    <p>Oral, throat, thyroid and salivary gland cancers with focus on speech, swallowing and aesthetics.</p>
                </div>
            </div>

            <div class="col-md-6 col-lg-4 reveal">
                <div class="spec-card">
                    <div class="spec-icon"><i class="bi bi-lungs"></i></div>
                    <h5>Thoracic Cancers</h5>
                    <p>Multidisciplinary surgical care for lung and mediastinal tumours.</p>
                </div>
            </div>

            <div class="col-md-6 col-lg-4 reveal">
                <div class="spec-card">
                    <div class="spec-icon"><i class="bi bi-gender-female"></i></div>
                    <h5>Gynecologic Cancers</h5>
                    <p>Specialised management of ovarian, uterine and cervical cancers, with urologic oncology support.</p>
                </div>
            </div>

            <div class="col-md-6 col-lg-4 reveal">
                <div class="spec-card">
                    <div class="spec-icon"><i class="bi bi-bandaid"></i></div>
                    <h5>Soft Tissue &amp; Sarcoma</h5>
                    <p>Expert resection of soft-tissue and musculoskeletal tumours with limb and function preservation.</p>
                </div>
            </div>

        </div>

    </div>

</section>

<!-- ================= WHY US ================= -->

<section class="block">

    <div class="container">

        <div class="row g-4 text-center">

            <div class="col-md-4 reveal">
                <div class="why-card">
                    <div class="ring"><i class="bi bi-scissors"></i></div>
                    <h5 class="fw-bold">Expert in Cancer Surgery</h5>
                    <p class="text-muted">Super-specialist trained at India's premier cancer centres.</p>
                </div>
            </div>

            <div class="col-md-4 reveal">
                <div class="why-card">
                    <div class="ring"><i class="bi bi-people"></i></div>
                    <h5 class="fw-bold">Patient-Focused Approach</h5>
                    <p class="text-muted">Clear, jargon-free guidance so families can decide with confidence.</p>
                </div>
            </div>

            <div class="col-md-4 reveal">
                <div class="why-card">
                    <div class="ring"><i class="bi bi-cpu"></i></div>
                    <h5 class="fw-bold">Advanced Technology</h5>
                    <p class="text-muted">Evidence-driven techniques backed by a digital patient platform.</p>
                </div>
            </div>

        </div>

    </div>

</section>

<!-- ================= CARE JOURNEY ================= -->

<section class="block why" id="journey">

    <div class="container">

        <div class="text-center reveal">

            <div class="eyebrow">Your Care Journey</div>

            <h2 class="section-title">We Walk Every Step With You</h2>

        </div>

        <div class="journey reveal">

            <div class="step">
                <div class="dot"><i class="bi bi-person-plus"></i></div>
                <h6>Register</h6>
                <p>Create your patient profile online in minutes.</p>
            </div>

            <div class="step">
                <div class="dot"><i class="bi bi-calendar2-check"></i></div>
                <h6>Book</h6>
                <p>Choose your doctor and appointment slot.</p>
            </div>

            <div class="step">
                <div class="dot"><i class="bi bi-chat-heart"></i></div>
                <h6>Consult</h6>
                <p>Unhurried consultation, reports explained plainly.</p>
            </div>

            <div class="step">
                <div class="dot"><i class="bi bi-diagram-3"></i></div>
                <h6>Tumour Board</h6>
                <p>Surgery, chemo and radiation insights combined.</p>
            </div>

            <div class="step">
                <div class="dot"><i class="bi bi-heart-pulse"></i></div>
                <h6>Recover</h6>
                <p>Focus on faster recovery and quality of life.</p>
            </div>

        </div>

    </div>

</section>

<!-- ================= OUR DOCTORS ================= -->

<section class="block" id="doctors">

    <div class="container">

        <div class="text-center mb-5 reveal">
            <div class="eyebrow">Our Doctors</div>
            <h2 class="section-title">Surgery and radiotherapy, under one plan</h2>
            <p class="section-sub">Two senior oncologists working together so you receive one coordinated treatment plan.</p>
        </div>

        <div class="row g-4 justify-content-center">

            <div class="col-md-6 col-lg-5 reveal">
                <div class="doc-card">
                    <div class="d-flex align-items-center gap-3 mb-3">
                        <img class="avatar" src="${pageContext.request.contextPath}/resources/images/dr-manoj-srivastava.jpeg" alt="Dr. Manoj Kumar Srivastava">
                        <div>
                            <h4 class="mb-0 serif">Dr. Manoj Kumar Srivastava</h4>
                            <small class="text-muted">MS, MCh (Surgical Oncology)</small>
                        </div>
                    </div>
                    <p class="text-muted">Senior cancer surgeon with 20+ years in oncology. Ex-Assistant Professor, KGMU; trained at Tata Memorial Hospital and Rajiv Gandhi Cancer Institute.</p>
                    <a class="btn btn-gold btn-sm" href="${pageContext.request.contextPath}/dr-manoj-kumar-srivastava-cancer-surgeon-lucknow">View profile</a>
                </div>
            </div>

            <div class="col-md-6 col-lg-5 reveal">
                <div class="doc-card">
                    <div class="d-flex align-items-center gap-3 mb-3">
                        <div class="mono">NS</div>
                        <div>
                            <h4 class="mb-0 serif">Dr. Nishee Srivastava</h4>
                            <small class="text-muted">MBBS, MD, DNB (Radiation Oncology)</small>
                        </div>
                    </div>
                    <p class="text-muted">Senior radiation oncologist and team lead of the Cancer Clinic, Gomti Nagar. Precise radiotherapy with honest guidance and a warm, caring hand.</p>
                    <a class="btn btn-gold btn-sm" href="${pageContext.request.contextPath}/dr-nishee-srivastava-radiation-oncologist-lucknow">View profile</a>
                    <a class="btn btn-outline-dark btn-sm rounded-pill ms-1" href="${pageContext.request.contextPath}/dr-nishee-srivastava/professional-profile">Professional profile</a>
                </div>
            </div>

        </div>

    </div>

</section>

<!-- ================= CENTRES & SCHEMES ================= -->

<section class="block why" id="centres">

    <div class="container">

        <div class="text-center mb-4 reveal">
            <div class="eyebrow">Centres &amp; Schemes</div>
            <h2 class="section-title">Two centres in Lucknow. Cashless options for eligible patients.</h2>
        </div>

        <div class="row g-4 mb-4">
            <div class="col-md-6 reveal">
                <div class="spec-card">
                    <div class="spec-icon"><i class="bi bi-geo-alt"></i></div>
                    <h5>Cancer Clinic, Gomti Nagar</h5>
                    <p>2/154, Viram Khand, Gomti Nagar, Lucknow &ndash; 226010<br><strong>OPD:</strong> 8&ndash;10 AM &amp; 8&ndash;10 PM</p>
                </div>
            </div>
            <div class="col-md-6 reveal">
                <div class="spec-card">
                    <div class="spec-icon"><i class="bi bi-hospital"></i></div>
                    <h5>Cancer Department, Rajdhani Hospital</h5>
                    <p>Raebareli Road, Telibagh, Lucknow<br><strong>OPD:</strong> 11 AM &ndash; 5 PM &bull; 24&times;7 emergency support</p>
                </div>
            </div>
        </div>

        <div class="text-center reveal">
            <span class="scheme-pill"><i class="bi bi-patch-check"></i> Ayushman Bharat (AB PM-JAY)</span>
            <span class="scheme-pill"><i class="bi bi-patch-check"></i> Pt. Deen Dayal Upadhyaya Cashless Scheme</span>
            <span class="scheme-pill"><i class="bi bi-patch-check"></i> CM Relief Fund estimates</span>
            <span class="scheme-pill"><i class="bi bi-patch-check"></i> TPA / PSU / Corporate panels</span>
            <p class="mt-3"><a href="${pageContext.request.contextPath}/centres-and-schemes" class="btn btn-outline-dark rounded-pill">Details in English &amp; हिन्दी</a>
               <a href="tel:+918299560373" class="btn btn-gold ms-2"><i class="bi bi-telephone me-1"></i>+91 8299560373</a></p>
            <small class="text-muted">Cashless benefits are subject to scheme eligibility, valid documentation and prior approval.</small>
        </div>

    </div>

</section>

<!-- ================= LATEST ARTICLES ================= -->

<section class="block" id="articles">

    <div class="container">

        <div class="text-center mb-5 reveal">
            <div class="eyebrow">Health Articles</div>
            <h2 class="section-title">Cancer care, explained plainly</h2>
        </div>

        <div class="row g-4">
            <c:forEach var="p" items="${latestPosts}">
                <div class="col-md-4 reveal">
                    <div class="post-mini">
                        <div class="meta mb-2"><c:out value="${p.category}"/> &bull; ${p.readMinutes} min read</div>
                        <h5><a href="${pageContext.request.contextPath}/blog/${p.slug}"><c:out value="${p.title}"/></a></h5>
                        <p class="text-muted small mb-0"><c:out value="${p.summary}"/></p>
                    </div>
                </div>
            </c:forEach>
        </div>

        <div class="text-center mt-4">
            <a href="${pageContext.request.contextPath}/blog" class="btn btn-outline-dark rounded-pill">All 10 articles</a>
        </div>

    </div>

</section>

<!-- ================= DIGITAL PLATFORM ================= -->

<section class="block platform">

    <div class="container">

        <div class="text-center mb-5 reveal">

            <div class="eyebrow" style="color:var(--gold);">Digital Care Platform</div>

            <h2 class="section-title">Smart Hospital Management, Built In</h2>

            <p class="section-sub" style="color:#b9c4e0;">
                Patient records, doctor management and appointment booking in one secure portal.
            </p>

        </div>

        <div class="row g-4">

            <div class="col-md-4 reveal">

                <div class="plat-card">

                    <i class="bi bi-people-fill big"></i>

                    <h4 class="mt-3">Patient Management</h4>

                    <p>Add, update and manage patient records easily.</p>

                    <c:choose>

                        <c:when test="${not empty sessionScope.loggedInPatient}">
                            <a href="${pageContext.request.contextPath}/patients" class="btn btn-gold btn-sm">Manage Patients</a>
                        </c:when>

                        <c:otherwise>
                            <button class="btn btn-gold btn-sm" onclick="showLoginAlert()">Manage Patients</button>
                        </c:otherwise>

                    </c:choose>

                </div>

            </div>

            <div class="col-md-4 reveal">

                <div class="plat-card">

                    <i class="bi bi-person-badge-fill big"></i>

                    <h4 class="mt-3">Doctor Management</h4>

                    <p>Manage doctor information, departments and schedules.</p>

                    <c:choose>

                        <c:when test="${not empty sessionScope.loggedInPatient}">
                            <a href="${pageContext.request.contextPath}/doctors" class="btn btn-gold btn-sm">Manage Doctors</a>
                        </c:when>

                        <c:otherwise>
                            <button class="btn btn-gold btn-sm" onclick="showLoginAlert()">Manage Doctors</button>
                        </c:otherwise>

                    </c:choose>

                </div>

            </div>

            <div class="col-md-4 reveal">

                <div class="plat-card">

                    <i class="bi bi-calendar-check-fill big"></i>

                    <h4 class="mt-3">Book Appointments</h4>

                    <p>Book and manage appointments between doctors and patients.</p>

                    <c:choose>

                        <c:when test="${not empty sessionScope.loggedInPatient}">
                            <a href="${pageContext.request.contextPath}/appointments" class="btn btn-gold btn-sm">Book Now</a>
                        </c:when>

                        <c:otherwise>
                            <button class="btn btn-gold btn-sm" onclick="showLoginAlert()">Book Now</button>
                        </c:otherwise>

                    </c:choose>

                </div>

            </div>

        </div>

    </div>

</section>

<!-- ================= CTA ================= -->

<section class="cta">

    <div class="container reveal">

        <i class="bi bi-flower1" style="font-size:42px;"></i>

        <h2 class="mt-3">Compassionate Care. Clinical Excellence. Trusted Expertise.</h2>

        <p class="mb-4">Take the first step today &mdash; our team is here for you and your family.</p>

        <a href="${pageContext.request.contextPath}/consultation-booking" class="btn btn-gold btn-lg">
            Book Your Consultation
        </a>
        <a href="${pageContext.request.contextPath}/request-callback" class="btn btn-ghost btn-lg ms-2">
            Request a Call Back
        </a>

    </div>

</section>

<!-- ================= FOOTER ================= -->

<footer>

    <div class="container">

        <div class="row g-4">

            <div class="col-md-7">
                <h5 class="serif text-white">Rajdhani Super Speciality Hospital</h5>
                <p class="gold mb-1">Oncology</p>
                <p>Cancer care with compassion. Advanced care. Better outcomes.</p>
            </div>

            <div class="col-6 col-md-2">
                <h6>Explore</h6>
                <ul class="list-unstyled">
                    <li><a href="#managing-director">Managing Director</a></li>
                    <li><a href="#specialities">Specialities</a></li>
                    <li><a href="${pageContext.request.contextPath}/dr-nishee-srivastava-radiation-oncologist-lucknow">Dr. Nishee Srivastava</a></li>
                    <li><a href="${pageContext.request.contextPath}/centres-and-schemes">Centres &amp; Schemes</a></li>
                    <li><a href="${pageContext.request.contextPath}/blog">Health Articles</a></li>
                </ul>
            </div>

            <div class="col-6 col-md-3">
                <h6>Patients</h6>
                <ul class="list-unstyled">
                    <li><a href="${pageContext.request.contextPath}/request-callback">Request a Call Back</a></li>
                    <li><a href="${pageContext.request.contextPath}/consultation-booking">Consultation Booking</a></li>
                    <li><a href="${pageContext.request.contextPath}/testimonial-consent">Testimonial Consent</a></li>
                    <li><a href="${pageContext.request.contextPath}/login">Login</a></li>
                    <li><a href="${pageContext.request.contextPath}/register">Register</a></li>
                </ul>
                <p class="small mb-0"><i class="bi bi-telephone me-1"></i><a href="tel:+918299560373">+91 8299560373</a></p>
            </div>

        </div>

        <hr style="border-color:rgba(255,255,255,.1);">

        <div class="text-center small">
            © 2026 Rajdhani Super Speciality Hospital - Oncology. All rights reserved.
        </div>

    </div>

</footer>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>

    // navbar background on scroll
    window.addEventListener("scroll", function () {
        document.getElementById("mainNav")
            .classList.toggle("scrolled", window.scrollY > 40);
    });

    // scroll reveal
    var io = new IntersectionObserver(function (entries) {
        entries.forEach(function (e) {
            if (e.isIntersecting) {
                e.target.classList.add("show");
                io.unobserve(e.target);
            }
        });
    }, {threshold: 0.12});

    document.querySelectorAll(".reveal").forEach(function (el) {
        io.observe(el);
    });

    // counters
    document.querySelectorAll(".counter").forEach(function (el) {
        var target = parseInt(el.getAttribute("data-target"), 10);
        var n = 0;
        var t = setInterval(function () {
            n++;
            el.textContent = n;
            if (n >= target) clearInterval(t);
        }, 180);
    });

</script>

</body>

</html>
