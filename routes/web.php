<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\ListController;
use App\Http\Controllers\TaskController;
use Illuminate\Http\Request;



Route::get('/', function () {
    return view('welcome');
})->name('login');


Route::get('/listboard/{id}', [ListController::class, 'show'])->name('lists.show');
Route::post('/lists/{list}/tasks', [TaskController::class, 'store'])->name('tasks.store');
Route::put('/tasks/{task}', [TaskController::class, 'update'])->name('tasks.update');
Route::delete('/tasks/{task}', [TaskController::class, 'destroy'])->name('tasks.destroy');


Route::get('/dashboard', function (Request $request) {
    if (!$request->session()->has('user_name')) {
        return redirect()->route('login');
    }
    return view('dashboard'); 
})->name('dashboard');



Route::post('/login', [AuthController::class, 'login'])->name('login.post');
Route::post('/register', [AuthController::class, 'register'])->name('register.post');



Route::post('/logout', function (Request $request) {
    $request->session()->flush();
    return redirect('/');
})->name('logout');


