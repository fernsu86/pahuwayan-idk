<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>PAHUWAYAN - Home</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f8f9fa;
            color: #333;
        }

        /* Header Styles */
        .header {
            background-color: #e3f2fd;
            padding: 1rem 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }

        .logo {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            font-size: 1.5rem;
            font-weight: bold;
            color: #1976d2;
        }

        .nav-links {
            display: flex;
            gap: 2rem;
            align-items: center;
        }

        .nav-links a {
            text-decoration: none;
            color: #1976d2;
            font-weight: 500;
            display: flex;
            align-items: center;
            gap: 0.3rem;
        }

        .nav-links a:hover {
            color: #1565c0;
        }

        .header-right {
            display: flex;
            align-items: center;
            gap: 1rem;
        }

        .login-btn {
            background-color: #1976d2;
            color: white;
            border: none;
            padding: 0.5rem 1rem;
            border-radius: 6px;
            cursor: pointer;
            font-weight: 500;
        }

        .login-btn:hover {
            background-color: #1565c0;
        }

        /* Main Content */
        .main-content {
            padding: 2rem;
            max-width: 1200px;
            margin: 0 auto;
        }

        .hero-section {
            text-align: center;
            margin-bottom: 3rem;
        }

        .hero-title {
            font-size: 3rem;
            font-weight: bold;
            color: #1976d2;
            margin-bottom: 1rem;
        }

        /* Search Section */
        .search-section {
            background: white;
            padding: 2rem;
            border-radius: 12px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
            margin-bottom: 3rem;
        }

        .search-bar {
            width: 100%;
            padding: 1rem;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 1rem;
            margin-bottom: 1.5rem;
            background-image: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="%23666" stroke-width="2"><circle cx="11" cy="11" r="8"/><path d="m21 21-4.35-4.35"/></svg>');
            background-repeat: no-repeat;
            background-position: 15px center;
            background-size: 20px;
            padding-left: 50px;
        }

        .filters-container {
            background: white;
            padding: 1.5rem;
            border-radius: 8px;
            border: 1px solid #e0e0e0;
            display: flex;
            gap: 1rem;
            align-items: center;
            flex-wrap: wrap;
        }

        .filter-group {
            display: flex;
            flex-direction: column;
            gap: 0.5rem;
            min-width: 150px;
        }

        .filter-label {
            font-size: 0.9rem;
            color: #666;
            font-weight: 500;
        }

        .filter-select {
            padding: 0.5rem;
            border: 1px solid #ddd;
            border-radius: 6px;
            background: white;
            cursor: pointer.
        }

        .price-range {
            display: flex;
            align-items: center;
            gap: 1rem;
            min-width: 300px;
        }

        .price-range .filter-label {
            font-size: 0.9rem;
            color: #666;
            font-weight: 500;
            white-space: nowrap;
        }

        .price-range .form-input {
            padding: 0.5rem;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 0.9rem;
        }

        .search-btn {
            background-color: #1976d2;
            color: white;
            border: none;
            padding: 0.75rem 1.5rem;
            border-radius: 6px;
            cursor: pointer;
            font-weight: 500;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .search-btn:hover {
            background-color: #1565c0;
        }

        /* Properties Section */
        .properties-section {
            margin-top: 2rem;
        }

        .section-title {
            font-size: 1.8rem;
            font-weight: bold;
            color: #333;
            margin-bottom: 1.5rem;
        }

        .properties-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 1.5rem;
        }

        .property-card {
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
            transition: transform 0.2s, box-shadow 0.2s;
        }

        .property-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 15px rgba(0,0,0,0.15);
        }

        .property-image {
            width: 100%;
            height: 200px;
            background: #f0f0f0;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #999;
            font-size: 0.9rem;
        }

        .property-content {
            padding: 1.5rem;
        }

        .property-title {
            font-size: 1.2rem;
            font-weight: bold;
            color: #333;
            margin-bottom: 0.5rem;
        }

        .property-location {
            color: #666;
            font-size: 0.9rem;
            margin-bottom: 0.5rem;
            display: flex;
            align-items: center;
            gap: 0.3rem;
        }

        .property-details {
            display: flex;
            gap: 1rem;
            margin-bottom: 0.5rem;
            font-size: 0.9rem;
            color: #666;
        }

        .property-description {
            color: #666;
            font-size: 0.9rem;
            margin-bottom: 1rem;
            line-height: 1.4;
        }

        .property-price {
            font-size: 1.3rem;
            font-weight: bold;
            color: #1976d2;
            margin-bottom: 1rem;
        }

        .view-details-btn {
            width: 100%;
            background-color: #1976d2;
            color: white;
            border: none;
            padding: 0.75rem;
            border-radius: 6px;
            cursor: pointer;
            font-weight: 500;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
        }

        .view-details-btn:hover {
            background-color: #1565c0;
        }

        /* Modal Styles */
        .modal {
            display: none;
            position: fixed;
            z-index: 1000;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0,0,0,0.5);
        }

        .modal-content {
            background-color: white;
            margin: 5% auto;
            padding: 0;
            border-radius: 12px;
            width: 90%;
            max-width: 500px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        }

        .modal-header {
            padding: 1.5rem;
            border-bottom: 1px solid #e0e0e0;
            display: flex;
            justify-content: center;
            align-items: center;
            position: relative;
        }

        .modal-tabs {
            display: flex;
            gap: 0;
            background: #f5f5f5;
            border-radius: 8px;
            padding: 4px;
        }

        .modal-tab {
            flex: 1;
            padding: 0.75rem 1.5rem;
            background: none;
            border: none;
            cursor: pointer;
            font-weight: 500;
            color: #666;
            border-radius: 6px;
            transition: all 0.2s;
        }

        .modal-tab.active {
            color: #333;
            background: white;
            box-shadow: 0 1px 3px rgba(0,0,0,0.1);
        }

        .modal-tab:not(.active) {
            background: transparent;
            color: #666;
        }

        .close-btn {
            background: none;
            border: none;
            font-size: 1.5rem;
            cursor: pointer;
            color: #666;
            position: absolute;
            top: 1.5rem;
            right: 1.5rem;
        }

        .modal-body {
            padding: 2rem;
        }

        .welcome-text {
            font-size: 1.2rem;
            font-weight: bold;
            margin-bottom: 0.5rem;
            text-align: center;
        }

        .welcome-subtext {
            color: #666;
            margin-bottom: 1.5rem;
            text-align: center;
        }

        .form-group {
            margin-bottom: 1rem;
        }

        .form-label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 500;
        }

        .form-input {
            width: 100%;
            padding: 0.75rem;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 1rem;
        }

        .password-input {
            position: relative;
        }

        .password-toggle {
            position: absolute;
            right: 10px;
            top: 50%;
            transform: translateY(-50%);
            background: none;
            border: none;
            cursor: pointer;
            color: #666;
        }

        .submit-btn {
            width: 100%;
            background-color: #1976d2;
            color: white;
            border: none;
            padding: 0.75rem;
            border-radius: 6px;
            cursor: pointer;
            font-weight: 500;
            font-size: 1rem;
        }

        .submit-btn:hover {
            background-color: #1565c0;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .header {
                padding: 1rem;
            }

            .nav-links {
                display: none;
            }

            .hero-title {
                font-size: 2rem;
            }

            .filters-container {
                flex-direction: column;
                align-items: stretch;
            }

            .filter-group {
                min-width: auto;
            }

            .properties-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <!-- Header -->
    <header class="header">
        <div class="logo">
            PAHUWAYAN
        </div>
        
        <nav class="nav-links">
            <c:if test="${sessionScope.role eq 'tenant'}">
                <a href="index.jsp">Properties</a>
            </c:if>
        </nav>
        
        <div class="header-right">
    <c:choose>
        <c:when test="${empty sessionScope.role}">
                    <button type="button" class="login-btn" onclick="openModal()">Log In / Sign Up</button>
        </c:when>
                <c:when test="${sessionScope.role eq 'admin'}">
                    <a href="admin.jsp" style="text-decoration: none; color: #1976d2; font-weight: 500; margin-right: 1rem;">Admin </a>
                    <form action="${pageContext.request.contextPath}/main_controller" method="post" style="display: inline;">
                <input type="hidden" name="action" value="logout"/>
                        <button type="submit" class="login-btn">Logout</button>
            </form>
        </c:when>
                <c:when test="${sessionScope.role eq 'tenant'}">
                    <span>Welcome, ${sessionScope.username}!</span>
                    <form action="${pageContext.request.contextPath}/main_controller" method="post" style="display: inline;">
                <input type="hidden" name="action" value="logout"/>
                        <button type="submit" class="login-btn">Logout</button>
            </form>
        </c:when>
        <c:when test="${sessionScope.role eq 'landlord'}">
                    <a href="landlord.jsp" style="text-decoration: none; color: #1976d2; font-weight: 500; margin-right: 1rem;">Manage Properties</a>
                    <form action="${pageContext.request.contextPath}/main_controller" method="post" style="display: inline;">
                <input type="hidden" name="action" value="logout"/>
                        <button type="submit" class="login-btn">Logout</button>
            </form>
        </c:when>
                <c:otherwise>
                    <form action="${pageContext.request.contextPath}/main_controller" method="post" style="display: inline;">
                <input type="hidden" name="action" value="logout"/>
                        <button type="submit" class="login-btn">Logout</button>
            </form>
                </c:otherwise>
    </c:choose>
        </div>
    </header>

    <!-- Main Content -->
    <main class="main-content">
        <!-- Hero Section -->
        <section class="hero-section">
            <h1 class="hero-title">PAHUWAYAN</h1>
        </section>

        <!-- Search Section -->
        <section class="search-section">
            <form action="${pageContext.request.contextPath}/property_controller" method="get">
        <input type="hidden" name="action" value="searchbypropertynamewithfilter" />

                <input type="text" 
                       class="search-bar" 
                       name="property_name" 
                       placeholder="Search by boarding house name, city, or barangay..."
               value="${param.property_name}" />

                <div class="filters-container">
                    <div class="filter-group">
                        <label class="filter-label">Barangay</label>
                        <select class="filter-select" name="barangay">
                            <option value="">Select Barangay</option>
                            <option value="Poblacion" ${param.barangay eq 'Poblacion' ? 'selected' : ''}>Poblacion</option>
                            <option value="Lanao" ${param.barangay eq 'Lanao' ? 'selected' : ''}>Lanao</option>
                            <option value="Sudapin" ${param.barangay eq 'Sudapin' ? 'selected' : ''}>Sudapin</option>
                            <option value="Makilala" ${param.barangay eq 'Makilala' ? 'selected' : ''}>Makilala</option>
                        </select>
                    </div>
                    
                    <div class="filter-group">
                        <label class="filter-label">Property Type</label>
                        <select class="filter-select" name="property_type">
                            <option value="">Any Type</option>
                            <option value="Bedspacer" ${param.property_type eq 'Bedspacer' ? 'selected' : ''}>Bedspacer</option>
                            <option value="Studio" ${param.property_type eq 'Studio' ? 'selected' : ''}>Studio</option>
                            <option value="Apartment" ${param.property_type eq 'Apartment' ? 'selected' : ''}>Apartment</option>
                            <option value="House" ${param.property_type eq 'House' ? 'selected' : ''}>House</option>
                            <option value="Condo" ${param.property_type eq 'Condo' ? 'selected' : ''}>Condo</option>
                        </select>
                    </div>
                    
                    <div class="filter-group">
                        <label class="filter-label">Amenities</label>
                        <select class="filter-select" name="amenity_type">
                            <option value="">Select Amenities</option>
                            <option value="Wifi" ${param.amenity_type eq 'Wifi' ? 'selected' : ''}>Wifi</option>
                            <option value="Air Conditioning" ${param.amenity_type eq 'Air Conditioning' ? 'selected' : ''}>Air Conditioning</option>
                            <option value="Kitchen" ${param.amenity_type eq 'Kitchen' ? 'selected' : ''}>Kitchen</option>
                            <option value="Parking" ${param.amenity_type eq 'Parking' ? 'selected' : ''}>Parking</option>
                            <option value="Garden" ${param.amenity_type eq 'Garden' ? 'selected' : ''}>Garden</option>
                            <option value="Pet-friendly" ${param.amenity_type eq 'Pet-friendly' ? 'selected' : ''}>Pet-friendly</option>
                        </select>
                    </div>
                    
                    <div class="price-range">
                        <label class="filter-label">Min Price:</label>
                        <input type="number" class="form-input" name="min_price" value="700" min="0" style="width: 100px;" />
                        
                        <label class="filter-label">Max Price:</label>
                        <input type="number" class="form-input" name="max_price" value="7500" min="0" style="width: 100px;" />
                    </div>
                    
                    <button type="submit" class="search-btn">
                        Search
                    </button>
                </div>
    </form>
        </section>


        <!-- Properties Section -->
        <section class="properties-section">
            <h2 class="section-title">Featured Properties</h2>

    <c:if test="${empty properties}">
                <p style="text-align: center; color: #666; padding: 2rem;">No properties available right now.</p>
    </c:if>

            <div class="properties-grid">
        <c:forEach var="p" items="${properties}">
            <div class="property-card">
                        <div class="property-image">
                <c:choose>
                    <c:when test="${not empty p.images}">
                                    <img src="${pageContext.request.contextPath}/uploads/${fn:replace(p.images[0].image_path, 'uploads/', '')}" 
                                     alt="Property Image" 
                                         style="width: 100%; height: 100%; object-fit: cover;" />
                    </c:when>
                    <c:otherwise>
                                    600 × 400
                    </c:otherwise>
                </c:choose>
                        </div>
                        
                        <div class="property-content">
                            <h3 class="property-title">${p.property_name}</h3>
                            <div class="property-location">
                                ${p.property_address}
                            </div>
                            <div class="property-details">
                                <span>2 Beds</span>
                                <span>1 Baths</span>
                            </div>
                            <p class="property-description">${p.description}</p>
                            <div class="property-price">₱${p.property_price}/month</div>
                            <button class="view-details-btn">
                                View Details
                            </button>
                        </div>
            </div>
        </c:forEach>
    </div>
        </section>
    </main>

    <!-- Login/Signup Modal -->
    <div id="loginModal" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <div class="modal-tabs">
                    <button class="modal-tab active" onclick="switchTab('login')">Log In</button>
                    <button class="modal-tab" onclick="switchTab('signup')">Sign Up</button>
                </div>
                <button class="close-btn" onclick="closeModal()">&times;</button>
            </div>
            
            <div class="modal-body">
                <!-- Login Form -->
                <div id="loginForm">
                    <div class="welcome-text">Welcome back</div>
                    <div class="welcome-subtext">Log in to continue.</div>
                    
                    <form action="${pageContext.request.contextPath}/main_controller" method="post">
                        <input type="hidden" name="action" value="login" />
                        
                        <div class="form-group">
                            <label class="form-label">Username</label>
                            <input type="text" class="form-input" name="username" placeholder="your_username" required />
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label">Password</label>
                            <div class="password-input">
                                <input type="password" class="form-input" name="password" required />
                                <button type="button" class="password-toggle" onclick="togglePassword()">Show</button>
                            </div>
                        </div>
                        
                        <button type="submit" class="submit-btn">Log In</button>
                    </form>
                </div>
                
                <!-- Signup Form -->
                <div id="signupForm" style="display: none;">
                    <div class="welcome-text">Create an account</div>
                    <div class="welcome-subtext">Sign up as a new tenant. Landlord accounts are created by an administrator.</div>
                    
                    <form action="${pageContext.request.contextPath}/main_controller" method="post">
                        <input type="hidden" name="action" value="register" />
                        <input type="hidden" name="role" value="tenant" />
                        
                        <div class="form-group">
                            <label class="form-label">Username:</label>
                            <input type="text" class="form-input" name="username" placeholder="choose_a_username" required />
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label">Password:</label>
                            <div class="password-input">
                                <input type="password" class="form-input" name="password" required />
                                <button type="button" class="password-toggle" onclick="togglePassword()">Show</button>
                            </div>
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label">Email:</label>
                            <input type="email" class="form-input" name="email" placeholder="(Optional)" />
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label">Phone:</label>
                            <input type="tel" class="form-input" name="phone" placeholder="(Optional)" />
                        </div>
                        
                        <button type="submit" class="submit-btn">Register</button>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <script>
        function openModal() {
            const modal = document.getElementById('loginModal');
            if (!modal) return;
            modal.style.display = 'block';
            modal.style.visibility = 'visible';
            modal.style.opacity = '1';
            modal.style.zIndex = '1000';
        }

        function closeModal() {
            const modal = document.getElementById('loginModal');
            if (!modal) return;
            modal.style.opacity = '0';
            modal.style.visibility = 'hidden';
            modal.style.display = 'none';
        }

        function switchTab(tab) {
            const loginTab = document.querySelector('.modal-tab:first-child');
            const signupTab = document.querySelector('.modal-tab:last-child');
            const loginForm = document.getElementById('loginForm');
            const signupForm = document.getElementById('signupForm');
            
            if (tab === 'login') {
                loginTab.classList.add('active');
                signupTab.classList.remove('active');
                loginForm.style.display = 'block';
                signupForm.style.display = 'none';
            } else {
                signupTab.classList.add('active');
                loginTab.classList.remove('active');
                loginForm.style.display = 'none';
                signupForm.style.display = 'block';
            }
        }

        function togglePassword() {
            const passwordInput = event.target.previousElementSibling;
            if (passwordInput.type === 'password') {
                passwordInput.type = 'text';
                event.target.textContent = 'Hide';
            } else {
                passwordInput.type = 'password';
                event.target.textContent = 'Show';
            }
        }

        window.onclick = function(event) {
            const modal = document.getElementById('loginModal');
            if (event.target === modal) {
                closeModal();
            }
        }
    </script>
</body>
</html>