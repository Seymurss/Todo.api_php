<?php

namespace App\Http\Controllers;

use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Validation\ValidationException;

class AuthController extends Controller
{

public function register(Request $request)
{
    $validated = $request->validate([
        'name' => 'required|string|max:255',
        'email' => 'required|email|unique:users,email',
        'password' => 'required|string|confirmed|min:6',
    ]);

    $user = User::create([
        'name' => $validated['name'],
        'email' => $validated['email'],
        'password' => bcrypt($validated['password']),
    ]);

    $token = $user->createToken('auth_token')->plainTextToken;


    $request->session()->put('user_name', $user->name);
    $request->session()->put('user_id', $user->id);

    return redirect()->route('login');
}

public function login(Request $request)
{
    $validated = $request->validate([
        'email' => 'required|email',
        'password' => 'required|string',
    ]);

    $user = User::where('email', $validated['email'])->first();

    if (! $user || ! Hash::check($validated['password'], $user->password)) {
        return redirect()->back()->withErrors(['email' => 'Email və ya şifrə yanlışdır.'])->withInput();
    }


    $token = $user->createToken('auth_token')->plainTextToken;

    $request->session()->put('user_name', $user->name);
    $request->session()->put('user_id', $user->id);
    $request->session()->put('access_token', $token); 

    return redirect()->route('dashboard');

}



    public function logout(Request $request){
        $request->user()->currentAccessToken()->delete();
        return response()->json(['message' => 'Uğurla çıxış etdiniz.']);
    }
}
