<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Contact Us | {{ $settings->company_name ?? 'Revente' }}</title>
    <style>
        body {
            font-family: Arial, Helvetica, sans-serif;
            background-color: #F5F5F5;
            padding: 60px;
            margin: 0;
        }
    </style>
</head>
<body>
    <h1>Contact Us</h1>

    <p><strong>Company:</strong> {{ $settings->company_name ?? '—' }}</p>
    <p><strong>Email:</strong> {{ $settings->email ?? '—' }}</p>
    <p><strong>Phone:</strong> {{ $settings->mobile ?? '—' }}</p>
    <p><strong>Address:</strong> {{ $settings->address ?? '—' }}</p>

    <div>
        @if($settings->instagram_link)
            <a href="{{ $settings->instagram_link }}" target="_blank">Instagram</a>
        @endif
        @if($settings->facebook_link)
            <a href="{{ $settings->facebook_link }}" target="_blank">Facebook</a>
        @endif
        @if($settings->youtube_link)
            <a href="{{ $settings->youtube_link }}" target="_blank">YouTube</a>
        @endif
        @if($settings->twitter_link)
            <a href="{{ $settings->twitter_link }}" target="_blank">Twitter</a>
        @endif
    </div>

</body>
</html>