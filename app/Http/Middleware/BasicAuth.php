<?php

namespace App\Http\Middleware;

use Closure;

class BasicAuth
{
    /**
     * Basic Auth
     *
     * @param $request
     * @param Closure $next
     * @return mixed
     */
    public function handle($request, Closure $next)
    {
        $AUTH_USER = config('auth.basic_auth.username');
        $AUTH_PASS = config('auth.basic_auth.password');

        header('Cache-Control: no-cache, must-revalidate, max-age=0');

        $isEmptyCredential = (empty($_SERVER['PHP_AUTH_USER']) || empty($_SERVER['PHP_AUTH_PW']));

        if ($isEmptyCredential || ($_SERVER['PHP_AUTH_USER'] != $AUTH_USER || $_SERVER['PHP_AUTH_PW'] != $AUTH_PASS)) {
            header('HTTP/1.1 401 Authorization Required');
            header('WWW-Authenticate: Basic realm="Access denied"');
            exit;
        }

        return $next($request);
    }
}
