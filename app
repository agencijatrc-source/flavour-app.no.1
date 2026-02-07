# --- FLAVOR CLONE: create full Vite+React+TS+Tailwind project in one paste ---
$APP="flavor-clone"
mkdir $APP -Force | Out-Null
cd $APP

@'
{
  "name": "flavor-clone",
  "private": true,
  "version": "1.0.0",
  "type": "module",
  "scripts": {
    "dev": "vite",
    "build": "vite build",
    "preview": "vite preview"
  },
  "dependencies": {
    "framer-motion": "^11.0.0",
    "lucide-react": "^0.400.0",
    "react": "^18.3.1",
    "react-dom": "^18.3.1"
  },
  "devDependencies": {
    "@vitejs/plugin-react": "^4.3.0",
    "autoprefixer": "^10.4.0",
    "postcss": "^8.4.0",
    "tailwindcss": "^3.4.0",
    "typescript": "^5.5.0",
    "vite": "^5.4.0"
  }
}
'@ | Set-Content -Encoding UTF8 package.json

@'
import { defineConfig } from "vite";
import react from "@vitejs/plugin-react";

export default defineConfig({
  plugins: [react()]
  // For GitHub Pages later, set:
  // base: "/YOUR_REPO_NAME/",
});
'@ | Set-Content -Encoding UTF8 vite.config.ts

@'
{
  "compilerOptions": {
    "target": "ES2022",
    "lib": ["ES2022", "DOM", "DOM.Iterable"],
    "module": "ESNext",
    "moduleResolution": "Bundler",
    "jsx": "react-jsx",
    "strict": true,
    "skipLibCheck": true,
    "noEmit": true
  },
  "include": ["src"]
}
'@ | Set-Content -Encoding UTF8 tsconfig.json

@'
module.exports = {
  plugins: {
    tailwindcss: {},
    autoprefixer: {}
  }
};
'@ | Set-Content -Encoding UTF8 postcss.config.cjs

@'
/** @type {import('tailwindcss').Config} */
module.exports = {
  content: ["./index.html", "./src/**/*.{ts,tsx}"],
  theme: { extend: {} },
  plugins: []
};
'@ | Set-Content -Encoding UTF8 tailwind.config.cjs

@'
<!doctype html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>FLAVOR</title>
  </head>
  <body>
    <div id="root"></div>
    <script type="module" src="/src/main.tsx"></script>
  </body>
</html>
'@ | Set-Content -Encoding UTF8 index.html

mkdir src -Force | Out-Null
mkdir src\pages -Force | Out-Null

@'
@tailwind base;
@tailwind components;
@tailwind utilities;
'@ | Set-Content -Encoding UTF8 src\index.css

@'
import React from "react";
import ReactDOM from "react-dom/client";
import Index from "./pages/Index";
import "./index.css";

ReactDOM.createRoot(document.getElementById("root")!).render(
  <React.StrictMode>
    <Index />
  </React.StrictMode>
);
'@ | Set-Content -Encoding UTF8 src\main.tsx

@'
import React from "react";
import { motion } from "framer-motion";
import { ArrowRight, Sparkles, Trophy, TrendingUp, Flame, Star, Check } from "lucide-react";

type Story = {
  id: string;
  restaurantName: string;
  dishName: string;
  rating: number;
  location: string;
  isNew?: boolean;
  accent?: string;
};

type TrendingDish = {
  id: string;
  dishName: string;
  restaurant: string;
  rating: number;
  reviews: number;
  tags: string[];
  isTrending?: boolean;
  accent?: string;
};

const stories: Story[] = [
  { id: "ocean-harvest", restaurantName: "Ocean Harvest", dishName: "Signature Salmon Poke", rating: 4.8, location: "Venice, CA", isNew: true, accent: "from-emerald-400/30 to-cyan-400/30" },
  { id: "nonnas-fire", restaurantName: "Nonna's Fire", dishName: "Margherita DOC", rating: 4.9, location: "Brooklyn, NY", accent: "from-rose-400/30 to-orange-400/30" },
  { id: "le-petit-four", restaurantName: "Le Petit Four", dishName: "Butter Croissant", rating: 4.7, location: "Paris, FR", isNew: true, accent: "from-amber-300/30 to-yellow-300/30" },
  { id: "omakase-zen", restaurantName: "Omakase Zen", dishName: "Chef's Selection", rating: 5.0, location: "Tokyo, JP", accent: "from-sky-400/30 to-indigo-400/30" },
  { id: "sweet-surrender", restaurantName: "Sweet Surrender", dishName: "Lava Cake Dream", rating: 4.6, location: "London, UK", accent: "from-fuchsia-400/30 to-pink-400/30" }
];

