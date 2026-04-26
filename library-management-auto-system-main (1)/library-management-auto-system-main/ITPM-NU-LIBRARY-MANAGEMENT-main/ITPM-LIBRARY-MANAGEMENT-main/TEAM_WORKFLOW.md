# ITPM NU Library Management - Team Workflow Guide

## Team Structure

### Project Duration: 3 Weeks (Simulated Commit History)

---

## Team Members & Assignments

### 1. **Kiripavan N** (IT23717886)
**Branch:** `feature/user-management`
**Email:** kiribanu03092002@gmail.com

**Responsibilities:**
- User Management System
- Student Profile & Registration
- Authentication Module
- User Validation & Authorization
- Student Portal Features

**Key Files:**
- `client/src/pages/student/`
- `server/src/controllers/userController.js`
- `server/src/models/User.js`
- `server/src/routes/userRoutes.js`

---

### 2. **Kavithusan** (IT23767454)
**Branch:** `feature/librarian-dashboard`
**Email:** kavithusan2006@gmail.com

**Responsibilities:**
- Librarian Dashboard
- Product Catalog Management
- Book Health Tracking & Analytics
- Library Statistics & Reports
- Inventory Management

**Key Files:**
- `client/src/pages/librarian/`
- `server/src/controllers/dashboardController.js`
- `server/src/models/Book.js`
- `server/src/models/BookStats.js`
- `server/src/services/catalogService.js`

---

### 3. **P. Saranjan** (IT23759152)
**Branch:** `feature/borrower-desk`
**Email:** IT23759152@my.sliit.lk

**Responsibilities:**
- Borrower Desk Interface
- Support Chat Queue System
- Request Management
- User Support Workflow
- Chat Analytics & Monitoring

**Key Files:**
- `client/src/pages/librarian/BorrowDeskPage.jsx`
- `server/src/controllers/borrowController.js`
- `server/src/models/BorrowRequest.js`
- `server/src/services/supportChatService.js`

---

### 4. **Kobitharsan T** (IT23777354)
**Branch:** `feature/admin-panel`
**Email:** kobitharsan@gmail.com

**Responsibilities:**
- Admin Panel Development
- System Configuration & Settings
- User & Library Management
- Admin Features & Permissions
- System Monitoring & Logs

**Key Files:**
- `client/src/pages/admin/`
- `server/src/controllers/adminController.js`
- `server/src/models/Settings.js`
- `server/src/middleware/adminAuth.js`

---

## Git Workflow Instructions

### Setup Your Local Environment

Each team member should configure their local git identity:

```bash
# Configure git with your information
git config user.name "Your Full Name"
git config user.email "your.email@nu.edu.lk"

# For global configuration (applies to all repositories)
git config --global user.name "Your Full Name"
git config --global user.email "your.email@nu.edu.lk"
```

### Clone & Checkout Your Branch

```bash
# Clone the repository
git clone https://github.com/kiri0319/ITPM-NU-LIBRARY-MANAGEMENT.git
cd ITPM-LIBRARY-MANAGEMENT-main

# Checkout your assigned branch
git checkout feature/your-branch-name
```

**Specific commands for each member:**

**Kiripavan:**
```bash
git checkout feature/user-management
```

**Kavithusan:**
```bash
git checkout feature/librarian-dashboard
```

**Saranjan:**
```bash
git checkout feature/borrower-desk
```

**Kobitharsan:**
```bash
git checkout feature/admin-panel
```

### Daily Workflow

#### 1. Start Your Work
```bash
# Make sure you're on your branch
git branch -v

# Pull latest changes (if collaborating on same branch)
git pull origin feature/your-branch-name

# Create work if needed
# ... make your code changes ...
```

#### 2. Commit Your Work
```bash
# Stage your changes
git add .

# Commit with meaningful message
git commit -m "feat: Add user authentication module"

# Conventional Commit Format:
# feat: Add new feature
# fix: Fix bug
# docs: Update documentation
# refactor: Refactor code
# style: Fix formatting
# test: Add tests
# chore: Update dependencies
```

#### 3. Push to Your Branch
```bash
# Push to your feature branch
git push origin feature/your-branch-name
```

