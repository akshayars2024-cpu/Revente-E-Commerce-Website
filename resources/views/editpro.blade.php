@extends('layout.master')

@section('title', 'Edit Profile')

@section('content')
<div class="hero">
  <div class="card active profile-card">
    <h1>Edit Profile</h1>

    <form id="edit-profile-form" method="POST" action="{{ route('profile.updateInfo') }}" enctype="multipart/form-data">
      @csrf

      <div class="profile-grid">
        <div class="field">
          <label for="name">Name</label>
          <input type="text" id="name" name="name" class="text-input" value="{{ old('name', $user->name) }}" placeholder="Enter Name">
        </div>

        <div class="field">
          <label for="mobile">Phone Number</label>
          <input type="text" id="mobile" name="mobile" class="text-input" value="{{ old('mobile', $user->mobile) }}" placeholder="Enter Phone Number">
        </div>

        <div class="field" style="grid-column: 1 / -1;">
          <label for="email">Email Address</label>
          <input type="email" id="email" name="email" class="text-input" value="{{ old('email', $user->email) }}" placeholder="Enter Email Address">
        </div>
      </div>

      <div class="field" style="grid-column: 1 / -1; margin-top: 28px;">
        <label for="profile_image">Profile Image</label>

        <label for="profile_image" class="rv-avatar-upload">
          <img id="rv-avatar-preview"
              src="{{ $user->user_profile_image ? asset($user->user_profile_image) : '' }}"
              style="{{ $user->user_profile_image ? '' : 'display:none;' }}"
              alt="Profile preview">
          <span id="rv-avatar-placeholder" style="{{ $user->user_profile_image ? 'display:none;' : '' }}">
            Click to upload image
          </span>
        </label>

        <input type="file" id="profile_image" name="profile_image" accept="image/*" style="display:none;">
      </div>

      <button type="submit" class="primary" style="margin-top: 24px;">Update Profile</button>
    </form>
  </div>
</div>
@endsection

@section('scripts')
<script>
  const avatarInput = document.getElementById('profile_image');
  const avatarPreview = document.getElementById('rv-avatar-preview');
  const avatarPlaceholder = document.getElementById('rv-avatar-placeholder');

  avatarInput.addEventListener('change', function () {
    const file = this.files[0];
    if (!file) return;

    const reader = new FileReader();
    reader.onload = function (e) {
      avatarPreview.src = e.target.result;
      avatarPreview.style.display = 'block';
      avatarPlaceholder.style.display = 'none';
    };
    reader.readAsDataURL(file);
  });

document.getElementById('edit-profile-form').addEventListener('submit', async function (e) {
    e.preventDefault();
    const formData = new FormData(this);
    const csrfToken = document.querySelector('meta[name="csrf-token"]').content;

    try {
      const res = await fetch("{{ route('profile.updateInfo') }}", {
        method: "POST",
        headers: { "X-CSRF-TOKEN": csrfToken },
        body: formData,
      });

      const data = await res.json();

      if (res.ok && data.status === "success") {
        window.location.href = data.redirect;
      } else {
        alert("Could not update profile.");
      }
    } catch (err) {
      alert("Something went wrong.");
    }
  });
</script>
@include('layout.footer')

@endsection