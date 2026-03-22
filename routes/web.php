<?php

use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| Web Routes
|--------------------------------------------------------------------------
|
| Here is where you can register web routes for your application. These
| routes are loaded by the RouteServiceProvider within a group which
| contains the "web" middleware group. Now create something great!
|
*/

// Admin Routes
Route::middleware(['basicAuth'])->group(function () {
    Route::get('/admin/v1/login', function () {
        return view('app');
    });

//    Route::get('/admin/{any}', function () {
//        return view('app');
//    })->where('any', '.*');
});

// Client Routes
Route::get('/', function () {
    return view('app');
});

Route::get('/aboutus', function () {
    return view('app');
});

Route::get('/feerate', function () {
    return view('app');
});

Route::get('/download', function () {
    return view('app');
});

Route::get('/howto', function () {
    return view('app');
});

Route::get('/contactus', function () {
    return view('app');
});

Route::get('/branches', function () {
    return view('app');
});

Route::get('/agents', function () {
    return view('app');
});

Route::get('/cprofile', function () {
    return view('app');
});

Route::get('/today-rates', function () {
    return view('app');
});

Route::get('/en/today-rates', function () {
    return redirect('/today-rates');
});

Route::get('/global-offices', function () {
    return view('app');
});

Route::get('/about-lawson', function () {
    return view('app');
});

Route::get('/jrf-gallery', function () {
    return view('app');
});

Route::get('/account-deletion', function () {
    return view('app');
});

Route::get('/jp', function () {
    return view('app');
});

Route::get('/2fa/setup', function () {
    return view('app');
});

Route::get('/register', function () {
    return view('app');
});

// Commands
include('auth.php');
include('commands.php');
