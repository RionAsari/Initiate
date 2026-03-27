#!/bin/bash

echo "=========================================="
echo "Configuring Local Initia Node"
echo "=========================================="

INITIA_HOME=$HOME/.insightly

# Step 1: Fix moniker in config.toml
echo ""
echo "Step 1: Configuring node settings..."
python3 << 'PYEOF'
import re

config_file = "/home/riun/.insightly/config/config.toml"

with open(config_file, 'r') as f:
    content = f.read()

# Fix moniker
content = re.sub(
    r'moniker = "[^"]*"',
    'moniker = "insightly-validator-1"',
    content
)

with open(config_file, 'w') as f:
    f.write(content)

print("✓ Moniker configured")
PYEOF

# Step 2: Configure app.toml for API and gRPC
echo ""
echo "Step 2: Configuring REST API..."
python3 << 'PYEOF'
import re

app_file = "/home/riun/.insightly/config/app.toml"

with open(app_file, 'r') as f:
    lines = f.readlines()

updated_lines = []
in_api_section = False
in_grpc_section = False
enable_api_seen = False
enable_grpc_seen = False

for i, line in enumerate(lines):
    if '[api]' in line:
        in_api_section = True
        in_grpc_section = False
        updated_lines.append(line)
    elif '[grpc]' in line:
        in_grpc_section = True
        in_api_section = False
        updated_lines.append(line)
    elif line.strip().startswith('[') and '[' in line and ']' in line:
        in_api_section = False
        in_grpc_section = False
        updated_lines.append(line)
    elif in_api_section:
        if 'enable =' in line and not enable_api_seen:
            updated_lines.append('enable = true\n')
            enable_api_seen = True
        elif 'address =' in line and 'api' in ''.join(lines[max(0,i-5):i]):
            updated_lines.append('address = "tcp://127.0.0.1:1317"\n')
        elif not (enable_api_seen and 'enable' in line) and 'address' not in line:
            updated_lines.append(line)
        elif 'enable' not in line and 'address' not in line:
            updated_lines.append(line)
    elif in_grpc_section:
        if 'enable =' in line and not enable_grpc_seen:
            updated_lines.append('enable = true\n')
            enable_grpc_seen = True
        elif 'address =' in line and 'grpc' in ''.join(lines[max(0,i-5):i]):
            updated_lines.append('address = "0.0.0.0:9090"\n')
        elif not (enable_grpc_seen and 'enable' in line) and 'address' not in line:
            updated_lines.append(line)
        elif 'enable' not in line and 'address' not in line:
            updated_lines.append(line)
    else:
        updated_lines.append(line)

with open(app_file, 'w') as f:
    f.writelines(updated_lines)

print("✓ REST API and gRPC configured")
PYEOF

# Step 3: Verify configuration
echo ""
echo "Step 3: Verifying configuration..."
echo ""
echo "RPC Configuration:"
grep -A 5 "\[rpc\]" $INITIA_HOME/config/config.toml | head -6
echo ""
echo "API Configuration:"
grep -A 3 "\[api\]" $INITIA_HOME/config/app.toml | head -4
echo ""
echo "gRPC Configuration:"
grep -A 3 "\[grpc\]" $INITIA_HOME/config/app.toml | head -4

echo ""
echo "=========================================="
echo "✓ Node Configuration Complete!"
echo "=========================================="
echo ""
echo "Local Endpoints:"
echo "  RPC:   http://127.0.0.1:26657"
echo "  REST:  http://127.0.0.1:1317"
echo "  gRPC:  0.0.0.0:9090"
echo ""
echo "To start node, run:"
echo "  initiad start --home=$INITIA_HOME"
