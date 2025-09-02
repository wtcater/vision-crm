//# Vision CRM + Deal Desk — Next.js (App Router) Repo

Below is a **copy‑pasteable repo** you can drop into a new GitHub repository and deploy on **Vercel** or any Node host. It’s mobile‑first and uses a Tekion‑inspired palette (soft neutrals + sky/teal accents), Tailwind, Framer Motion, and Lucide icons. I included lightweight UI primitives (Button, Card, Input, Tabs) so you don’t have to run shadcn codegen.

---

## File Tree
```
vision-crm/
├─ app/
│  ├─ globals.css
│  ├─ layout.tsx
│  └─ page.tsx
├─ components/
│  ├─ ui/
│  │  ├─ button.tsx
│  │  ├─ card.tsx
│  │  ├─ input.tsx
│  │  └─ tabs.tsx
│  ├─ PrimaryButton.tsx
│  ├─ CardItem.tsx
│  ├─ CRMMiniApp.tsx
│  └─ DealDeskMiniApp.tsx
├─ lib/
│  └─ theme.ts
├─ public/
│  └─ favicon.ico
├─ .gitignore
├─ next.config.mjs
├─ package.json
├─ postcss.config.mjs
├─ tailwind.config.ts
└─ tsconfig.json
```

---

## `package.json`
```json
{
  "name": "vision-crm",
  "version": "1.0.0",
  "private": true,
  "scripts": {
    "dev": "next dev",
    "build": "next build",
    "start": "next start",
    "lint": "next lint"
  },
  "dependencies": {
    "framer-motion": "^11.0.0",
    "lucide-react": "^0.441.0",
    "next": "^14.2.5",
    "react": "^18.3.1",
    "react-dom": "^18.3.1"
  },
  "devDependencies": {
    "@types/node": "^20.14.2",
    "@types/react": "^18.3.3",
    "@types/react-dom": "^18.3.0",
    "autoprefixer": "^10.4.19",
    "postcss": "^8.4.39",
    "tailwindcss": "^3.4.10",
    "typescript": "^5.5.4"
  }
}
```

---

## `next.config.mjs`
```js
/** @type {import('next').NextConfig} */
const nextConfig = {
  reactStrictMode: true,
  experimental: { typedRoutes: true }
};
export default nextConfig;
```

---

## `tsconfig.json`
```json
{
  "compilerOptions": {
    "target": "ES2022",
    "lib": ["dom", "dom.iterable", "es2022"],
    "allowJs": false,
    "skipLibCheck": true,
    "strict": true,
    "noEmit": true,
    "esModuleInterop": true,
    "module": "esnext",
    "moduleResolution": "bundler",
    "resolveJsonModule": true,
    "isolatedModules": true,
    "jsx": "preserve",
    "plugins": [
      { "name": "next" }
    ],
    "baseUrl": "."
  },
  "include": ["next-env.d.ts", "**/*.ts", "**/*.tsx", ".next/types/**/*.ts"],
  "exclude": ["node_modules"]
}
```

---

## `postcss.config.mjs`
```js
export default {
  plugins: {
    tailwindcss: {},
    autoprefixer: {},
  },
}
```

---

## `tailwind.config.ts`
```ts
import type { Config } from 'tailwindcss'

const config: Config = {
  content: [
    './app/**/*.{ts,tsx}',
    './components/**/*.{ts,tsx}'
  ],
  theme: {
    extend: {
      colors: {
        brand: {
          50: '#f2f8ff',
          100: '#e6f1fe',
          200: '#cfe4fd',
          300: '#a8d0fb',
          400: '#76b6f7',
          500: '#4c9ff2',
          600: '#2f88e5',
          700: '#2470c4',
          800: '#205b9d',
          900: '#1f4d7f'
        }
      },
      borderRadius: {
        'xl': '0.9rem',
        '2xl': '1.25rem'
      }
    },
  },
  plugins: [],
}
export default config
```

