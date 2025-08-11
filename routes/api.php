<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\AuthController;

use App\Http\Controllers\ListController;



 

Route::middleware('auth:sanctum')->group(function () {
    Route::get('/lists', [ListController::class, 'index']);
    Route::post('/lists', [ListController::class, 'store']);
    Route::get('/lists/{list}', [ListController::class, 'show'])->name('lists.show'); 
    Route::post('/logout', [AuthController::class, 'logout']);
});