# Vercel Deployment Guide

This guide will help you deploy the FreshCart e-commerce platform to Vercel.

## Prerequisites

1. **Vercel Account**: Sign up at [vercel.com](https://vercel.com)
2. **GitHub Account**: Push your code to GitHub (Vercel integrates with GitHub)
3. **MongoDB Atlas Account**: Free tier account at [mongodb.com/atlas](https://www.mongodb.com/atlas)
4. **Razorpay Account** (Optional): For payment integration

## Step 1: Set Up MongoDB Atlas

1. Go to [MongoDB Atlas](https://www.mongodb.com/atlas) and sign up
2. Create a new cluster (Free tier is sufficient)
3. In Database Access, create a database user with read/write permissions
4. In Network Access, add IP address `0.0.0.0/0` to allow all IPs (or add Vercel's IPs)
5. Click "Connect" → "Connect your application"
6. Copy the connection string (it looks like: `mongodb+srv://<username>:<password>@<cluster>.mongodb.net/<database>?retryWrites=true&w=majority`)

## Step 2: Push Code to GitHub

```bash
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com/your-username/your-repo.git
git push -u origin main
```

## Step 3: Deploy to Vercel

### Option A: Using Vercel CLI

1. Install Vercel CLI:
```bash
npm install -g vercel
```

2. Login to Vercel:
```bash
vercel login
```

3. Deploy:
```bash
vercel
```

4. Follow the prompts to configure your project

### Option B: Using Vercel Dashboard

1. Go to [vercel.com/dashboard](https://vercel.com/dashboard)
2. Click "Add New" → "Project"
3. Import your GitHub repository
4. Vercel will automatically detect Next.js
5. Click "Deploy"

## Step 4: Configure Environment Variables in Vercel

After deploying, go to your project settings in Vercel:

1. Navigate to **Settings** → **Environment Variables**
2. Add the following variables:

| Variable | Description | Example |
|----------|-------------|---------|
| `MONGODB_URI` | MongoDB Atlas connection string | `mongodb+srv://user:pass@cluster.mongodb.net/freshcart?retryWrites=true&w=majority` |
| `JWT_SECRET` | Secret for JWT token signing | Generate a random 32-character string |
| `NEXTAUTH_SECRET` | Secret for NextAuth | Generate a random 32-character string |
| `NEXTAUTH_URL` | Your Vercel deployment URL | `https://your-project.vercel.app` |
| `RAZORPAY_KEY_ID` | Razorpay key ID (optional) | `rzp_test_xxxxx` |
| `RAZORPAY_KEY_SECRET` | Razorpay key secret (optional) | `xxxxx` |
| `CLOUDINARY_CLOUD_NAME` | Cloudinary cloud name (optional) | `your-cloud-name` |
| `CLOUDINARY_API_KEY` | Cloudinary API key (optional) | `123456789` |
| `CLOUDINARY_API_SECRET` | Cloudinary API secret (optional) | `your-secret` |

### Generating Secure Secrets

Use this command to generate secure random strings:

```bash
node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"
```

## Step 5: Redeploy

After adding environment variables:
1. Go to **Deployments** in Vercel
2. Click the three dots on the latest deployment
3. Click "Redeploy"

## Step 6: Verify Deployment

1. Visit your Vercel URL (e.g., `https://your-project.vercel.app`)
2. Test the application:
   - Navigate through pages
   - Test user registration/login
   - Add products to cart
   - Place a test order

## Troubleshooting

### MongoDB Connection Issues

If you see database connection errors:
- Verify your MongoDB Atlas IP whitelist includes `0.0.0.0/0`
- Check that your database user has the correct permissions
- Ensure the connection string is correct (replace `<password>` with actual password)

### Build Errors

If the build fails:
- Check the Vercel build logs
- Ensure all dependencies are in `package.json`
- Verify TypeScript errors are resolved

### Environment Variables Not Working

- Ensure variables are set for all environments (Development, Preview, Production)
- Redeploy after adding new variables
- Check variable names match exactly (case-sensitive)

## Production Considerations

1. **MongoDB Atlas**: Use the free tier for development, upgrade to paid for production
2. **Payment Integration**: Use test mode in Razorpay for development, switch to live for production
3. **Image Storage**: Consider using Cloudinary for production image uploads
4. **Monitoring**: Enable Vercel Analytics and error tracking
5. **Domain**: Add a custom domain in Vercel settings

## Continuous Deployment

Vercel automatically deploys when you push to GitHub:
- Push to `main` branch → Production deployment
- Push to other branches → Preview deployments

## Support

- Vercel Documentation: [vercel.com/docs](https://vercel.com/docs)
- MongoDB Atlas Documentation: [docs.atlas.mongodb.com](https://docs.atlas.mongodb.com)
- Next.js Deployment Guide: [nextjs.org/docs/deployment](https://nextjs.org/docs/deployment)
