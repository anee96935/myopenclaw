document.addEventListener('DOMContentLoaded', () => {
  const timestamp = new Date().toLocaleString();
  console.log(`[067-blog-listing] Interface hydrated at ${timestamp}`);

  const ctaButton = document.querySelector('.cta-button');
  const postsSection = document.querySelector(ctaButton?.dataset.scrollTarget ?? '#posts');
  if (ctaButton && postsSection) {
    ctaButton.addEventListener('click', () => {
      postsSection.scrollIntoView({ behavior: 'smooth', block: 'start' });
      ctaButton.dataset.pressed = 'true';
      ctaButton.style.boxShadow = '0 32px 50px rgba(255, 104, 137, 0.55)';
      setTimeout(() => {
        ctaButton.dataset.pressed = 'false';
        ctaButton.style.boxShadow = '';
      }, 420);
    });
  }

  const chips = document.querySelectorAll('.chip[data-filter]');
  const postCards = Array.from(document.querySelectorAll('.post-card'));
  const filterPosts = (filter) => {
    postCards.forEach((card) => {
      const matches = filter === 'all' || card.dataset.category === filter;
      card.style.display = matches ? 'flex' : 'none';
      card.style.opacity = matches ? '1' : '0';
    });
  };

  chips.forEach((chip) => {
    chip.addEventListener('click', () => {
      if (chip.classList.contains('is-active')) return;
      chips.forEach((item) => item.classList.toggle('is-active', item === chip));
      filterPosts(chip.dataset.filter);
    });
  });

  const previewButtons = document.querySelectorAll('.ghost-button');
  previewButtons.forEach((button) => {
    button.addEventListener('click', () => {
      const excerpt = button.closest('.post-card')?.querySelector('p')?.textContent?.trim();
      if (!excerpt) return;
      navigator.vibrate?.(8);
      showToast(`${excerpt.slice(0, 140)}…`);
    });
  });

  const showToast = (() => {
    let toast;
    let hideTimeout;
    return (message) => {
      if (!toast) {
        toast = document.createElement('div');
        Object.assign(toast.style, {
          position: 'fixed',
          left: '50%',
          bottom: '2rem',
          transform: 'translate(-50%, 30px)',
          padding: '0.9rem 1.6rem',
          borderRadius: '999px',
          background: 'rgba(5, 6, 10, 0.75)',
          border: '1px solid rgba(255, 255, 255, 0.12)',
          color: '#f6f8ff',
          fontFamily: 'Space Grotesk, sans-serif',
          fontSize: '0.95rem',
          letterSpacing: '0.01em',
          boxShadow: '0 18px 35px rgba(0, 0, 0, 0.45)',
          opacity: '0',
          transition: 'opacity 200ms ease, transform 200ms ease',
          zIndex: '10'
        });
        document.body.appendChild(toast);
      }

      toast.textContent = message;
      toast.style.opacity = '1';
      toast.style.transform = 'translate(-50%, 0)';
      clearTimeout(hideTimeout);
      hideTimeout = setTimeout(() => {
        toast.style.opacity = '0';
        toast.style.transform = 'translate(-50%, 20px)';
      }, 2100);
    };
  })();
});
