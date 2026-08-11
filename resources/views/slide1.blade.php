@extends('layout.master')

@section('title', 'Revente Email Login Flow')

@section('content')
    <section class="hero">
      <div class="flow-area">

        <section class="card active login-card-styled" id="login-card" aria-labelledby="login-title">
          <h1 id="login-title">Welcome!</h1>
          <p>Please enter your email address</p>
          <label class="email-field-styled" for="email">
            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" aria-hidden="true">
              <rect x="3" y="5" width="18" height="14" rx="2" stroke="currentColor" stroke-width="2"/>
              <path d="M3 7l9 6 9-6" stroke="currentColor" stroke-width="2" stroke-linecap="round"/>
            </svg>
            <input id="email" type="email" placeholder="Enter Email Address" autocomplete="email" />
          </label>
          <span class="field-note" id="email-note" aria-live="polite"></span>
          <button class="primary" type="button" id="login-button">Login</button>
        </section>
      </div>
    </section>

    @include('layout.footer')
@endsection

@section('scripts')
  <script>
    const emailInput = document.getElementById("email");
    const emailNote = document.getElementById("email-note");
    const loginButton = document.getElementById("login-button");
    const csrfToken = document.querySelector('meta[name="csrf-token"]').content;

    loginButton.addEventListener("click", async () => {
      emailNote.textContent = "";

      const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
      if (!emailPattern.test(emailInput.value.trim())) {
        emailNote.textContent = "Please enter a valid email address.";
        emailInput.focus();
        return;
      }

      loginButton.disabled = true;
      loginButton.textContent = "Sending OTP...";

      try {
        const res = await fetch("{{ route('login.sendOtp') }}", {
          method: "POST",
          headers: {
            "Content-Type": "application/json",
            "X-CSRF-TOKEN": csrfToken,
          },
          body: JSON.stringify({ email: emailInput.value.trim() }),
        });

        if (!res.ok) throw new Error("Failed to send OTP");

        // Redirect to OTP verification page
        window.location.href = "{{ route('slide2') }}";
      } catch (err) {
        emailNote.textContent = "Could not send OTP. Please try again.";
      } finally {
        loginButton.disabled = false;
        loginButton.textContent = "Login";
      }
    });
  </script>
@endsection