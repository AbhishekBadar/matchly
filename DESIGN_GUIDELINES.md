# Matchly Design Guidelines

A comprehensive design system for the Matchly dating app. This document covers colors, typography, spacing, components, and screen patterns used throughout the application.

---

## Color Palette

### Main Colors

| Name | HEX | Usage |
|------|-----|-------|
| **Primary** | `#514EB6` | Buttons, active states, links, brand accents |
| **Secondary** | `#F6F8FE` | Card backgrounds, input fields, subtle fills |

### Alert Colors

| Name | HEX | Usage |
|------|-----|-------|
| **Success** | `#00C566` | Online indicators, success states, confirmations |
| **Error** | `#E53935` | Destructive actions, error states, decline buttons |
| **Pink** | `#FF4D7D` | Likes, hearts, match celebrations, live badges |

### Neutral Colors

| Name | HEX | Usage |
|------|-----|-------|
| **Black** | `#1A1A2E` | Primary text, headings |
| **Grey** | `#9E9EAE` | Secondary text, placeholders, inactive icons |
| **Light Grey** | `#EEEEF3` | Borders, dividers, disabled backgrounds |
| **White** | `#FFFFFF` | Page backgrounds, card surfaces |
| **Card Shadow** | `#14000000` | Elevation shadow for cards (8% black) |

### Color Usage Rules

- Use **Primary** sparingly for key interactive elements; avoid covering large surface areas
- **Secondary** (`#F6F8FE`) is the default fill for input fields and settings cards
- Gradients are allowed for the premium banner (`Primary` to `#7B6FDE`) and the welcome screen overlay
- Alert colors should never be used for decorative purposes; reserve them for semantic meaning

---

## Typography

### Font Family

**Plus Jakarta Sans** via `google_fonts` package

Available weights: Regular (400), Medium (500), Semi Bold (600), Bold (700), Extra Bold (800)

### Type Scale

| Style | Size | Weight | Letter Spacing | Usage |
|-------|------|--------|----------------|-------|
| **Display** | 38px | Extra Bold (800) | -0.5 | Onboarding hero titles |
| **H1** | 30px | Extra Bold (800) | 0 | Section hero titles (Seeking, Invitation) |
| **H2** | 26px | Bold (700) | -0.5 | Profile card name on swipe view |
| **H3** | 24px | Bold (700) | 0 | Detail screen headings |
| **H4** | 22px | Bold (700) | 0 | Match screen name, profile stats |
| **H5** | 20px | Bold (700) | 0 | Screen titles (Nearby, Messages) |
| **Subtitle** | 18px | Semi Bold (600) | 0 | App bar titles, section headers |
| **Body 1** | 15px | Medium (500) / Semi Bold (600) | 0 | Settings items, list items |
| **Body 2** | 14px | Regular (400) / Medium (500) | 0 | Body text, descriptions |
| **Caption** | 13px | Semi Bold (600) | 0 | Filter tabs, chip labels, button text |
| **Small** | 12px | Regular (400) | 0 | Timestamps, secondary labels |
| **Tiny** | 11px | Medium (500) | 0 | Story names, distance labels, badges |
| **Micro** | 9-10px | Bold (700) | 0 | Badge counts, Live tag, nav labels |

### Typography Rules

- Headings always use `AppColors.black` (`#1A1A2E`), never pure `#000000`
- Body text uses `AppColors.grey` (`#9E9EAE`) for secondary information
- White text is used over images and dark overlays with `0.6`-`0.75` alpha for secondary lines
- Line height: `1.2` for headings, `1.4`-`1.6` for body text

---

## Spacing System

### Base Unit: 4px

| Token | Value | Usage |
|-------|-------|-------|
| `xs` | 4px | Minimal gaps (badge to text, icon to label) |
| `sm` | 8px | Chip spacing, small gaps between inline elements |
| `md` | 12px | Card internal padding sides, list item gaps |
| `lg` | 16px | Section spacing, standard padding |
| `xl` | 20px | Screen horizontal padding, major section gaps |
| `2xl` | 24px | Content block separation |
| `3xl` | 28px | Large section breaks |
| `4xl` | 32px | Bottom safe area padding, major vertical separation |
| `5xl` | 40px | Hero content top spacing |

### Screen Padding

- **Horizontal padding**: `20px` (standard screens), `24px` (onboarding/forms), `28px` (welcome hero)
- **Top safe area**: Always use `SafeArea`; add `8px`-`16px` additional padding for header
- **Bottom safe area**: Use `MediaQuery.of(context).padding.bottom + 16-20px`

