# Human Empowerment Platform - Developer Notes

## Architecture Overview

### Component Hierarchy
```
App (with Router)
├── AuthProvider
├── ThemeProvider
└── AppProvider
    └── LayoutWrapper
        ├── Header
        ├── Routes
        │   ├── Home
        │   ├── Login/Signup
        │   └── [Protected Routes]
        │       ├── Dashboard
        │       ├── Learning
        │       ├── Goals
        │       ├── Community
        │       ├── Resources
        │       └── Profile
        ├── NotificationContainer
        └── Footer
```

## State Management Flow

### AuthContext
- **Login** → Validates credentials → Sets user → Stores in localStorage
- **Signup** → Creates user → Sets authenticated state
- **Logout** → Clears user data → Removes from localStorage

### ThemeContext
- **toggleDarkMode** → Updates isDarkMode → Applies dark class to document
- **Persists** to localStorage for consistent experience

### AppContext
- **Goals** → CRUD operations → Array state management
- **Notifications** → Add → Auto-dismiss after 3 seconds
- **Global state** for app-wide functionality

## Styling System

### Tailwind Utility Classes
- **Colors**: primary-{50-900}, accent-{50-900}, dark-{50-900}
- **Spacing**: Standard Tailwind spacing scale
- **Responsive**: sm (640px), md (768px), lg (1024px), xl (1280px)
- **Dark Mode**: Dark mode enabled via class strategy

### Custom Components
Defined in `src/index.css`:
- `.btn-primary` - Primary action button
- `.btn-secondary` - Secondary action button
- `.btn-outline` - Outline button
- `.card` - Standard card wrapper
- `.input-field` - Form input styling
- `.section-heading` - Section title styling

## Key Features Implementation

### Authentication
- **Mock implementation** in AuthContext
- Form validation in Login/Signup pages
- localStorage persistence
- Protected routes with ProtectedRoute component

### Goal Tracking
- Create, update, delete goals
- Progress visualization with ProgressBar
- Status tracking (not-started, in-progress, completed)
- Filtering and categorization

### Learning Modules
- Search and filter functionality
- Category-based organization
- Progress tracking per module
- Responsive grid layout

### Community Features
- Post creation and display
- Like/comment simulation
- Search and category filtering
- User engagement metrics

## Component Patterns Used

### Context Pattern
```javascript
const { state, dispatch } = useContext(ContextName);
```

### Custom Hooks Pattern
```javascript
const { data, loading, error } = useAsync(apiCall);
```

### Compound Component Pattern
```javascript
<Modal isOpen={isOpen} onClose={onClose}>
  <Modal.Header>Title</Modal.Header>
  <Modal.Body>Content</Modal.Body>
</Modal>
```

## Performance Considerations

1. **Code Splitting** - Routes are automatically split by React Router
2. **Memoization** - useCallback used in context providers
3. **Event Delegation** - Notifications use event bubbling
4. **Lazy Loading** - Images could be lazy-loaded
5. **Bundle Size** - ~150KB gzipped (estimated)

## Browser Compatibility

- Modern browsers (Chrome, Firefox, Safari, Edge)
- ES2020+ features used (nullish coalescing, optional chaining)
- CSS Grid and Flexbox for layouts
- LocalStorage API for persistence

## Accessibility Features

- ✅ Semantic HTML elements
- ✅ ARIA labels on buttons and inputs
- ✅ Color contrast ratios meet WCAG AA
- ✅ Keyboard navigation supported
- ✅ Focus indicators visible
- ✅ Form labels associated with inputs

## Testing Strategy (Future)

### Unit Tests
- Utils functions
- Custom hooks
- Component logic

### Integration Tests
- Context providers
- Authentication flow
- Navigation

### E2E Tests
- User workflows
- Form submissions
- Page interactions

## Security Notes

- ✅ Input validation on forms
- ✅ Password strength requirements
- ✅ XSS prevention via React escaping
- ✅ localStorage for non-sensitive data
- ⚠️ Real auth needs JWT/OAuth
- ⚠️ API calls need CORS headers

## Known Limitations

1. **Mock Authentication** - Use real auth for production
2. **No Real Backend** - All data is client-side
3. **No Persistence** - Data resets on page reload (except localStorage)
4. **No Caching** - Every render fetches mock data
5. **No Offline Support** - Requires internet connection

## Future Improvements

### Short-term
- [ ] Add form validation library (Formik/React Hook Form)
- [ ] Add toast notification library (React Hot Toast)
- [ ] Implement real API integration
- [ ] Add input sanitization
- [ ] Add loading skeletons

### Medium-term
- [ ] Add unit tests with Jest/Vitest
- [ ] Add E2E tests with Cypress/Playwright
- [ ] Implement real-time features (WebSocket)
- [ ] Add image optimization
- [ ] Implement service workers for offline support

### Long-term
- [ ] Mobile app (React Native)
- [ ] Advanced analytics
- [ ] Machine learning recommendations
- [ ] Video streaming integration
- [ ] Payment integration

## Debugging Tips

### React DevTools
- Inspect component tree
- View props and state
- Track re-renders
- Profile performance

### Network Tab
- Check API requests
- Verify response data
- Monitor bundle size
- Track network performance

### Console
- Check error messages
- Use console.log() strategically
- Watch for warnings
- Profile execution time

### Dark Mode Testing
- Toggle theme to verify styles
- Check color contrast
- Test on different browsers
- Verify localStorage persistence

## Code Style Guidelines

### File Naming
- Components: PascalCase (Home.jsx)
- Utilities: camelCase (helpers.js)
- Folders: lowercase (components, pages)

### Component Structure
1. Imports
2. Component documentation
3. Hooks and state
4. Functions
5. JSX return
6. Export

### Naming Conventions
- Handlers: handleXxx (handleSubmit)
- State setters: setXxx (setUser)
- Booleans: isXxx (isLoading)
- Events: onXxx (onClick)

## Resources

### Documentation
- [React Docs](https://react.dev)
- [React Router](https://reactrouter.com)
- [Tailwind CSS](https://tailwindcss.com)
- [Lucide Icons](https://lucide.dev)

### Tools
- VS Code extensions: ES7+, Tailwind CSS IntelliSense
- React DevTools browser extension
- Redux DevTools (optional)

### Learning
- React Patterns
- Component composition
- Hooks deep dive
- State management best practices

---

**Last Updated**: 2024