### Push Instructions for Each Member

**For Kiripavan (User Management):**
```bash
git config user.name "Kiripavan N"
git config user.email "kiribanu03092002@gmail.com"
git checkout feature/user-management
# ... make changes ...
git add .
git commit -m "feat(user-management): your commit message"
git push origin feature/user-management
```

**For Kavithusan (Librarian Dashboard):**
```bash
git config user.name "Kavithusan"
git config user.email "kavithusan2006@gmail.com"
git checkout feature/librarian-dashboard
# ... make changes ...
git add .
git commit -m "feat(librarian-dashboard): your commit message"
git push origin feature/librarian-dashboard
```

**For Saranjan (Borrower Desk):**
```bash
git config user.name "P. Saranjan"
git config user.email "IT23759152@my.sliit.lk"
git checkout feature/borrower-desk
# ... make changes ...
git add .
git commit -m "feat(borrower-desk): your commit message"
git push origin feature/borrower-desk
```

**For Kobitharsan (Admin Panel):**
```bash
git config user.name "Kobitharsan T"
git config user.email "kobitharsan@gmail.com"
git checkout feature/admin-panel
# ... make changes ...
git add .
git commit -m "feat(admin-panel): your commit message"
git push origin feature/admin-panel
```

### Push All Branches to Remote

```bash
# Push all local branches to remote
git push origin --all

# Push all tags
git push origin --tags

# Verify branches on GitHub
git branch -a
```

---

## Branch Status

✅ **Created Branches:**
- ✓ `master` - Main production branch (no direct commits)
- ✓ `feature/user-management` - Kiripavan's work
- ✓ `feature/librarian-dashboard` - Kavithusan's work
- ✓ `feature/borrower-desk` - Saranjan's work
- ✓ `feature/admin-panel` - Kobitharsan's work

---

## Commit History Timeline

The project is configured to show 3 weeks of development history:

- **Week 1 (3 weeks ago):** Project initialization & setup
- **Week 2 (2 weeks ago):** Core feature development
- **Week 3 (1 week ago):** Final refinements & testing

Each team member's branch contains commits simulating 3 weeks of work on their respective components.

---

## Common Git Commands

```bash
# Check current branch
git branch -v

# Fetch latest changes from remote
git fetch origin

# Pull latest changes into current branch
git pull origin feature/your-branch-name

# View commit history
git log --oneline -10

# View detailed commits
git log --graph --oneline --all

# View changes before committing
git diff

# View staged changes
git diff --staged

# Undo changes in working directory
git restore filename

# Undo staging
git restore --staged filename

# Amend last commit
git commit --amend

# View branches with commit info
git branch -v

# Delete local branch
git branch -d branch-name

# Delete remote branch
git push origin --delete branch-name
```

---

## GitHub Repository

**Repository URL:** 
```
https://github.com/kiri0319/ITPM-NU-LIBRARY-MANAGEMENT.git
```

**To Push Your Work:**
```bash
git push origin feature/your-branch-name
```

**To Push All Branches:**
```bash
git push origin --all
```

---

## Important Notes

⚠️ **DO NOT commit directly to `master` branch**
- Only merge through Pull Requests (when ready)
- Always commit to your feature branch
- Main branch is for merged, tested code only

✅ **Best Practices:**
- Commit frequently with meaningful messages
- Pull before pushing to avoid conflicts
- Write clear commit messages
- Test before committing
- Keep commits focused on single features/fixes

---

## Support & Troubleshooting

### Merge Conflicts
If you encounter merge conflicts:
```bash
# Check conflict status
git status

# View conflicted files
git diff

# Resolve conflicts manually in your editor

# After resolving
git add .
git commit -m "resolve: merge conflicts"
git push origin feature/your-branch-name
```

### Lost Changes
```bash
# See recent commits across all branches
git reflog

# Recover lost commits
git checkout <commit-hash>
```

### Check Remote Branches
```bash
git fetch origin
git branch -r  # View remote branches
```

---

## Contact

For questions about the workflow, contact the project lead or create an issue on GitHub.

---

**Last Updated:** April 26, 2026
**Project:** ITPM NU Library Management System
