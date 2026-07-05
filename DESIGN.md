---
name: Vibrant Plate
colors:
  surface: '#f3fcf2'
  surface-dim: '#d3dcd3'
  surface-bright: '#f3fcf2'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#edf6ed'
  surface-container: '#e7f0e7'
  surface-container-high: '#e2ebe1'
  surface-container-highest: '#dce5dc'
  on-surface: '#151d18'
  on-surface-variant: '#3c4a40'
  inverse-surface: '#2a322c'
  inverse-on-surface: '#eaf3ea'
  outline: '#6c7b6f'
  outline-variant: '#bacbbd'
  surface-tint: '#006d43'
  primary: '#006d43'
  on-primary: '#ffffff'
  primary-container: '#00d084'
  on-primary-container: '#005331'
  inverse-primary: '#31e193'
  secondary: '#9b4500'
  on-secondary: '#ffffff'
  secondary-container: '#fc8a40'
  on-secondary-container: '#672c00'
  tertiary: '#954a15'
  on-tertiary: '#ffffff'
  tertiary-container: '#ff9e63'
  on-tertiary-container: '#763400'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#59fead'
  primary-fixed-dim: '#31e193'
  on-primary-fixed: '#002111'
  on-primary-fixed-variant: '#005231'
  secondary-fixed: '#ffdbc9'
  secondary-fixed-dim: '#ffb68d'
  on-secondary-fixed: '#331200'
  on-secondary-fixed-variant: '#763300'
  tertiary-fixed: '#ffdbc9'
  tertiary-fixed-dim: '#ffb68d'
  on-tertiary-fixed: '#321200'
  on-tertiary-fixed-variant: '#763400'
  background: '#f3fcf2'
  on-background: '#151d18'
  surface-variant: '#dce5dc'
typography:
  display-lg:
    fontFamily: Plus Jakarta Sans
    fontSize: 40px
    fontWeight: '800'
    lineHeight: 48px
    letterSpacing: -0.02em
  headline-lg:
    fontFamily: Plus Jakarta Sans
    fontSize: 32px
    fontWeight: '700'
    lineHeight: 40px
    letterSpacing: -0.01em
  headline-lg-mobile:
    fontFamily: Plus Jakarta Sans
    fontSize: 28px
    fontWeight: '700'
    lineHeight: 34px
  headline-md:
    fontFamily: Plus Jakarta Sans
    fontSize: 24px
    fontWeight: '700'
    lineHeight: 32px
  body-lg:
    fontFamily: Work Sans
    fontSize: 18px
    fontWeight: '400'
    lineHeight: 28px
  body-md:
    fontFamily: Work Sans
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
  label-md:
    fontFamily: Plus Jakarta Sans
    fontSize: 14px
    fontWeight: '600'
    lineHeight: 20px
    letterSpacing: 0.01em
  label-sm:
    fontFamily: Plus Jakarta Sans
    fontSize: 12px
    fontWeight: '700'
    lineHeight: 16px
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
  lg: 32px
  xl: 48px
  container-margin: 20px
  gutter: 16px
---

## Brand & Style

The design system is centered on high-energy, culinary inspiration and approachable intelligence. The target audience is home cooks and health-conscious individuals who view meal planning not as a chore, but as an exciting daily ritual.

The visual style is **Modern Playful**. It utilizes a "foodie" aesthetic characterized by soft, organic shapes, vibrant color blocking, and gentle depth. By combining elements of minimalism with tactile, "squishy" UI components, the design system ensures the app feels like a friendly kitchen companion rather than a rigid utility tool. The emotional response should be one of optimism, freshness, and appetite.

## Colors

The palette is driven by a "Fresh-from-the-Market" philosophy. 
- **Fresh Mint (#00D084):** Used for primary actions, success states, and healthy indicators. 
- **Sunset Orange (#FF8C42):** Used sparingly as an accent for "Hot" features, CTA highlights, and flavor-related alerts.
- **Creamy White (#FFFDF5):** Replaces clinical whites with a warmer, more organic background to make food photography pop.
- **High-Contrast Text:** On Fresh Mint or Sunset Orange backgrounds, use the deep `text_high_contrast_hex` or pure white to maintain AA accessibility and visual punch.

## Typography

The typography pairing balances character with utility. 
- **Plus Jakarta Sans** provides a friendly, rounded geometric feel for headlines, reinforcing the "Fresh" brand personality. Its open counters make it highly legible at large sizes.
- **Work Sans** serves as the workhorse for recipes, ingredient lists, and instructions. It is grounded and professional, ensuring that even dense nutritional data remains readable.
- **Dynamic Scaling:** Display titles should use tight tracking (-0.02em) to feel cohesive and bold. On mobile, `headline-lg` should downscale to 28px to prevent awkward line breaks in recipe names.

## Layout & Spacing

This design system uses a **Fluid Grid** model optimized for mobile-first consumption. 
- **The 8pt Rhythm:** All padding and margins scale by 4px or 8px increments to maintain vertical harmony.
- **Mobile Layout:** A 4-column grid with 20px side margins and 16px gutters.
- **Content Grouping:** Use larger spacing (`xl`) between distinct recipe categories and tighter spacing (`xs` to `sm`) within recipe cards or ingredient lists to establish clear proximity.
- **Safe Areas:** Ensure interactive elements (buttons/toggles) respect a minimum 44px hit area regardless of the visual spacing.

## Elevation & Depth

Hierarchy is achieved through **Tonal Layers** and **Ambient Shadows**. 
- **Surface Strategy:** The `background_color_hex` is the lowest layer. Surface cards use pure white (#FFFFFF) to sit slightly "above" the cream background.
- **Shadow Character:** Shadows are extremely soft and tinted with the primary color (e.g., 10% opacity Fresh Mint) rather than neutral grey. This avoids a "dirty" look and maintains the vibrant energy.
- **Active States:** When a card or button is pressed, it should physically "sink" (reduce shadow Y-offset) to provide a tactile, squishy feedback typical of modern mobile apps.

## Shapes

The shape language is **Rounded and Organic**. 
- **Main Surfaces:** Cards and containers use a 1rem (`rounded-lg`) radius to feel soft and approachable.
- **Interactive Elements:** Primary buttons and chips utilize a full pill-shape (`rounded-xl` or 100px) to encourage tapping.
- **Imagery:** Food photography should always be presented with at least a `rounded-lg` corner treatment to match the UI, avoiding sharp, clinical edges.

## Components

- **Buttons:** Primary buttons use `primary_color_hex` with high-contrast text. They should have a subtle 4px bottom-heavy shadow to appear "pressable."
- **Recipe Cards:** White backgrounds with `rounded-lg` corners. Use `Sunset Orange` for nutritional badges (e.g., "High Protein") to catch the eye.
- **Input Fields:** Soft `accent_mint_light` fills with 1px borders in a slightly darker mint. Focused states should glow with a soft mint shadow.
- **Chips/Filters:** Pill-shaped. Unselected chips use `accent_orange_soft`; selected chips use `secondary_color_hex` with white text.
- **AI Meal Generator Button:** A distinctive, floating action button (FAB) using a gradient from Fresh Mint to a slightly more electric teal, signaling the "magic" of the AI feature.
- **Progress Bars:** Use a thick, 12px rounded track for calorie/macro tracking to maintain the playful, chunky aesthetic.