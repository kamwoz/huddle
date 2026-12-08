#!/bin/bash
set -euo pipefail
mkdir -p "app/products/[id]"
cat > README.md <<'EOF'
# kawa-shop
Online shop selling coffee to consumers in Poland. Next.js App Router, Stripe checkout, Postgres via Prisma.
EOF
cat > package.json <<'EOF'
{ "name": "kawa-shop", "private": true, "dependencies": { "next": "15.0.0", "react": "19.0.0", "@prisma/client": "^5.20.0", "stripe": "^16.0.0" } }
EOF
cat > "app/products/[id]/page.tsx" <<'EOF'
import { getProduct } from '@/lib/products';
export default async function ProductPage({ params }: { params: { id: string } }) {
  const p = await getProduct(params.id);
  return (<main><h1>{p.name}</h1><p>{p.price} zł</p>{p.stock > 0 ? <button>Do koszyka</button> : <p>Brak w magazynie</p>}</main>);
}
EOF