const trendingDishes: TrendingDish[] = [
  { id: "wagyu-burger", dishName: "Truffle Wagyu Burger", restaurant: "Gourmet Grind", rating: 4.9, reviews: 1243, tags: ["Trending", "Umami", "Premium"], isTrending: true, accent: "from-purple-500/15 to-cyan-500/15" },
  { id: "neapolitan", dishName: "Neapolitan Margherita", restaurant: "Nonna's Fire", rating: 4.8, reviews: 892, tags: ["Classic", "Wood-Fired", "Authentic"], accent: "from-rose-500/15 to-amber-500/15" },
  { id: "omakase", dishName: "Omakase Experience", restaurant: "Sushi Nakazawa", rating: 5.0, reviews: 567, tags: ["Premium", "Fresh", "Chef's Choice"], isTrending: true, accent: "from-sky-500/15 to-indigo-500/15" }
];

function cn(...classes: Array<string | false | null | undefined>) {
  return classes.filter(Boolean).join(" ");
}

function Pill({ children, className }: { children: React.ReactNode; className?: string }) {
  return (
    <span className={cn("inline-flex items-center gap-2 rounded-full border border-white/10 bg-white/5 px-3 py-1 text-xs text-white/80 backdrop-blur", className)}>
      {children}
    </span>
  );
}

function GlassCard({ children, className }: { children: React.ReactNode; className?: string }) {
  return (
    <div className={cn("rounded-3xl border border-white/10 bg-white/5 backdrop-blur shadow-[0_10px_40px_rgba(0,0,0,0.25)]", className)}>
      {children}
    </div>
  );
}

function RatingStars({ value }: { value: number }) {
  const full = Math.floor(value);
  const hasHalf = value - full >= 0.5;
  return (
    <div className="flex items-center gap-1">
      {Array.from({ length: 5 }).map((_, i) => {
        const filled = i < full;
        const half = i === full && hasHalf;
        return (
          <Star
            key={i}
            className={cn(
              "h-4 w-4",
              filled ? "fill-yellow-400 text-yellow-400" : half ? "fill-yellow-400/50 text-yellow-400" : "text-white/25"
            )}
          />
        );
      })}
      <span className="ml-2 text-sm text-white/80">{value.toFixed(1)}</span>
    </div>
  );
}

function Header() {
  return (
    <header className="sticky top-0 z-50 border-b border-white/10 bg-black/40 backdrop-blur">
      <div className="mx-auto flex max-w-6xl items-center justify-between px-4 py-3">
        <div className="flex items-center gap-2">
          <div className="grid h-9 w-9 place-items-center rounded-xl bg-gradient-to-br from-orange-500 to-pink-500 text-white shadow-lg">
            <Flame className="h-5 w-5" />
          </div>
          <span className="text-lg font-bold tracking-tight text-white">FLAVOR</span>
        </div>
        <nav className="hidden items-center gap-6 md:flex">
          {["Discover", "Menus", "Quizzes", "Subscriptions"].map((t) => (
            <a key={t} href="#" className="text-sm text-white/70 hover:text-white transition">{t}</a>
          ))}
        </nav>
        <div className="flex items-center gap-2">
          <button className="hidden rounded-xl border border-white/10 bg-white/5 px-4 py-2 text-sm text-white/80 hover:bg-white/10 md:inline-flex">Sign in</button>
          <button className="rounded-xl bg-white px-4 py-2 text-sm font-semibold text-black hover:opacity-90">Get Started</button>
        </div>
      </div>
    </header>
  );
}

