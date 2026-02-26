document.addEventListener('DOMContentLoaded', () => {
    console.log('PulseFlow landing page bootstrapped. Ready for interactions.');

    const sidebar = document.querySelector('.sidebar');
    const toggle = document.querySelector('.sidebar-toggle');
    const navLinks = document.querySelectorAll('.sidebar nav a');
    const sections = document.querySelectorAll('[data-section]');
    const ctaButton = document.querySelector('.cta-button');
    const contactForm = document.querySelector('.contact-form');

    const setActiveLink = (targetId) => {
        navLinks.forEach((link) => {
            if (link.dataset.target === targetId) {
                link.classList.add('active');
            } else {
                link.classList.remove('active');
            }
        });
    };

    const smoothScrollTo = (targetId) => {
        const target = document.getElementById(targetId);
        if (!target) return;
        target.scrollIntoView({ behavior: 'smooth', block: 'start' });
    };

    navLinks.forEach((link) => {
        link.addEventListener('click', (event) => {
            event.preventDefault();
            const targetId = link.dataset.target;
            smoothScrollTo(targetId);
            setActiveLink(targetId);

            if (window.innerWidth <= 980 && sidebar?.classList.contains('open')) {
                sidebar.classList.remove('open');
                toggle?.setAttribute('aria-expanded', 'false');
            }
        });
    });

    if ('IntersectionObserver' in window) {
        const observer = new IntersectionObserver(
            (entries) => {
                entries.forEach((entry) => {
                    if (entry.isIntersecting) {
                        setActiveLink(entry.target.id);
                    }
                });
            },
            { threshold: 0.55 }
        );

        sections.forEach((section) => observer.observe(section));
    } else {
        window.addEventListener('scroll', () => {
            const scrollPosition = window.scrollY + window.innerHeight / 2;
            sections.forEach((section) => {
                if (section.offsetTop <= scrollPosition && section.offsetTop + section.offsetHeight > scrollPosition) {
                    setActiveLink(section.id);
                }
            });
        });
    }

    if (toggle && sidebar) {
        toggle.addEventListener('click', () => {
            const isOpen = sidebar.classList.toggle('open');
            toggle.setAttribute('aria-expanded', String(isOpen));
        });
    }

    window.addEventListener('resize', () => {
        if (window.innerWidth > 980 && sidebar?.classList.contains('open')) {
            sidebar.classList.remove('open');
            toggle?.setAttribute('aria-expanded', 'false');
        }
    });

    if (ctaButton) {
        const defaultShadow = getComputedStyle(ctaButton).boxShadow;

        ctaButton.addEventListener('click', () => {
            ctaButton.classList.remove('pulse');
            void ctaButton.offsetWidth;
            ctaButton.classList.add('pulse');
            console.log('CTA engaged: Get Started');
        });

        ctaButton.addEventListener('pointermove', (event) => {
            const rect = ctaButton.getBoundingClientRect();
            const offsetX = event.clientX - rect.left - rect.width / 2;
            const offsetY = event.clientY - rect.top - rect.height / 2;
            const glowX = -(offsetX / 12);
            const glowY = offsetY / 12 + 20;
            ctaButton.style.boxShadow = `${glowX}px ${glowY}px 45px rgba(255, 71, 126, 0.5)`;
        });

        ctaButton.addEventListener('pointerleave', () => {
            ctaButton.style.boxShadow = defaultShadow;
        });
    }

    if (contactForm) {
        const feedback = document.createElement('p');
        feedback.style.margin = '0.25rem 0 0';
        feedback.style.fontSize = '0.95rem';
        feedback.style.color = 'var(--accent-secondary, #36f3c6)';
        feedback.style.opacity = '0';
        feedback.style.transition = 'opacity 200ms ease';
        contactForm.append(feedback);

        contactForm.addEventListener('submit', (event) => {
            event.preventDefault();
            const formData = new FormData(contactForm);
            console.table({
                name: formData.get('name'),
                email: formData.get('email'),
                message: formData.get('message'),
            });
            feedback.textContent = 'Blueprint sent! We will follow up shortly.';
            feedback.style.opacity = '1';
            contactForm.reset();
            setTimeout(() => {
                feedback.style.opacity = '0';
            }, 3000);
        });
    }
});
