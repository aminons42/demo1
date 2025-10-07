<%@ page import="java.util.ArrayList" %>
<%@ page import="com.jetbrains.model.Client" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>First_Tp</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/styles.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <script defer src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</head>
<body>
<nav class="navbar navbar-expand-lg bg-primary">
    <div class="container-fluid d-flex justify-content-center">
        <ul class="navbar-nav text-white">
            <li class="nav-item">
                <a class="nav-link" href="#">Add</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="#">Search</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="#">Delete</a>
            </li>
        </ul>
    </div>
</nav>

<div class="container">
    <h2>Liste des Clients :</h2>
    <table class="table table-striped table-bordered">
        <thead class="table-dark">
        <tr>
            <th>ID</th>
            <th>Nom</th>
            <th>Email</th>
            <th>Ville</th>
        </tr>
        </thead>
        <tbody>
        <%
            ArrayList<Client> clients = (ArrayList<Client> ) request.getAttribute("clients");
            if(clients != null) {
                for(Client c : clients) {
        %>
        <tr>
            <td><%= c.getId() %></td>
            <td><%= c.getNom() %></td>
            <td><%= c.getEmail() %></td>
            <td><%= c.getVille() %></td>
        </tr>
        <%
                }
            }
            else{


        %>
        <td> error</td>
        <td> error</td>
        <td> error</td>
        <td> error</td>
        <% } %>
        </tbody>
    </table>
</div>

</body>
</html>