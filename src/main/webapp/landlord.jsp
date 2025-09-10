<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html>
    <head>
    <meta charset="UTF-8">
    <title>PAHUWAYAN - Landlord Dashboard</title>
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

        .header-btn {
            background-color: #1976d2;
            color: white;
            border: none;
            padding: 1rem 2rem;
            border-radius: 16px;
            cursor: pointer;
            font-weight: 500;
            font-size: 1.1rem;
            text-decoration: none;
            display: inline-block;
            transition: background 0.2s;
            box-shadow: 0 2px 4px rgba(0,0,0,0.08);
        }
        .header-btn:hover {
            background-color: #1565c0;
        }

        /* Main Content */
        .main-content {
            padding: 2rem;
            max-width: 1200px;
            margin: 0 auto;
        }

        .dashboard-header {
            margin-bottom: 2rem;
        }

        .dashboard-title {
            font-size: 2.5rem;
            font-weight: bold;
            color: #1976d2;
            margin-bottom: 0.5rem;
        }

        .dashboard-subtitle {
            color: #666;
            font-size: 1.1rem;
        }

        /* Tabs Section */
        .tabs-container {
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
            margin-bottom: 2rem;
        }

        .tabs-header {
            display: flex;
            border-bottom: 1px solid #e0e0e0;
        }

        .tab-button {
            flex: 1;
            padding: 1rem 2rem;
            background: none;
            border: none;
            cursor: pointer;
            font-weight: 500;
            color: #666;
            border-bottom: 3px solid transparent;
            transition: all 0.2s;
        }

        .tab-button.active {
            color: #1976d2;
            border-bottom-color: #1976d2;
            background-color: #f8f9fa;
        }

        .tab-button:hover {
            background-color: #f8f9fa;
        }

        .tab-content {
            display: none;
            padding: 2rem;
        }

        .tab-content.active {
            display: block;
        }

        /* Your Listings Section */
        .listings-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 2rem;
        }

        .listing-card {
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
            transition: transform 0.2s, box-shadow 0.2s;
            position: relative;
        }

        .listing-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 15px rgba(0,0,0,0.15);
        }

        .listing-image {
            width: 100%;
            height: 200px;
            background: #f0f0f0;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #999;
            font-size: 0.9rem;
            position: relative;
        }

        .status-badge {
            position: absolute;
            top: 10px;
            right: 10px;
            padding: 0.25rem 0.75rem;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 500;
            color: white;
        }

        .status-approved {
            background-color: #4caf50;
        }

        .status-pending {
            background-color: #ff9800;
        }

        .status-declined {
            background-color: #f44336;
        }

        .listing-content {
            padding: 1.5rem;
        }

        .listing-title {
            font-size: 1.3rem;
            font-weight: bold;
            color: #333;
            margin-bottom: 0.5rem;
        }

        .listing-location {
            color: #666;
            font-size: 0.9rem;
            margin-bottom: 0.5rem;
            display: flex;
            align-items: center;
            gap: 0.3rem;
        }

        .listing-details {
            display: flex;
            gap: 1rem;
            margin-bottom: 0.5rem;
            font-size: 0.9rem;
            color: #666;
        }

        .listing-description {
            color: #666;
            font-size: 0.9rem;
            margin-bottom: 1rem;
            line-height: 1.4;
        }

        .listing-price {
            font-size: 1.4rem;
            font-weight: bold;
            color: #1976d2;
            margin-bottom: 1rem;
        }

        .listing-actions {
            display: flex;
            gap: 0.5rem;
            flex-wrap: wrap;
        }

        .action-btn {
            padding: 0.5rem 1rem;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-weight: 500;
            font-size: 0.9rem;
            display: flex;
            align-items: center;
            gap: 0.3rem;
            transition: all 0.2s;
        }

        .btn-delete {
            background-color: #f44336;
            color: white;
        }

        .btn-delete:hover {
            background-color: #d32f2f;
        }

        /* Add Listing Form */
        .form-container {
            background: white;
            padding: 2rem;
            border-radius: 12px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
        }

        .form-title {
            font-size: 1.8rem;
            font-weight: bold;
            color: #333;
            margin-bottom: 2rem;
        }

        .form-group {
            margin-bottom: 1.5rem;
        }

        .form-label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 500;
            color: #333;
        }

        .form-input {
            width: 100%;
            padding: 0.75rem;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 1rem;
            transition: border-color 0.2s;
        }

        .form-input:focus {
            outline: none;
            border-color: #1976d2;
        }

        .form-select {
            width: 100%;
            padding: 0.75rem;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 1rem;
            background: white;
            cursor: pointer;
        }

        .form-textarea {
            width: 100%;
            padding: 0.75rem;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 1rem;
            min-height: 100px;
            resize: vertical;
        }

        .file-input {
            width: 100%;
            padding: 0.75rem;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 1rem;
            background: white;
            cursor: pointer;
        }

        .help-text {
            font-size: 0.9rem;
            color: #666;
            margin-top: 0.25rem;
        }

        .submit-btn {
            background-color: #4caf50;
            color: white;
            border: none;
            padding: 1rem 2rem;
            border-radius: 6px;
            cursor: pointer;
            font-weight: 500;
            font-size: 1.1rem;
            width: 100%;
            transition: background-color 0.2s;
        }

        .submit-btn:hover {
            background-color: #45a049;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .header {
                padding: 1rem;
            }

            .nav-links {
                display: none;
            }

            .dashboard-title {
                font-size: 2rem;
            }

            .form-row {
                grid-template-columns: 1fr;
                gap: 1rem;
            }

            .listings-grid {
                grid-template-columns: 1fr;
            }

            .listing-actions {
                flex-direction: column;
            }

            .action-btn {
                width: 100%;
                justify-content: center;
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
            <c:if test="${sessionScope.role eq 'admin'}">
                <a href="admin.jsp">Admin</a>
            </c:if>
        </nav>
        
        <div class="header-right">
            <a href="index.jsp" class="header-btn">Properties</a>
            <button class="header-btn" onclick="logout()">Log Out</button>
        </div>
    </header>

    <!-- Main Content -->
    <main class="main-content">
        <!-- Dashboard Header -->
        <div class="dashboard-header">
            <h1 class="dashboard-title">Your Listings</h1>
            <p class="dashboard-subtitle">Manage your property listings and add new ones</p>
        </div>

        <!-- Tabs Container -->
        <div class="tabs-container">
            <div class="tabs-header">
                <button class="tab-button active" onclick="switchTab('listings')">Your Listings</button>
                <button class="tab-button" onclick="switchTab('add')">Add a New Listing</button>
            </div>

            <!-- Your Listings Tab -->
            <div id="listings-tab" class="tab-content active">
                <div class="listings-grid">
                    <c:if test="${empty properties}">
                        <p style="text-align: center; color: #666; padding: 2rem; grid-column: 1 / -1;">No properties listed yet. Add your first property using the "Add a New Listing" tab.</p>
                    </c:if>

                    <c:forEach var="p" items="${properties}">
                        <div class="listing-card">
                            <div class="listing-image">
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
                                <div class="status-badge status-approved">Approved</div>
                            </div>
                            <div class="listing-content">
                                <h3 class="listing-title">${p.property_name}</h3>
                                <div class="listing-location">${p.property_address}</div>
                                <div class="listing-details">
                                    <span>2 Beds</span>
                                    <span>1 Baths</span>
                                </div>
                                <p class="listing-description">${p.description}</p>
                                <div class="listing-price">₱${p.property_price}/month</div>
                                <div class="listing-actions">
                                    <button class="action-btn btn-delete" onclick="deleteProperty('${p.property_id}')">Delete</button>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </div>

            <!-- Add New Listing Tab -->
            <div id="add-tab" class="tab-content">
                <div class="form-container">
                    <h2 class="form-title">Landlord Dashboard</h2>
                    <h3 style="color: #666; margin-bottom: 2rem; font-weight: normal;">Create a New Property</h3>
                    
                    <form action="${pageContext.request.contextPath}/property_controller" method="post" enctype="multipart/form-data">
                        <input type="hidden" name="action" value="addproperty" />
                        
                        <div class="form-group">
                            <label class="form-label">Property Name</label>
                            <input type="text" class="form-input" name="property_name" required />
                        </div>

                        <div class="form-group">
                            <label class="form-label">Address</label>
                            <input type="text" class="form-input" name="property_address" required />
                        </div>

                        <div class="form-group">
                            <label class="form-label">Type</label>
                            <select class="form-select" name="property_type" required>
                                <option value="">-- Select Type --</option>
                                <option value="Bedspacer">Bedspacer</option>
                                <option value="Studio">Studio</option>
                                <option value="Apartment">Apartment</option>
                                <option value="House">House</option>
                                <option value="Condo">Condo</option>
                            </select>
                        </div>

                        <div class="form-group">
                            <label class="form-label">Amenities</label>
                            <select class="form-select" name="amenity_type" required>
                                <option value="">Select Amenities</option>
                                <option value="Wifi">Wifi</option>
                                <option value="Air Conditioning">Air Conditioning</option>
                                <option value="Kitchen">Kitchen</option>
                                <option value="Parking">Parking</option>
                                <option value="Garden">Garden</option>
                                <option value="Pet-friendly">Pet-friendly</option>
                            </select>
                        </div>

                        <div class="form-group">
                            <label class="form-label">Price</label>
                            <input type="number" class="form-input" name="property_price" min="0" required />
                        </div>

                        <div class="form-group">
                            <label class="form-label">Description</label>
                            <textarea class="form-textarea" name="description" placeholder="Describe your property..."></textarea>
                        </div>

                        <div class="form-group">
                            <label class="form-label">Upload Images</label>
                            <input type="file" class="file-input" name="property_images" accept="image/*" multiple />
                        </div>

                        <button type="submit" class="submit-btn">Create Property</button>
                    </form>
                </div>
            </div>
        </div>
    </main>

    <script>
        function switchTab(tabName) {
            // Hide all tab contents
            const tabContents = document.querySelectorAll('.tab-content');
            tabContents.forEach(content => {
                content.classList.remove('active');
            });

            // Remove active class from all tab buttons
            const tabButtons = document.querySelectorAll('.tab-button');
            tabButtons.forEach(button => {
                button.classList.remove('active');
            });

            // Show selected tab content
            document.getElementById(tabName + '-tab').classList.add('active');
            
            // Add active class to clicked button
            event.target.classList.add('active');
        }

        // Handle form submission
        document.querySelector('form').addEventListener('submit', function(e) {
            // Form will submit normally to the backend
        });

        // Handle delete property
        function deleteProperty(propertyId) {
            if (confirm('Are you sure you want to delete this property?')) {
                // Create a form to submit delete request
                const form = document.createElement('form');
                form.method = 'POST';
                form.action = '${pageContext.request.contextPath}/property_controller';
                
                const actionInput = document.createElement('input');
                actionInput.type = 'hidden';
                actionInput.name = 'action';
                actionInput.value = 'deleteproperty';
                
                const idInput = document.createElement('input');
                idInput.type = 'hidden';
                idInput.name = 'property_id';
                idInput.value = propertyId;
                
                form.appendChild(actionInput);
                form.appendChild(idInput);
                document.body.appendChild(form);
                form.submit();
            }
        }

        // Logout function
        function logout() {
            if (confirm('Are you sure you want to log out?')) {
                window.location.href = 'index.jsp';
            }
        }
    </script>
    </body>
</html>