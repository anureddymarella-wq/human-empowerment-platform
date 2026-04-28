# Project Setup Guide

This guide will help you set up and run the Human Empowerment Platform locally.

## Quick Start (5 minutes)

### 1. Install Dependencies
```bash
npm install
```

This will install all required packages including:
- React & React DOM
- React Router for navigation
- Tailwind CSS for styling
- Lucide React for icons
- Axios for API calls

### 2. Start Development Server
```bash
npm start
```

The application will open at **http://localhost:3000** automatically.

### 3. Start Building
Make changes to files in the `src/` folder and see live updates!

---

## Detailed Setup Instructions

### Prerequisites
- **Node.js 16.0+** - Download from [nodejs.org](https://nodejs.org)
- **npm 8.0+** - Usually installed with Node.js
- **Git** (optional) - For version control

### Verify Installation
```bash
node --version
npm --version
```

### Step-by-Step Installation

#### 1. Navigate to Project Directory
```bash
cd "react project"
```

#### 2. Install Dependencies
```bash
npm install
```

**Expected output:**
```
added X packages in Y seconds
```

If you encounter issues, try:
```bash
npm install --force
npm install --legacy-peer-deps
```

#### 3. Set Up Environment Variables (Optional)
Create a `.env` file in the root directory:
```bash
# Copy from example
cp .env.example .env
```

Or create manually:
```
REACT_APP_API_URL=http://localhost:3001
REACT_APP_ENV=development
```

#### 4. Start the Development Server
```bash
npm start
```

**Expected output:**
```
Compiled successfully!

You can now view react-project in the browser.

  http://localhost:3000

Note that the development build is not optimized.
To create a production build, use npm run build.
```

---

## Using the Application

### Test Credentials (Mock Auth)
You can use any email and password combination to test the authentication system:

**Example:**
- Email: `test@example.com`
- Password: `Password123`

Requirements:
- Email must be valid format
- Password must be 8+ characters, 1 uppercase letter, 1 number

### Home Page Features
- View feature overview
- Statistics about the platform
- Call-to-action buttons (Join/Sign In)
- Responsive design on all devices

### Authentication
1. Click **Sign Up** on home page
2. Enter name, email, and password
3. Click **Create Account**
4. You'll be redirected to the Dashboard

### Dashboard
- View personalized welcome message
- Track active goals
- See achievements
- Check recent activity
- Monitor overall progress

### Learning Modules
- Browse 12 sample courses
- Filter by category
- Search for specific modules
- View module details and ratings

### Goals Management
- Create new goals
- Track progress with visual bars
- Update progress (5%, 10%, 25%, or mark complete)
- Delete goals
- Filter by status (All, Active, Completed)

### Community
- Share posts and achievements
- Like and comment on others' posts
- Search posts
- Filter by category

### Resources
- Browse articles and videos
- Filter by type and category
- View ratings and duration
- Search resources

### Profile
- View personal information
- Track learning statistics
- See achievements and awards
- Review activity timeline

---

## Development Commands

### Start Development Server
```bash
npm start
```
Runs the app in development mode with hot reload.

### Build for Production
```bash
npm run build
```
Creates an optimized production build in the `build/` folder.

### Run Tests
```bash
npm test
```
Launches the test runner in interactive watch mode.

### Eject Configuration (Advanced)
```bash
npm eject
```
⚠️ **Warning:** This is irreversible. Only use if you need to customize the build process.

---

## Folder Structure Overview

```
src/
├── App.jsx                 # Main app component with routing
├── index.jsx              # React DOM entry point
├── index.css              # Global styles and Tailwind
│
├── components/            # Reusable UI components
│   ├── Header.jsx         # Navigation header
│   ├── Footer.jsx         # Footer component
│   ├── Notification.jsx   # Toast notifications
│   ├── UI.jsx            # Card, Badge, Progress, Modal, etc.
│   └── index.js          # Component exports
│
├── context/              # State management
│   ├── AuthContext.jsx   # User authentication
│   ├── ThemeContext.jsx  # Dark mode management
│   └── AppContext.jsx    # Global app state
│
├── pages/                # Page components
│   ├── Home.jsx          # Landing page
│   ├── Login.jsx         # Login page
│   ├── Signup.jsx        # Registration page
│   ├── Dashboard.jsx     # User dashboard
│   ├── Learning.jsx      # Learning modules
│   ├── Goals.jsx         # Goal management
│   ├── Community.jsx     # Community/forum
│   ├── Resources.jsx     # Articles & videos
│   ├── Profile.jsx       # User profile
│   └── index.js          # Page exports
│
├── hooks/               # Custom React hooks
│   └── useCustomHooks.js # Form, API, pagination hooks
│
├── utils/              # Utility functions
│   └── helpers.js      # Helper functions
│
└── data/               # Mock data
    └── mockData.js     # Sample data for testing

config files:
├── package.json         # Dependencies and scripts
├── tailwind.config.js   # Tailwind CSS configuration
├── postcss.config.js    # PostCSS configuration
├── .env.example         # Environment variables template
└── README.md            # Project documentation
```

---

## Customization Guide

### Change Color Scheme
Edit `tailwind.config.js`:
```javascript
theme: {
  extend: {
    colors: {
      primary: { /* your colors */ },
      accent: { /* your colors */ },
    },
  },
},
```

### Add a New Page
1. Create component in `src/pages/NewPage.jsx`
2. Export from `src/pages/index.js`
3. Add route in `src/App.jsx`:
```javascript
<Route path="/new-page" element={<NewPage />} />
```

### Add a New Component
1. Create in `src/components/NewComponent.jsx`
2. Export from `src/components/index.js`
3. Use in other components:
```javascript
import { NewComponent } from '../components';
```

### Integrate Real API
1. Update `.env` with your API URL
2. Modify context files to use Axios:
```javascript
import axios from 'axios';

const login = async (email, password) => {
  const res = await axios.post(`${process.env.REACT_APP_API_URL}/auth/login`, {
    email,
    password,
  });
  setUser(res.data);
};
```

---

## Troubleshooting

### Issue: "npm: command not found"
**Solution:** Install Node.js from [nodejs.org](https://nodejs.org)

### Issue: Port 3000 already in use
**Solution:** 
```bash
# Use a different port
npm start -- --port 3001
```

### Issue: "Module not found" error
**Solution:**
```bash
# Clear node_modules and reinstall
rm -rf node_modules package-lock.json
npm install
```

### Issue: Tailwind styles not loading
**Solution:**
```bash
# Clear cache and rebuild
npm run build
npm start
```

### Issue: Dark mode not working
**Solution:** Check browser console for errors and ensure localStorage is enabled.

### Issue: Changes not reflecting
**Solution:** 
1. Save files (Ctrl+S)
2. Check browser console for errors
3. Hard refresh browser (Ctrl+Shift+R)
4. Restart dev server (Ctrl+C, then npm start)

---

## Performance Tips

1. **Use React DevTools** - Install React Developer Tools browser extension
2. **Monitor Bundle Size** - Use `npm run build` to check production size
3. **Optimize Images** - Use placeholder images or optimize before using
4. **Use Code Splitting** - React Router automatically code-splits pages
5. **Monitor Console** - Watch for warnings and errors

---

## Browser Developer Tools

### Check Network Requests
1. Open DevTools (F12)
2. Go to Network tab
3. Reload page
4. View API calls and responses

### Debug Components
1. Install React DevTools extension
2. Go to Components tab
3. Inspect component props and state
4. Check hooks and context values

### Inspect Styling
1. Select element (Inspector)
2. View applied styles
3. Check Tailwind classes
4. Debug responsive breakpoints

---

## Deployment

### Deploy to Vercel (Recommended)
```bash
npm install -g vercel
vercel
```

### Deploy to Netlify
1. Build the project: `npm run build`
2. Upload `build/` folder to Netlify

### Deploy to GitHub Pages
```bash
# Update package.json homepage
npm run build
npm install --save-dev gh-pages
npm run deploy
```

---

## Getting Help

### Check Documentation
- [React Docs](https://react.dev)
- [React Router Docs](https://reactrouter.com)
- [Tailwind CSS Docs](https://tailwindcss.com)
- [Lucide Icons](https://lucide.dev)

### Debugging Tips
1. Check browser console (F12)
2. Check terminal for error messages
3. Use `console.log()` for debugging
4. Check React DevTools for state

### Common Errors
- **"Component not found"** - Check imports and exports
- **"State is undefined"** - Ensure hooks are used in component body
- **"Context is undefined"** - Verify Provider wraps component
- **"Style not applying"** - Check Tailwind class names and syntax

---

## Next Steps

1. ✅ Set up the project locally
2. ✅ Explore the application
3. ✅ Test all features
4. 📝 Customize for your needs
5. 🔌 Integrate real API
6. 🚀 Deploy to production

---

## Support

For issues or questions:
1. Check this guide and README.md
2. Review code comments
3. Check browser console for errors
4. Consult React/Tailwind documentation

Happy coding! 🚀
