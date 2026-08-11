<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Privacy Policy | {{ $settings->company_name ?? 'Revente' }}</title>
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
    <h1>Privacy Policy</h1>
    <div>{!! $settings->privacy_policy ?? 'Content not available.' !!}</div>

</body>
</html>