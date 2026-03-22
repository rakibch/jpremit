<?php

use Illuminate\Foundation\Inspiring;
use Illuminate\Support\Facades\Artisan;
use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| Console Routes
|--------------------------------------------------------------------------
|
| This file is where you may define all of your Closure based console
| commands. Each Closure is bound to a command instance allowing a
| simple approach to interacting with each command's IO methods.
|
*/

Artisan::command('inspire', function () {
    $this->comment(Inspiring::quote());
})->purpose('Display an inspiring quote');

Route::middleware(['basicAuth'])->group(function () {
    /**
     * Storage link
     */
    Route::get('command/storage:link', function () {
        try {
            Artisan::call('storage:link');
        } catch (\Exception $exception) {
            report($exception);

            throw $exception;
        }

        return 'Storage link is created.';
    });

    /**
     * Optimize cache
     */
    Route::get('command/cache:clear', function () {
        try {
            Artisan::call('config:clear');
            Artisan::call('cache:clear');
            Artisan::call('optimize:clear');
            Artisan::call('view:clear');
            Artisan::call('event:clear');
            Artisan::call('route:clear');
        } catch (\Exception $exception) {
            report($exception);

            throw $exception;
        }

        return 'Cache is cleaned.';
    });
});
