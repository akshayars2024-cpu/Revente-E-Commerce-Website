<header class="site-header">
    
    <div class="header-inner">
      <a href="{{ url('/welcome') }}" class="brand-mark">revente<span></span></a>

      <button type="button" class="nav-toggle" id="rv-nav-toggle" aria-label="Toggle navigation menu" aria-expanded="false" aria-controls="rv-nav">
        <span></span>
      </button>

      <nav class="nav" id="rv-nav" aria-label="Main navigation">
        <a href="{{ url('/welcome') }}">Home</a>
        <a href="{{ url('/categories') }}">Categories</a>
        <a href="{{ url('/products') }}">Products</a>
        @if(!(Auth::check() && Auth::user()->user_type === 'VENDOR'))
          <a href="{{ url('/become-vendor') }}">Become Vendor</a>
        @endif
        @if(Auth::check() && Auth::user()->user_type === 'VENDOR')
          <a href="{{ route('post.show') }}">Post</a>
        @endif
        @if(Auth::check() && Auth::user()->user_type === 'VENDOR')
          <a href="{{ route('enquiry.list') }}">Enquiry List</a>
        @endif
      </nav>

      <div class="header-tools">
        <button type="button" class="search-toggle" id="rv-search-toggle" aria-label="Toggle search">
          <svg width="20" height="20" viewBox="0 0 24 24" fill="none" aria-hidden="true">
            <circle cx="11" cy="11" r="7" stroke="currentColor" stroke-width="2"></circle>
            <path d="M16.5 16.5L21 21" stroke="currentColor" stroke-width="2" stroke-linecap="round"></path>
          </svg>
        </button>

        <form action="{{ url('/products') }}" method="GET" class="search-box" id="rv-search-box" aria-label="Search" autocomplete="off">
          <svg width="14" height="14" viewBox="0 0 24 24" fill="none" aria-hidden="true">
            <circle cx="11" cy="11" r="7" stroke="currentColor" stroke-width="2"></circle>
            <path d="M16.5 16.5L21 21" stroke="currentColor" stroke-width="2" stroke-linecap="round"></path>
          </svg>
          <input type="search" name="search" id="rv-search-input" placeholder="Search" value="{{ request('search') }}" />
          <div id="rv-search-suggestions" class="rv-search-suggestions"></div>
        </form>

<div class="rv-profile-menu">
  <button class="icon-button" type="button" id="rv-notif-toggle" aria-label="Notifications" aria-expanded="false">
    <svg width="21" height="21" viewBox="0 0 24 24" fill="none" aria-hidden="true">
      <path d="M18 8A6 6 0 0 0 6 8C6 15 3 16 3 16H21C21 16 18 15 18 8Z" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"></path>
      <path d="M13.7 20A2 2 0 0 1 10.3 20" stroke="currentColor" stroke-width="2" stroke-linecap="round"></path>
    </svg>
    @if(isset($notifications) && $notifications->count() > 0)
      <span class="badge">{{ $notifications->count() }}</span>
    @endif
  </button>

  <div class="rv-profile-dropdown" id="rv-notif-dropdown">
    @if(isset($notifications) && $notifications->count() > 0)
      @foreach($notifications as $notif)
        <a href="{{ $notif['link'] }}">{{ $notif['message'] }}</a>
      @endforeach
    @else
      <span style="padding:12px 16px; display:block; color:#888;">No new notifications</span>
    @endif
  </div>
</div>
      @if(Auth::check())
        <div class="rv-profile-menu">
          <button type="button" class="icon-button" id="rv-profile-toggle" aria-label="Profile" aria-expanded="false">
            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" aria-hidden="true">
              <circle cx="12" cy="8" r="4" stroke="currentColor" stroke-width="2"/>
              <path d="M4 20c0-4 3.5-6 8-6s8 2 8 6" stroke="currentColor" stroke-width="2" stroke-linecap="round"/>
            </svg>
          </button>

<div class="rv-profile-dropdown" id="rv-profile-dropdown">
            <a href="{{ route('editpro') }}">Edit Profile</a>
            @if(Auth::check() && Auth::user()->user_type === 'VENDOR')
                <a href="{{ route('myposts') }}">Edit Post</a>
            @endif
            <form method="POST" action="{{ route('logout') }}">
              @csrf
              <button type="submit">Sign Out</button>
            </form>
          </div>
        </div>
      @else
        <a href="{{ route('login') }}" class="icon-button" aria-label="Login">
          <svg width="20" height="20" viewBox="0 0 24 24" fill="none" aria-hidden="true">
            <circle cx="12" cy="8" r="4" stroke="currentColor" stroke-width="2"/>
            <path d="M4 20c0-4 3.5-6 8-6s8 2 8 6" stroke="currentColor" stroke-width="2" stroke-linecap="round"/>
          </svg>
        </a>
      @endif
      </div>
    </div>
  </header>

