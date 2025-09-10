<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard - Manage Landlords</title>
    <style>
        * { box-sizing: border-box; }
        body {
            font-family: Georgia, "Times New Roman", serif;
            background: #fff;
            color: #000;
            padding: 24px;
        }

        h1 { font-size: 28px; margin-bottom: 18px; }
        h2 { font-size: 20px; margin: 18px 0; }

        /* Header */
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px 0;
            border-bottom: 1px solid #ddd;
            margin-bottom: 20px;
        }
        .logo { font-weight: bold; font-size: 18px; color: #000; text-decoration: none; }

        .header-right {
            display: flex;
            gap: 10px;
            align-items: center;
        }

        .props-link {
            color: #1976d2;
            text-decoration: none;
            font-weight: 500;
            padding: 6px 8px;
            border-radius: 6px;
        }
        .props-link:hover { color: #0f5fb3; background: transparent; }

        .logout-form { display: inline-block; margin: 0; }
        .logout-btn {
            background-color: #1976d2;
            color: #fff;
            border: none;
            padding: 6px 12px;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 500;
        }
        .logout-btn:hover { background-color: #1565c0; }

        /* Layout */
        .content { max-width: 740px; }

        /* Create landlord form (matches the simple picture) */
        .create-form table { border-collapse: collapse; }
        .create-form td { padding: 6px 8px; vertical-align: middle; }
        .create-form input[type="text"],
        .create-form input[type="password"],
        .create-form input[type="email"] {
            padding: 6px;
            border: 1px solid #999;
            border-radius: 2px;
            width: 220px;
            background: #fff;
            font-size: 14px;
        }
        .create-form button {
            margin-top: 6px;
            padding: 6px 10px;
            border: 1px solid #666;
            background: #eee;
            cursor: pointer;
        }

        /* Landlord list */
        .section-title { margin-top: 28px; font-size: 22px; font-weight: bold; }
        .no-data { margin-top: 12px; }

        .landlord-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 12px;
        }
        .landlord-table th, .landlord-table td {
            border: 1px solid #ccc;
            padding: 8px;
            text-align: left;
            font-size: 14px;
        }
        .landlord-table input[type="text"],
        .landlord-table input[type="email"] {
            padding: 4px;
            border: 1px solid #bbb;
            width: 160px;
            font-size: 13px;
        }
        .update-btn {
            padding: 6px 10px;
            border: 1px solid #4caf50;
            background: #4caf50;
            color: #fff;
            border-radius: 4px;
            cursor: pointer;
        }
        .update-btn:hover { background:#45a049; }

        /* Small screens */
        @media (max-width:600px){
            .create-form input[type="text"],
            .create-form input[type="password"],
            .create-form input[type="email"],
            .landlord-table input[type="text"],
            .landlord-table input[type="email"] { width: 140px; }
        }
    </style>
</head>
<body>
    <header class="header">
        <a href="index.jsp" class="logo">PAHUWAYAN</a>
        <div class="header-right">
            <a href="index.jsp" class="props-link">Properties</a>
            <form class="logout-form" action="${pageContext.request.contextPath}/main_controller" method="post">
                <input type="hidden" name="action" value="logout"/>
                <button type="submit" class="logout-btn">Log Out</button>
            </form>
        </div>
    </header>

    <main class="content">
        <h1>Admin Dashboard</h1>

        <!-- Create Landlord -->
        <h2>Create a New Landlord</h2>
        <form class="create-form" action="landlord_controller" method="post">
            <input type="hidden" name="action" value="createlandlord" />
            <table>
                <tr>
                    <td>Username:</td>
                    <td><input type="text" name="username" required /></td>
                </tr>
                <tr>
                    <td>Password:</td>
                    <td><input type="password" name="password" required /></td>
                </tr>
                <tr>
                    <td>Email:</td>
                    <td><input type="email" name="email" /></td>
                </tr>
                <tr>
                    <td>Phone:</td>
                    <td><input type="text" name="phone" /></td>
                </tr>
                <tr>
                    <td>Barangay:</td>
                    <td><input type="text" name="barangay_name" /></td>
                </tr>
                <tr>
                    <td colspan="2"><button type="submit">Create Landlord</button></td>
                </tr>
            </table>
        </form>

        <!-- Landlord Accounts -->
        <h2 class="section-title">Landlord Accounts</h2>

        <c:if test="${empty landlordList}">
            <div class="no-data">No landlords found.</div>
        </c:if>

        <c:if test="${not empty landlordList}">
            <table class="landlord-table">
                <thead>
                    <tr>
                        <th>User ID</th>
                        <th>Username</th>
                        <th>Status</th>
                        <th>Barangay</th>
                        <th>Email</th>
                        <th>Phone</th>
                        <th>Update</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="l" items="${landlordList}">
                        <tr>
                            <form action="landlord_controller" method="post">
                                <input type="hidden" name="action" value="updatelandlord"/>
                                <input type="hidden" name="user_id" value="${l.user_id}"/>
                                <input type="hidden" name="role_name" value="landlord"/>

                                <td>${l.user_id}</td>
                                <td><input type="text" name="username" value="${l.username}"/></td>
                                <td><input type="text" name="status" value="${l.status}"/></td>
                                <td><input type="text" name="barangay_name" value="${l.barangay_name}"/></td>
                                <td><input type="email" name="email" value="${l.email}"/></td>
                                <td><input type="text" name="phone" value="${l.phone}"/></td>
                                <td><button type="submit" class="update-btn">Update</button></td>
                            </form>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </c:if>
    </main>
</body>
</html>