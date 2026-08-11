@extends('layout.master')

@section('title', 'Revente Update Flow')

@section('content')
    <section class="hero">
      <div class="flow-area">

        <section class="card profile-card active" id="profile-card" aria-labelledby="profile-title">
          <h1 id="profile-title">Update Profile</h1>
          <div class="profile-grid">
            <div class="field">
              <label for="name">Name</label>
              <input class="text-input" id="name" type="text" placeholder="Enter Name" autocomplete="name" />
              <span class="field-note" id="name-note" aria-live="polite"></span>
            </div>
            <div class="field">
              <label for="phone">Phone Number</label>
              <input class="text-input" id="phone" type="tel" inputmode="numeric" pattern="[0-9]*" maxlength="10" placeholder="Enter Phone Number" autocomplete="tel" />
              <span class="field-note" id="phone-note" aria-live="polite"></span>
            </div>
            <div class="field">
              <label for="email">Email Address</label>
              <input class="text-input" id="email" type="email" placeholder="Enter Email Address" autocomplete="email" />
              <span class="field-note" id="email-note" aria-live="polite"></span>
            </div>
            <div class="field">
              <label for="city">City</label>
              <label class="city-input" for="city">
                <input id="city" type="search" placeholder="Search City" list="city-list" autocomplete="off" />
                <svg width="23" height="23" viewBox="0 0 24 24" fill="none" aria-hidden="true">
                  <circle cx="11" cy="11" r="7" stroke="currentColor" stroke-width="2"></circle>
                  <path d="M16.5 16.5L21 21" stroke="currentColor" stroke-width="2" stroke-linecap="round"></path>
                </svg>
              </label>
              <datalist id="city-list">
                <option value="Ahmedabad"></option>
                <option value="Bengaluru"></option>
                <option value="Chennai"></option>
                <option value="Delhi"></option>
                <option value="Hyderabad"></option>
                <option value="Kochi"></option>
                <option value="Kolkata"></option>
                <option value="Mumbai"></option>
                <option value="Pune"></option>
                <option value="Thiruvananthapuram"></option>
              </datalist>
              <span class="field-note" id="city-note" aria-live="polite"></span>
            </div>
          </div>

          <label class="terms">
            <input type="checkbox" />
            <span>I Agree <a href="#">Terms and Conditions</a> &amp; <a href="#">Privacy Policy</a></span>
          </label>
          <button class="primary" type="button" id="update-profile-button">Update Profile</button>
        </section>
      </div>
    </section>

    @include('layout.footer')
@endsection

@section('scripts')
<script>
  const nameInput = document.getElementById("name");
  const emailInput = document.getElementById("email");
  const cityInput = document.getElementById("city");
  const phoneInput = document.getElementById("phone");
  const termsCheckbox = document.querySelector(".terms input");
  const updateButton = document.getElementById("update-profile-button");
  const csrfToken = document.querySelector('meta[name="csrf-token"]').content;

  function clearNotes() {
    ["name", "email", "city", "phone"].forEach(id => {
      document.getElementById(id + "-note").textContent = "";
    });
  }

  function validateForm() {
    let hasError = false;

    if (!nameInput.value.trim()) {
      document.getElementById("name-note").textContent = "Please enter your name.";
      hasError = true;
    }

    const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    if (!emailPattern.test(emailInput.value.trim())) {
      document.getElementById("email-note").textContent = "Please enter a valid email.";
      hasError = true;
    }

    if (!cityInput.value.trim()) {
      document.getElementById("city-note").textContent = "Please select your city.";
      hasError = true;
    }

    if (!phoneInput.value.trim() || phoneInput.value.trim().length !== 10) {
      document.getElementById("phone-note").textContent = "Please enter a valid 10-digit phone number.";
      hasError = true;
    }

    if (!termsCheckbox.checked) {
      alert("Please agree to the Terms and Conditions.");
      hasError = true;
    }

    return !hasError;
  }

  updateButton.addEventListener("click", async () => {
    clearNotes();

    if (!validateForm()) return;

    updateButton.disabled = true;
    updateButton.textContent = "Updating...";

    try {
      const res = await fetch("{{ route('profile.update') }}", {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
          "X-CSRF-TOKEN": csrfToken,
        },
        body: JSON.stringify({
          name: nameInput.value.trim(),
          email: emailInput.value.trim(),
          city: cityInput.value.trim(),
          mobile: phoneInput.value.trim(),
        }),
      });

      const data = await res.json();

      if (res.ok && data.status === "success") {
        alert("Profile Updated Successfully!");
        window.location.href = data.redirect;
      } else {
        alert(data.message || "Something went wrong. Please try again.");
      }
    } catch (err) {
      alert("Something went wrong. Please try again.");
    } finally {
      updateButton.disabled = false;
      updateButton.textContent = "Update Profile";
    }
  });
</script>
@endsection