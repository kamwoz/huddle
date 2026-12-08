#!/bin/bash
set -euo pipefail
mkdir -p src/routes src/jobs
cat > README.md <<'EOF'
# orders-api
Internal order API for our warehouse team. Node.js + Express + PostgreSQL. No public web pages, no customers use it directly.
EOF
cat > package.json <<'EOF'
{ "name": "orders-api", "private": true, "dependencies": { "express": "^4.19.0", "pg": "^8.11.0" } }
EOF
cat > src/routes/orders.js <<'EOF'
const router = require('express').Router();
const db = require('../db');
router.get('/', async (req, res) => res.json((await db.query('select * from orders order by created_at desc limit 100')).rows));
module.exports = router;
EOF
cat > src/jobs/README.md <<'EOF'
Jobs run from cron via `node src/jobs/<name>.js`.
EOF
