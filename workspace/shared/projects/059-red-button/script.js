document.addEventListener("DOMContentLoaded", () => {
    console.log("[059-red-button] Nova Spark online — page fully loaded at", new Date().toLocaleString());

    const redButton = document.getElementById("redButton");
    const statusEl = document.getElementById("buttonStatus");
    const pressCountEl = document.getElementById("pressCount");
    const lastActionEl = document.getElementById("lastAction");
    const scrollTriggers = document.querySelectorAll("[data-scroll]");

    const state = {
        count: 0,
    };

    // Ensure the button can host inline ripple animations
    redButton.style.position = "relative";
    redButton.style.overflow = "hidden";

    scrollTriggers.forEach((trigger) => {
        trigger.addEventListener("click", (event) => {
            const targetId = trigger.getAttribute("data-scroll");
            const section = document.getElementById(targetId);
            if (section) {
                event.preventDefault();
                section.scrollIntoView({ behavior: "smooth", block: "center" });
            }
        });
    });

    const actionPhrases = [
        "System armed.",
        "Payload accepted.",
        "Signal dispatched.",
        "Calibrating glow.",
        "Pulse amplified.",
    ];

    function updateStatus(message) {
        statusEl.textContent = message;
        pressCountEl.textContent = state.count;
        lastActionEl.textContent = new Date().toLocaleTimeString();
    }

    function spawnRipple(event) {
        const circle = document.createElement("span");
        const diameter = Math.max(redButton.clientWidth, redButton.clientHeight);
        const radius = diameter / 2;

        circle.style.position = "absolute";
        circle.style.width = circle.style.height = `${diameter}px`;
        circle.style.left = `${event.offsetX - radius}px`;
        circle.style.top = `${event.offsetY - radius}px`;
        circle.style.borderRadius = "50%";
        circle.style.background = "rgba(255, 255, 255, 0.4)";
        circle.style.transform = "scale(0)";
        circle.style.opacity = "0.8";
        circle.style.pointerEvents = "none";
        circle.style.transition = "transform 450ms ease, opacity 500ms ease";

        redButton.appendChild(circle);

        requestAnimationFrame(() => {
            circle.style.transform = "scale(1.75)";
            circle.style.opacity = "0";
        });

        setTimeout(() => circle.remove(), 500);
    }

    redButton.addEventListener("click", (event) => {
        state.count += 1;
        const phrase = actionPhrases[state.count % actionPhrases.length];
        updateStatus(`${phrase} Total presses: ${state.count}.`);
        spawnRipple(event);
        redButton.animate(
            [
                { transform: "translateY(-6px) scale(1.01)" },
                { transform: "translateY(0) scale(1)" },
            ],
            {
                duration: 280,
                easing: "cubic-bezier(0.33, 1, 0.68, 1)",
            }
        );
    });

    // Ambient glow pulse for hero section
    const heroSection = document.getElementById("hero");
    if (heroSection) {
        let glow = 0;
        const animateGlow = () => {
            glow = (glow + 0.005) % 1;
            heroSection.style.boxShadow = `0 0 120px rgba(221, 36, 118, ${0.15 + glow * 0.1})`;
            requestAnimationFrame(animateGlow);
        };
        animateGlow();
    }
});
