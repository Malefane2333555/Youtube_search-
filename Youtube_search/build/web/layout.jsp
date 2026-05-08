<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title><%= request.getAttribute("title") != null ? request.getAttribute("title") : "Katleho Tech Search" %></title>

<style>
* {
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:"Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
}

body {
    background:#f4f6f9;
    display:flex;
    flex-direction:column;
    min-height:100vh;
}

/* Header */
header {
    width:100%;
    padding:30px;
    background:#202124;
    color:white;
    display:flex;
    justify-content:space-between;
    align-items:center;
}

header h2 span {
    color:#ff0000;
}

.nav-links a {
    color:white;
    margin-left:15px;
    text-decoration:none;
    transition:0.3s;
}

.nav-links a:hover {
    color:#ff0000;
}

/* Main */
.main {
    flex:1;
    padding:40px;
}

/* Footer */
footer {
    width:100%;
    padding:20px;
    text-align:center;
    background:#202124;
    color:#aaa;
    font-size:14px;
}
</style>
</head>

<body>

<!-- HEADER -->
<header>
    <h2>Katleho Malefane <span>Tech Search</span></h2>

    <div class="nav-links">
        <a href="index.html">Home</a>
        <a href="about.jsp">About</a>
    </div>
</header>

<!-- CONTENT WILL BE INSERTED HERE -->
<div class="main">
    <jsp:include page="<%= (String)request.getAttribute(\"contentPage\") %>" />
</div>

<!-- FOOTER -->
<footer>
    © 2026 Code With Katleho Malefane | Built with YouTube API
</footer>

</body>
</html>