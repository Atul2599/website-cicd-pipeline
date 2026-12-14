
#!/bin/bash
set -euo pipefail

echo "Starting AfterInstall process..."

# Verify website file
test -f /var/www/html/index.html

# Enable and start Apache
systemctl enable httpd
systemctl restart httpd

# Verify Apache service
systemctl is-active --quiet httpd

# Verify website response
curl --fail --silent --show-error \
    --max-time 10 \
    http://localhost/index.html >/dev/null

echo "AfterInstall completed successfully."
