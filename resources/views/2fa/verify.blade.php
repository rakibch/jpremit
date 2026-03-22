@extends('layouts.app')

@section('content')
    <div class="container">
        <h2>Verify Two Factor Authentication</h2>

        @if (session('status'))
            <div class="alert alert-success">
                {{ session('status') }}
            </div>
        @endif

        <form method="POST" action="/2fa/verify">
            @csrf
            <div class="form-group">
                <label for="one_time_password">One Time Password</label>
                <input type="text" name="one_time_password" id="one_time_password" class="form-control">
            </div>
            <button type="submit" class="btn btn-primary">Verify</button>
        </form>
    </div>
@endsection
