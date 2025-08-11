    const listsContainer = document.getElementById('listsContainer');
        const addListForm = document.getElementById('addListForm');
        const listTitleInput = document.getElementById('listTitle');
        const welcomeTitle = document.getElementById('welcomeTitle');
        const logoutBtn = document.getElementById('logoutBtn');

        const token = window.appData.accessToken;
        const userName = window.appData.userName || 'İstifadəçi';

        if (!token) {
            alert('Zəhmət olmasa əvvəlcə giriş edin.');
            window.location.href = '/login.html';
        } else {
            welcomeTitle.textContent = `Dashboard-a xoş gəlmisiniz, ${userName}!`;
        }

        let lists = [];

        async function fetchLists() {
            try {
                const res = await fetch('/api/lists', {
                    headers: {
                        'Accept': 'application/json',
                        'Authorization': 'Bearer ' + token,
                    },
                });
                if (res.status === 401) {
                    alert('Token etibarsızdır, yenidən giriş edin.');
                    logout();
                    return;
                }
                if (!res.ok) throw new Error('Siyahılar yüklənmədi');
                lists = await res.json();
                renderLists();
            } catch (error) {
                listsContainer.innerHTML = `<li style="color:red;">Xəta: ${error.message}</li>`;
            }
        }

        function renderLists() {
            listsContainer.innerHTML = '';

            if (lists.length === 0) {
                listsContainer.innerHTML = '<li>Heç bir list yoxdur.</li>';
                return;
            }

            lists.forEach((list) => {
                const li = document.createElement('li');
                li.setAttribute('data-id', list.id);

                const titleSpan = document.createElement('span');
                titleSpan.classList.add('title');
                titleSpan.textContent = list.title;

                li.appendChild(titleSpan);
                listsContainer.appendChild(li);

               
                titleSpan.addEventListener('click', () => {
                    window.location.href = `/listboard/${list.id}`;
                });
            });
        }

        addListForm.addEventListener('submit', async (e) => {
            e.preventDefault();
            const title = listTitleInput.value.trim();
            if (title.length === 0) return;

            try {
                const res = await fetch('/api/lists', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json',
                        'Accept': 'application/json',
                        'Authorization': 'Bearer ' + token,
                    },
                    body: JSON.stringify({ title }),
                });
                if (res.status === 401) {
                    alert('Token etibarsızdır, yenidən giriş edin.');
                    logout();
                    return;
                }
                if (!res.ok) throw new Error('List əlavə edilə bilmədi');
                const newList = await res.json();

                lists.push(newList);
                renderLists();
                listTitleInput.value = '';
            } catch (error) {
                alert(error.message);
            }
        });

        logoutBtn.addEventListener('click', logout);

        function logout() {
            localStorage.removeItem('access_token');
            localStorage.removeItem('user_name');
            window.location.href = '/';
        }

        fetchLists();