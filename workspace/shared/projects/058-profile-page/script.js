document.addEventListener('DOMContentLoaded', () => {
  const btn = document.querySelector('.btn-gradient');
  if (btn) {
    btn.addEventListener('click', () => {
      btn.textContent = 'Sent!';
      setTimeout(() => { btn.textContent = 'Send me'; }, 2000);
    });
  }
});
