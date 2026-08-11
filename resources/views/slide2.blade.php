@extends('layout.master')

@section('title', 'Revente OTP Verification')

@section('content')
    <section class="hero">
      <div class="flow-area">

        <section class="card active otp-card-styled" id="otp-card" aria-labelledby="otp-title">
          <h1 id="otp-title">Verify OTP</h1>
          <p>Enter the 4-digit code sent to your email</p>

          <div class="otp-boxes" role="group" aria-label="One time password">
            <input class="otp-box" type="text" inputmode="numeric" pattern="[0-9]*" maxlength="1" data-index="0" />
            <input class="otp-box" type="text" inputmode="numeric" pattern="[0-9]*" maxlength="1" data-index="1" />
            <input class="otp-box" type="text" inputmode="numeric" pattern="[0-9]*" maxlength="1" data-index="2" />
            <input class="otp-box" type="text" inputmode="numeric" pattern="[0-9]*" maxlength="1" data-index="3" />
          </div>

          <span class="field-note" id="otp-note" aria-live="polite"></span>
          <button class="primary" type="button" id="verify-button">Verify</button>
            <p class="resend-line">
                Didn't get the code?
                <a href="#" id="resend-link" class="rv-disabled">Resend OTP</a>
                <span id="resend-timer">(30s)</span>
            </p>
        </section>
      </div>
    </section>

    @include('layout.footer')
@endsection

@section('scripts')
  <script>
const otpBoxes = Array.from(document.querySelectorAll(".otp-box"));
const otpNote = document.getElementById("otp-note");
const verifyButton = document.getElementById("verify-button");
const resendLink = document.getElementById("resend-link");
const csrfToken = document.querySelector('meta[name="csrf-token"]').content;

otpBoxes.forEach((box, i) => {
  box.addEventListener("input", () => {
    box.value = box.value.replace(/\D/g, "").slice(0, 1);
    if (box.value && i < otpBoxes.length - 1) {
      otpBoxes[i + 1].focus();
    }
  });

  box.addEventListener("keydown", (e) => {
    if (e.key === "Backspace" && !box.value && i > 0) {
      otpBoxes[i - 1].focus();
    }
  });

  box.addEventListener("paste", (e) => {
    e.preventDefault();
    const pasted = (e.clipboardData || window.clipboardData).getData("text").replace(/\D/g, "").slice(0, 4);
    pasted.split("").forEach((digit, idx) => {
      if (otpBoxes[idx]) otpBoxes[idx].value = digit;
    });
    if (pasted.length === 4) otpBoxes[3].focus();
  });
});

function getOtpValue() {
  return otpBoxes.map(b => b.value).join("");
}

verifyButton.addEventListener("click", async () => {
  otpNote.textContent = "";
  const otp = getOtpValue();

  if (otp.length !== 4) {
    otpNote.textContent = "Please enter the 4-digit OTP.";
    return;
  }

  verifyButton.disabled = true;
  verifyButton.textContent = "Verifying...";

  try {
    const res = await fetch("{{ route('otp.verify') }}", {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
        "X-CSRF-TOKEN": csrfToken,
      },
      body: JSON.stringify({ otp }),
    });

    const data = await res.json();

    if (res.ok && data.status === "success") {
      window.location.href = data.redirect;
    } else {
      otpNote.textContent = data.message || "Invalid OTP.";
      otpBoxes.forEach(b => b.value = "");
      otpBoxes[0].focus();
    }
  } catch (err) {
    otpNote.textContent = "Something went wrong. Please try again.";
  } finally {
    verifyButton.disabled = false;
    verifyButton.textContent = "Verify";
  }
});

let resendCountdown;
let resendSecondsLeft = 30;

function startResendTimer() {
  resendLink.classList.add("rv-disabled");
  resendSecondsLeft = 30;
  updateTimerText();

  clearInterval(resendCountdown);
  resendCountdown = setInterval(() => {
    resendSecondsLeft--;
    updateTimerText();

    if (resendSecondsLeft <= 0) {
      clearInterval(resendCountdown);
      resendLink.classList.remove("rv-disabled");
      document.getElementById("resend-timer").textContent = "";
    }
  }, 1000);
}

function updateTimerText() {
  document.getElementById("resend-timer").textContent = `(${resendSecondsLeft}s)`;
}

startResendTimer();

resendLink.addEventListener("click", async (e) => {
  e.preventDefault();

  if (resendLink.classList.contains("rv-disabled")) {
    return;
  }

  otpNote.textContent = "Sending new OTP...";

  try {
    const res = await fetch("{{ route('otp.resend') }}", {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
        "X-CSRF-TOKEN": csrfToken,
      },
    });

    otpNote.textContent = res.ok ? "A new OTP has been sent." : "Could not resend OTP.";

    if (res.ok) {
      startResendTimer();
    }
  } catch (err) {
    otpNote.textContent = "Could not resend OTP.";
  }
});
  </script>
@endsection