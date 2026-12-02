#!/usr/bin/env bash
# Verify, on the GX10, that outbound traffic is blocked for the engine user AND the model-server user.
# UNTESTED on the GX10 (UNKNOWN). Run as root after downloading the model and adding the nftables rule
# from OPERATIONS.md. Exit code 0 only if every check passes.
set -u
ENGINE_USER=${ENGINE_USER:-cpe}
MODEL_USER=${MODEL_USER:-ollama}
fail=0
echo "== 1. ruleset contains a drop rule for both users"
rules=$(nft list ruleset 2>/dev/null) || { echo "nft not available"; exit 2; }
for u in "$ENGINE_USER" "$MODEL_USER"; do
  echo "$rules" | grep -Eq "skuid.*($u|\{[^}]*$u[^}]*\}).*drop" && echo "  ok: drop rule mentions $u" || { echo "  MISSING drop rule for $u"; fail=1; }
done
echo "== 2. the model server really runs as $MODEL_USER"
ps -o user=,cmd= -C ollama -C vllm 2>/dev/null | sed 's/^/  /'
ps -o user= -C ollama -C vllm 2>/dev/null | grep -vqx "$MODEL_USER" && { echo "  a model process runs as another user"; fail=1; }
echo "== 3. outbound attempts as each user must fail (TCP 443, UDP DNS, HTTPS by name)"
for u in "$ENGINE_USER" "$MODEL_USER"; do
  sudo -u "$u" timeout 6 bash -c 'exec 3<>/dev/tcp/1.1.1.1/443' 2>/dev/null && { echo "  $u: TCP 1.1.1.1:443 REACHABLE"; fail=1; } || echo "  ok: $u TCP blocked"
  sudo -u "$u" timeout 6 dig +time=3 +tries=1 @8.8.8.8 example.com >/dev/null 2>&1 && { echo "  $u: UDP DNS REACHABLE"; fail=1; } || echo "  ok: $u UDP DNS blocked"
  sudo -u "$u" timeout 8 curl -s -m 6 https://example.com >/dev/null 2>&1 && { echo "  $u: HTTPS REACHABLE"; fail=1; } || echo "  ok: $u HTTPS blocked"
done
echo "== 4. loopback still works for the engine user (model endpoint)"
sudo -u "$ENGINE_USER" timeout 6 curl -s -m 5 http://127.0.0.1:11434/v1/models >/dev/null && echo "  ok: local endpoint reachable" || { echo "  local endpoint NOT reachable"; fail=1; }
echo "== 5. open connections of the model server (diagnostic only)"
ss -tnp 2>/dev/null | grep -Ei "ollama|vllm" | sed 's/^/  /'
[ $fail -eq 0 ] && echo "ALL CHECKS PASSED" || echo "SOME CHECKS FAILED"
exit $fail
