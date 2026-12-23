#!/usr/bin/env bash
set -euo pipefail
php -l app/config.php
php -l app/public/index.php
php -l app/public/health.php
echo "PHP syntax checks passed."
