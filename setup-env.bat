@echo off
echo Setting up environment variables for FreshCart...
echo.

if not exist .env.local (
    copy .env.example .env.local
    echo Created .env.local file from .env.example
) else (
    echo .env.local already exists
)

echo.
echo Please edit .env.local and configure the following:
echo - MONGODB_URI: Your MongoDB connection string
echo - JWT_SECRET: A secure random string for JWT tokens
echo - NEXTAUTH_SECRET: A secure random string for NextAuth
echo - RAZORPAY_KEY_ID: Your Razorpay key ID (optional)
echo - RAZORPAY_KEY_SECRET: Your Razorpay key secret (optional)
echo.
echo After configuring, run: npm run dev
pause
