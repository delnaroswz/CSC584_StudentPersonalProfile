<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Submitted Profile Details</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="style.css">
</head>
<!-- display page layout -->
<body class="display-page">

    <div class="profile-card">

        <div class="profile-header">
            <h1 class="text-3xl font-extrabold text-white">Profile Submission Successful!</h1>
            <p class="text-md text-pink-600 mt-1">Your details have been received by the server.</p>
        </div>

        <h2 class="text-xl font-bold text-gray-300 mb-4">Your Informations</h2>

        <!-- JSP Expression Language (EL) to display the data -->
        <div class="space-y-2">
            
            <div class="detail-item">
                <span class="detail-label">Full Name</span>
                <span class="detail-value">${requestScope.fullName}</span>
            </div>

            <div class="detail-item">
                <span class="detail-label">Student ID</span>
                <span class="detail-value">${requestScope.studentId}</span>
            </div>
            
            <div class="detail-item">
                <span class="detail-label">Program / Course</span>
                <span class="detail-value">${requestScope.programCourse}</span>
            </div>

            <div class="detail-item">
                <span class="detail-label">Faculty</span>
                <span class="detail-value">${requestScope.faculty}</span>
            </div>

            <div class="detail-item">
                <span class="detail-label">Student Email</span>
                <span class="detail-value">${requestScope.studentEmail}</span>
            </div>

            <div class="detail-item">
                <span class="detail-label">Hobbies & Interests</span>
                <span class="detail-value">${requestScope.hobbies}</span>
            </div>

        </div>

        <!-- short self-introduction sction -->
        <div class="intro-section">
            <h3 class="text-lg font-bold text-white mb-2">Short Self-Introduction</h3>
            <p class="text-gray-400 leading-relaxed whitespace-pre-wrap">${requestScope.selfIntro}</p>
        </div>
        
        <div class="mt-8 text-center">
             <a href="index.html" class="submit-button">Return</a>
        </div>

    </div>
</body>
</html>