---
name: Rooted Growth
colors:
  surface: '#f4fafd'
  surface-dim: '#d4dbdd'
  surface-bright: '#f4fafd'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#eef5f7'
  surface-container: '#e8eff1'
  surface-container-high: '#e2e9ec'
  surface-container-highest: '#dde4e6'
  on-surface: '#161d1f'
  on-surface-variant: '#414844'
  inverse-surface: '#2b3234'
  inverse-on-surface: '#ebf2f4'
  outline: '#717973'
  outline-variant: '#c1c8c2'
  surface-tint: '#3f6653'
  primary: '#012d1d'
  on-primary: '#ffffff'
  primary-container: '#1b4332'
  on-primary-container: '#86af99'
  inverse-primary: '#a5d0b9'
  secondary: '#2b694d'
  on-secondary: '#ffffff'
  secondary-container: '#b0f1cc'
  on-secondary-container: '#327053'
  tertiary: '#152b1c'
  on-tertiary: '#ffffff'
  tertiary-container: '#2a4131'
  on-tertiary-container: '#93ad98'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#c1ecd4'
  primary-fixed-dim: '#a5d0b9'
  on-primary-fixed: '#002114'
  on-primary-fixed-variant: '#274e3d'
  secondary-fixed: '#b0f1cc'
  secondary-fixed-dim: '#94d4b1'
  on-secondary-fixed: '#002113'
  on-secondary-fixed-variant: '#0c5136'
  tertiary-fixed: '#cee9d3'
  tertiary-fixed-dim: '#b3cdb7'
  on-tertiary-fixed: '#092012'
  on-tertiary-fixed-variant: '#354c3b'
  background: '#f4fafd'
  on-background: '#161d1f'
  surface-variant: '#dde4e6'
typography:
  display-lg:
    fontFamily: Inter
    fontSize: 48px
    fontWeight: '700'
    lineHeight: 56px
    letterSpacing: -0.02em
  headline-lg:
    fontFamily: Inter
    fontSize: 32px
    fontWeight: '600'
    lineHeight: 40px
    letterSpacing: -0.01em
  headline-lg-mobile:
    fontFamily: Inter
    fontSize: 24px
    fontWeight: '600'
    lineHeight: 32px
  title-md:
    fontFamily: Inter
    fontSize: 20px
    fontWeight: '600'
    lineHeight: 28px
  body-lg:
    fontFamily: Inter
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
  body-sm:
    fontFamily: Inter
    fontSize: 14px
    fontWeight: '400'
    lineHeight: 20px
  label-caps:
    fontFamily: Inter
    fontSize: 12px
    fontWeight: '600'
    lineHeight: 16px
    letterSpacing: 0.05em
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  base: 4px
  xs: 8px
  sm: 16px
  md: 24px
  lg: 40px
  xl: 64px
  gutter: 24px
  margin-mobile: 16px
  margin-desktop: 32px
---

## Brand & Style
The design system is built for a modern B2B SaaS environment focused on sustainability and ecological impact. The brand personality is "Rooted Growth": established, professional, and reliable, yet inherently connected to organic life. 

The aesthetic blends **Corporate Modern** precision with **Minimalist** clarity. It prioritizes high-quality white space to evoke a sense of "clean air" and mental clarity. While the core structure is functional and systematic, the interface is softened by organic shapes and large radii to move away from rigid, industrial digital norms. The goal is to make data-heavy environmental tracking feel natural and approachable rather than cold and mechanical.

## Colors
The palette is inspired by a forest canopy. 
- **Primary (Deep Forest):** Used for primary actions, critical brand moments, and high-level headings. It provides the "root" or grounding force of the UI.
- **Secondary (Soft Sage):** Used for accents, success states, and decorative organic motifs.
- **Tertiary (Mint Mist):** Used for subtle backgrounds, hover states, and tonal layering.
- **Neutral (Slate Dark):** Specifically reserved for the navigation sidebar to provide high-contrast grounding and a professional B2B "command center" feel.
- **Background:** A crisp, stark white ensures maximum readability and a feeling of openness.

## Typography
This design system utilizes **Inter** across all levels to maintain a systematic, highly legible, and neutral tone. To achieve the "Rooted Growth" aesthetic, headlines use tighter letter-spacing and heavier weights to feel substantial and "planted." 

Body text maintains generous line heights to ensure the dashboard remains breathable even when displaying complex data. For categorical headers or small metadata, uppercase labels with increased tracking provide a clear visual hierarchy.

## Layout & Spacing
The layout follows a **Fixed-Fluid Hybrid** model. The global navigation (Slate Dark) is fixed to the left at 280px. The main content area uses a fluid 12-column grid with a maximum container width of 1440px to prevent excessive line lengths on ultra-wide monitors.

Spacing is governed by an 8pt linear scale. To evoke the "generous whitespace" required by the brand, internal card padding should never drop below `md` (24px). Large sections are separated by `xl` (64px) to allow the "organic" elements room to breathe without cluttering the functional data.

## Elevation & Depth
Depth is achieved through **Tonal Layers** rather than heavy shadows. 
- **Surface Level 0:** The main page background in crisp white.
- **Surface Level 1 (Cards/Containers):** White background with a very soft, diffused ambient shadow (Color: Forest Green mixed with Neutral, Opacity: 4%, Blur: 20px). 
- **Interactive States:** On hover, cards transition to a slightly deeper shadow and a subtle 1px border using the Tertiary color.

Organic depth is reinforced by using semi-transparent "Sage" decorative blobs in the background layer (z-index: -1) to break the rigidity of the grid.

## Shapes
The shape language is the primary differentiator for this design system. We use **extra-large corner radii** to simulate organic growth and softness. 
- Main Dashboard Cards: `rounded-2xl` (1.5rem/24px).
- Primary Buttons and Inputs: `rounded-xl` (0.75rem/12px).
- Status Chips: Full pill-shape.

To incorporate the "tree-inspired motifs," use asymmetrical radii on decorative containers (e.g., top-left and bottom-right at 48px, others at 12px) to mimic leaf patterns or organic growth points.

## Components
- **Buttons:** Primary buttons use the Deep Forest green with white text. Use `rounded-xl`. Include a subtle "leaf" icon suffix for growth-related actions.
- **Inputs:** Fields should have a light Tertiary background and a 1px border that turns Secondary (Sage) on focus. No sharp corners.
- **Cards:** White fill, `rounded-2xl`, with a subtle ambient shadow. Headlines within cards should be `title-md`.
- **Data Visualizations:** Charts should utilize the full palette of greens (Forest, Sage, Mint) to represent data. Avoid standard "Red/Yellow/Green" traffic light patterns; instead, use "Forest" for optimal and "Slate" or "Clay" for neutral/warning to maintain the palette's integrity.
- **Navigation (Sidebar):** Dark Slate background with active states highlighted by a vertical "branch" line in Sage on the left edge of the menu item.
- **Progress Indicators:** Use thick, rounded tracks for progress bars to match the "Rooted" aesthetic.