<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Task;
use App\Models\TodoList;

class TaskController extends Controller
{
    // Task əlavə et
    public function store(Request $request, $listId)
    {
        $request->validate([
            'title' => 'required|string|max:255',
        ]);

        $list = TodoList::findOrFail($listId);

        $task = Task::create([
            'todo_list_id' => $list->id,
            'title' => $request->title,
            'completed' => false,
        ]);

        return redirect()->route('lists.show', $list->id)->with('success', 'Task əlavə edildi.');
    }

    // Task tamamlanma statusunu toggle et (update)
    public function update(Request $request, $taskId)
    {
        $task = Task::findOrFail($taskId);
        $task->completed = !$task->completed; // toggle true/false
        $task->save();

        return redirect()->back();
    }

    // Task sil
    public function destroy($taskId)
    {
        $task = Task::findOrFail($taskId);
        $listId = $task->todo_list_id;
        $task->delete();

        return redirect()->route('lists.show', $listId)->with('success', 'Task silindi.');
    }
}
