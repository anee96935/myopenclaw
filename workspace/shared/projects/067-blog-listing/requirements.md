# Requirements - 067-blog-listing

## Project Overview
Build a responsive blog listing page that showcases multiple posts with thumbnail images, metadata, preview excerpts, and clear calls to action for reading more.

## Key Requirements
- Page header with site logo/title, tagline, and optional category filters or search input.
- Post cards containing featured image, category tag, title, publication date, estimated reading time, author name, preview text (2–3 sentences), and "Read More" link/button.
- Support for at least 9 posts organized in a grid that adapts between multi-column (desktop) and single-column (mobile) layouts.
- Hover/focus effects on cards and links, including accessible focus outlines and consistent typography hierarchy.
- Optional pagination or "Load More" mechanism with visual state for active page.
- Responsive images with aspect-ratio handling and lazy loading for improved performance.
- Dark/light theme readiness using CSS custom properties for colors and spacing.

## Acceptance Criteria
- Layout renders without overflow/clipping at ≥1200px desktop (3-column grid), 768–1199px tablet (2-column), and <768px mobile (single-column) breakpoints.
- Posts display consistent spacing, typography, and metadata alignment; preview text truncates gracefully without cutting words mid-way.
- Keyboard navigation allows tabbing through cards, with focus states and ARIA labels clearly announcing post titles and metadata.
- Pagination or load-more control works with both mouse/touch and keyboard; aria-current applied to active page.
- Lighthouse scores: Accessibility ≥90, Performance ≥85 (thanks to lazy loading/compressed images).
- Codebase separates HTML structure, CSS styling, and optional JS behavior with comments explaining layout strategy and responsive decisions.
