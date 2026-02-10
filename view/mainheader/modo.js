<script>
  const toggleDarkBtn = document.getElementById("toggle-dark");

  toggleDarkBtn.addEventListener("click", () => {
    document.body.classList.toggle("dark-mode");

    // Cambia el icono 🌙/☀️
    if (document.body.classList.contains("dark-mode")) {
      toggleDarkBtn.textContent = "☀️";
      localStorage.setItem("theme", "dark");
    } else {
      toggleDarkBtn.textContent = "🌙";
      localStorage.setItem("theme", "light");
    }
  });

  // Mantener tema según preferencia guardada
  if (localStorage.getItem("theme") === "dark") {
    document.body.classList.add("dark-mode");
    toggleDarkBtn.textContent = "☀️";
  }
</script>