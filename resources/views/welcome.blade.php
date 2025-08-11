<!DOCTYPE html>
<html lang="az">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>Welcome - Login/Register</title>
<link rel="stylesheet" href="{{ asset('css/welcome.css') }}">
</head>
<body>

<div class="container">
    <h2 id="form-title">Daxil ol</h2>

    <div id="error-container"></div>

    <form id="login-form" class="active" method="POST" action="{{ route('login.post') }}">
        @csrf
        <label for="login-email">Email</label>
        <input type="email" id="login-email" name="email" required />

        <label for="login-password">Şifrə</label>
        <input type="password" id="login-password" name="password" required />

        <button type="submit">Daxil ol</button>
    </form>

    <form id="register-form" method="POST" action="{{ route('register.post') }}">
        @csrf
        <label for="register-name">Ad</label>
        <input type="text" id="register-name" name="name" required />

        <label for="register-email">Email</label>
        <input type="email" id="register-email" name="email" required />

        <label for="register-password">Şifrə</label>
        <input type="password" id="register-password" name="password" required />

        <label for="register-password-confirmation">Şifrə təsdiqi</label>
        <input type="password" id="register-password-confirmation" name="password_confirmation" required />

        <button type="submit">Qeydiyyatdan keç</button>
    </form>

    <div class="toggle-text">
        <span id="toggle-link">Qeydiyyatdan keç</span>
    </div>
</div>

 <script src="{{ asset('js/welcome.js') }}"></script>
</body>
</html>
