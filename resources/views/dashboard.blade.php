<!DOCTYPE html>
<html lang="az">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Dashboard</title>
    <script>
        window.appData = {
            accessToken: "{{ session('access_token') }}",
            userName: "{{ session('user_name') }}"
        };
    </script>
    <link rel="stylesheet" href="{{ asset('css/dashboard.css') }}">
</head>
<body>
    <div class="container">
        <h1 id="welcomeTitle">Dashboard-a xoş gəlmisiniz, İstifadəçi!</h1>
        <p>Burada yalnız öz listlərinizi görə və əlavə edə bilərsiniz.</p>

        <form class="add-list" id="addListForm">
            <input type="text" id="listTitle" name="title" placeholder="Yeni listin adını daxil edin" required />
            <button type="submit">Əlavə et</button>
        </form>

        <ul class="list-items" id="listsContainer">
            <li>Yüklənir...</li>
        </ul>

        <button class="logout-btn" id="logoutBtn">Çıxış</button>
    </div>

    <script src="{{ asset('js/dashboard.js') }}"></script>
</body>
</html>
