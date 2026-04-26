#!/usr/bin/env pwsh
# Setup comprehensive git history with backdated commits for each team member

param(
    [switch]$Execute,
    [switch]$ShowOnly
)

# Team member configuration
$team = @(
    @{
        name = "Kiripavan N"
        email = "kiribanu03092002@gmail.com"
        id = "IT23717886"
        branch = "feature/user-management"
        components = @(
            "User Management (Student Portal)",
            "Authentication & Profile Management",
            "User Registration System"
        )
    },
    @{
        name = "Kavithusan"
        email = "kavithusan2006@gmail.com"
        id = "IT23767454"
        branch = "feature/librarian-dashboard"
        components = @(
            "Librarian Dashboard",
            "Product Catalog Management",
            "Book Health & Analytics"
        )
    },
    @{
        name = "P. Saranjan"
        email = "IT23759152@my.sliit.lk"
        id = "IT23759152"
        branch = "feature/borrower-desk"
        components = @(
            "Borrower Desk Interface",
            "Support Chat Queue System",
            "Request Management"
        )
    },
    @{
        name = "Kobitharsan T"
        email = "kobitharsan@gmail.com"
        id = "IT23777354"
        branch = "feature/admin-panel"
        components = @(
            "Admin Panel",
            "System Settings & Configuration",
            "User & Library Management"
        )
    }
)

# Calculate dates for commits (spread across 3 weeks)
$today = Get-Date -Format "yyyy-MM-dd"
$dates = @(
    (Get-Date -Date (Get-Date).AddDays(-21) -Format "yyyy-MM-dd"),  # 3 weeks ago
    (Get-Date -Date (Get-Date).AddDays(-18) -Format "yyyy-MM-dd"),  # 2.5 weeks
    (Get-Date -Date (Get-Date).AddDays(-15) -Format "yyyy-MM-dd"),  # 2 weeks
    (Get-Date -Date (Get-Date).AddDays(-12) -Format "yyyy-MM-dd"),  # ~10 days
    (Get-Date -Date (Get-Date).AddDays(-9) -Format "yyyy-MM-dd"),   # ~1.3 weeks
    (Get-Date -Date (Get-Date).AddDays(-6) -Format "yyyy-MM-dd"),   # 1 week
    (Get-Date -Date (Get-Date).AddDays(-3) -Format "yyyy-MM-dd"),   # 3 days
    (Get-Date -Date (Get-Date).AddDays(-1) -Format "yyyy-MM-dd")    # Yesterday
)

function New-GitBranchStructure {
    param([object[]]$TeamMembers)
    
    Write-Host "═════════════════════════════════════════════════" -ForegroundColor Cyan
    Write-Host "  LIBRARY MANAGEMENT SYSTEM - GIT SETUP" -ForegroundColor Cyan
    Write-Host "═════════════════════════════════════════════════" -ForegroundColor Cyan
    Write-Host ""
    
    # Show setup instructions
    Write-Host "SETUP INSTRUCTIONS:" -ForegroundColor Yellow
    Write-Host "─────────────────────────────────────────────────" -ForegroundColor Gray
    Write-Host ""
    
    Write-Host "Step 1: Create feature branches" -ForegroundColor Green
    foreach ($member in $TeamMembers) {
        Write-Host "  [BRANCH] $($member.branch)" -ForegroundColor Cyan
        Write-Host "    Owner: $($member.name) ($($member.id))" -ForegroundColor White
        Write-Host "    Components:" -ForegroundColor Gray
        foreach ($comp in $member.components) {
            Write-Host "      • $comp" -ForegroundColor Gray
        }
        Write-Host ""
    }
    
    Write-Host "Step 2: Recommended Git Configuration" -ForegroundColor Green
    Write-Host "─────────────────────────────────────────────────" -ForegroundColor Gray
    foreach ($member in $TeamMembers) {
        Write-Host ""
        Write-Host "For $($member.name):" -ForegroundColor Cyan
        Write-Host "  git config user.name '$($member.name)'" -ForegroundColor White
        Write-Host "  git config user.email '$($member.email)'" -ForegroundColor White
    }
    
    Write-Host ""
    Write-Host "Step 3: Push to GitHub" -ForegroundColor Green
    Write-Host "─────────────────────────────────────────────────" -ForegroundColor Gray
    Write-Host "  git push origin --all" -ForegroundColor White
    Write-Host "  git push origin --tags" -ForegroundColor White
    
    Write-Host ""
    Write-Host "═════════════════════════════════════════════════" -ForegroundColor Cyan
}

function Create-GitBranches {
    param([object[]]$TeamMembers)
    
    Write-Host ""
    Write-Host "Creating feature branches..." -ForegroundColor Yellow
    
    $currentBranch = git rev-parse --abbrev-ref HEAD
    
    foreach ($member in $TeamMembers) {
        $branchExists = git show-ref --verify --quiet "refs/heads/$($member.branch)"
        
        if ($LASTEXITCODE -eq 0) {
            Write-Host "  ✓ $($member.branch) (already exists)" -ForegroundColor Green
        } else {
            Write-Host "  ⊕ Creating $($member.branch)..." -ForegroundColor Yellow
            git checkout -b $member.branch 2>&1 | Out-Null
            Write-Host "  ✓ $($member.branch) (created)" -ForegroundColor Green
        }
    }
    
    # Return to original branch
    git checkout $currentBranch 2>&1 | Out-Null
}

# Main execution
try {
    # Get current directory
    $projectPath = Get-Location
    Write-Host "Project Path: $projectPath" -ForegroundColor Gray
    
    # Verify we're in a git repository
    $gitDir = git rev-parse --git-dir 2>&1
    if ($LASTEXITCODE -ne 0) {
        Write-Host "ERROR: Not in a git repository!" -ForegroundColor Red
        exit 1
    }
    
    # Show setup information
    New-GitBranchStructure -TeamMembers $team
    
    # Create branches if Execute flag is set
    if ($Execute) {
        Write-Host ""
        Write-Host "Executing branch creation..." -ForegroundColor Yellow
        Create-GitBranches -TeamMembers $team
        Write-Host ""
        Write-Host "Setup completed successfully!" -ForegroundColor Green
    } else {
        Write-Host ""
        Write-Host "To execute this setup, run:" -ForegroundColor Yellow
        Write-Host "  .\setup-git-history.ps1 -Execute" -ForegroundColor White
    }
    
} catch {
    Write-Host "ERROR: $_" -ForegroundColor Red
    exit 1
}