---

## `app/globals.css`
```css
@tailwind base;
@tailwind components;
@tailwind utilities;

:root{ color-scheme: light; }
html, body { height: 100%; }
body { @apply bg-gradient-to-br from-slate-50 to-slate-100 text-slate-800; }

/* Tekion-inspired neutrals + soft blue accents */
.card {
  @apply rounded-2xl shadow-sm bg-white border border-slate-200;
}
```

---

## `lib/theme.ts`
```ts
export const palette = {
  primary: 'text-sky-600',
  primaryBg: 'bg-sky-600',
  accent: 'text-sky-700',
};
```

---

## `components/ui/button.tsx`
```tsx
import * as React from 'react';
import { cn } from './cn';

type ButtonProps = React.ButtonHTMLAttributes<HTMLButtonElement> & {
  variant?: 'primary' | 'outline' | 'ghost';
  size?: 'sm' | 'md' | 'lg';
};

export function Button({ className, variant = 'primary', size = 'md', ...props }: ButtonProps) {
  const base = 'inline-flex items-center justify-center font-medium rounded-xl transition-colors';
  const variants = {
    primary: 'bg-sky-600 text-white hover:bg-sky-700',
    outline: 'border border-slate-300 text-slate-700 bg-white hover:bg-slate-50',
    ghost: 'text-slate-700 hover:bg-slate-100'
  }[variant];
  const sizes = { sm: 'h-8 px-3', md: 'h-10 px-4', lg: 'h-12 px-6' }[size];
  return <button className={cn(base, variants, sizes, className)} {...props} />;
}
```

---

## `components/ui/card.tsx`
```tsx
import * as React from 'react';
import { cn } from './cn';

export function Card({ className, ...props }: React.HTMLAttributes<HTMLDivElement>) {
  return <div className={cn('card', className)} {...props} />;
}

export function CardContent({ className, ...props }: React.HTMLAttributes<HTMLDivElement>) {
  return <div className={cn('p-4', className)} {...props} />;
}
```

---

## `components/ui/input.tsx`
```tsx
import * as React from 'react';
import { cn } from './cn';

export function Input({ className, ...props }: React.InputHTMLAttributes<HTMLInputElement>) {
  return (
    <input
      className={cn(
        'w-full h-10 px-3 rounded-xl border border-slate-300 bg-white text-sm placeholder:text-slate-400 focus:outline-none focus:ring-2 focus:ring-sky-200',
        className
      )}
      {...props}
    />
  );
}
```

---

## `components/ui/tabs.tsx`
```tsx
'use client';
import * as React from 'react';
import { cn } from './cn';

export function Tabs({ value: controlled, defaultValue, onValueChange, children }:{
  value?: string; defaultValue?: string; onValueChange?: (v:string)=>void; children: React.ReactNode;
}){
  const [value, setValue] = React.useState(controlled ?? defaultValue ?? '');
  const api = { value, set: (v:string)=>{ setValue(v); onValueChange?.(v); } };
  return <div data-tabs-value={value} className="w-full">{React.Children.map(children,(child:any)=>React.cloneElement(child, { __tabsApi: api }))}</div>;
}

export function TabsList({ className, __tabsApi, children }:{ className?: string; __tabsApi?: any; children: React.ReactNode; }){
  return <div className={cn('grid grid-cols-2 bg-slate-200 rounded-xl p-1', className)}>{children}</div>;
}

export function TabsTrigger({ value, className, __tabsApi, children }:{ value:string; className?: string; __tabsApi?: any; children: React.ReactNode; }){
  const active = __tabsApi?.value === value;
  return (
    <button
      className={cn('rounded-lg py-2 text-sm font-medium', active ? 'bg-white shadow-sm' : 'text-slate-600', className)}
      onClick={()=>__tabsApi?.set(value)}
    >{children}</button>
  );
}

export function TabsContent({ value, __tabsApi, className, children }:{ value:string; __tabsApi?: any; className?: string; children: React.ReactNode; }){
  if (__tabsApi?.value !== value) return null;
  return <div className={cn('pt-4', className)}>{children}</div>;
}
```

