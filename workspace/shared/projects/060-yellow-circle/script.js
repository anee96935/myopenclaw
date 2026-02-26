'use strict';

document.addEventListener('DOMContentLoaded', () => {
  console.log('060-yellow-circle: interface bootstrapped.');

  const root = document.documentElement;
  root.style.scrollBehavior = 'smooth';

  const circle = document.getElementById('yellowCircle');
  const button = document.getElementById('circleButton');
  const status = document.querySelector('[data-status]');

  if (!circle || !button) {
    console.warn('Essential elements missing for circle interaction.');
    return;
  }

  const updateStatus = (message) => {
    if (status) {
      status.textContent = message;
    }
  };

  const toggleCircle = () => {
    const isActive = circle.classList.toggle('circle--active');
    updateStatus(isActive ? 'Circle is glowing bright.' : 'Circle is idle.');
    button.setAttribute('aria-pressed', String(isActive));
    circle.scrollIntoView({ behavior: 'smooth', block: 'center' });
  };

  const handleHoverStart = () => circle.classList.add('circle--hover');
  const handleHoverEnd = () => circle.classList.remove('circle--hover');

  button.addEventListener('click', toggleCircle);
  button.addEventListener('mouseenter', handleHoverStart);
  button.addEventListener('focus', handleHoverStart);
  button.addEventListener('mouseleave', handleHoverEnd);
  button.addEventListener('blur', handleHoverEnd);
});

window.addEventListener('load', () => {
  console.log('060-yellow-circle: page fully loaded.');
});
