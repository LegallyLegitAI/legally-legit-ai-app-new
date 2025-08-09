# Legally Legit AI - Windows Quick Start Script
# Automated setup for Windows developers
# Requirements: Windows 10/11 with PowerShell 5.1+

#Requires -Version 5.1
$ErrorActionPreference = "Stop"
Set-StrictMode -Version Latest

# ASCII Banner
Write-Host @"

╔═══════════════════════════════════════════════════════════════════╗
║                  LEGALLY LEGIT AI - WINDOWS SETUP                 ║
║                    Australian Legal Tech SaaS                     ║
╚═══════════════════════════════════════════════════════════════════╝

"@ -ForegroundColor Cyan

# Helper Functions for Colored Output
function Write-Success {
    param([string]$Message)
    Write-Host "✅ $Message" -ForegroundColor Green
}

function Write-Info {
    param([string]$Message)
    Write-Host "ℹ️  $Message" -ForegroundColor Cyan
}

function Write-Warning {
    param([string]$Message)
    Write-Host "⚠️  $Message" -ForegroundColor Yellow
}

function Write-Error {
    param([string]$Message)
    Write-Host "❌ $Message" -ForegroundColor Red
}

function Write-Step {
    param([string]$Message)
    Write-Host "`n📋 $Message" -ForegroundColor Magenta
    Write-Host ("=" * 60) -ForegroundColor DarkGray
}

# Check if running as Administrator (recommended for Chocolatey)
function Test-Administrator {
    $currentUser = [Security.Principal.WindowsIdentity]::GetCurrent()
    $principal = New-Object Security.Principal.WindowsPrincipal($currentUser)
    return $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
}

# Install Chocolatey if not present
function Install-Chocolatey {
    Write-Step "Checking Chocolatey Package Manager"
    
    if (Get-Command choco -ErrorAction SilentlyContinue) {
        Write-Success "Chocolatey is already installed"
        choco upgrade chocolatey -y | Out-Null
        return
    }
    
    Write-Info "Installing Chocolatey..."
    try {
        Set-ExecutionPolicy Bypass -Scope Process -Force
        [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072
        Invoke-Expression ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))
        
        # Refresh PATH
        $env:Path = [System.Environment]::GetEnvironmentVariable("Path", "Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path", "User")
        
        Write-Success "Chocolatey installed successfully"
    }
    catch {
        Write-Error "Failed to install Chocolatey: $_"
        exit 1
    }
}

# Install Node.js if not present or version is too old
function Install-NodeJS {
    Write-Step "Checking Node.js"
    
    $minVersion = [Version]"18.0.0"
    
    if (Get-Command node -ErrorAction SilentlyContinue) {
        $nodeVersion = node --version
        $currentVersion = [Version]($nodeVersion -replace 'v', '')
        
        if ($currentVersion -ge $minVersion) {
            Write-Success "Node.js $nodeVersion is installed (minimum v18 required)"
            return
        }
        else {
            Write-Warning "Node.js $nodeVersion is outdated (minimum v18 required)"
        }
    }
    
    Write-Info "Installing Node.js v18 LTS..."
    try {
        choco install nodejs-lts -y --version=18.20.5
        
        # Refresh PATH
        $env:Path = [System.Environment]::GetEnvironmentVariable("Path", "Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path", "User")
        
        Write-Success "Node.js installed successfully"
    }
    catch {
        Write-Error "Failed to install Node.js: $_"
        exit 1
    }
}

# Install Git if not present
function Install-Git {
    Write-Step "Checking Git"
    
    if (Get-Command git -ErrorAction SilentlyContinue) {
        $gitVersion = git --version
        Write-Success "Git is installed: $gitVersion"
        return
    }
    
    Write-Info "Installing Git..."
    try {
        choco install git -y
        
        # Refresh PATH
        $env:Path = [System.Environment]::GetEnvironmentVariable("Path", "Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path", "User")
        
        Write-Success "Git installed successfully"
    }
    catch {
        Write-Error "Failed to install Git: $_"
        exit 1
    }
}

# Install VS Code if not present
function Install-VSCode {
    Write-Step "Checking Visual Studio Code"
    
    if (Get-Command code -ErrorAction SilentlyContinue) {
        Write-Success "VS Code is already installed"
        return
    }
    
    Write-Info "Installing Visual Studio Code..."
    try {
        choco install vscode -y
        
        # Refresh PATH
        $env:Path = [System.Environment]::GetEnvironmentVariable("Path", "Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path", "User")
        
        Write-Success "VS Code installed successfully"
        
        # Install recommended extensions
        Write-Info "Installing recommended VS Code extensions..."
        $extensions = @(
            "dbaeumer.vscode-eslint",
            "esbenp.prettier-vscode",
            "bradlc.vscode-tailwindcss",
            "prisma.prisma",
            "ms-vscode.vscode-typescript-next"
        )
        
        foreach ($ext in $extensions) {
            code --install-extension $ext --force 2>$null
        }
        
        Write-Success "VS Code extensions installed"
    }
    catch {
        Write-Warning "Failed to install VS Code: $_"
    }
}

