#!/bin/bash
# ─────────────────────────────────────────────────────────────────
# deploy.sh — Run this script on your EC2 instance to deploy updates
# Usage: bash deploy.sh
# ─────────────────────────────────────────────────────────────────

set -e  # Exit immediately on any error

echo "🚀 Starting deployment..."

# 1. Pull latest code from GitHub
echo "📦 Pulling latest code..."
git pull origin main

# 2. Install dependencies (skip dev deps in production)
echo "📥 Installing dependencies..."
npm ci --omit=dev

# 3. Build the Next.js app
echo "🔨 Building Next.js app..."
npm run build

# 4. Create logs directory if it doesn't exist
mkdir -p logs

# 5. Restart app with PM2 (zero-downtime reload in cluster mode)
echo "♻️  Reloading PM2 process..."
pm2 reload ecosystem.config.js --env production || pm2 start ecosystem.config.js --env production

# 6. Save PM2 process list so it survives server reboots
pm2 save

echo "✅ Deployment complete!"
echo "📊 Current PM2 status:"
pm2 status
