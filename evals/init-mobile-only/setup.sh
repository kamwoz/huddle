#!/bin/bash
set -euo pipefail
mkdir -p "app/(tabs)"
cat > README.md <<'EOF'
# Habitly
Habit tracker app for iOS and Android, built with Expo. Sold as a subscription through the App Store and Google Play. There is no website.
EOF
cat > package.json <<'EOF'
{ "name": "habitly", "private": true, "main": "expo-router/entry", "dependencies": { "expo": "~52.0.0", "expo-router": "~4.0.0", "react-native": "0.76.0", "react-native-purchases": "^8.0.0" } }
EOF
cat > app.json <<'EOF'
{ "expo": { "name": "Habitly", "slug": "habitly", "ios": { "bundleIdentifier": "app.habitly" }, "android": { "package": "app.habitly" } } }
EOF
cat > "app/(tabs)/index.tsx" <<'EOF'
import { Text } from 'react-native';
export default function Today() { return <Text>Today's habits</Text>; }
EOF