# Clone or update repository
function Setup-Repository {
    Write-Step "Setting up Repository"
    
    $repoUrl = "https://github.com/yourusername/legally-legit-ai-app-new.git"
    $targetDir = "legally-legit-ai-app-new"
    
    if (Test-Path $targetDir) {
        Write-Info "Repository directory exists, checking status..."
        
        Push-Location $targetDir
        try {
            if (Test-Path .git) {
                Write-Info "Updating existing repository..."
                
                # Check for uncommitted changes
                $status = git status --porcelain
                if ($status) {
                    Write-Warning "You have uncommitted changes. Stashing them..."
                    git stash push -m "Auto-stash by quickstart script"
                }
                
                git fetch origin
                git pull origin main
                
                Write-Success "Repository updated successfully"
            }
            else {
                Write-Warning "Directory exists but is not a git repository"
            }
        }
        finally {
            Pop-Location
        }
    }
    else {
        Write-Info "Cloning repository..."
        git clone $repoUrl $targetDir
        Write-Success "Repository cloned successfully"
    }
    
    # Change to project directory
    Set-Location $targetDir
    Write-Success "Changed to project directory: $(Get-Location)"
}

# Install npm dependencies
function Install-Dependencies {
    Write-Step "Installing npm dependencies"
    
    if (Test-Path node_modules) {
        Write-Info "Dependencies already installed, checking for updates..."
        npm update
    }
    else {
        Write-Info "Installing dependencies (this may take a few minutes)..."
        npm install
    }
    
    Write-Success "Dependencies installed successfully"
}

# Setup environment variables
function Setup-Environment {
    Write-Step "Setting up environment variables"
    
    $envFile = ".env.local"
    $envTemplate = ".env.example"
    
    if (Test-Path $envFile) {
        Write-Success "Environment file already exists: $envFile"
        $overwrite = Read-Host "Do you want to overwrite it? (y/N)"
        if ($overwrite -ne 'y') {
            return
        }
    }
    
    if (Test-Path $envTemplate) {
        Write-Info "Creating environment file from template..."
        Copy-Item $envTemplate $envFile
        Write-Success "Created $envFile from template"
        
        Write-Warning @"
Please edit $envFile and add your API keys:
1. Supabase URL and keys
2. OpenAI API key
3. Stripe keys
4. Other required credentials

You can find these in your respective service dashboards.
"@
    }
    else {
        Write-Info "Creating new environment file..."
        
        $envContent = @"
# Supabase Configuration
NEXT_PUBLIC_SUPABASE_URL=your_supabase_url_here
NEXT_PUBLIC_SUPABASE_ANON_KEY=your_supabase_anon_key_here
SUPABASE_SERVICE_ROLE_KEY=your_supabase_service_role_key_here

# OpenAI Configuration
OPENAI_API_KEY=your_openai_api_key_here

# Stripe Configuration
NEXT_PUBLIC_STRIPE_PUBLISHABLE_KEY=your_stripe_publishable_key_here
STRIPE_SECRET_KEY=your_stripe_secret_key_here
STRIPE_WEBHOOK_SECRET=your_stripe_webhook_secret_here

# Application Configuration
NEXT_PUBLIC_APP_URL=http://localhost:3000
NODE_ENV=development

# Database (if using local PostgreSQL)
DATABASE_URL=postgresql://postgres:postgres@localhost:5432/legally_legit_dev
"@
        
        Set-Content -Path $envFile -Value $envContent
        Write-Success "Created $envFile with template values"
        
        Write-Warning "Please edit $envFile and add your actual API keys"
    }
}

# Test database connection
function Test-DatabaseConnection {
    Write-Step "Testing database connection"
    
    try {
        Write-Info "Running database connection test..."
        npm run db:test 2>$null
        
        if ($LASTEXITCODE -eq 0) {
            Write-Success "Database connection successful"
        }
        else {
            Write-Warning "Database connection failed - please check your Supabase credentials"
        }
    }
    catch {
        Write-Warning "Database test script not found - skipping"
    }
}

# Main execution
function Main {
    Write-Info "Starting Legally Legit AI Windows Setup"
    Write-Info "This script will set up your development environment"
    Write-Host ""
    
    # Check if running as admin
    if (-not (Test-Administrator)) {
        Write-Warning "Not running as Administrator. Some installations may require elevation."
        $continue = Read-Host "Continue anyway? (Y/n)"
        if ($continue -eq 'n') {
            Write-Info "Please run PowerShell as Administrator and try again"
            exit 0
        }
    }
    
    try {
        # Install prerequisites
        Install-Chocolatey
        Install-NodeJS
        Install-Git
        Install-VSCode
        
        # Setup project
        Setup-Repository
        Install-Dependencies
        Setup-Environment
        Test-DatabaseConnection
        
        Write-Host ""
        Write-Success "Setup completed successfully! 🎉"
        Write-Host ""
        Write-Info "Next steps:"
        Write-Host "1. Edit .env.local with your API keys" -ForegroundColor Yellow
        Write-Host "2. Run 'npm run dev' to start the development server" -ForegroundColor Yellow
        Write-Host "3. Open http://localhost:3000 in your browser" -ForegroundColor Yellow
        Write-Host ""
        Write-Info "For more information, see docs/Windows-Quick-Start.md"
        
    }
    catch {
        Write-Error "Setup failed: $_"
        exit 1
    }
}

# Run the main function
Main
