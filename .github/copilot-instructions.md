<!-- AUTO-GENERATED from AGENTS.md by scripts/build.py. Edit AGENTS.md instead. -->

# NextEra Design System: rules for AI coding assistants

You are generating UI for a product that uses the **NextEra Design System** (NX). Every screen, component or style you write must be built from this system. These rules apply to all UI work: new pages, edits, refactors, prototypes and one-off demos.

`<ds>` below means the folder containing this design system: the repo root when you are working inside this repo, or the vendored folder (for example `nextera-design-system/`) inside another project.

## 1. Load the system first

Pick one, then never re-declare its values:

| Stack | How to load |
|---|---|
| Plain HTML / any framework with CSS | `<link rel="stylesheet" href="<ds>/css/nextera.css">` or `@import "<ds>/css/nextera.css";` (single file: `<ds>/dist/nextera.css`) |
| Tailwind v4 | `@import "tailwindcss"; @import "<ds>/tailwind/theme.css";` and also import `<ds>/css/nextera.css` for components |
| Tailwind v3 | `presets: [require("./<ds>/tailwind/tailwind.preset.cjs")]` in `tailwind.config.js`, plus `<ds>/css/nextera.css` |
| JS / native / anything else | read values from `<ds>/tokens/tokens.resolved.json` (flat map) or `<ds>/tokens/tokens.json` (source, W3C format) |

## 2. Non-negotiable rules

