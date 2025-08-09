# 🚀 Windows Quick Start Guide - Legally Legit AI

Welcome! This guide will help you set up Legally Legit AI on your Windows computer. Don't worry if you're not technical - we'll walk through everything step by step!

## 📋 What You'll Need

Before we start, make sure you have:

- ✅ Windows 10 or Windows 11
- ✅ An internet connection
- ✅ About 15-30 minutes
- ✅ Your API keys ready (we'll show you where to find them)

## 🎯 Step 1: Open PowerShell

1. Press the **Windows key** on your keyboard
2. Type `PowerShell`
3. **Right-click** on "Windows PowerShell"
4. Click **"Run as Administrator"** (this gives the script permission to install things)
5. Click **"Yes"** when Windows asks for permission

You should see a blue window with white text that says something like:

```
PS C:\Users\YourName>
```

## 🔧 Step 2: Run the Setup Script

Copy and paste this command into PowerShell:

```powershell
# First, allow scripts to run (you only need to do this once)
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser -Force

# Download and run the setup script
Invoke-WebRequest -Uri "https://raw.githubusercontent.com/yourusername/legally-legit-ai-app-new/main/scripts/windows/quickstart.ps1" -OutFile "quickstart.ps1"
.\quickstart.ps1
```

Press **Enter** to run it.

### What the Script Does:

The script will automatically:

- ✅ Install Chocolatey (a Windows package manager)
- ✅ Install Node.js (needed to run the app)
- ✅ Install Git (for version control)
- ✅ Install Visual Studio Code (optional, for editing code)
- ✅ Download the Legally Legit AI code
- ✅ Set up all the dependencies
- ✅ Create your configuration file

## 🔑 Step 3: Add Your API Keys

After the script finishes, you need to add your API keys. The script created a file called `.env.local` for you.

### Finding Your Keys:

#### 📊 Supabase (Database)

1. Go to [supabase.com](https://supabase.com)
2. Log in to your account
3. Click on your project
4. Click **Settings** (gear icon) → **API**
5. Copy these values:
   - **Project URL** → Put in `NEXT_PUBLIC_SUPABASE_URL`
   - **anon public** key → Put in `NEXT_PUBLIC_SUPABASE_ANON_KEY`
   - **service_role** key → Put in `SUPABASE_SERVICE_ROLE_KEY`

#### 🤖 OpenAI (AI Features)

1. Go to [platform.openai.com](https://platform.openai.com)
2. Log in to your account
3. Click your profile → **View API keys**
4. Click **Create new secret key**
5. Copy the key → Put in `OPENAI_API_KEY`

#### 💳 Stripe (Payments)

1. Go to [dashboard.stripe.com](https://dashboard.stripe.com)
2. Log in to your account
3. Look for **Publishable key** → Put in `NEXT_PUBLIC_STRIPE_PUBLISHABLE_KEY`
4. Look for **Secret key** → Put in `STRIPE_SECRET_KEY`
5. For webhooks (we'll set this up later) → `STRIPE_WEBHOOK_SECRET`

### Editing the File:

1. In PowerShell, type:
   ```powershell
   notepad .env.local
   ```
2. Replace each `your_xxx_here` with your actual keys
3. Save the file (Ctrl+S)
4. Close Notepad

## 🎮 Step 4: Start the App

Now let's start your app! In PowerShell, type:

```powershell
npm run dev
```

You should see:

```
✓ Ready in 3s
○ Local:        http://localhost:3000
```

## 🌐 Step 5: Open Your App

1. Open your web browser (Chrome, Edge, Firefox, etc.)
2. Go to: `http://localhost:3000`
3. 🎉 You should see your Legally Legit AI app running!

## 🔍 Troubleshooting

### ❌ Common Issues and Fixes

| Problem                             | Solution                                                                           |
| ----------------------------------- | ---------------------------------------------------------------------------------- |
| 😵 "Script cannot be loaded"        | Run: `Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser -Force` |
| 😰 "Node is not recognized"         | Close and reopen PowerShell, then try again                                        |
| 😟 "Port 3000 is already in use"    | Another app is using that port. Run: `npm run dev -- -p 3001`                      |
| 😔 "Cannot connect to database"     | Check your Supabase keys in `.env.local`                                           |
| 😣 "npm install failed"             | Delete `node_modules` folder and run `npm install` again                           |
| 🤔 "Environment variable not found" | Make sure you saved `.env.local` after adding keys                                 |
| 😩 "Permission denied"              | Make sure you're running PowerShell as Administrator                               |
| 😤 "Chocolatey installation failed" | Check your internet connection and try again                                       |
| 😫 "Git is not installed"           | Run: `choco install git -y`                                                        |
| 😱 "Build failed"                   | Run: `npm run build` to see detailed error messages                                |

## 🛠️ Useful Commands

Here are some commands you might need:

```powershell
# Start the development server
npm run dev

# Build for production
npm run build

# Run production build locally
npm start

# Check if everything is installed
.\scripts\windows\test-quickstart.ps1

# Update dependencies
npm update

# Clear cache if things aren't working
npm cache clean --force
```

## 📚 Next Steps

Once your app is running locally:

1. **Test Everything**: Click around and make sure everything works
2. **Deploy to Production**: See our [Deployment Guide](deployment-guide.md)
3. **Set Up Stripe Webhooks**: Required for payment processing
4. **Configure Custom Domain**: Make it yours!

## 🆘 Getting Help

If you're stuck:

1. **Check the logs**: Look for red error messages in PowerShell
2. **Read the error carefully**: It usually tells you what's wrong
3. **Google the error**: Someone else has probably had the same issue
4. **Ask for help**: Contact support with:
   - The exact error message
   - What step you were on
   - What you've already tried

## 🎉 Congratulations!

You've successfully set up Legally Legit AI on Windows! Your Australian legal tech SaaS is ready for development.

### What You've Accomplished:

- ✅ Installed all required software
- ✅ Set up your development environment
- ✅ Configured your API connections
- ✅ Got the app running locally

### Remember:

- 💾 **Save your work**: Use Git to save your changes
- 🔐 **Keep keys secret**: Never share your API keys
- 📖 **Read the docs**: There's always more to learn
- 🚀 **Deploy when ready**: Use Vercel for easy deployment

---

_Made with ❤️ for Legally Legit AI - Australian Legal Tech Innovation_
