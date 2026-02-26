# Requirements - 063-social-profile-page

## Project Overview
Build a polished social media-style profile page that showcases a user's avatar, bio, follower metrics, and clear contact/action buttons, adapting gracefully across desktop and mobile devices.

## Key Requirements
- Hero section featuring circular avatar, display name, handle, location, and verification badge option.
- Concise bio/description block supporting rich text (links, line breaks) with truncation on smaller screens.
- Follower metrics (followers, following, posts/likes) displayed with consistent typography and responsive alignment.
- Contact/action buttons (message, follow, share, etc.) using distinct styles for primary vs secondary actions and accessible focus states.
- Additional content cards (e.g., featured photos, recent activity) arranged in a responsive grid that collapses to a single column on narrow viewports.
- Use CSS custom properties for colors/spacing, and include light/dark theme readiness.
- Implement semantic HTML structure with ARIA labels for stats and buttons.

## Acceptance Criteria
- Layout renders without overflow or clipping across ≥1200px desktop, 768–1199px tablet, and <768px mobile viewports.
- Avatar scales smoothly while remaining centered and circular at all breakpoints.
- Follower metrics remain legible and aligned whether displayed horizontally (desktop) or stacked (mobile).
- Contact buttons are fully keyboard navigable, have visible focus states, and meet WCAG contrast ratios.
- Responsive grid reflows content cards between multi-column (desktop/tablet) and single-column (mobile) without manual tweaks.
- Code validated via automated linting/a11y checks (e.g., Lighthouse accessibility ≥90) with no critical issues reported.
