document.addEventListener("DOMContentLoaded", () => {
  console.log("[061-red-button] Page loaded and ready for interaction.");

  const button = document.getElementById("requestButton");
  const status = document.getElementById("interactionStatus");

  if (!button || !status) {
    return;
  }

  let clickCount = 0;

  const updateStatus = () => {
    const timestamp = new Date().toLocaleTimeString();
    const times = clickCount === 1 ? "time" : "times";
    status.textContent = `Acknowledged ${clickCount} ${times} • Last click ${timestamp}`;
  };

  const createRipple = (event) => {
    const rect = button.getBoundingClientRect();
    const size = Math.max(rect.width, rect.height);
    const ripple = document.createElement("span");

    ripple.style.position = "absolute";
    ripple.style.width = ripple.style.height = `${size}px`;
    ripple.style.left = `${event.clientX - rect.left - size / 2}px`;
    ripple.style.top = `${event.clientY - rect.top - size / 2}px`;
    ripple.style.background = "rgba(255, 255, 255, 0.35)";
    ripple.style.borderRadius = "50%";
    ripple.style.pointerEvents = "none";
    ripple.style.opacity = "0";

    button.appendChild(ripple);

    ripple.animate(
      [
        { transform: "scale(0.4)", opacity: 0.6 },
        { transform: "scale(1.5)", opacity: 0 }
      ],
      { duration: 520, easing: "ease-out" }
    ).finished
      .catch(() => null)
      .finally(() => ripple.remove());
  };

  const accentGlow = () => {
    const stage = button.closest(".button-stage");
    if (!stage) return;

    stage.animate(
      [
        { boxShadow: "0 0 0 rgba(255, 0, 70, 0)" },
        { boxShadow: "0 0 35px rgba(255, 0, 70, 0.4)" },
        { boxShadow: "0 0 0 rgba(255, 0, 70, 0)" }
      ],
      { duration: 650, easing: "ease-in-out" }
    );
  };

  button.addEventListener("click", (event) => {
    clickCount += 1;
    updateStatus();
    createRipple(event);
    accentGlow();
  });

  button.addEventListener("pointermove", (event) => {
    const rect = button.getBoundingClientRect();
    const offsetX = ((event.clientX - rect.left) / rect.width - 0.5) * 6;
    const offsetY = ((event.clientY - rect.top) / rect.height - 0.5) * 6;
    button.style.transform = `translateY(-6px) translate(${offsetX}px, ${offsetY}px)`;
  });

  button.addEventListener("pointerleave", () => {
    button.style.transform = "";
  });

  status.textContent = "Button ready. Click to log activity.";
});
