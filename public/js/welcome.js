   const loginForm = document.getElementById('login-form');
    const registerForm = document.getElementById('register-form');
    const toggleLink = document.getElementById('toggle-link');
    const formTitle = document.getElementById('form-title');
    const errorContainer = document.getElementById('error-container');

    let isLogin = true;

    toggleLink.addEventListener('click', () => {
        errorContainer.innerHTML = '';
        if (isLogin) {
            loginForm.classList.remove('active');
            registerForm.classList.add('active');
            formTitle.textContent = 'Qeydiyyat';
            toggleLink.textContent = 'Daxil ol';
            isLogin = false;
        } else {
            registerForm.classList.remove('active');
            loginForm.classList.add('active');
            formTitle.textContent = 'Daxil ol';
            toggleLink.textContent = 'Qeydiyyatdan keç';
            isLogin = true;
        }
    });