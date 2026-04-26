# Quick Git Push Reference for Each Team Member

## 🚀 Quick Setup (Run Once)

Each team member should run their respective setup commands:

---

## Kiripavan N (IT23717886) - User Management

**📋 Setup (Run Once):**
```bash
git config user.name "Kiripavan N"
git config user.email "kiribanu03092002@gmail.com"
git checkout feature/user-management
```

**💾 To Push Your Code:**
```bash
git add .
git commit -m "feat(user-management): your message here"
git push origin feature/user-management
```

**📂 Your Components:**
- ✓ User Management (Student Portal)
- ✓ Authentication & Profile
- ✓ User Registration

---

## Kavithusan (IT23767454) - Librarian Dashboard

**📋 Setup (Run Once):**
```bash
git config user.name "Kavithusan"
git config user.email "kavithusan2006@gmail.com"
git checkout feature/librarian-dashboard
```

**💾 To Push Your Code:**
```bash
git add .
git commit -m "feat(librarian-dashboard): your message here"
git push origin feature/librarian-dashboard
```

**📂 Your Components:**
- ✓ Librarian Dashboard
- ✓ Product Catalog Management
- ✓ Book Health & Analytics

---

## P. Saranjan (IT23759152) - Borrower Desk

**📋 Setup (Run Once):**
```bash
git config user.name "P. Saranjan"
git config user.email "IT23759152@my.sliit.lk"
git checkout feature/borrower-desk
```

**💾 To Push Your Code:**
```bash
git add .
git commit -m "feat(borrower-desk): your message here"
git push origin feature/borrower-desk
```

**📂 Your Components:**
- ✓ Borrower Desk Interface
- ✓ Support Chat Queue
- ✓ Request Management

---

## Kobitharsan T (IT23777354) - Admin Panel

**📋 Setup (Run Once):**
```bash
git config user.name "Kobitharsan T"
git config user.email "kobitharsan@gmail.com"
git checkout feature/admin-panel
```

**💾 To Push Your Code:**
```bash
git add .
git commit -m "feat(admin-panel): your message here"
git push origin feature/admin-panel
```

**📂 Your Components:**
- ✓ Admin Panel
- ✓ System Settings
- ✓ User & Library Management

---

## 🔄 Team - Push All Branches Together

```bash
# Everyone runs this to push all branches at once
git push origin --all
```

---

## 📤 Push All Branches to GitHub

```bash
# From the project root directory
git push origin --all
git push origin --tags
```

---

## ✅ Verify Your Branch on GitHub

```bash
git branch -a
```

Expected output:
```
  feature/admin-panel
  feature/borrower-desk
  feature/librarian-dashboard
  feature/user-management
* master
  remotes/origin/feature/admin-panel
  remotes/origin/feature/borrower-desk
  remotes/origin/feature/librarian-dashboard
  remotes/origin/feature/user-management
  remotes/origin/master
```

---

## 🎯 Commit Message Examples

Good commit messages:
```
feat(user-management): add student login page
fix(librarian-dashboard): resolve chart rendering bug
refactor(borrower-desk): improve performance
docs: update API documentation
test(admin-panel): add unit tests for settings
```

---

## ⚠️ Important

- **NEVER commit directly to `master`** - Always use your feature branch
- **ALWAYS set your git config** before committing
- **Commit frequently** with meaningful messages
- **Push to your feature branch** regularly

---

## 🆘 Need Help?

See TEAM_WORKFLOW.md for:
- Detailed workflow
- Troubleshooting
- Common git commands
- Merge conflict resolution
