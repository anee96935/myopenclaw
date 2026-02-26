# Requirements - 065-simple-calculator

## Project Overview
Develop a lightweight, responsive web-based calculator that performs basic arithmetic operations (addition, subtraction, multiplication, division) with a clean UI that works seamlessly on desktop and mobile devices.

## Key Requirements
- Display area showing current input, previous operation, and error messages (e.g., divide-by-zero).
- Numeric keypad (0–9), decimal point, arithmetic operators (+, −, ×, ÷), equals, clear (C/AC), and backspace/delete controls.
- Support operation chaining (e.g., 5 + 3 × 2) with clear handling of operator precedence or sequential evaluation as defined.
- Keyboard input support for digits, operators, Enter (equals), Escape (clear), and Backspace.
- Responsive layout transitioning between grid-style keypad on desktop and thumb-friendly stacked layout on mobile.
- Visual states for button hover/active/focus with sufficient contrast and accessible labels.
- Optional theme toggle (light/dark) using CSS variables for colors, spacing, and typography.

## Acceptance Criteria
- Calculator produces correct results for standard operations, decimal calculations, and chained operations per defined evaluation logic.
- UI adapts cleanly across ≥1200px desktop, 768–1199px tablet, and <768px mobile, maintaining usable button sizes (min 44px touch targets).
- Keyboard interactions mirror on-screen buttons with focus management and ARIA live updates for display changes.
- Division by zero or invalid input states show non-blocking error messaging and prevent crashes.
- Automated linting/tests (if provided) run without errors; Lighthouse accessibility score ≥90.
- Codebase separates structure (HTML), styles (CSS), and logic (JS) with comments explaining calculation flow and responsive approach.
