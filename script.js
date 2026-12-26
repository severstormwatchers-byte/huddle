const form = document.querySelector("#login-form");
const identity = document.querySelector("#identity");
const password = document.querySelector("#password");
const message = document.querySelector("#form-message");

function showMessage(text) {
  message.textContent = text;
  message.classList.toggle("visible", Boolean(text));
}

form.addEventListener("submit", (event) => {
  event.preventDefault();

  if (!identity.value.trim()) {
    showMessage("Enter your username or email.");
    identity.focus();
    return;
  }

  if (!password.value) {
    showMessage("Enter your password.");
    password.focus();
    return;
  }

  showMessage("");
  const button = form.querySelector(".login-button");
  button.textContent = "Logging in...";
  window.setTimeout(() => {
    button.textContent = "Log in";
  }, 900);
});

document.querySelector("#google-login").addEventListener("click", () => {
  showMessage("");
});

document.querySelector("#forgot-link").addEventListener("click", (event) => {
  event.preventDefault();
  showMessage("Password reset is unavailable in this demo.");
});

document.querySelector("#create-account").addEventListener("click", (event) => {
  event.preventDefault();
  showMessage("Account registration is unavailable in this demo.");
});
