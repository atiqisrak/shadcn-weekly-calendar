# Deployment Guide for Weekly Calendar Component

This guide explains how to publish and deploy your `weekly-calendar` component so users can install it with `npx shadcn add weekly-calendar`.

## Prerequisites

1. **npm account**: Create an account at [npmjs.com](https://npmjs.com)
2. **GitHub repository**: Host your code on GitHub
3. **Hosting service**: Deploy the registry (Vercel, Netlify, etc.)

## Step 1: Publish to npm

1. **Login to npm**:

   ```bash
   npm login
   ```

2. **Build the registry**:

   ```bash
   npm run build:registry
   ```

3. **Publish the package**:
   ```bash
   npm publish
   ```

## Step 2: Deploy Registry to Hosting Service

### Option A: Vercel (Recommended)

1. **Create a Vercel account** at [vercel.com](https://vercel.com)

2. **Connect your GitHub repository**

3. **Deploy**: Vercel will automatically deploy your `public/` directory

4. **Your registry URL will be**: `https://your-project.vercel.app/weekly-calendar.json`

### Option B: Netlify

1. **Create a Netlify account** at [netlify.com](https://netlify.com)

2. **Deploy from GitHub** and set publish directory to `public`

3. **Your registry URL will be**: `https://your-project.netlify.app/weekly-calendar.json`

### Option C: GitHub Pages

1. **Enable GitHub Pages** in your repository settings

2. **Set source to `public/` folder**

3. **Your registry URL will be**: `https://yourusername.github.io/your-repo-name/weekly-calendar.json`

## Step 3: Create Custom shadcn Registry

After deploying, users can install your component in two ways:

### Method 1: Direct URL

```bash
npx shadcn add https://your-domain.com/weekly-calendar.json
```

### Method 2: Custom Registry (Advanced)

Create a `components.json` in your project root:

```json
{
  "name": "weekly-calendar-registry",
  "url": "https://your-domain.com",
  "style": "default",
  "rsc": true,
  "tsx": true,
  "tailwind": {
    "config": "tailwind.config.js",
    "css": "app/globals.css",
    "baseColor": "slate",
    "cssVariables": true,
    "prefix": ""
  },
  "aliases": {
    "components": "@/components",
    "utils": "@/lib/utils"
  },
  "iconLibrary": "lucide-react"
}
```

Then users can add your registry and install:

```bash
npx shadcn add registry https://your-domain.com
npx shadcn add weekly-calendar
```

## Step 4: Update Documentation

Update your README.md with:

1. **Installation instructions**
2. **Live registry URL**
3. **Usage examples**
4. **API documentation**

## Example Registry URLs

Once deployed, your component will be available at:

- `https://your-domain.com/weekly-calendar.json`

And users can install it with:

```bash
npx shadcn add https://your-domain.com/weekly-calendar.json
```

## Automatic Dependency Installation

The registry automatically handles:

- ✅ Installing `lucide-react`
- ✅ Adding shadcn/ui components: `avatar`, `button`, `hover-card`, `scroll-area`
- ✅ Placing the component in `components/ui/weekly-calendar.tsx`
- ✅ Ensuring proper imports and dependencies

## Testing Your Component

After publishing, test the installation in a new shadcn project:

1. **Create a new Next.js project**:

   ```bash
   npx create-next-app@latest my-test-app
   cd my-test-app
   ```

2. **Initialize shadcn/ui**:

   ```bash
   npx shadcn@latest init
   ```

3. **Install your component**:

   ```bash
   npx shadcn add https://your-domain.com/weekly-calendar.json
   ```

4. **Use the component**:

   ```tsx
   import { WeeklyCalendar } from "@/components/ui/weekly-calendar";

   // Use the component in your app
   ```

## Maintenance

- **Update the component**: Modify `components/ui/weekly-calendar.tsx`
- **Rebuild registry**: Run `npm run build:registry`
- **Redeploy**: Push changes to trigger automatic deployment
- **Update npm**: Run `npm version patch && npm publish` for version updates
