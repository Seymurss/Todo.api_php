<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;

use App\Models\TodoList;

class ListController extends Controller
{
     public function index(Request $request)
        {
            $lists = TodoList::with('tasks')
                ->where('user_id', $request->user()->id)
                ->get();

            return response()->json($lists);
        }

    public function store(Request $request)
        {
            $request->validate([
                'title' => 'required|string|max:255'
            ]);

            $list = TodoList::create([
                'title' => $request->title,
                'user_id' => $request->user()->id
            ]);

            return response()->json($list, 201);
        }
        public function dashboard(Request $request)
            {
                
                return view('dashboard');  
            }

     public function show($id)
        {
            $list = TodoList::with('tasks')->findOrFail($id);
            return view('listboard', compact('list'));
        }
}
