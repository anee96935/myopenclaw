document.addEventListener("DOMContentLoaded", () => {
    console.log("068-blog-listing page loaded and ready ✨");

    const ctaButton = document.getElementById("ctaButton");
    const blogSection = document.getElementById("blog-list");
    const blogCards = Array.from(document.querySelectorAll(".blog-card"));

    if (!ctaButton || !blogSection || blogCards.length === 0) return;

    const toggleHighlight = () => {
        blogCards.forEach(card => card.classList.remove("highlight"));
        blogCards[0].classList.add("highlight");
    };

    ctaButton.addEventListener("click", () => {
        toggleHighlight();
        blogSection.scrollIntoView({ behavior: "smooth", block: "start" });
    });

    ctaButton.addEventListener("pointerdown", () => {
        ctaButton.dataset.active = "true";
    });

    ctaButton.addEventListener("pointerup", () => {
        delete ctaButton.dataset.active;
    });

    ctaButton.addEventListener("mouseleave", () => {
        delete ctaButton.dataset.active;
    });
});
