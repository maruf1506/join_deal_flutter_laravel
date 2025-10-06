<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Deal;
use Illuminate\Support\Facades\Storage;
use Carbon\Carbon;

class DealController extends Controller
{
    public function deal_list(){
        $data = Deal::paginate(10);
        return view('admin.deal.list',compact('data'));
    }

    public function deal_add(){
        return view('admin.deal.add');
    }

    public function deal_store(Request $request){

        $request->validate([
            'title' => 'required|string|max:255',
            'price' => 'required|numeric|min:0',
            'deal_price' => 'required|numeric|min:0',
            'required_members' => 'required|integer|min:1',
            'description' => 'required|string|max:5000',
            'start_at' => 'required|date',
            'end_at' => 'required|date|after_or_equal:start_at',
            'image_url' => 'nullable|string|max:255'
        ]);

        // Create Deal
        $deal = new Deal();
        $deal->created_by = 'admin';
        $deal->title = $request->title;
        $deal->price = $request->price;
        $deal->deal_price = $request->deal_price;
        $deal->required_members = $request->required_members;
        $deal->description = $request->description;
        $deal->start_at = $request->start_at;
        $deal->end_at = $request->end_at;
        $deal->image_url = $request->image_url;
        $now = Carbon::now();
        if ($now->between(Carbon::parse($request->start_at)->toDateString(), Carbon::parse($request->end_at)->toDateString())) {
            $deal->status = "open";
        }
        $deal->save();


        return redirect()->back()->with('success', 'Deal added successfully.');
    }

    public function deal_edit(Request $request){
        $data = Deal::whereId($request->id)->first();
        return view('admin.deal.edit',compact('data'));
    }

    public function deal_update(Request $request)
    {
        $deal = Deal::findOrFail($request->id);

        $request->validate([
            'title' => 'required|string|max:255',
            'price' => 'required|numeric|min:0',
            'deal_price' => 'required|numeric|min:0',
            'required_members' => 'required|integer|min:1',
            'description' => 'required|string|max:5000',
            'start_at' => 'required|date',
            'end_at' => 'required|date|after_or_equal:start_at',
            'image_url' => 'nullable|string|max:255',
            'status' => 'required|string'
        ]);

        $deal->created_by = 'admin';
        $deal->title = $request->title;
        $deal->price = $request->price;
        $deal->deal_price = $request->deal_price;
        $deal->required_members = $request->required_members;
        $deal->description = $request->description;
        $deal->start_at = $request->start_at;
        $deal->end_at = $request->end_at;
        $deal->image_url = $request->image_url;
        $deal->status = $request->status;
        $deal->save();

        return redirect()->back()->with('success', 'Deal updated successfully.');
    }

    public function deal_destroy($id) {
        $deal = Deal::findOrFail($id);

        if ($deal->thumbnail && Storage::disk('public')->exists($deal->thumbnail)) {
            Storage::disk('public')->delete($deal->thumbnail);
        }

        $deal->delete();
        return redirect()->back()->with('success', 'Deal deleted successfully.');
    }
}