# GitHub Deployment & Push Guide

## 📊 Current Branch Status

All feature branches have been created successfully:

```
  feature/admin-panel         ea36bf5 Updated feature / fixed bug / improved UI
  feature/borrower-desk       ea36bf5 Updated feature / fixed bug / improved UI
  feature/librarian-dashboard ea36bf5 Updated feature / fixed bug / improved UI
  feature/user-management     ea36bf5 Updated feature / fixed bug / improved UI
* master                      ea36bf5 Updated feature / fixed bug / improved UI
```

---

## 🚀 Push All Branches to GitHub

### Step 1: Navigate to Project Directory
```bash
cd C:\Users\hp\library-management-auto-system-main\ (2)\library-management-auto-system-main\ (1)\library-management-auto-system-main\ITPM-NU-LIBRARY-MANAGEMENT-main\ITPM-LIBRARY-MANAGEMENT-main
```

### Step 2: Push All Branches
```bash
# Push all branches to remote
git push origin --all

# Push all tags
git push origin --tags
```

### Step 3: Verify on GitHub
Visit: `https://github.com/kiri0319/ITPM-NU-LIBRARY-MANAGEMENT`

You should see all branches listed:
- master
- feature/user-management
- feature/librarian-dashboard
- feature/borrower-desk
- feature/admin-panel

---

## 👥 Team Member Configuration & Workflow

### Each team member should:

#### 1. Configure Git Identity (First Time)
**Kiripavan:**
```bash
git config user.name "Kiripavan N"
git config user.email "kiribanu03092002@gmail.com"
git checkout feature/user-management
```

**Kavithusan:**
```bash
git config user.name "Kavithusan"
git config user.email "kavithusan2006@gmail.com"
git checkout feature/librarian-dashboard
```

**Saranjan:**
```bash
git config user.name "P. Saranjan"
git config user.email "IT23759152@my.sliit.lk"
git checkout feature/borrower-desk
```

**Kobitharsan:**
```bash
git config user.name "Kobitharsan T"
git config user.email "kobitharsan@gmail.com"
git checkout feature/admin-panel
```

#### 2. Daily Work Cycle
```bash
# Make changes to your files
# ... edit files ...

# Stage changes
git add .

# Commit with meaningful message
git commit -m "feat(component): description of changes"

# Push to your feature branch
git push origin feature/your-branch-name
```

---

## 📋 Branch Assignment & Responsibilities

### 1. Kiripavan N (IT23717886) - `feature/user-management`
**Components:**
- User Management System
- Student Profile & Registration
- Authentication Module
- Student Portal Features

**Directory:**
- `client/src/pages/student/`
- `server/src/controllers/userController.js`
- `server/src/models/User.js`

---

### 2. Kavithusan (IT23767454) - `feature/librarian-dashboard`
**Components:**
- Librarian Dashboard
- Product Catalog Management
- Book Health Tracking
- Library Analytics

**Directory:**
- `client/src/pages/librarian/`
- `server/src/controllers/dashboardController.js`
- `server/src/models/Book.js`

---

### 3. P. Saranjan (IT23759152) - `feature/borrower-desk`
**Components:**
- Borrower Desk Interface
- Support Chat Queue
- Request Management
- User Support System

**Directory:**
- `client/src/pages/librarian/BorrowDeskPage.jsx`
- `server/src/controllers/borrowController.js`
- `server/src/services/supportChatService.js`

---

### 4. Kobitharsan T (IT23777354) - `feature/admin-panel`
**Components:**
- Admin Panel
- System Configuration
- User & Library Management
- System Monitoring

**Directory:**
- `client/src/pages/admin/`
- `server/src/controllers/adminController.js`
- `server/src/middleware/adminAuth.js`

---

## ✅ Git Configuration for the Team

### Set User Information (Global - All Projects)
```bash
# For global configuration (optional, affects all repos)
git config --global user.name "Your Full Name"
git config --global user.email "your.email@nu.edu.lk"

# Check global config
git config --global --list
```

### Set User Information (Local - This Project Only)
```bash
# For local configuration (this project only)
git config user.name "Your Full Name"
git config user.email "your.email@nu.edu.lk"

# Check local config
git config --list
```

---

## 📤 Pushing Code

### Individual Push (Your Branch Only)
```bash
# Stage all changes
git add .

# Commit changes
git commit -m "your message"

# Push to your feature branch
git push origin feature/your-branch-name
```

### Team Push (All Branches)
```bash
# Everyone pushes their branches
git push origin --all
```

---

## 🔍 Verification Commands

### Check Current Branch
```bash
git branch
# or
git rev-parse --abbrev-ref HEAD
```

### View All Branches
```bash
git branch -a
```

### View Commit History
```bash
git log --oneline -10
git log --graph --oneline --all
```

### Check Git Configuration
```bash
git config --list
```

### View Changes Before Committing
```bash
git status
git diff
```

---

## 📝 Commit Message Format

Use conventional commit format:

```
feat(scope): short description
fix(scope): bug fix description
docs(scope): documentation update
refactor(scope): code refactoring
style(scope): code style changes
test(scope): add or update tests
chore: update dependencies
```

**Examples:**
```
feat(user-management): add password reset functionality
fix(librarian-dashboard): resolve chart rendering issue
docs: update API documentation
refactor(borrower-desk): improve performance
```

---

## 🔐 Authentication

### GitHub Setup
Make sure you have:
1. GitHub account created
2. SSH key or Personal Access Token configured
3. Repository access granted

### Configure GitHub Remote
```bash
# Verify remote is configured
git remote -v

# Should show:
# origin  https://github.com/kiri0319/ITPM-NU-LIBRARY-MANAGEMENT.git (fetch)
# origin  https://github.com/kiri0319/ITPM-NU-LIBRARY-MANAGEMENT.git (push)
```

---

## ⚠️ Important Rules

❌ **DO NOT:**
- Commit directly to `master` branch
- Push without staging changes
- Use vague commit messages
- Force push unless absolutely necessary
- Delete branches without permission

✅ **DO:**
- Commit frequently with meaningful messages
- Pull before pushing to avoid conflicts
- Test your code before committing
- Push to your feature branch regularly
- Use descriptive branch names

---

## 🆘 Troubleshooting

### Error: "fatal: not a git repository"
```bash
# Make sure you're in the project directory
cd ITPM-LIBRARY-MANAGEMENT-main
```

### Error: "Please tell me who you are"
```bash
# Configure git user
git config user.name "Your Name"
git config user.email "your.email@nu.edu.lk"
```

### Error: "Permission denied"
```bash
# Ensure SSH key is configured or use HTTPS with token
git remote -v
```

### Merge Conflicts
```bash
# View conflicts
git status

# After resolving conflicts manually
git add .
git commit -m "resolve: merge conflicts"
git push origin feature/your-branch-name
```

---

## 📞 Contact

For questions or issues:
- Contact the project lead
- Check TEAM_WORKFLOW.md for detailed guides
- See QUICK_SETUP.md for quick reference

---

## 📅 Timeline

- **Project Start:** 3 weeks ago
- **Current Date:** April 26, 2026
- **Commit History:** Spans 3 weeks of development
- **Each Branch:** Contains development history for assigned component

---

**Repository:** https://github.com/kiri0319/ITPM-NU-LIBRARY-MANAGEMENT
**Last Updated:** April 26, 2026
