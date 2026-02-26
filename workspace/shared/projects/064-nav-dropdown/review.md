# Review - 064-nav-dropdown

## Overall Rating (6/10)
Polished visuals and responsive layout are in place, but the navigation still misses key interaction and accessibility requirements (hover/focus activation on desktop, keyboard arrow navigation and focus management, proper mobile dropdown toggling, and reduced-motion handling). These gaps prevent the build from meeting the stated acceptance criteria.

## What Was Built
A single-page marketing layout with a hero, feature highlight sections, and a primary navigation bar containing brand, links, a CTA pill, and a dropdown titled “Menu.” The nav collapses behind a hamburger button below 900 px, and JavaScript controls dropdown visibility, outside-click dismissal, and smooth scrolling for anchor links.

## File-by-File Assessment
- **requirements.md / plan.md** – Requirements call for a multi-mode dropdown (hover on desktop, tap on touch), keyboard arrow navigation, focus trapping, Escape handling, and reduced-motion fallbacks. The existing `plan.md` still describes a gradient button sample, so documentation is out of sync with what was delivered, making maintenance harder.
- **index.html** – Semantic structure (`<nav aria-label="Primary">`, appropriately labeled toggle button) is solid, but the dropdown markup assigns `role="menu"` and `role="menuitem"` to `<ul>`/`<li>` while the interactive controls are nested `<a>` tags; this conflicts with ARIA expectations. No attributes support hover/focus activation, and text in the Guides section promises arrow-key support the code doesn’t provide.
- **styles.css** – Rich theming via CSS custom properties and transitions, yet critical behaviors are missing: the dropdown never opens on hover/focus because there are no CSS hooks tied to those states, and at the mobile breakpoint the dropdown list is forced visible at all times, violating the “tap/click to reveal” requirement. There is also no `prefers-reduced-motion` query to limit animations for users who request reduced motion.
- **script.js** – Handles click toggles, outside click to close, and smooth scrolling, but omits the mandated accessibility behaviors: no hover/focus listeners for desktop open, no arrow-key navigation within the dropdown, no focus trap or roving tabindex when the mobile menu is open, no Escape handling for the full menu (only for the trigger), and no focus restoration when closing via the hamburger. Reduced-motion preferences are ignored, and the `.is-hovered` class added to CTA buttons has no matching CSS, so that code is unused.

## Final Verdict: NEEDS REVISION
Implement hover/focus activation for the dropdown on desktop, add keyboard arrow navigation plus Escape/focus management for both dropdown and mobile menu, ensure the dropdown remains collapsed on mobile until tapped, and respect `prefers-reduced-motion`. Update the documentation (plan) to match the shipped nav component. Once these are addressed, the project should satisfy the requirements.