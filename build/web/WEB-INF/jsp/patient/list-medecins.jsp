<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.rdzmedical.model.Medecin"%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Liste des Médecins</title>

    <!-- Tailwind CSS -->
    <script src="https://cdn.tailwindcss.com"></script>

    <!-- Font Awesome -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>

<body class="bg-slate-100 min-h-screen">

<!-- NAVBAR -->
<nav class="bg-white shadow-md">
    <div class="max-w-7xl mx-auto px-6 py-4 flex justify-between items-center">

        <div class="flex items-center gap-3">
            <div class="w-10 h-10 bg-blue-600 rounded-xl flex items-center justify-center">
                <i class="fas fa-user-md text-white"></i>
            </div>

            <h1 class="text-xl font-bold text-slate-800">
                Liste des Médecins
            </h1>
        </div>

        <a href="dashboard.jsp"
           class="bg-blue-600 hover:bg-blue-700 text-white px-5 py-2 rounded-lg font-medium">
            Retour Dashboard
        </a>
    </div>
</nav>

<!-- CONTENT -->
<section class="max-w-7xl mx-auto px-6 py-8">

    <!-- Header -->
    <div class="mb-8">
        <h2 class="text-3xl font-bold text-slate-800">
            Médecins Disponibles
        </h2>

        <p class="text-slate-500 mt-1">
            Consultez la liste complète des médecins disponibles
        </p>
    </div>

    <!-- TABLE -->
    <div class="bg-white rounded-2xl shadow overflow-hidden">

        <table class="w-full">

            <thead class="bg-slate-50">
                <tr>
                    <th class="px-6 py-4 text-left text-sm font-semibold text-slate-600">
                        ID Médecin
                    </th>

                    <th class="px-6 py-4 text-left text-sm font-semibold text-slate-600">
                        Nom Médecin
                    </th>

                    <th class="px-6 py-4 text-left text-sm font-semibold text-slate-600">
                        Spécialité
                    </th>

                    <th class="px-6 py-4 text-left text-sm font-semibold text-slate-600">
                        Action
                    </th>
                </tr>
            </thead>

            <tbody>

            <%
                List<Medecin> medecins =
                        (List<Medecin>) request.getAttribute("medecins");

                if (medecins != null && !medecins.isEmpty()) {
                    for (Medecin m : medecins) {
            %>

                <tr class="border-t hover:bg-slate-50">

                    <td class="px-6 py-4">
                        <%= m.getIdmed() %>
                    </td>

                    <td class="px-6 py-4">
                        <%= m.getNomMed() %>
                    </td>

                    <td class="px-6 py-4">
                        <%= m.getSpecialite() %>
                    </td>

                    <td class="px-6 py-4">
                        <a href="horaires.jsp?idmed=<%= m.getIdmed() %>"
                           class="bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded-lg text-sm">
                            Voir horaires
                        </a>
                    </td>

                </tr>

            <%
                    }
                } else {
            %>

                <tr>
                    <td colspan="4"
                        class="text-center py-8 text-slate-500">
                        Aucun médecin disponible
                    </td>
                </tr>

            <%
                }
            %>

            </tbody>

        </table>

    </div>

</section>

</body>
</html>