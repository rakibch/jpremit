@extends('layouts.app')

@section('content')
    <div class="container">
        <h2>Setup Two Factor Authentication</h2>

        @if (session('status'))
            <div class="alert alert-success">
                {{ session('status') }}
            </div>
        @endif

        @if ($google2fa_url)
            <p>Scan the QR code with Google Authenticator:</p>
            <img src="{{ $google2fa_url }}" alt="QR Code">
            <form method="POST" action="/2fa/setup">
                @csrf
                <div class="form-group">
                    <label for="one_time_password">One Time Password</label>
                    <input type="text" name="one_time_password" id="one_time_password" class="form-control">
                </div>
                <button type="submit" class="btn btn-primary">Enable 2FA</button>
            </form>
        @else
            <p>2FA is already enabled.</p>
        @endif
    </div>
@endsection