function HeroSection() {
  return (
    <section className="relative overflow-hidden">
      <div className="pointer-events-none absolute -top-24 left-1/2 h-[520px] w-[520px] -translate-x-1/2 rounded-full bg-gradient-to-br from-orange-500/25 to-pink-500/25 blur-3xl" />
      <div className="pointer-events-none absolute -bottom-40 right-[-120px] h-[520px] w-[520px] rounded-full bg-gradient-to-br from-sky-500/20 to-indigo-500/20 blur-3xl" />

      <div className="mx-auto max-w-6xl px-4 py-16 md:py-20">
        <motion.div initial={{ opacity: 0, y: 18 }} animate={{ opacity: 1, y: 0 }} transition={{ duration: 0.6 }} className="grid gap-10 md:grid-cols-2 md:items-center">
          <div>
            <div className="mb-4 flex flex-wrap gap-2">
              <Pill><Sparkles className="h-4 w-4 text-orange-300" /> Swipeable dish stories</Pill>
              <Pill>Rate dishes, not just places</Pill>
              <Pill>Quizzes + Taste DNA</Pill>
            </div>

            <h1 className="text-4xl font-black leading-tight tracking-tight text-white md:text-6xl">
              Discover food like a <span className="bg-gradient-to-r from-orange-400 to-pink-400 bg-clip-text text-transparent">game</span>.
            </h1>

            <p className="mt-4 max-w-xl text-base text-white/70 md:text-lg">
              FLAVOR blends reviews, menus, quizzes, polls, and community questions into a cinematic, addictive experience.
              Build your Taste DNA, keep streaks, and never order the wrong thing again.
            </p>

            <div className="mt-8 flex flex-col gap-3 sm:flex-row sm:items-center">
              <button className="inline-flex h-12 items-center justify-center gap-2 rounded-2xl bg-white px-6 text-sm font-semibold text-black hover:opacity-90">
                Start free <ArrowRight className="h-4 w-4" />
              </button>
              <button className="inline-flex h-12 items-center justify-center gap-2 rounded-2xl border border-white/10 bg-white/5 px-6 text-sm font-semibold text-white/80 hover:bg-white/10">
                Watch demo <Sparkles className="h-4 w-4" />
              </button>
            </div>

            <div className="mt-6 flex flex-wrap gap-3 text-xs text-white/60">
              <span>✅ Dish-based ratings</span>
              <span>✅ Menus + bookmarks</span>
              <span>✅ Quizzes + rewards</span>
              <span>✅ 3 subscription tiers</span>
            </div>
          </div>

          <GlassCard className="p-6">
            <div className="flex items-start justify-between gap-3">
              <div>
                <div className="text-sm font-semibold text-white">Your Taste DNA</div>
                <div className="mt-1 text-xs text-white/60">Hook: profile evolves with every rating</div>
              </div>
              <Pill className="border-orange-400/20 bg-orange-400/10 text-orange-200">streak + rewards</Pill>
            </div>

            <div className="mt-5 grid grid-cols-2 gap-3">
              {[
                ["Umami", 78],
                ["Spicy", 62],
                ["Sweet", 44],
                ["Crunch", 70]
              ].map(([label, val]) => (
                <div key={String(label)} className="rounded-2xl border border-white/10 bg-white/5 p-4">
                  <div className="text-sm font-semibold text-white">{label}</div>
                  <div className="mt-2 h-2 w-full rounded-full bg-white/10">
                    <div className="h-2 rounded-full bg-gradient-to-r from-orange-400 to-pink-400" style={{ width: `${val}%` }} />
                  </div>
                  <div className="mt-2 text-xs text-white/60">{val}%</div>
                </div>
              ))}
            </div>

            <div className="mt-5 rounded-2xl border border-white/10 bg-gradient-to-br from-white/5 to-white/0 p-4">
              <div className="text-sm font-semibold text-white">Next quiz unlock</div>
              <div className="mt-1 text-xs text-white/60">“Which ramen profile are you?”</div>
              <button className="mt-3 inline-flex items-center gap-2 rounded-xl bg-white px-4 py-2 text-xs font-semibold text-black hover:opacity-90">
                Take quiz <ArrowRight className="h-4 w-4" />
              </button>
            </div>
          </GlassCard>
        </motion.div>
      </div>
    </section>
  );
}

function StoryCard(story: Story) {
  return (
    <GlassCard className="w-[260px] shrink-0 overflow-hidden">
      <div className={cn("relative h-40 bg-gradient-to-br", story.accent || "from-white/10 to-white/0")}>
        <div className="absolute inset-0 opacity-60 [background:radial-gradient(circle_at_30%_20%,rgba(255,255,255,0.18),transparent_55%)]" />
        <div className="absolute bottom-3 left-3 right-3">
          <div className="flex items-center justify-between">
            <Pill className="text-white/90"><Sparkles className="h-4 w-4 text-orange-300" /> Story</Pill>
            {story.isNew && <Pill className="border-emerald-400/20 bg-emerald-400/10 text-emerald-200">NEW</Pill>}
          </div>
        </div>
      </div>

      <div className="p-4">
        <div className="text-sm font-semibold text-white">{story.restaurantName}</div>
        <div className="mt-1 text-base font-bold text-white">{story.dishName}</div>
        <div className="mt-2 flex items-center justify-between">
          <RatingStars value={story.rating} />
          <span className="text-xs text-white/60">{story.location}</span>
        </div>

        <button className="mt-4 inline-flex w-full items-center justify-center gap-2 rounded-2xl bg-white/10 px-4 py-2 text-sm font-semibold text-white hover:bg-white/15">
          Open story <ArrowRight className="h-4 w-4" />
        </button>
      </div>
    </GlassCard>
  );
}

