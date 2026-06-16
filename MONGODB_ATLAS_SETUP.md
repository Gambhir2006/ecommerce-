# MongoDB Atlas Setup Guide

This guide will help you set up MongoDB Atlas for your FreshCart deployment on Vercel.

## Step 1: Create MongoDB Atlas Account

1. Go to [MongoDB Atlas](https://www.mongodb.com/atlas)
2. Click "Start Free" or "Try Free"
3. Sign up with Google, GitHub, or email
4. Verify your email address

## Step 2: Create a Cluster

1. After logging in, click "Build a Database"
2. Choose **M0** (Free tier) - 512MB storage
3. Select a cloud provider and region closest to your users
   - Recommended: AWS, region closest to your Vercel deployment region
4. Name your cluster (e.g., `freshcart-cluster`)
5. Click "Create Cluster"
6. Wait for cluster creation (2-5 minutes)

## Step 3: Create Database User

1. Go to **Database Access** in the left sidebar
2. Click "Add New Database User"
3. Choose **Password** authentication
4. Enter username: `freshcart_admin` (or your preferred username)
5. Click "Autogenerate Secure Password" - **SAVE THIS PASSWORD**
6. Database User Privileges: Read and write to any database
7. Click "Add User"

## Step 4: Configure Network Access

1. Go to **Network Access** in the left sidebar
2. Click "Add IP Address"
3. Choose **Allow Access from Anywhere** (`0.0.0.0/0`)
   - This allows Vercel to connect from any IP
   - For production, you can add specific Vercel IPs
4. Click "Confirm"

## Step 5: Get Connection String

1. Go to **Database** in the left sidebar
2. Click "Connect" on your cluster
3. Choose "Connect your application"
4. Select **Node.js** and version **4.1 or later**
5. Copy the connection string

The connection string will look like:
```
mongodb+srv://freshcart_admin:<password>@freshcart-cluster.xxxxx.mongodb.net/?retryWrites=true&w=majority
```

## Step 6: Configure for Vercel

Replace `<password>` with your actual password and add the database name:

```
mongodb+srv://freshcart_admin:YOUR_PASSWORD@freshcart-cluster.xxxxx.mongodb.net/freshcart?retryWrites=true&w=majority
```

## Step 7: Add to Vercel Environment Variables

1. Go to your Vercel project
2. Navigate to **Settings** → **Environment Variables**
3. Add variable:
   - **Name**: `MONGODB_URI`
   - **Value**: Your connection string from Step 6
   - **Environments**: Production, Preview, Development
4. Click "Save"
5. Redeploy your Vercel application

## Step 8: Verify Connection

After redeployment:
1. Check your Vercel deployment logs
2. Try to register a new user on your deployed site
3. If successful, MongoDB is connected

## Security Best Practices

1. **Never commit passwords** to Git
2. **Use strong passwords** for database users
3. **Limit IP access** in production if possible
4. **Enable encryption at rest** (available in paid tiers)
5. **Monitor database usage** in Atlas dashboard

## Troubleshooting

### Connection Timeout
- Check IP whitelist includes `0.0.0.0/0`
- Verify cluster is running (green status in Atlas)
- Check connection string format

### Authentication Failed
- Verify username and password are correct
- Ensure user has proper permissions
- Check for special characters in password (URL encode if needed)

### Cluster Not Ready
- Wait for cluster to be fully provisioned
- Check Atlas dashboard for cluster status
- Contact MongoDB support if issues persist

## Cost Information

- **M0 Free Tier**: 512MB storage, shared RAM
- **M2 Shared Starter**: $9/month (2GB storage)
- **M5 Shared**: $60/month (5GB storage)
- **M10 Dedicated**: $57/month (10GB storage, better performance)

For production, consider M10 or higher for better performance and dedicated resources.

## Additional Resources

- [MongoDB Atlas Documentation](https://docs.atlas.mongodb.com)
- [Vercel + MongoDB Integration Guide](https://vercel.com/docs/integrations/mongodb)
- [MongoDB Security Best Practices](https://www.mongodb.com/docs/manual/administration/security-checklist/)
