
#!/bin/bash
set -euo pipefail

echo "Starting BeforeInstall process..."

# Install Apache if not already installed
if ! rpm -q httpd >/dev/null 2>&1; then
    dnf install -y httpd
fi

# Create website directory
mkdir -p /var/www/html

echo "BeforeInstall completed successfully."