function DishRatingCard(dish: TrendingDish) {
  return (
    <GlassCard className="p-5">
      <div className="flex items-start gap-4">
        <div className={cn("h-16 w-16 shrink-0 rounded-2xl border border-white/10 bg-gradient-to-br", dish.accent || "from-white/10 to-white/0")} />
        <div className="min-w-0 flex-1">
          <div className="flex items-center justify-between gap-3">
            <div className="min-w-0">
              <div className="truncate text-lg font-bold text-white">{dish.dishName}</div>
              <div className="truncate text-sm text-white/60">{dish.restaurant}</div>
            </div>
            {dish.isTrending && (
              <Pill className="border-orange-400/20 bg-orange-400/10 text-orange-200">
                <TrendingUp className="h-4 w-4" /> Trending
              </Pill>
            )}
          </div>

          <div className="mt-3 flex flex-wrap items-center gap-3">
            <RatingStars value={dish.rating} />
            <span className="text-xs text-white/60">{dish.reviews.toLocaleString()} reviews</span>
          </div>

          <div className="mt-3 flex flex-wrap gap-2">
            {dish.tags.map((t) => (
              <Pill key={t} className="text-white/75">{t}</Pill>
            ))}
          </div>

          <div className="mt-4 flex flex-col gap-2 sm:flex-row">
            <button className="inline-flex h-10 flex-1 items-center justify-center rounded-xl bg-white px-4 text-sm font-semibold text-black hover:opacity-90">
              Rate this dish
            </button>
            <button className="inline-flex h-10 flex-1 items-center justify-center rounded-xl border border-white/10 bg-white/5 px-4 text-sm font-semibold text-white/80 hover:bg-white/10">
              View menu
            </button>
          </div>
        </div>
      </div>
    </GlassCard>
  );
}

function TasteDNACard() {
  const chips = [
    { label: "Umami", v: 78 },
    { label: "Spicy", v: 62 },
    { label: "Acid", v: 40 },
    { label: "Crunch", v: 70 }
  ];
  return (
    <GlassCard className="p-6">
      <div className="flex items-center justify-between">
        <div>
          <div className="text-lg font-bold text-white">Taste DNA</div>
          <div className="text-xs text-white/60">Hook: personalized feed + “taste twin” matches</div>
        </div>
        <div className="grid h-10 w-10 place-items-center rounded-xl bg-gradient-to-br from-orange-500 to-pink-500 text-white">
          <Sparkles className="h-5 w-5" />
        </div>
      </div>

      <div className="mt-5 space-y-3">
        {chips.map((c) => (
          <div key={c.label} className="rounded-2xl bg-white/5 p-3">
            <div className="flex items-center justify-between">
              <span className="text-sm font-semibold text-white">{c.label}</span>
              <span className="text-xs text-white/60">{c.v}%</span>
            </div>
            <div className="mt-2 h-2 w-full rounded-full bg-white/10">
              <div className="h-2 rounded-full bg-gradient-to-r from-orange-400 to-pink-400" style={{ width: `${c.v}%` }} />
            </div>
          </div>
        ))}
      </div>

      <button className="mt-5 inline-flex w-full items-center justify-center gap-2 rounded-2xl bg-white/10 px-4 py-2 text-sm font-semibold text-white hover:bg-white/15">
        Find my taste twin <ArrowRight className="h-4 w-4" />
      </button>
    </GlassCard>
  );
}

