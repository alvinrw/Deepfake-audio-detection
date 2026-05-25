---
name: DeepGuard Modern Light
colors:
  surface: '#f8f9fa'
  surface-dim: '#d9dadb'
  surface-bright: '#f8f9fa'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#f3f4f5'
  surface-container: '#edeeef'
  surface-container-high: '#e7e8e9'
  surface-container-highest: '#e1e3e4'
  on-surface: '#191c1d'
  on-surface-variant: '#434656'
  inverse-surface: '#2e3132'
  inverse-on-surface: '#f0f1f2'
  outline: '#737688'
  outline-variant: '#c3c5d9'
  surface-tint: '#004ced'
  primary: '#003ec7'
  on-primary: '#ffffff'
  primary-container: '#0052ff'
  on-primary-container: '#dfe3ff'
  inverse-primary: '#b7c4ff'
  secondary: '#705d00'
  on-secondary: '#ffffff'
  secondary-container: '#fdd400'
  on-secondary-container: '#6f5c00'
  tertiary: '#464e60'
  on-tertiary: '#ffffff'
  tertiary-container: '#5e6679'
  on-tertiary-container: '#dde4fb'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#dde1ff'
  primary-fixed-dim: '#b7c4ff'
  on-primary-fixed: '#001452'
  on-primary-fixed-variant: '#0038b6'
  secondary-fixed: '#ffe170'
  secondary-fixed-dim: '#e9c400'
  on-secondary-fixed: '#221b00'
  on-secondary-fixed-variant: '#544600'
  tertiary-fixed: '#dbe2f9'
  tertiary-fixed-dim: '#bfc6dc'
  on-tertiary-fixed: '#141b2c'
  on-tertiary-fixed-variant: '#3f4759'
  background: '#f8f9fa'
  on-background: '#191c1d'
  surface-variant: '#e1e3e4'
typography:
  display-lg:
    fontFamily: Hanken Grotesk
    fontSize: 48px
    fontWeight: '700'
    lineHeight: 56px
    letterSpacing: -0.02em
  headline-lg:
    fontFamily: Hanken Grotesk
    fontSize: 32px
    fontWeight: '600'
    lineHeight: 40px
    letterSpacing: -0.01em
  headline-lg-mobile:
    fontFamily: Hanken Grotesk
    fontSize: 28px
    fontWeight: '600'
    lineHeight: 36px
  headline-md:
    fontFamily: Hanken Grotesk
    fontSize: 24px
    fontWeight: '600'
    lineHeight: 32px
  body-lg:
    fontFamily: Inter
    fontSize: 18px
    fontWeight: '400'
    lineHeight: 28px
  body-md:
    fontFamily: Inter
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
  body-sm:
    fontFamily: Inter
    fontSize: 14px
    fontWeight: '400'
    lineHeight: 20px
  label-md:
    fontFamily: Geist
    fontSize: 14px
    fontWeight: '500'
    lineHeight: 20px
    letterSpacing: 0.02em
  label-sm:
    fontFamily: Geist
    fontSize: 12px
    fontWeight: '500'
    lineHeight: 16px
    letterSpacing: 0.05em
rounded:
  sm: 0.125rem
  DEFAULT: 0.25rem
  md: 0.375rem
  lg: 0.5rem
  xl: 0.75rem
  full: 9999px
spacing:
  base: 8px
  container-max: 1280px
  gutter: 24px
  margin-desktop: 40px
  margin-mobile: 20px
---

## Brand & Style
The design system is engineered to evoke technical authority and uncompromising reliability for deepfake detection. The brand personality is clinical, observant, and sophisticated, avoiding the cliché "hacker" or "cyber" aesthetics in favor of a high-fidelity, laboratory-grade interface.

The style leverages **Minimalism** with a **Corporate Modern** execution. It prioritizes clarity over decoration, using heavy whitespace to reduce cognitive load during complex media analysis. Interaction relies on high-precision alignment and subtle tonal shifts rather than loud visual cues, ensuring that the user's focus remains on the content being verified.

## Colors
The palette is built on a foundation of pure whites and cool grays to establish a "clean room" environment. 

- **Primary (Electric Blue):** Represents technical precision and systemic trust. Used for primary actions and active verification states.
- **Secondary (Sunlight Yellow):** A high-utility accent used sparingly for highlights, warnings, and attention-grabbing data points without the alarmist nature of red.
- **Neutral (Slate):** A scale of neutral grays used for structural elements and secondary text to maintain a professional, grounded feel.

Backgrounds should remain predominantly `#FFFFFF` to emphasize the generous whitespace, using `#F2F4F7` for subtle surface nesting.

## Typography
Typography is the primary driver of the "non-generic" feel. 
- **Headlines:** Hanken Grotesk provides a sharp, contemporary geometric feel that looks engineered and modern.
- **Body:** Inter is used for its exceptional legibility in data-dense contexts.
- **Data/Labels:** Geist is utilized for technical metadata, timestamps, and confidence scores, providing a mono-linear, developer-adjacent aesthetic that signals "raw data" processing.

All type should favor tight letter-spacing in headlines to appear more "designed" and high-end.

## Layout & Spacing
This design system utilizes a **12-column fixed grid** for desktop applications to maintain a centered, editorial focus. Mobile layouts shift to a fluid 4-column structure.

Spacing follows a strict 8px linear scale. For deepfake detection interfaces, use "Generous Padding" (32px+) around media previews to prevent visual clutter. Data sidebars should use a condensed 16px internal padding to maximize the visibility of technical parameters. Use optical alignment for play icons and status indicators to ensure the UI feels polished.

## Elevation & Depth
Depth is conveyed through **Tonal Layers** and **Ambient Shadows**. Instead of heavy dropshadows, the design system uses multiple stacked box-shadows with very low opacity (2-4%) to create a "lifted" paper effect.

- **Level 0:** Background (`#FFFFFF`)
- **Level 1:** Content cards with a 1px border in `#EAECF0` and a subtle 4px blur shadow.
- **Level 2:** Active modals and popovers with a 24px blur shadow, tinted slightly with the primary blue (`rgba(0, 82, 255, 0.05)`).
- **Navigation:** Fixed headers use a thin bottom border (`1px solid #F2F4F7`) rather than a shadow to maintain a flat, architectural feel.

## Shapes
The shape language is **Soft** but disciplined. A 0.25rem (4px) base radius is applied to small components like inputs and checkboxes to maintain a technical, precise edge. Larger containers like media players or analysis cards use 0.75rem (12px) to soften the overall interface and make the high-tech tool feel approachable. Avoid fully pill-shaped buttons; instead, use slightly rounded rectangles to maintain a professional "software" look rather than a "social" look.

## Components
- **Buttons:** Primary buttons use a solid Electric Blue background with white Geist Medium text. Secondary buttons use a transparent background with a 1px Slate-300 border.
- **Analysis Chips:** Small indicators for "Likely Real" or "Suspected Deepfake" use the secondary yellow or primary blue with 10% opacity backgrounds and 100% opacity text.
- **Input Fields:** Minimalist design with a 1px light gray border that transitions to Electric Blue on focus. No inner shadows.
- **Media Cards:** Feature a "Scanning" overlay state. When active, a 2px Electric Blue border wraps the entire card.
- **Progress Bars:** Use a thin 4px height. The background track is light gray, while the progress fill is the Primary Blue.
- **Data Tables:** Remove all vertical lines. Use horizontal separators in a very light `#F2F4F7`. Row hover states should use a subtle `#F9FAFB` fill.