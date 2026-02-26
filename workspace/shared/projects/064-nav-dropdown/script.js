document.addEventListener("DOMContentLoaded", () => {
    console.info("064-nav-dropdown · Navigation page loaded and ready.");

    const navToggle = document.querySelector(".nav__toggle");
    const navList = document.querySelector(".nav__list");
    const dropdownTrigger = document.querySelector(".nav__dropdown-trigger");
    const dropdownList = document.querySelector(".nav__dropdown-list");
    const gradientButtons = document.querySelectorAll(".pill-btn, .nav__cta");

    const closeDropdown = () => {
        dropdownTrigger?.setAttribute("aria-expanded", "false");
        dropdownList?.classList.remove("is-visible");
    };

    const toggleDropdown = () => {
        const nextState = dropdownTrigger.getAttribute("aria-expanded") === "true" ? "false" : "true";
        dropdownTrigger.setAttribute("aria-expanded", nextState);
        dropdownList.classList.toggle("is-visible", nextState === "true");
    };

    dropdownTrigger?.addEventListener("click", (event) => {
        event.stopPropagation();
        toggleDropdown();
    });

    document.addEventListener("click", (event) => {
        if (!dropdownList?.contains(event.target) && event.target !== dropdownTrigger) {
            closeDropdown();
        }
    });

    dropdownTrigger?.addEventListener("keydown", (event) => {
        if (event.key === "Escape") {
            closeDropdown();
            dropdownTrigger.focus();
        }
    });

    navToggle?.addEventListener("click", () => {
        const expanded = navToggle.getAttribute("aria-expanded") === "true";
        navToggle.setAttribute("aria-expanded", (!expanded).toString());
        navList.classList.toggle("is-open", !expanded);
    });

    document.querySelectorAll('a[href^="#"]').forEach((anchor) => {
        anchor.addEventListener("click", (event) => {
            const targetId = anchor.getAttribute("href").slice(1);
            const targetEl = document.getElementById(targetId);

            if (targetEl) {
                event.preventDefault();
                targetEl.scrollIntoView({ behavior: "smooth" });
                closeDropdown();
                navToggle?.setAttribute("aria-expanded", "false");
                navList?.classList.remove("is-open");
            }
        });
    });

    gradientButtons.forEach((button) => {
        button.addEventListener("pointerenter", () => button.classList.add("is-hovered"));
        button.addEventListener("pointerleave", () => button.classList.remove("is-hovered"));
    });
});