function StreakCard({ currentStreak, longestStreak, weeklyProgress }: { currentStreak: number; longestStreak: number; weeklyProgress: boolean[] }) {
  return (
    <GlassCard className="p-6">
      <div className="flex items-center justify-between">
        <div>
          <div className="text-lg font-bold text-white">Streak</div>
          <div className="text-xs text-white/60">Hook: daily action → rewards → retention</div>
        </div>
        <div className="grid h-10 w-10 place-items-center rounded-xl bg-gradient-to-br from-amber-500 to-orange-500 text-white">
          <Flame className="h-5 w-5" />
        </div>
      </div>

      <div className="mt-5 grid grid-cols-2 gap-3">
        <div className="rounded-2xl bg-white/5 p-4">
          <div className="text-xs text-white/60">Current</div>
          <div className="mt-1 text-2xl font-black text-white">{currentStreak}d</div>
        </div>
        <div className="rounded-2xl bg-white/5 p-4">
          <div className="text-xs text-white/60">Best</div>
          <div className="mt-1 text-2xl font-black text-white">{longestStreak}d</div>
        </div>
      </div>

      <div className="mt-2 grid grid-cols-7 gap-2">
        {weeklyProgress.map((done, i) => (
          <div key={i} className={cn("h-8 rounded-xl border border-white/10 grid place-items-center", done ? "bg-gradient-to-br from-orange-500/30 to-pink-500/30" : "bg-white/5")}>
            {done ? <Check className="h-4 w-4 text-white" /> : null}
          </div>
        ))}
      </div>
    </GlassCard>
  );
}

function QuickPoll() {
  const options = ["Spicy > Sweet", "Sweet > Spicy", "Depends on mood", "No preference"];
  return (
    <GlassCard className="p-6">
      <div className="flex items-start justify-between gap-3">
        <div>
          <div className="text-lg font-bold text-white">Quick Poll</div>
          <div className="text-xs text-white/60">Hook: community interaction + dopamine loop</div>
        </div>
        <div className="grid h-10 w-10 place-items-center rounded-xl bg-gradient-to-br from-sky-500 to-indigo-500 text-white">
          <Trophy className="h-5 w-5" />
        </div>
      </div>

      <div className="mt-3 grid gap-2">
        {options.map((o) => (
          <button key={o} className="rounded-2xl border border-white/10 bg-white/5 px-4 py-3 text-left text-sm text-white/80 hover:bg-white/10 transition">{o}</button>
        ))}
      </div>
    </GlassCard>
  );
}

export default function Index() {
  return (
    <div className="min-h-screen bg-[#07070A] text-white">
      <Header />
      <main>
        <HeroSection />

        <section className="py-14">
          <div className="mx-auto max-w-6xl px-4">
            <div className="mb-7 flex items-end justify-between gap-4">
              <div>
                <motion.h2 initial={{ opacity: 0, y: 14 }} whileInView={{ opacity: 1, y: 0 }} viewport={{ once: true }} className="text-3xl font-black tracking-tight">
                  Today’s Stories
                </motion.h2>
                <p className="mt-1 text-sm text-white/60">Swipe through what’s hot right now</p>
              </div>
            </div>

            <div className="flex gap-5 overflow-x-auto pb-2 [-ms-overflow-style:none] [scrollbar-width:none] [&::-webkit-scrollbar]:hidden">
              {stories.map((s, i) => (
                <motion.div key={s.id} initial={{ opacity: 0, x: 40 }} whileInView={{ opacity: 1, x: 0 }} viewport={{ once: true }} transition={{ delay: i * 0.06 }}>
                  <StoryCard {...s} />
                </motion.div>
              ))}
            </div>
          </div>
        </section>

        <section className="py-14">
          <div className="mx-auto max-w-6xl px-4">
            <div className="grid gap-8 lg:grid-cols-3">
              <div className="lg:col-span-2">
                <div className="mb-4 flex items-center gap-3">
                  <div className="grid h-11 w-11 place-items-center rounded-2xl bg-gradient-to-br from-orange-500 to-pink-500 text-white">
                    <TrendingUp className="h-5 w-5" />
                  </div>
                  <div>
                    <h2 className="text-2xl font-black">Trending Dishes</h2>
                    <p className="text-sm text-white/60">Hot picks from the community</p>
                  </div>
                </div>

                <div className="space-y-4">
                  {trendingDishes.map((d) => (
                    <DishRatingCard key={d.id} {...d} />
                  ))}
                </div>

                <div className="mt-8">
                  <QuickPoll />
                </div>
              </div>

              <div className="space-y-6">
                <TasteDNACard />
                <StreakCard currentStreak={7} longestStreak={14} weeklyProgress={[true, true, true, true, true, true, false]} />
              </div>
            </div>
          </div>
        </section>
      </main>
    </div>
  );
}
'@ | Set-Content -Encoding UTF8 src\pages\Index.tsx

npm install
npm run dev
