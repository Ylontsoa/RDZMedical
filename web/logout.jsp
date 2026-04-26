<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Détruire la session
    session.invalidate();

    // Redirection vers login
    response.sendRedirect("login.jsp");
    return;
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Déconnexion</title>
</head>
<body>
</body>
</html>