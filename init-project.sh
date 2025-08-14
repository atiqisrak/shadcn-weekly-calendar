#!/bin/bash

# Weekly Calendar Component Setup Script
echo "🚀 Setting up Weekly Calendar Component for shadcn/ui..."

# Install dependencies
echo "📦 Installing dependencies..."
npm install

# Build registry
echo "🔨 Building registry..."
npm run build:registry

# Verify files
echo "✅ Verifying generated files..."
if [ -f "public/weekly-calendar.json" ]; then
    echo "   ✅ Registry JSON generated successfully"
else
    echo "   ❌ Registry JSON not found"
    exit 1
fi

if [ -f "components/ui/weekly-calendar.tsx" ]; then
    echo "   ✅ Component file exists"
else
    echo "   ❌ Component file not found"
    exit 1
fi

echo ""
echo "🎉 Setup complete!"
echo ""
echo "Next steps:"
echo "1. Create a GitHub repository and push this code"
echo "2. Deploy to Vercel/Netlify (auto-deploy from GitHub)"
echo "3. Get your registry URL: https://your-domain.com/weekly-calendar.json"
echo "4. Users can install with: npx shadcn add https://your-domain.com/weekly-calendar.json"
echo ""
echo "📚 See DEPLOYMENT.md for detailed instructions"
