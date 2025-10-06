<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Admin\DealController;
use App\Http\Controllers\Admin\AuthController;

Route::middleware('admin.guest')->group(function () {

    Route::controller(AuthController::class)->group(function () {
        Route::get('/login','login')->name('login');
        Route::post('/login/submit','login_submit')->name('login.submit');
    });
    
});

Route::middleware('admin.auth')->group(function () {

    Route::get('/logout', [AuthController::class, 'logout'])->name('logout');

    Route::controller(DealController::class)->group(function () {

        Route::get('/deal/list','deal_list')->name('deal.list');

        Route::get('/deal/add','deal_add')->name('deal.add');
        Route::post('/deal/store','deal_store')->name('deal.store');

        Route::get('/deal/edit/{id}','deal_edit')->name('deal.edit');
        Route::post('/deal/update','deal_update')->name('deal.update');

        Route::delete('/deal/delete/{id}', 'deal_destroy')->name('deal.destroy');

        

    });

});