---

## `components/ui/cn.ts`
```tsx
export function cn(...classes: (string | undefined | null | false)[]) {
  return classes.filter(Boolean).join(' ');
}
```

---

## `components/PrimaryButton.tsx`
```tsx
import { Button } from './ui/button';
import type { ComponentProps } from 'react';
import { LucideIcon } from 'lucide-react';

export function PrimaryButton({ children, icon: Icon, ...props }:{ children: React.ReactNode; icon?: LucideIcon; } & ComponentProps<typeof Button>){
  return (
    <Button {...props}>
      {Icon ? <Icon className="w-4 h-4 mr-2"/> : null}
      {children}
    </Button>
  );
}
```

---

## `components/CardItem.tsx`
```tsx
import { Card } from './ui/card';

export function CardItem({ title, subtitle, status }:{ title: string; subtitle?: string; status?: string; }){
  return (
    <Card className="p-3 hover:shadow-md transition cursor-pointer">
      <div className="font-medium">{title}</div>
      {subtitle ? <div className="text-sm text-slate-500">{subtitle}</div> : null}
      {status ? <div className="text-xs text-sky-600 font-medium mt-1">{status}</div> : null}
    </Card>
  );
}
```

---

## `components/CRMMiniApp.tsx`
```tsx
'use client';
import { motion } from 'framer-motion';
import { Search } from 'lucide-react';
import { Card, CardContent } from './ui/card';
import { Input } from './ui/input';
import { CardItem } from './CardItem';

export default function CRMMiniApp(){
  const customers = [
    { name: 'John Doe', email: 'john@example.com' },
    { name: 'Jane Smith', email: 'jane@example.com' },
  ];
  return (
    <Card>
      <CardContent className="space-y-4">
        <div className="flex items-center space-x-2">
          <Search className="w-4 h-4 text-slate-500"/>
          <Input placeholder="Search customers..." />
        </div>
        <motion.div initial={{opacity:0,y:10}} animate={{opacity:1,y:0}} transition={{duration:0.25}} className="grid gap-3">
          {customers.map((c,i)=> <CardItem key={i} title={c.name} subtitle={c.email}/>) }
        </motion.div>
      </CardContent>
    </Card>
  );
}
```

---

## `components/DealDeskMiniApp.tsx`
```tsx
'use client';
import { motion } from 'framer-motion';
import { FileText } from 'lucide-react';
import { Card, CardContent } from './ui/card';
import { PrimaryButton } from './PrimaryButton';
import { CardItem } from './CardItem';

export default function DealDeskMiniApp(){
  const deals = [
    { customer: 'John Doe', vehicle: '2025 Ford F-150', status: 'In Progress' },
    { customer: 'Jane Smith', vehicle: '2025 Lincoln Navigator', status: 'Pending Approval' },
  ];
  return (
    <Card>
      <CardContent className="space-y-4">
        <div className="flex items-center justify-between">
          <h2 className="text-lg font-semibold text-sky-700">Active Deals</h2>
          <PrimaryButton aria-label="Create New Quote">
            <FileText className="w-4 h-4 mr-1"/> New Quote
          </PrimaryButton>
        </div>
        <motion.div initial={{opacity:0,y:10}} animate={{opacity:1,y:0}} transition={{duration:0.25}} className="grid gap-3">
          {deals.map((d,i)=> <CardItem key={i} title={d.customer} subtitle={d.vehicle} status={d.status}/>) }
        </motion.div>
      </CardContent>
    </Card>
  );
}
```

---

## `app/layout.tsx`
```tsx
import type { Metadata } from 'next';
import './globals.css';
import { cn } from '@/components/ui/cn';

export const metadata: Metadata = {
  title: 'Vision CRM',
  description: 'Tekion-inspired mobile-first CRM + Deal Desk',
};

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="en">
      <body className={cn('min-h-screen')}>{children}</body>
    </html>
  );
}
```

