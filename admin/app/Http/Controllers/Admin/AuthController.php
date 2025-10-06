<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Session;
use App\Models\User;
use Illuminate\Support\Facades\Validator;

class AuthController extends Controller
{
    public function login(){
        return view('admin.login');
    }

    public function logout(){
        Auth::guard('admin')->logout();
        Session::flush();
        return redirect(route('admin.login'));
    }

    public function login_submit(Request $request){
        $cradential = $request->only('email','password');
        if (Auth::guard('admin')->attempt($cradential, true)) {
            $userRole = Auth::guard('admin')->user()->role;
            if ($userRole === 'admin') {
                return redirect()->intended(route('admin.deal.list'));
            } else {
                Auth::guard('admin')->logout();
                return redirect(route('admin.login'));
            }
        } else {
            return redirect(route('admin.login'))->with('error',"Email or Password does not match");
        }
    }
}
