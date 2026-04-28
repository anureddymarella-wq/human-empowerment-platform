# 📑 Project File Structure & Description

## Root Configuration Files

| File | Purpose |
|------|---------|
| `package.json` | Dependencies, scripts, and project metadata |
| `tailwind.config.js` | Tailwind CSS theme configuration |
| `postcss.config.js` | PostCSS plugin configuration |
| `.env.example` | Environment variables template |
| `.gitignore` | Files to ignore in version control |
| `README.md` | Main project documentation |
| `SETUP.md` | Detailed setup and installation guide |
| `QUICKSTART.md` | Quick start guide (5-minute setup) |
| `DEVELOPMENT.md` | Architecture and development notes |
| `FEATURES_CHECKLIST.md` | Complete feature checklist |
| `setup.sh` | Automated setup script (Linux/Mac) |
| `setup.bat` | Automated setup script (Windows) |

## Public Files

| File | Purpose |
|------|---------|
| `public/index.html` | HTML entry point |

## Source Code - Entry Points

| File | Purpose |
|------|---------|
| `src/index.jsx` | React entry point |
| `src/App.jsx` | Main app with routing |
| `src/index.css` | Global styles and Tailwind imports |

## Components (`src/components/`)

| File | Purpose |
|------|---------|
| `Header.jsx` | Navigation header with theme toggle |
| `Footer.jsx` | Footer with links and social media |
| `Notification.jsx` | Toast notification system |
| `UI.jsx` | Reusable UI components (Card, Badge, Modal, etc.) |
| `index.js` | Component exports |

### Components Included in UI.jsx
- `Card` - Wrapper component
- `ProgressBar` - Progress indicator
- `Badge` - Category/status badges
- `Skeleton` - Loading placeholder
- `Loading` - Loading spinner
- `EmptyState` - Empty state placeholder
- `Modal` - Modal dialog

## Pages (`src/pages/`)

| File | Purpose |
|------|---------|
| `Home.jsx` | Landing page with hero section |
| `Login.jsx` | User login page |
| `Signup.jsx` | User registration page |
| `Dashboard.jsx` | User dashboard with stats |
| `Learning.jsx` | Learning modules browse page |
| `Goals.jsx` | Goal management page |
| `Community.jsx` | Community forum page |
| `Resources.jsx` | Resources (articles & videos) page |
| `Profile.jsx` | User profile page |
| `index.js` | Page exports |

## Context (`src/context/`)

| File | Purpose |
|------|---------|
| `AuthContext.jsx` | Authentication state management |
| `ThemeContext.jsx` | Dark mode state management |
| `AppContext.jsx` | Global app state (goals, notifications) |

## Utilities & Data

| Directory | Files | Purpose |
|-----------|-------|---------|
| `src/utils/` | `helpers.js` | Helper functions and utilities |
| `src/hooks/` | `useCustomHooks.js` | Custom React hooks |
| `src/data/` | `mockData.js` | Mock data for testing |

## File Count Summary

```
Components:      7 files (8 UI components)
Pages:          9 files (9 page components)
Context:        3 files (state management)
Utilities:      3 files (helpers, hooks, data)
Root Config:    12 files (configuration)
---
TOTAL:         34 files
```

## Code Statistics

| Metric | Count |
|--------|-------|
| **React Components** | 20+ |
| **Custom Hooks** | 5+ |
| **Helper Functions** | 10+ |
| **Context Providers** | 3 |
| **Pages** | 9 |
| **UI Components** | 8 |
| **Mock Data Sets** | 6 |
| **Animations** | 15+ |
| **Color Variants** | 50+ |

## File Hierarchy

```
react-project/
│
├── 📄 package.json
├── 📄 tailwind.config.js
├── 📄 postcss.config.js
├── 📄 .env.example
├── 📄 .gitignore
│
├── 📚 Documentation
│   ├── README.md
│   ├── SETUP.md
│   ├── QUICKSTART.md
│   ├── DEVELOPMENT.md
│   ├── FEATURES_CHECKLIST.md
│   └── FILE_STRUCTURE.md (this file)
│
├── 🔧 Setup Scripts
│   ├── setup.sh (Linux/Mac)
│   └── setup.bat (Windows)
│
├── 📁 public/
│   └── index.html
│
└── 📁 src/
    │
    ├── App.jsx                 (Main app with routing)
    ├── index.jsx               (React entry point)
    ├── index.css               (Global styles)
    │
    ├── 📁 components/
    │   ├── Header.jsx
    │   ├── Footer.jsx
    │   ├── Notification.jsx
    │   ├── UI.jsx
    │   └── index.js
    │
    ├── 📁 pages/
    │   ├── Home.jsx
    │   ├── Login.jsx
    │   ├── Signup.jsx
    │   ├── Dashboard.jsx
    │   ├── Learning.jsx
    │   ├── Goals.jsx
    │   ├── Community.jsx
    │   ├── Resources.jsx
    │   ├── Profile.jsx
    │   └── index.js
    │
    ├── 📁 context/
    │   ├── AuthContext.jsx
    │   ├── ThemeContext.jsx
    │   └── AppContext.jsx
    │
    ├── 📁 hooks/
    │   └── useCustomHooks.js
    │
    ├── 📁 utils/
    │   └── helpers.js
    │
    └── 📁 data/
        └── mockData.js
```

