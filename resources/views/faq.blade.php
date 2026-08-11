<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>FAQ | Revente</title>
    <style>
        body {
            font-family: Arial, Helvetica, sans-serif;
            background-color: #F5F5F5;
            padding: 60px;
            margin: 0;
        }
        .faq-item {
            margin-bottom: 24px;
        }
    </style>
</head>
<body>
    <h1>Frequently Asked Questions</h1>

    @forelse($faqs as $faq)
        <div class="faq-item">
            <h3>{{ $faq->question }}</h3>
            <p>{{ $faq->answer }}</p>
        </div>
    @empty
        <p>No FAQs available right now.</p>
    @endforelse


</body>
</html>