---

## `app/page.tsx`
```tsx
'use client';
import { Tabs, TabsContent, TabsList, TabsTrigger } from '@/components/ui/tabs';
import { DollarSign, PlusCircle, Settings, Moon, User } from 'lucide-react';
import { PrimaryButton } from '@/components/PrimaryButton';
import CRMMiniApp from '@/components/CRMMiniApp';
import DealDeskMiniApp from '@/components/DealDeskMiniApp';

export default function Page(){
  return (
    <div className="min-h-screen">
      <header className="p-4 flex items-center justify-between shadow-sm bg-white">
        <h1 className="text-xl font-bold tracking-tight text-sky-600">Vision Platform</h1>
        <div className="flex gap-2">
          <PrimaryButton aria-label="Create New Deal">
            <PlusCircle className="w-4 h-4 mr-2"/> New Deal
          </PrimaryButton>
          <button className="border rounded-xl h-10 px-3 text-slate-700 flex items-center"><Moon className="w-4 h-4 mr-1"/>Dark</button>
          <button className="border rounded-xl h-10 px-3 text-slate-700 flex items-center"><Settings className="w-4 h-4 mr-1"/>Settings</button>
        </div>
      </header>

      <main className="p-4">
        <Tabs defaultValue="crm">
          <TabsList>
            <TabsTrigger value="crm"><User className="w-4 h-4 mr-2"/>CRM</TabsTrigger>
            <TabsTrigger value="deals"><DollarSign className="w-4 h-4 mr-2"/>Deal Desk</TabsTrigger>
          </TabsList>
          <TabsContent value="crm">
            <CRMMiniApp/>
          </TabsContent>
          <TabsContent value="deals">
            <DealDeskMiniApp/>
          </TabsContent>
        </Tabs>
      </main>
    </div>
  );
}
```

---

## `.gitignore`
```gitignore
# dependencies
/node_modules
/.pnpm-store

# production
/.next
/out

# misc
.next
.DS_Store
*.log
.env*
```

---

## Tekion‑Style Notes
- Soft neutrals for background, blue accents for primary actions, rounded‑2xl cards, minimal shadows, generous spacing.
- Mobile first: large tap targets, simple tab switcher, above‑the‑fold search.
- Extensible primitives so you can drop in more mini‑apps (Service, Inventory, Tasks) without re‑theming.

---

## Local Dev & GitHub
```bash
# 1) Create the folder and install deps
mkdir vision-crm && cd vision-crm
# Save files exactly as above.

npm install
npm run dev # http://localhost:3000

# 2) Initialize Git and push to GitHub
git init
git add .
git commit -m "feat: initial Vision CRM + Deal Desk"
# Create an empty repo at github.com/new named vision-crm, then:
git branch -M main
git remote add origin https://github.com/<YOUR-USER>/vision-crm.git
git push -u origin main
```

---

## Deploy (Vercel, zero-config)
1. Go to vercel.com/new and import your `vision-crm` repo.
2. Framework preset: **Next.js** (auto-detected). No extra build settings.
3. Deploy. You’ll get a production URL in ~1 minute.

If you prefer **self-hosting**:
```bash
npm run build
npm start # serves .next on PORT=3000
```

---

## Next Steps (Optional Enhancements)
- Add **Auth** (NextAuth or Clerk) and a simple **/api** for leads/deals.
- Persist CRM data with **Prisma + Postgres** (Neon/Supabase) and replace mock arrays.
- Add **swipe actions** on customer cards (call/text/quote) for iOS‑like ergonomics.
- Implement **dark mode** with `class="dark"` + Tailwind’s dark variants.
- Build **Service** and **Inventory** mini‑apps using the same primitives.

//  Untitled.swift
//  
//
//  Created by Ward Cater on 9/1/25.
//

