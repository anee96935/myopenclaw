document.addEventListener("DOMContentLoaded", () => {
    console.info("063-social-profile-page ready: Nova Spark profile rendered.");

    const contactButtons = document.querySelectorAll(".contact-btn");
    const statusPill = document.querySelector(".status-pill");
    const anchorLinks = document.querySelectorAll('a[href^="#"]');

    contactButtons.forEach((button) => {
        const labelEl = button.querySelector("span");
        const originalText = labelEl?.textContent ?? button.textContent;

        button.addEventListener("click", () => {
            const action = button.dataset.action;
            const tempText = action === "follow" ? "Following" : "Message sent";

            button.classList.add("is-active");
            button.disabled = true;
            if (labelEl) {
                labelEl.textContent = tempText;
            } else {
                button.textContent = tempText;
            }

            window.setTimeout(() => {
                button.classList.remove("is-active");
                button.disabled = false;
                if (labelEl) {
                    labelEl.textContent = originalText;
                } else {
                    button.textContent = originalText;
                }
            }, 1400);
        });
    });

    if (statusPill) {
        statusPill.addEventListener("click", () => {
            const isPressed = statusPill.getAttribute("aria-pressed") === "true";
            statusPill.setAttribute("aria-pressed", String(!isPressed));
            statusPill.classList.toggle("pill-active", !isPressed);
            statusPill.lastChild.textContent = !isPressed ? "Currently collaborating" : "Open to opportunities";
        });
    }

    anchorLinks.forEach((link) => {
        link.addEventListener("click", (event) => {
            const targetId = link.getAttribute("href");
            if (!targetId || targetId === "#") return;

            const targetElement = document.querySelector(targetId);
            if (!targetElement) return;

            event.preventDefault();
            targetElement.scrollIntoView({ behavior: "smooth", block: "start" });
        });
    });
});
