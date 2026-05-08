<%@ page isErrorPage="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Error - Katleho Tech Search</title>

<style>
* {
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:"Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
}

/* Body & background */
body {
    background:#f4f6f9;
    color:#202124;
    display:flex;
    flex-direction:column;
    min-height:100vh;
}

/* Header */
header {
    width:100%;
    padding:20px 30px;
    background:#202124;
    color:white;
    display:flex;
    justify-content:space-between;
    align-items:center;
}

header h2 span { color:#ff0000; }

/* Footer */
footer {
    width:100%;
    padding:15px;
    text-align:center;
    background:#202124;
    color:#aaa;
    margin-top:auto;
    font-size:14px;
}

/* Main content */
.main {
    flex:1;
    display:flex;
    justify-content:center;
    align-items:center;
    padding:40px;
}

/* Error container */
.error-container {
    background:#fff;
    padding:5px;
    border-radius:20px;
    box-shadow:0 20px 50px rgba(0,0,0,0.2);
    text-align:center;
    max-width:800px;
    width:95%;
    transition:0.3s;
}

/* Title & icon */
.icon {
    font-size:80px;
    margin-bottom:20px;
}

h1 {
    font-size:40px;
    margin-bottom:20px;
    color:#ff0000;
}

/* Message */
p {
    font-size:18px;
    color:#333;
    margin-bottom:25px;
}

/* Button */
.btn {
    display:inline-block;
    padding:15px 30px;
    background:#ff0000;
    color:white;
    border:none;
    border-radius:50px;
    text-decoration:none;
    font-size:16px;
    transition:0.3s;
}

.btn:hover { background:#cc0000; }

/* Details box */
.details {
    margin-top:30px;
    font-size:13px;
    color:#555;
    text-align:left;
    background:#f4f4f4;
    padding:20px;
    border-radius:10px;
    word-break:break-word;
}

/* Responsive */
@media (max-width:600px) {
    .error-container { padding:40px; }
    h1 { font-size:40px; }
    .icon { font-size:60px; }
    p { font-size:16px; }
    .btn { padding:12px 25px; font-size:14px; }
}
</style>
</head>

<body>

<header>
    <h2>Katleho Malefane <span>Tech Search</span></h2>
    <p>YouTube Search App</p>
</header>

<div class="main">
    <div class="error-container">

        <div class="icon">??</div>

        <h1>Oops! Something went wrong</h1>

        <p>
            Sorry ?, we couldn't process your request.<br>
            Please try again or return to the homepage.
        </p>

        <!-- Back Button -->
        <a href="index.html" class="btn">? Back to Home</a>

        <!-- Error details -->
        <div class="details">
            <p><strong>Status Code:</strong>
                <%= pageContext.getErrorData() != null 
                    ? pageContext.getErrorData().getStatusCode() 
                    : response.getStatus() %>
            </p>

            <p><strong>Error Message:</strong>
                <%= exception != null 
                    ? exception.getMessage() 
                    : (request.getParameter("msg") != null 
                        ? request.getParameter("msg") 
                        : "Unexpected error occurred") %>
            </p>

            <p><strong>Request URI:</strong>
                <%= pageContext.getErrorData() != null 
                    ? pageContext.getErrorData().getRequestURI() 
                    : request.getRequestURI() %>
            </p>
        </div>

    </div>
</div>

<footer>
© 2026 Code With Katleho Malefane | Built with YouTube API
</footer>

</body>
</html>