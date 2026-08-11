<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="csrf-token" content="{{ csrf_token() }}">
    <meta name="description" content="adminRevente professional admin dashboard template">
    <title>@yield('title', 'Dashboard')</title>

    <!-- CSS -->
    <link rel="stylesheet" href="{{ asset('assets/css/bootstrap.min.css') }}">
    <link rel="stylesheet" href="{{ asset('assets/vendors/bootstrap-icons/bootstrap-icons.css') }}">
    <link rel="stylesheet" href="{{ asset('assets/css/style.css') }}">
    @stack('styles')
</head>

<body>

<div class="admin-shell">
    <div class="sidebar-backdrop" data-sidebar-close></div>

    <!-- Sidebar -->
    <aside class="admin-sidebar" id="adminSidebar">

        <div class="sidebar-header">
            <a class="brand-mark" href="{{ route('dashboard') }}">
                <span class="brand-icon">
                    <i class="bi bi-grid-1x2-fill"></i>
                </span>

                <span class="brand-copy">
                    <span class="brand-title">adminRevente</span>
                  
            </a>
        </div>

        <nav class="sidebar-nav">

            <a class="nav-link {{ request()->routeIs('dashboard') ? 'active' : '' }}" href="{{ route('dashboard') }}">
                <span class="nav-icon">
                    <i class="bi bi-speedometer2"></i>
                </span>
                <span class="nav-text">Dashboard</span>
            </a>

<a class="nav-link {{ request()->routeIs('admin.users.index', 'admin.vendors.index') ? 'active' : '' }}"
   href="#usersSubmenu" data-bs-toggle="collapse" role="button"
   aria-expanded="{{ request()->routeIs('admin.users.index', 'admin.vendors.index') ? 'true' : 'false' }}"
   aria-controls="usersSubmenu">
    <span class="nav-icon">
        <i class="bi bi-people"></i>
    </span>
    <span class="nav-text">Users</span>
    <i class="bi bi-chevron-down ms-auto" style="font-size: 0.7rem;"></i>
</a>

<div class="collapse {{ request()->routeIs('admin.users.index', 'admin.vendors.index') ? 'show' : '' }}" id="usersSubmenu">
    <div class="ps-4">
        <a class="nav-link {{ request()->routeIs('admin.users.index') ? 'active' : '' }}" href="{{ route('admin.users.index') }}">
            <span class="nav-icon"><i class="bi bi-circle" style="font-size: 0.4rem;"></i></span>
            <span class="nav-text">User Lists</span>
        </a>
        <a class="nav-link {{ request()->routeIs('admin.vendors.index') ? 'active' : '' }}" href="{{ route('admin.vendors.index') }}">
            <span class="nav-icon"><i class="bi bi-circle" style="font-size: 0.4rem;"></i></span>
            <span class="nav-text">Vendor Lists</span>
        </a>
    </div>
</div>

            <a class="nav-link {{ request()->routeIs('admin.products.index') ? 'active' : '' }}" href="{{ route('admin.products.index') }}">
                <span class="nav-icon">
                    <i class="bi bi-box-seam"></i>
                </span>
                <span class="nav-text">Product List</span>
            </a>

            <a class="nav-link {{ request()->routeIs('admin.banners.index') ? 'active' : '' }}" href="{{ route('admin.banners.index') }}">
                <span class="nav-icon">
                    <i class="bi bi-images"></i>
                </span>
                <span class="nav-text">Banners</span>
            </a>

            <a class="nav-link {{ request()->routeIs('admin.categories.index') ? 'active' : '' }}" href="{{ route('admin.categories.index') }}">
                <span class="nav-icon">
                    <i class="bi bi-grid-3x3-gap"></i>
                </span>
                <span class="nav-text">Categories</span>
            </a>

<a class="nav-link {{ request()->routeIs('admin.enquiries.index') ? 'active' : '' }}" href="{{ route('admin.enquiries.index') }}">
    <span class="nav-icon">
        <i class="bi bi-chat-left-text"></i>
    </span>
    <span class="nav-text">Enquiries</span>
</a>


<a class="nav-link {{ request()->routeIs('admin.settings.*') ? 'active' : '' }}"
   href="#generalSettingsSubmenu"
   data-bs-toggle="collapse"
   role="button"
   aria-expanded="{{ request()->routeIs('admin.settings.*') ? 'true' : 'false' }}"
   aria-controls="generalSettingsSubmenu">
    <span class="nav-icon">
        <i class="bi bi-gear"></i>
    </span>
    <span class="nav-text">General Settings</span>
    <i class="bi bi-chevron-down ms-auto small"></i>
</a>

<div class="collapse {{ request()->routeIs('admin.settings.*') ? 'show' : '' }}" id="generalSettingsSubmenu">
    <div class="ps-4">

        <a class="nav-link {{ request()->routeIs('admin.settings.admin') ? 'active' : '' }}" href="{{ route('admin.settings.admin') }}">
            <span class="nav-text">Admin Settings</span>
        </a>

        <a class="nav-link {{ request()->routeIs('admin.settings.privacy') ? 'active' : '' }}" href="{{ route('admin.settings.privacy') }}">
            <span class="nav-text">Privacy Policy</span>
        </a>

        <a class="nav-link {{ request()->routeIs('admin.settings.terms') ? 'active' : '' }}" href="{{ route('admin.settings.terms') }}">
            <span class="nav-text">Terms and Condition</span>
        </a>

        <a class="nav-link {{ request()->routeIs('admin.settings.faq') ? 'active' : '' }}" href="{{ route('admin.settings.faq') }}">
            <span class="nav-text">FAQ</span>
        </a>

        <a class="nav-link {{ request()->routeIs('admin.settings.disclaimer') ? 'active' : '' }}" href="{{ route('admin.settings.disclaimer') }}">
            <span class="nav-text">Disclaimer</span>
        </a>

    </div>
</div>

        </nav>
@php
    $user = Auth::user();
@endphp


        <div class="sidebar-footer">
            <span class="status-dot"></span>
            <span class="sidebar-footer-text">
                System running smoothly
            </span>
        </div>

    </aside>

    <!-- Main -->
    <div class="admin-main">

        <!-- Navbar -->
        <nav class="navbar admin-navbar navbar-expand bg-white">

            <div class="container-fluid px-3 px-lg-4">

                <button class="sidebar-toggle" type="button" data-sidebar-toggle>
                    <span></span>
                    <span></span>
                    <span></span>
                </button>


                <div class="dropdown">
<button class="profile-button dropdown-toggle" data-bs-toggle="dropdown">
  <img class="avatar-img avatar-sm"
     src="{{ $user->user_profile_image ? asset($user->user_profile_image) : asset('assets/images/avatar/avatar-fallback.jpg') }}"
     alt="Admin"
     style="width: 32px; height: 32px; border-radius: 50%; object-fit: cover;">

    <span class="profile-name">
        {{ $user->name ?? 'Admin' }}
    </span>
</button>

                    <ul class="dropdown-menu dropdown-menu-end">

                        <li>
                            <a class="dropdown-item" href="{{ route('admin.profile') }}">
                                My Profile
                            </a>
                        </li>

                        <li><hr class="dropdown-divider"></li>

                        <li>
                            <form action="{{ route('admin.logout') }}" method="POST">
                                @csrf
                                <button class="dropdown-item">
                                    Logout
                                </button>
                            </form>
                        </li>

                    </ul>
                </div>
                <!-- closes .dropdown -->

            </div>
            <!-- closes .container-fluid -->

        </nav>

        <!-- Content -->
        <main class="dashboard-content">

            <div class="container-fluid px-3 px-lg-4 py-4">