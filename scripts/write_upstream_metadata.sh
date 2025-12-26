rm -rf /tmp/SpiffWorkflow
git clone https://github.com/sartography/SpiffWorkflow.git /tmp/SpiffWorkflow
cd /tmp/SpiffWorkflow
UPSTREAM_COMMIT=6d4f8c4252fb82e609e49002543e1d05f1f83788
echo d492be2efe62d2a82713875237fde943e59c01de
cd -
rm -rf /tmp/SpiffWorkflow/.git
mkdir -p upstream/SpiffWorkflow
cp -R /tmp/SpiffWorkflow upstream

## upstream Metadata
UPSTREAM_REPO_URL="https://github.com/sartography/SpiffWorkflow"
UPSTREAM_DIR="upstream/SpiffWorkflow"
OUTPUT_FILE="upstream/UPSTREAM.md"

# Safety checks
if [ ! -d "upstream/SpiffWorkflow" ]; then
  echo "❌ Upstream directory not found: upstream/SpiffWorkflow"
  exit 1
fi

DATE=2025-12-26

cat > "upstream/UPSTREAM.md" <<EOF
# Upstream Source

Project: SpiffWorkflow  
Repository: https://github.com/sartography/SpiffWorkflow  
License: LGPL-3.0  
Mirrored commit: d492be2efe62d2a82713875237fde943e59c01de  
Mirrored on: 2025-12-26  

⚠️ This directory is a verbatim mirror of upstream and must not be modified directly.
EOF

echo "✅ Wrote upstream metadata to upstream/UPSTREAM.md"
