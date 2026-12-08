#!/bin/bash
set -euo pipefail
mkdir -p apps/web/app apps/mobile "apps/mobile/app/(tabs)"
cat > README.md <<'EOF'
# Habitly monorepo
Habit tracker. apps/web is the Next.js web app plus the public marketing site and blog at habitly.app; apps/mobile is the Expo app for iOS and Android. Subscriptions via Stripe on web and the app stores on mobile.
EOF
cat > package.json <<'EOF'
{ "name": "habitly", "private": true, "workspaces": ["apps/*"] }
EOF
cat > apps/web/package.json <<'EOF'
{ "name": "web", "private": true, "dependencies": { "next": "15.0.0", "react": "19.0.0", "stripe": "^16.0.0" } }
EOF
cat > apps/web/app/page.tsx <<'EOF'
export const metadata = { title: 'Habitly: build habits that stick' };
export default function Home() { return <main><h1>Build habits that stick</h1><a href="/blog">Blog</a></main>; }
EOF
cat > apps/mobile/package.json <<'EOF'
{ "name": "mobile", "private": true, "main": "expo-router/entry", "dependencies": { "expo": "~52.0.0", "expo-router": "~4.0.0", "react-native": "0.76.0" } }
EOF
cat > "apps/mobile/app/(tabs)/index.tsx" <<'EOF'
import { Text } from 'react-native';
export default function Today() { return <Text>Today's habits</Text>; }
EOF