---

## Border Radius

| Token | Value | Usage |
|-------|-------|-------|
| `sm` | 8px | Small badges, Live tags |
| `md` | 12px | Icon buttons, header icons, input fields |
| `lg` | 14px | Settings cards, input fields, action chips |
| `xl` | 16px | Primary buttons, settings sections, cards |
| `2xl` | 18px | Profile cards in grids, premium banner |
| `3xl` | 20px | Profile chips, filter chips, nearby cards |
| `4xl` | 24px | Main profile swipe card, bottom sheets, detail sheet |
| `pill` | 50%+ | Avatar circles, action buttons, story rings |

---

## Shadows

| Name | Blur | Offset | Color | Usage |
|------|------|--------|-------|-------|
| **Card** | 20px | (0, 8) | `#14000000` | Profile swipe card |
| **Subtle** | 12px | (0, 4) | `#14000000` | Grid cards, nearby cards |
| **Elevated** | 8px | (0, 2) | `rgba(0,0,0,0.08)` | Search bars, map pins |
| **Primary Glow** | 16px | (0, 4) | `Primary @ 35%` | Primary action buttons |
| **Nav** | 20px | (0, -4) | `rgba(0,0,0,0.05)` | Bottom navigation bar |

---

## Components

### Buttons

#### Primary Button
- Background: `Primary`
- Text: White, 16-17px, Semi Bold/Bold
- Height: `52px`-`58px`
- Radius: `14px`-`18px`
- Elevation: `0` (flat)
- Disabled: Primary at `30%` alpha

#### Outlined Button
- Border: `1px` Light Grey or colored
- Text: Black or colored, Semi Bold
- Height: `52px`
- Radius: `14px`

#### Action Circle Button
- Primary action: `64px`, Primary fill, white icon, primary glow shadow
- Secondary actions: `52px`, White fill, colored icon, subtle shadow

### Chips / Tags

#### Filter Tab (Active)
- Background: `Primary`
- Text: White, 13px, Semi Bold
- Padding: `16px` horizontal, `8px` vertical
- Radius: `20px`

#### Filter Tab (Inactive)
- Background: Transparent
- Text: Grey, 13px, Semi Bold

#### Interest Chip
- Border: `1px` Light Grey
- Text: Black, 13px, Medium
- Padding: `16px` horizontal, `8px` vertical
- Radius: `20px`

#### Interest Chip (on card, over image)
- Background: White at `20%` alpha
- Border: White at `30%` alpha
- Text: White, 12px, Medium

### Cards

#### Profile Swipe Card
- Full width minus `20px` horizontal margin
- Radius: `24px`
- Shadow: Card shadow
- Gradient overlay: Transparent -> Black at `85%` (bottom)
- Location pill: Black at `40%` background, `20px` radius
- Content at bottom: Name `26px` Bold, distance + interest chips

#### Grid Card (Explore / Nearby)
- 2-column grid, `14px`-`16px` gap
- Aspect ratio: `0.7`-`0.75`
- Radius: `20px`
- Gradient overlay: Transparent -> Black at `70%`
- Heart icon top-right: White at `20%` circle

### Story Circles

- Size: `64px` outer ring
- Active (Live): Gradient border (`#FF4D7D` to `#FF8A5C`), red "Live" badge at bottom
- Inactive: Primary border at `30%` alpha, `2px` width
- Add button: Primary at `10%` fill, Primary `2px` border, `+` icon
- Name: `11px`, Medium, centered below

### Avatars

- Chat list: `28px` radius, online dot (`14px`, Success, white `2px` border)
- Map pin: `22px` radius, Primary `2.5px` border, primary glow shadow
- Match screen: `60px` radius, white `4px` border, subtle shadow

### Input Fields

- Background: `Secondary` (`#F6F8FE`)
- Radius: `14px`
- Height: `44px`-`48px`
- Padding: `16px`-`18px` horizontal
- Focus border: Primary, `1.5px`
- Hint text: Grey, 14px

### Toggle / Switch

- Active track: `Primary`
- Used in: Settings, Dating List (remind me), Privacy toggles

### Bottom Sheet

- Top radius: `24px`
- Handle: `40px` wide, `4px` tall, Light Grey, `2px` radius
- Padding: `24px` horizontal

### Navigation Bar