## Component Dependency Tree

```
App
├── Router
├── ThemeProvider
├── AuthProvider
└── AppProvider
    └── LayoutWrapper
        ├── Header
        │   ├── Logo
        │   ├── Navigation Links
        │   └── User Menu
        │
        ├── Routes
        │   ├── Home
        │   │   ├── HeroSection
        │   │   ├── StatsGrid
        │   │   └── FeaturesGrid
        │   │
        │   ├── Login
        │   │   └── LoginForm
        │   │
        │   ├── Signup
        │   │   └── SignupForm
        │   │
        │   ├── Dashboard
        │   │   ├── StatsCards
        │   │   ├── GoalsList
        │   │   ├── ActivityFeed
        │   │   └── Achievements
        │   │
        │   ├── Learning
        │   │   ├── SearchBar
        │   │   ├── Filters
        │   │   └── ModuleGrid
        │   │
        │   ├── Goals
        │   │   ├── GoalForm (Modal)
        │   │   ├── Filters
        │   │   └── GoalsList
        │   │
        │   ├── Community
        │   │   ├── PostForm
        │   │   ├── SearchBar
        │   │   ├── Filters
        │   │   └── PostsList
        │   │
        │   ├── Resources
        │   │   ├── SearchBar
        │   │   ├── Filters
        │   │   └── ResourceGrid
        │   │
        │   └── Profile
        │       ├── ProfileHeader
        │       ├── SkillsSection
        │       ├── AchievementsSection
        │       └── ActivityTimeline
        │
        ├── NotificationContainer
        │   └── Notification Toast
        │
        └── Footer
            ├── Links
            └── SocialMedia
```

## Features by File

### App.jsx
- ✅ React Router setup
- ✅ Protected routes
- ✅ Context providers
- ✅ Layout wrapper

### Components/Header.jsx
- ✅ Responsive navigation
- ✅ Theme toggle
- ✅ User menu
- ✅ Mobile menu

### Components/Footer.jsx
- ✅ Navigation links
- ✅ Social media links
- ✅ Company info

### Components/Notification.jsx
- ✅ Toast notifications
- ✅ Auto-dismiss
- ✅ Multiple types

### Components/UI.jsx
- ✅ Card wrapper
- ✅ Progress bar
- ✅ Badge component
- ✅ Loading spinner
- ✅ Empty states
- ✅ Modal dialog

### Pages/Home.jsx
- ✅ Hero section
- ✅ Features grid
- ✅ Statistics section
- ✅ CTA buttons

### Pages/Login.jsx
- ✅ Email validation
- ✅ Password field
- ✅ Error handling
- ✅ Form submission

### Pages/Signup.jsx
- ✅ Name field
- ✅ Email validation
- ✅ Password strength
- ✅ Confirm password
- ✅ Form validation

### Pages/Dashboard.jsx
- ✅ Statistics cards
- ✅ Active goals
- ✅ Activity timeline
- ✅ Achievements section

### Pages/Learning.jsx
- ✅ 12 sample modules
- ✅ Search functionality
- ✅ Category filters
- ✅ Module cards

### Pages/Goals.jsx
- ✅ Goal creation
- ✅ Progress tracking
- ✅ CRUD operations
- ✅ Goal filtering

### Pages/Community.jsx
- ✅ Post creation
- ✅ Like functionality
- ✅ Search posts
- ✅ Category filter

### Pages/Resources.jsx
- ✅ 6 sample resources
- ✅ Type filtering
- ✅ Category filtering
- ✅ Resource cards

### Pages/Profile.jsx
- ✅ User info
- ✅ Skills section
- ✅ Achievements
- ✅ Activity timeline

### Context/AuthContext.jsx
- ✅ Login logic
- ✅ Signup logic
- ✅ Logout logic
- ✅ User state

### Context/ThemeContext.jsx
- ✅ Dark mode toggle
- ✅ localStorage persistence
- ✅ Document class update

### Context/AppContext.jsx
- ✅ Goals management
- ✅ Notifications
- ✅ Global state

### utils/helpers.js
- ✅ Text utilities
- ✅ Date utilities
- ✅ Validation functions
- ✅ Helper functions

### hooks/useCustomHooks.js
- ✅ useForm hook
- ✅ useAsync hook
- ✅ usePagination hook
- ✅ useDebounce hook
- ✅ useLocalStorage hook

### data/mockData.js
- ✅ User data
- ✅ Module data
- ✅ Goal data
- ✅ Post data
- ✅ Resource data

---

## Getting Around the Codebase

### To Add a New Feature
1. Create component in `src/components/` or `src/pages/`
2. Import and use in appropriate parent
3. Add to exports in `index.js` if needed

### To Modify Styling
1. Update `tailwind.config.js` for theme
2. Update component className for specific styles
3. Check `src/index.css` for global styles

### To Add State Management
1. Create new Context in `src/context/`
2. Create Provider component
3. Create useContext hook
4. Wrap App or component with Provider

### To Integrate API
1. Update `.env` with API URL
2. Modify context files to use axios
3. Replace mock data with API calls
4. Add error handling

---

**Total Project Size**: ~150KB gzipped (estimated)
**Node Modules Size**: ~600MB (with dependencies)
**Source Code Size**: ~150KB

---

Last Updated: 2024
