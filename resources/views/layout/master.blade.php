<!DOCTYPE html>
<html lang="en">
<head>
  
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>@yield('title', 'Revente')</title>
  <meta name="csrf-token" content="{{ csrf_token() }}">
  <link rel="stylesheet" href="{{ asset('css/style.css') }}">
  <link rel="icon" type="image/png"  sizes="60x60" href="{{ asset('img/uploads/banners/logo2.png') }}">

  <style>
    /* ===== YouTube-style top loading bar ===== */
    #page-loader {
      position: fixed;
      top: 0;
      left: 0;
      right: 0;
      height: 3px;
      background: transparent;
      z-index: 9999;
      pointer-events: none;
    }

    #page-loader-bar {
      height: 100%;
      width: 0%;
      background: linear-gradient(90deg, #2563eb, #6ebe45);
      box-shadow: 0 0 8px rgba(37, 99, 235, 0.55);
      transition: width 0.25s ease-out, opacity 0.35s ease;
    }

    #page-loader.is-done #page-loader-bar {
      opacity: 0;
    }
  </style>
  <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</head>
<body>

  <!-- Thin top loading bar (YouTube-style) -->
  <div id="page-loader">
    <div id="page-loader-bar"></div>
  </div>

  <!-- Page content renders immediately, no blocking overlay -->
  @include('layout.navbar')

  <main class="shell">
    @yield('content')
  </main>

  @yield('scripts')

  <script>
    (function () {
      const loader = document.getElementById('page-loader');
      const bar = document.getElementById('page-loader-bar');

      let progress = 0;
      const interval = setInterval(() => {
        // Ease toward 90%, just like YouTube — never finishes on its own
        progress += (90 - progress) / 12;
        bar.style.width = Math.min(progress, 90) + '%';
      }, 150);

      window.addEventListener('load', function () {
        clearInterval(interval);
        bar.style.width = '100%';

        setTimeout(() => {
          loader.classList.add('is-done');
          setTimeout(() => {
            loader.style.display = 'none';
          }, 350);
        }, 200);
      });
    })();
  </script>

</body>
</html>