- Background: White
- Shadow: Nav shadow (upward)
- Icon size: `24px`
- Active: Primary color
- Inactive: Grey
- Label: `10px`, Medium/Semi Bold
- Badge: `16px` circle, Error red, white text `9px` Bold

---

## Screen Patterns

### Onboarding Screens
- Full-bleed background image with gradient overlay
- Hero text at bottom: 38px Extra Bold, white
- App name with gradient shader mask (Primary -> Pink)
- Progress bar: 4 segments, `4px` tall, Primary/Light Grey
- Primary CTA button at bottom, secondary text link below

### List Screens (Chat, Notifications, Dating List)
- Title: `24px` Bold, left-aligned
- Action icon top-right (search/filter)
- Horizontal scrollable section (stories/avatars) with `80px`-`90px` height
- Divider before list content
- List tiles: `28px` avatar, title/subtitle, trailing info

### Detail Screens (Profile)
- `SliverAppBar` with `420px` expanded height
- Pinned header with circular back/action buttons (white at `90%`)
- Content sheet: White, `24px` top radius, `-24px` vertical transform overlap
- Sections: Title `16px` Bold, `24px` spacing between sections

### Grid Screens (Explore, Nearby)
- 2-column `GridView`
- `20px` horizontal padding
- Category chips or search bar at top
- Cards with image, gradient overlay, name/location at bottom

### Form Screens (Edit Profile, Filter, Seeking)
- `24px` horizontal padding
- Section labels: `16px` Bold
- `10px`-`12px` gap between label and input
- `24px`-`28px` gap between sections
- Primary CTA pinned at bottom with `24px` bottom margin

### Modal / Dialog
- Radius: `24px`
- Padding: `28px`
- Icon container: `72px` circle, colored at `10%` alpha
- Title: `22px` Bold, centered
- Body: `14px` Regular, Grey, centered, `1.5` line height

---

## Iconography

- **Icon set**: Material Icons (Flutter built-in)
- **Header icons**: `20px` inside `40px` bordered containers (`12px` radius, Light Grey `1px` border)
- **Nav icons**: `24px`, no container
- **Card action icons**: `14px`-`20px`
- **Notification badge icons**: `10px` inside `20px` colored circles

---

## Animation Guidelines

- **Container transitions**: `200ms` duration (chip selection, tab switching)
- **Page transitions**: `300ms` fade for modals (match screen)
- **Pulse animations**: `1200ms`-`1500ms`, ease-in-out, reverse repeat (call screen, scan face)
- **Page indicators**: `250ms` width animation (8px -> 24px)

---

## File Structure

```
lib/
  main.dart                          # App entry, MaterialApp config
  theme/
    app_theme.dart                   # AppColors, AppTheme
  models/
    profile.dart                     # Profile model, DummyData
  widgets/
    action_buttons.dart              # Swipe action buttons
    filter_tabs.dart                 # Swipe/Liked/Recommended tabs
    profile_card.dart                # Main swipe profile card
    report_sheet.dart                # Report/block bottom sheet
    story_circle.dart                # Story avatar + add button
  screens/
    main_shell.dart                  # Bottom nav shell
    home_screen.dart                 # Swipe home
    explore_screen.dart              # Search + grid browse
    nearby_screen.dart               # Nearby grid
    map_screen.dart                  # Map with pins
    chat_screen.dart                 # Chat list
    chat_conversation_screen.dart    # Individual chat
    profile_screen.dart              # User profile + settings hub
    profile_detail_screen.dart       # Other user's full profile
    match_screen.dart                # "You Matched!!!" celebration
    edit_profile_screen.dart         # Edit profile form
    filter_screen.dart               # Filter preferences
    notifications_screen.dart        # Activity feed
    video_call_screen.dart           # Incoming + active call
    photo_gallery_screen.dart        # Full-screen photo viewer
    scan_face_screen.dart            # Face scanning
    verification_screen.dart         # ID verification flow
    premium_screen.dart              # Subscription plans
    settings_screen.dart             # App settings
    dating_list_screen.dart          # Scheduled dates list
    open_invitation_screen.dart      # Date type preferences
    onboarding_welcome_screen.dart   # Welcome landing
    onboarding_seeking_screen.dart   # Relationship goals
```

---

## Implementation Reference

- **Flutter SDK**: `^3.10.0`
- **Material Design**: Material 3 (`useMaterial3: true`)
- **Font package**: `google_fonts: ^6.2.1`
- **Color scheme**: Seeded from Primary (`#514EB6`)
- **Status bar**: Transparent, dark icons
- **Debug banner**: Disabled