1. **No raw values.** Never write a hex color, px font size, font family, radius, shadow or spacing value that is not a `var(--nx-*)` token (or the matching Tailwind class from the preset). If you think you need a new value, use the nearest token and leave a `/* TODO(design): ... */` comment instead of inventing one.
2. **Use the component classes** in section 5 before writing custom CSS. Compose new patterns from tokens only when no component fits.
3. **Use the text-style classes** (`.nx-heading-h3`, `.nx-body-b2`, ...) for every piece of text. Do not set `font-*` properties by hand.
4. **Two typefaces only.** Albert Sans (`--nx-font-family-display`) for titles, headings, buttons and toast titles; Lato (`--nx-font-family-body`) for body, labels, inputs, tabs and table cells. Never introduce another font.
5. **Brand action color is Clinical Blue 500** (`--nx-action-primary`, #1717e8). Care Green 500 is reserved for the focus ring and primary-button hover. Do not use green for primary actions.
6. **Icons come from `<ds>/icons`** (41 icons, 20px grid, 1.5px stroke, `currentColor`). Do not pull in another icon library. If an icon is missing, pick the closest existing one and add a `TODO(design)` comment.
7. **Every interactive element needs all its states**: default, hover, active/pressed, focus-visible (2px Care Green ring), disabled. The component classes already provide them; keep them when you customise.
8. **Light theme only.** There is no dark mode in this system; do not invent one.
9. **Accessibility**: real `<button>`, `<label for>`, `<input>`, `<table>` elements; `aria-label` on icon-only buttons; `role="status"` on success/info toasts and `role="alert"` on error toasts; `aria-selected` on tabs; `aria-current="page"` on the current page number; `aria-invalid` + `aria-describedby` on fields in error.
10. **Write UI copy in sentence case**, plain and specific to a clinical context (patients, doctors, appointments, prescriptions).

## 3. Tokens you will use most

All tokens are CSS custom properties defined in `<ds>/css/tokens.css`.

### Color roles

| Role | Token | Value |
|---|---|---|
| Page / card background | `--nx-surface-default` | #ffffff |
| Subtle background | `--nx-surface-subtle` | #f5f7f9 |
| Secondary background | `--nx-surface-secondary` | #edf1f5 |
| Disabled background | `--nx-surface-disabled` | #e8e8e8 |
| Dark navigation surface | `--nx-surface-navigation` | #202c3a |
| Selected tint (tabs, page number) | `--nx-selected-surface` | #ebfcf0 |
| Headings, primary text, icons | `--nx-text-heading` | #000023 |
| Body text on dense screens | `--nx-text-primary` | #202c3a |
| Secondary text | `--nx-text-secondary` | #596777 |
| Helper / meta text | `--nx-text-subtle` | #6b6b6b |
| Placeholder | `--nx-text-placeholder` | #b5b5b5 |
| Disabled text | `--nx-text-disabled` | #b5b5b5 |
| Text link / action text | `--nx-text-action` | #1515d3 |
| Text on blue or dark | `--nx-text-on-accent` | #ffffff |
| Text on navigation surface | `--nx-text-supporting` | #e8edf3 |
| Primary action | `--nx-action-primary` | #1717e8 |
| Tint on hover (outline/ghost) | `--nx-action-tint-hover` | #e8e8fd |
| Tint on press (outline/ghost) | `--nx-action-tint-pressed` | #b7b7f8 |
| Default border | `--nx-border-default` | #d9dfe6 |
| Input border | `--nx-border-input` | #e8e8e8 |
| Input hover border | `--nx-border-hover` | #8c8c8c |
| Hairline (chips, tabs) | `--nx-border-hairline` | 10% black |
| Focus border (inputs) | `--nx-border-focus` | #1717e8 |
| Focus ring | `--nx-border-focus-ring` | #33de6e |
| Error | `--nx-critical-foreground` / `--nx-critical-surface` | #d60000 / #fff3f3 |
| Warning | `--nx-warning-foreground` / `--nx-warning-surface` / `--nx-warning-border` | #8a570a / #fff8eb / #ead8b5 |
| Success | `--nx-success-foreground` / `--nx-success-surface` | #1c7a3d / #ebfcf0 |
| Information | `--nx-informational-foreground` / `--nx-informational-surface` | #0066db / #f0f3ff |

Palette scales (50 to 900) exist for `clinical-blue`, `care-green`, `deep-night` and `light`: `--nx-color-<family>-<step>`. Prefer the role tokens above; reach for a palette step only for data visualisation or illustration.

### Typography classes

| Use | Class | Spec |
|---|---|---|
| Hero / marketing title | `.nx-title-t1`, `.nx-title-t2` | Albert Sans 600, 64 / 48 |
| Page title | `.nx-heading-h1` | Albert Sans 600, 40 |
| Section titles | `.nx-heading-h2` / `-h3` / `-h4` | Albert Sans 500, 32 / 24 / 20 |
| Card title, search input | `.nx-heading-h5` | Albert Sans 500, 16 |
| Strong label | `.nx-subheading-sh1` | Lato 600, 16 |
| Field label, tab, chip, nav text | `.nx-subheading-sh2` | Lato 500, 14 |
| Long-form body | `.nx-body-b1` | Lato 500, 16, line-height 1.4 |
| Default body | `.nx-body-b2` | Lato 400, 14, line-height 1.4 |
| Helper, caption, meta | `.nx-body-b3` | Lato 500, 12 |
| Emphasised value | `.nx-body-highlight` | Lato 700, 14 |
| Button text | `.nx-button-1` / `.nx-button-2` | Albert Sans 600, 16 / 14 |

Product-specific "Prescription" styles are also available as `.nx-rx-*` (see `<ds>/css/typography.css`).

### Space, radius, elevation

- **Spacing scale** (`--nx-space-<px>`): 0, 4, 6, 8, 9, 10, 12, 14, 16, 18, 20, 22, 24, 28, 32, 40. Use 8/12/16 for component internals, 16/24 between related groups, 24/32/40 between sections.
- **Radius**: `--nx-radius-xs` 4 (selected tab, current page), `-sm` 6 (page buttons), `-md` 8 (buttons, inputs, tabs, chips), `-lg` 12 (status toasts), `-xl` 16 (search bar, neutral toast, large cards/panels).
- **Shadows**: `--nx-shadow-raised` (floating bars and cards), `--nx-shadow-raised-active` (hover/focus/open state), `--nx-shadow-toast`, `--nx-shadow-toast-status`, `--nx-shadow-focus-ring`. Flat surfaces get no shadow.
- **Icon sizes**: `.nx-icon--sm` 16, `.nx-icon` 20 (default), `.nx-icon--lg` 24 (search bar).

## 4. Icons

Available names (file `<ds>/icons/svg/<name>.svg`, sprite id `nx-icon-<name>`):
add-doc, add-employee, add-note, alert, arrow-down, arrow-up-right, book, calendar-blank, caution, chat-large, clock, close, close-circle, delete, download, edit, eye-crossed, file, filter, follow-up, gallery, info, lab, location, maximise, notify, page-download, pharmacy, profile-booking, redo, reschedule, save, search, settings, share, shield, single-tick, upload, user-2, video, view.

Inline the SVG, or inline `<ds>/icons/sprite.svg` once per page and reference it:

```html
<svg class="nx-icon" aria-hidden="true"><use href="#nx-icon-calendar-blank"/></svg>
```

Icons inherit `color`. Set color on the parent, never inside the SVG.

## 5. Components

Full specs with every state are in `<ds>/docs/components.md`. A live reference page is `<ds>/examples/index.html`.

### Button: `.nx-btn` + type + size

Types: `--fill` (primary, one per view), `--outline` (secondary), `--ghost` (tertiary, inline actions). Sizes: `--xl` 56, `--lg` 48, `--md` 40 (default), `--sm` 32. Optional leading icon.

```html
<button class="nx-btn nx-btn--fill">
  <svg class="nx-icon" aria-hidden="true"><use href="#nx-icon-calendar-blank"/></svg>
  Book appointment
</button>
<button class="nx-btn nx-btn--outline">Reschedule</button>
<button class="nx-btn nx-btn--ghost nx-btn--sm">View details</button>
```

### Text field / select / textarea: `.nx-field`

```html
<div class="nx-field">
  <label class="nx-field__label" for="phone">Emergency contact</label>
  <div class="nx-field__body">
    <div class="nx-field__control">
      <input class="nx-field__input" id="phone" type="tel" placeholder="Phone number" aria-describedby="phone-help">
    </div>
    <p class="nx-field__helper" id="phone-help">
      <svg class="nx-icon nx-icon--sm" aria-hidden="true"><use href="#nx-icon-info"/></svg>
      Include the country code
    </p>
  </div>
</div>
```

Modifiers: `.nx-field--error` (swap helper icon to `alert`, add `aria-invalid="true"`), `.nx-field--disabled` (or `disabled` on the input). Select: put `<select class="nx-field__input">` or a trigger plus a trailing `arrow-down` icon inside the control. Textarea: add `.nx-field__control--multiline` to the control and use `<textarea class="nx-field__input">`; put a counter in `.nx-field__footer > .nx-field__count`.

### Search: `.nx-search` (web, 880 max) or `.nx-search nx-search--mobile` (398 max)

```html
<div class="nx-search">
  <div class="nx-search__bar">
    <svg class="nx-icon nx-icon--lg" aria-hidden="true"><use href="#nx-icon-search"/></svg>
    <input class="nx-search__input" type="search" placeholder="Search for patients, doctors and appointments" aria-label="Search">
    <div class="nx-search__actions">
      <button class="nx-search__action" aria-label="Filters"><svg class="nx-icon nx-icon--lg" aria-hidden="true"><use href="#nx-icon-filter"/></svg></button>
    </div>
  </div>
  <!-- Open state: .nx-search__panel with .nx-search__section blocks, .nx-chip-group and .nx-search__list -->
</div>
```

When text is typed, add a `close-circle` clear button next to the filter button.

### Toast: `.nx-toast` + `--success | --error | --info | --neutral`

```html
<div class="nx-toast nx-toast--success" role="status">
  <svg class="nx-icon nx-toast__icon" aria-hidden="true"><use href="#nx-icon-single-tick"/></svg>
  <div class="nx-toast__content">
    <p class="nx-toast__title">Request accepted</p>
    <p class="nx-toast__message">Elena Rodriguez’s booking has been confirmed.</p>
  </div>
  <button class="nx-toast__close" aria-label="Dismiss"><svg class="nx-icon" aria-hidden="true"><use href="#nx-icon-close"/></svg></button>
</div>
```

Leading icons: success `single-tick`, error `alert`, info `info`, neutral `info`. Error toasts may replace the close button with `<div class="nx-toast__action"><button class="nx-btn nx-btn--ghost nx-btn--sm nx-btn--critical">Send crash report</button></div>`. Max width 480.

### Tabs: `.nx-tabs` > `.nx-tab`

```html
<div class="nx-tabs" role="tablist">
  <button class="nx-tab" role="tab" aria-selected="true">Upcoming</button>
  <button class="nx-tab" role="tab" aria-selected="false">Past</button>
</div>
```

### Table: `.nx-table-wrap` > `table.nx-table`

Header row on `--nx-table-header-surface`, zebra rows, 56px body rows. Mark the identifier column cells with `.nx-table__key` (bold).

### Pagination: `nav.nx-pagination`

```html
<nav class="nx-pagination" aria-label="Pagination">
  <p class="nx-pagination__summary"><span>Showing</span><strong>8/24 Appointments</strong></p>
  <div class="nx-pagination__controls">
    <button class="nx-pagination__step" disabled>Previous</button>
    <ol class="nx-pagination__pages">
      <li><button class="nx-page" aria-current="page">1</button></li>
      <li><button class="nx-page">2</button></li>
    </ol>
    <button class="nx-pagination__step">Next</button>
  </div>
</nav>
```

Place it directly under a table.

### Chip: `.nx-chip` inside `.nx-chip-group`

Used for quick filters and search suggestions. 32px high, hairline border, radius md.

## 6. Composing new screens

- Page background `--nx-surface-default`; group content in cards with `--nx-surface-default`, `1px solid var(--nx-border-default)`, `--nx-radius-xl` and `--nx-space-24` padding, or on `--nx-surface-subtle` sections.
- One `nx-btn--fill` per view for the main action; secondary actions as `--outline` or `--ghost`.
- Status always uses the matching foreground/surface token pair (critical, warning, success, informational). Never color-code with arbitrary hues.
- Left-align text and forms. Field width 360 by default (`.nx-field--wide` to fill).
- Dark side navigation uses `--nx-surface-navigation` with `--nx-text-supporting` text.

## 7. What not to do

- No new colors, gradients, fonts, radii or shadows.
- No Bootstrap, Material, shadcn default themes or other UI kits' visual styles. If the project already uses a component library, restyle it with `--nx-*` tokens.
- No `#000000` text: use `--nx-text-heading`.
- No all-caps labels and no emoji as icons.
- Do not edit `css/tokens.css`, `tailwind/*` or `dist/*` by hand: they are generated from `tokens/tokens.json` by `python3 scripts/build.py`.
