<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Validator;
use App\Models\{
    User,
    Deal,
    UserDeal
};

class ApiController extends Controller
{
    public function login(Request $request){

        $user = User::where('email', $request->email)->first();

        if ($user && Hash::check($request->password, $user->password)) {
            return response()->json([
                'status' => 200,
                'message' => 'Login Successful',
                'user' => $user,
            ]);
        } else {
            return response()->json([
                'status' => 404,
                'message' => 'Invalid email or password',
            ]);
        }
    }

    public function register(Request $request){

        // Create new user
        $user_email = User::where('email',$request->email)->exists();
        if ($user_email) {
            return response()->json([
                'status' => 404,
                'message' => 'Email already exist',
            ]);
        }

        $user = new User();
        $user->name = $request->name;
        $user->email = $request->email;
        $user->password = Hash::make($request->password);
        $user->save();

        return response()->json([
            'status' => 200,
            'message' => 'Registration successful',
        ]);
    }

    public function deal_take(Request $request){
        $deal = Deal::find($request->deal_id);
        if (!$deal) {
            return response()->json([
                'status' => 404, 
                'message' => 'Deal not found'
            ]);
        }

        if (in_array($deal->status, ['draft','filled','closed'])) {
            return response()->json([
                'status' => 404, 
                'message' => "Deal is {$deal->status}"
            ]);
        }

        if ($deal->joined_members >= $deal->required_members) {
            $deal->status = "filled";
            $deal->save();
            return response()->json([
                'status' => 404, 
                'message' => 'Required Members reached'
            ]);
        }

        $alreadyJoined = UserDeal::where('user_id', $request->user_id)->where('deal_id', $request->deal_id)->exists();
        if ($alreadyJoined) {
            return response()->json([
                'status' => 404, 
                'message' => 'Deal already taken'
            ]);
        }

        UserDeal::create([
            'user_id' => $request->user_id,
            'deal_id' => $request->deal_id
        ]);

        $deal->increment('joined_members');

        return response()->json([
            'status' => 200, 
            'message' => 'Deal taken successfully'
        ]);


    }

    public function deal_leave(Request $request){
        $deal = Deal::find($request->deal_id);
        if (!$deal) {
            return response()->json([
                'status' => 200, 
                'message' => 'Deal not found'
            ]);
        }

        if (in_array($deal->status, ['draft','filled','closed'])) {
            return response()->json([
                'status' => 200, 
                'message' => "Deal is {$deal->status}"
            ]);
        }

        UserDeal::where('user_id',$request->user_id)->where('deal_id',$request->deal_id)->delete();
        $deal->decrement('joined_members');

        return response()->json([
            'status' => 200, 
            'message' => 'Deal leave successfully'
        ]);
    }

    public function deal(Request $request){
        $data = Deal::get();
        return response()->json(['data' => $data]);
    }
}
