<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Api\ApiController;


Route::controller(ApiController::class)->group(function () {
    Route::post('/login','login');
    Route::post('/register','register');
    Route::post('/deal','deal');
    Route::post('/deal/take','deal_take');
    Route::post('/deal/leave','deal_leave');
});