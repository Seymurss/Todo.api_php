<div class="container" style="max-width:600px; margin:40px auto; background:#fff; padding:30px 40px; border-radius:12px; box-shadow:0 4px 15px rgba(0,0,0,0.1); font-family:'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; color:#333;">

    <h2 style="margin-bottom:20px;">{{ $list->title }}</h2>

    @if(session('success'))
        <div style="margin-bottom:20px; padding:10px; background:#d1e7dd; color:#0f5132; border-radius:6px;">{{ session('success') }}</div>
    @endif

    <form method="POST" action="{{ route('tasks.store', $list->id) }}" style="display:flex; gap:10px; margin-bottom:30px;">
        @csrf
        <input type="text" name="title" placeholder="Yeni task əlavə et" required style="flex:1; padding:10px 15px; border-radius:6px; border:1px solid #ccc; font-size:1rem;" />
        <button type="submit" style="background:#2563eb; color:#fff; border:none; padding:10px 25px; border-radius:6px; cursor:pointer; font-weight:600; font-size:1rem; transition:background 0.3s ease;">
            Əlavə et
        </button>
    </form>

    <ul style="list-style:none; padding-left:0; max-height:400px; overflow-y:auto; border-top:1px solid #eee;">
        @forelse($list->tasks as $task)
            <li style="padding:12px 15px; border-bottom:1px solid #eee; display:flex; align-items:center; justify-content:space-between; transition:background 0.2s ease; background: {{ $task->completed ? '#d1e7dd' : 'transparent' }};">
                <form method="POST" action="{{ route('tasks.update', $task->id) }}" style="margin:0; padding:0;">
                    @csrf
                    @method('PUT')
                    <button type="submit" style="background:none; border:none; cursor:pointer; font-size:1.3rem; color: {{ $task->completed ? 'green' : '#ccc' }};">
                        @if($task->completed)
                            ✅
                        @else
                            ⬜
                        @endif
                    </button>
                </form>

                <span style="flex-grow:1; margin-left:10px; cursor:pointer; {{ $task->completed ? 'text-decoration: line-through; color: #6c757d;' : '' }}">
                    {{ $task->title }}
                </span>

                <form method="POST" action="{{ route('tasks.destroy', $task->id) }}" style="margin:0; padding:0;">
                    @csrf
                    @method('DELETE')
                    <button type="submit" style="background:#ef4444; border:none; color:#fff; padding:6px 12px; border-radius:5px; cursor:pointer; font-weight:600; font-size:0.85rem; transition:background 0.3s ease;">
                        Sil
                    </button>

                </form>
            </li>
        @empty
            <li style="padding:15px; color:#666;">Heç bir task yoxdur.</li>
        @endforelse
    </ul>

    <button onclick="window.location='{{ route('dashboard') }}'" 
            style="background:#2563eb; color:#fff; border:none; padding:10px 20px; border-radius:6px; cursor:pointer; font-weight:600; font-size:1rem; margin-bottom: 20px;">
            Geri
    </button>

</div>