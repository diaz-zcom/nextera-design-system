# Figma audit notes

Things found while extracting the system. None of them block use; they are listed so the Figma file and the code can be brought fully in line.

## Decisions made in code

| Figma | In code | Why |
|---|---|---|
| Table header text uses **Urbanist SemiBold 16** | Albert Sans 600 16 | Urbanist is not part of the type system; Albert Sans is the display face |
| Table body text is **#000000** | `--nx-text-heading` (#000023) | Pure black is not in the palette |
| Spacing variables `section-gap-4` = 451 and `section-gap-6` = 268 | Not exported | They are auto-layout "space between" gaps captured as variables, not real spacing |
| Toast success/error/info surfaces (#ebfcf0, #fbe5e5, #e5f0fb) differ from semantic `success/critical/informational` surfaces | Kept as component tokens `--nx-toast-*-surface` | Matches the Toast component exactly |
| Text style names `body/Medium/14`, `body/SemiBold/14`, `compact-body/Medium/12` each exist twice with different settings | Second copy exported with `-alt` suffix | Names must be unique in code |
| Icon "reschdule" | `reschedule` | Typo fix |
| Selected tab / current page border is a linear gradient | Rendered with a padding-box/border-box background | Standard CSS gradient-border technique |
| Pagination current-page label style not inspectable | Body Highlight in `action-primary` | Matches the selected tab treatment |
| No hover state for tabs | `--nx-surface-subtle` background | Light, non-brand hover so the selected state stays distinct |

## Worth fixing in Figma

1. Button variant name `State=Disabbled` (typo) and the duplicated Focus variant structure for Outline/Ghost (an extra wrapper frame).
2. Button Ghost Large uses 18px vertical padding (same as XL) while Fill/Outline Large use 12px.
3. Text-field label is SH-2 (Lato Medium 14) in some states and an unstyled Lato SemiBold 14 in others.
4. Light palette steps 50 to 500 are all #ffffff.
5. Semantic radius tokens (`radius/control` 4, `radius/panel` 6) disagree with what the components use (8, 12, 16). Code exposes both plus a t-shirt scale.
6. A stray variable collection "Collection 1" with one variable `Color` (#ffffff).
7. Lato Medium (500) and SemiBold (600) are used widely, but Google Fonts only serves Lato 400/700. Self-host Lato 2.0 or switch those styles to 400/700.
8. Search bar shadow offsets are x 4, y 0 (a horizontal shadow). Check whether y 4 was intended.
