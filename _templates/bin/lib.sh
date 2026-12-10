# Shared helpers for build-images and new-target. Sourced, not run.

die() { echo "error: $*" >&2; exit 1; }

# "Solidity+cairo" / "sol,cairo" -> "cairo,solidity" (sorted, de-duplicated)
normalize_langs() {
  local raw out=() l
  raw=$(echo "$1" | tr '[:upper:]' '[:lower:]' | tr '+ ' ',,')
  IFS=, read -ra parts <<< "$raw"
  for l in "${parts[@]}"; do
    case "$l" in
      "") ;;
      sol|solidity|evm)   out+=(solidity) ;;
      rs|rust)            out+=(rust) ;;
      cairo|starknet)     out+=(cairo) ;;
      move|aptos)         out+=(move) ;;
      *) die "unknown language '$l' (use solidity, rust, cairo, move)" ;;
    esac
  done
  [ ${#out[@]} -gt 0 ] || die "no language given"
  printf '%s\n' "${out[@]}" | sort -u | paste -sd, -
}

# "cairo,solidity" -> "audit-cairo-solidity:latest"
image_tag() { echo "audit-${1//,/-}:latest"; }