<script>
document.addEventListener('DOMContentLoaded', function () {
    const input = document.getElementById('rv-search-input');
    const box = document.getElementById('rv-search-suggestions');
    let debounceTimer;

    input.addEventListener('input', function () {
        clearTimeout(debounceTimer);
        const term = input.value.trim();

        if (term.length === 0) {
            box.innerHTML = '';
            box.classList.remove('is-open');
            return;
        }

        debounceTimer = setTimeout(function () {
            fetch('/search-suggestions?q=' + encodeURIComponent(term))
                .then(res => res.json())
                .then(data => {
                    if (data.length === 0) {
                        box.innerHTML = '';
                        box.classList.remove('is-open');
                        return;
                    }

                    box.innerHTML = data.map(function (item) {
                        return '<a href="/products?search=' + encodeURIComponent(item.product_name) + '">' + item.product_name + '</a>';
                    }).join('');
                    box.classList.add('is-open');
                });
        }, 200);
    });

    document.addEventListener('click', function (e) {
        if (!box.contains(e.target) && e.target !== input) {
            box.classList.remove('is-open');
        }
    });

    // ---- Mobile nav toggle ----
    const navToggle = document.getElementById('rv-nav-toggle');
    const nav = document.getElementById('rv-nav');

    function closeNav() {
        nav.classList.remove('is-open');
        navToggle.setAttribute('aria-expanded', 'false');
    }

    navToggle.addEventListener('click', function () {
        const isOpen = nav.classList.toggle('is-open');
        navToggle.setAttribute('aria-expanded', isOpen ? 'true' : 'false');
    });

    nav.querySelectorAll('a').forEach(function (link) {
        link.addEventListener('click', closeNav);
    });

    document.addEventListener('click', function (e) {
        if (!nav.contains(e.target) && !navToggle.contains(e.target)) {
            closeNav();
        }
    });

    // ---- Mobile search toggle ----
    const searchToggle = document.getElementById('rv-search-toggle');
    const searchBox = document.getElementById('rv-search-box');

    searchToggle.addEventListener('click', function (e) {
        e.stopPropagation();
        const isOpen = searchBox.classList.toggle('mobile-open');
        if (isOpen) input.focus();
    });

    document.addEventListener('click', function (e) {
        if (!searchBox.contains(e.target) && !searchToggle.contains(e.target)) {
            searchBox.classList.remove('mobile-open');
        }
    });

    window.addEventListener('resize', function () {
        if (window.innerWidth > 900) closeNav();
        if (window.innerWidth > 520) searchBox.classList.remove('mobile-open');
    });
});
</script>

<script>
  const profileToggle = document.getElementById('rv-profile-toggle');
  const profileDropdown = document.getElementById('rv-profile-dropdown');

  if (profileToggle && profileDropdown) {
    profileToggle.addEventListener('click', function (e) {
      e.stopPropagation();
      const isOpen = profileDropdown.classList.toggle('is-open');
      profileToggle.setAttribute('aria-expanded', isOpen);
    });

    document.addEventListener('click', function (e) {
      if (!profileDropdown.contains(e.target) && e.target !== profileToggle) {
        profileDropdown.classList.remove('is-open');
        profileToggle.setAttribute('aria-expanded', false);
      }
    });
  }
</script>

<script>
  const notifToggle = document.getElementById('rv-notif-toggle');
  const notifDropdown = document.getElementById('rv-notif-dropdown');

  if (notifToggle && notifDropdown) {
    notifToggle.addEventListener('click', function (e) {
      e.stopPropagation();
      const isOpen = notifDropdown.classList.toggle('is-open');
      notifToggle.setAttribute('aria-expanded', isOpen);
    });

    document.addEventListener('click', function (e) {
      if (!notifDropdown.contains(e.target) && e.target !== notifToggle) {
        notifDropdown.classList.remove('is-open');
        notifToggle.setAttribute('aria-expanded', false);
      }
    });
  }
</script>