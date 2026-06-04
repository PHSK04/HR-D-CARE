const passwordInput = document.querySelector("#password");
const togglePasswordButton = document.querySelector("[data-toggle-password]");

togglePasswordButton?.addEventListener("click", () => {
  const isHidden = passwordInput.type === "password";
  passwordInput.type = isHidden ? "text" : "password";
});
