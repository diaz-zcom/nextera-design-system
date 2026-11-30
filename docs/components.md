# Component specifications

Measured from the Figma file **NextEra - DS - Delivery**. Each value names its token. Classes live in `css/components.css`; a live page is `examples/index.html`.

## Button (Figma page: Buttons, component set "Buttons", 60 variants)

| Property | Value |
|---|---|
| Sizes (height) | XL 56, L 48, M 40, S 32 |
| Padding | 16 horizontal; 8 on the leading side when an icon leads |
| Gap icon to label | 8 (`--nx-space-8`) |
| Radius | 8 (`--nx-radius-md`) |
| Label | XL: Button 1 (Albert Sans 600, 16). L/M/S: Button 2 (Albert Sans 600, 14) |
| Icon | 20, or 16 at size S |

| State | Fill | Outline | Ghost |
|---|---|---|---|
| Default | bg `action-primary`, text white | bg white, 1px `action-primary` border, blue text | transparent, blue text |
| Hover | bg `care-green-500`, text `action-primary` | bg `action-tint-hover` (#e8e8fd) | bg `action-tint-hover` |
| Active | bg `deep-night-500`, text white | bg `action-tint-pressed` (#b7b7f8) | bg `action-tint-pressed` |
| Focus | Active look + 2px `care-green-500` ring | Pressed tint, blue border + green ring | Pressed tint + green ring |
| Disabled | bg `surface-disabled`, text `text-disabled` | bg `surface-disabled`, border and text `text-disabled` | text `text-disabled` |

Component properties in Figma: State, Type, Size, plus booleans to show or hide the icon.

## Text field (Figma page: Input Fields, "Normal - Text Field")

| Property | Value |
|---|---|
| Width | 360 |
| Label | Sub-Heading SH-2, `text-heading`, 8 above the control |
| Control | 56 high, padding 18 / 12, radius 8, bg white, 1px `border-input` (#e8e8e8) |
| Value | SH-2, `text-heading`; placeholder `text-placeholder` (#b5b5b5) |
| Trailing icon | 20 (`arrow-down` for selects) |
| Helper | 4 below the control, 16px icon + Body B3, `text-subtle` |

| State | Border | Helper / value |
|---|---|---|
| Default | `border-input` | helper `text-subtle`, `info` icon |
| Hover | `border-hover` (#8c8c8c) | unchanged |
| Pressed / focused | `border-focus` (#1717e8) | helper turns `action-primary` |
| Filled | `border-input` | value `text-heading`, `alert` icon |
| Error | `critical-foreground` | value and helper red, `alert` icon |
| Disabled | white border on `surface-disabled` bg | all text `text-disabled` |

## Large text field / textarea ("Large - Text Field")

459 wide, control 200 high, padding 16 / 12, radius 8. Character limit counter in Body B3 `text-subtle` at the bottom right. Same state colors as the text field.

## Search (Figma page: Search Bar, "Universal-Search-Web" 880 and "Search-Mobile" 398)

| Property | Value |
|---|---|
| Bar | padding 20, radius 16, bg white, `shadow-raised` |
| Leading icon | `search`, 24, `text-heading` |
| Input text | Web: Heading H5. Mobile: SH-2. Placeholder `text-subtle` |
| Gap | Web 12, mobile 16 |
| Trailing | `filter` icon 24 (#8a8a8a); `close-circle` added when typed |
| Hover | 1px `border-strong` + `shadow-raised-active` |
| Pressed / typed | 1px `border-focus` + `shadow-raised-active`; dropdown panel opens 16 below |
| Panel | padding 20 (40 bottom on web), radius 16, 1px `border-focus`, `shadow-raised-active` |
| Panel content | Section title SH-2 `text-subtle` + "Clear all"; chip row (gap 12); recent items (24 high rows, gap 16 web / 24 mobile) |

## Toast (Figma page: Toast Messages, "Toast", 7 variants)

| Property | Status toasts | Neutral ("Normal") |
|---|---|---|
| Width | 480 | 480 |
| Padding | 16 / 12 / 16 / 16 | 16 |
| Radius | 12 | 16 |
| Shadow | `shadow-toast-status` | `shadow-toast` |
| Icon gap | 16 to text, 12 before close | same |
| Title | Albert Sans 600, 14, in the status color | `text-heading` |
| Message | Body B3, in the status color | `text-subtle` |
| Close | `close` icon 20, #636363 | same |

| Variant | Surface | Foreground |
|---|---|---|
| Success / Success-Note / 2-line | `toast-success-surface` #ebfcf0 | `success-foreground` #1c7a3d |
| Error / Error-Note | `toast-error-surface` #fbe5e5 | `critical-foreground` #d60000 |
| Info-Note | `toast-info-surface` #e5f0fb | `informational-foreground` #0066db |

The Error variant swaps the close icon for a small ghost button in red ("Send Crash Report").

## Tabs (Figma page: Tabs)

Row of tabs, gap 8. Each tab: padding 12, radius 8, bg white, 1px hairline border, SH-2 `text-heading`. Selected: radius 4, bg #ebfcf0, gradient Care Green border, Body Highlight in `action-primary`.

## Pagination (Figma page: Footer, "Table-Footer")

Space-between row. Left: "Showing" SH-2 `text-subtle` + count. Right (gap 12): "Previous", page numbers (24×24, radius 6, hairline border, gap 4), "Next". Current page uses the selected-tab treatment. Previous/Next disabled text is `border-secondary` (#d9d9d9).

## Table (Figma page: Tables)

| Part | Value |
|---|---|
| Header cell | 66 high, padding 22, bg `table-header-surface` (#e0e6ff), Albert Sans 600 16 `text-heading` |
| Body cell | 56 high, padding 16 / 22, Lato 400 14 |
| Zebra | even rows `table-row-stripe` (#fafafa) |
| Key column | Body Highlight (bold) |

## Icons (Figma page: Icons, 41 icons)

20×20 grid, 1.5px rounded strokes (single-tick uses 2px; arrow-down, pharmacy and lab are filled shapes). Exported with `currentColor` to `icons/svg`, `icons/sprite.svg`, list in `icons/icons.json`.
