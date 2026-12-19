<?php

use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    return view('welcome');
});

Route::get('/health', function () {
    try {
        DB::connection()->getPdo();
    } catch (Throwable) {
        return response()->json([
            'status' => 'error',
            'service' => 'backend',
            'database' => 'error',
        ], 503);
    }

    return response()->json([
        'status' => 'ok',
        'service' => 'backend',
        'database' => 'ok',
    ]);
});
