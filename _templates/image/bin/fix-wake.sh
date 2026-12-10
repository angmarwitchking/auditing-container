#!/usr/bin/env bash
# Reapply setuptools<81 so the Wake LSP stops crashing on pkg_resources.
for base in "$HOME/.vscode-server/data/User/globalStorage" \
            "$HOME/.vscode-server-insiders/data/User/globalStorage"; do
  py="$base/ackeeblockchain.tools-for-solidity/wake-conda/bin/python"
  [ -x "$py" ] || continue
  echo "patching: $py"
  "$py" -m pip install 'setuptools<81' || { "$py" -m ensurepip --upgrade && "$py" -m pip install 'setuptools<81'; }
  "$py" -c "import pkg_resources; print('  pkg_resources OK')"
done
