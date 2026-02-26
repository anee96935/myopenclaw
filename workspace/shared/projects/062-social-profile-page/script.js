(() => {
    const html = document.documentElement;
    html.style.scrollBehavior = 'smooth';

    const viewProfileBtn = document.getElementById('viewProfileBtn');
    const messageBtn = document.getElementById('messageBtn');
    const highlightsSection = document.querySelector('.highlights');
    const statusDisplay = document.querySelector('.interaction-state');

    console.log('Social profile page loaded successfully.');

    const animateStatus = (message) => {
        if (!statusDisplay) return;
        statusDisplay.textContent = message;
        statusDisplay.animate(
            [
                { opacity: 0.4, transform: 'translateY(4px)' },
                { opacity: 1, transform: 'translateY(0)' }
            ],
            { duration: 350, easing: 'ease-out' }
        );
    };

    if (viewProfileBtn) {
        let isViewing = false;
        viewProfileBtn.setAttribute('aria-pressed', 'false');

        viewProfileBtn.addEventListener('click', () => {
            isViewing = !isViewing;
            viewProfileBtn.setAttribute('aria-pressed', String(isViewing));
            viewProfileBtn.classList.toggle('is-active', isViewing);
            animateStatus(
                isViewing
                    ? 'Preview unlocked — scrolling through Nova’s showcase.'
                    : 'Back to summary view. Ready when you are.'
            );
        });
    }

    if (messageBtn && highlightsSection) {
        messageBtn.addEventListener('click', () => {
            highlightsSection.scrollIntoView({ behavior: 'smooth', block: 'start' });
            animateStatus('Jumped to highlights so you can start the conversation.');
        });
    }
})();
