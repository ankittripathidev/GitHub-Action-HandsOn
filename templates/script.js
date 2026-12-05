(() => {
  "use strict";

  // Automatically update footer year
  const year = document.getElementById("year");

  if (year) {
    year.textContent = new Date().getFullYear();
  }

  // Magnetic hover effect for buttons
  const buttons = document.querySelectorAll(".btn");

  // Skip magnetic effect on touch devices
  if (window.matchMedia("(hover: hover) and (pointer: fine)").matches) {
    buttons.forEach((btn) => {
      btn.addEventListener("mousemove", (e) => {
        const rect = btn.getBoundingClientRect();

        const x = e.clientX - rect.left - rect.width / 2;
        const y = e.clientY - rect.top - rect.height / 2;

        btn.style.transform = `translate(${x * 0.04}px, ${y * 0.08}px) translateY(-2px)`;
      });

      btn.addEventListener("mouseleave", () => {
        btn.style.transform = "";
      });
    });
  }
})();
