#!/bin/sh
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
# Pure Seeded OM-2 Pattern Discovery & OMPT01 verification suite (zero C/gcc/Python).
# Strictly read-only on Astra/0c runs; never opens /home/drakestapleton/work/omega-immortal-sealed/.

set -u

REPO="/home/drakestapleton/workspace/omega-immortal"
RUNS="/home/drakestapleton/work/omega-immortal-runs/0c"
MVO="$RUNS/meaning_vs_op"
ATLAS="$RUNS/exp/atlas/m0c_atlas_dump.tsv"
S6="$REPO/docs/evidence/m0c_step6_summary.tsv"
OBS="$REPO/docs/evidence/m0c_step6_observed.tsv"
OMC="/home/drakestapleton/omega-mv/seed/out/omc"
INSP="$HOME/.local/bin/omega-inspector"
LINT="/home/drakestapleton/workspace/omega-harness/cli/dist/receipt-lint-cli.js"
C5="/home/drakestapleton/work/omega-coder-20261211-SIDxkJhV/wsp-astra-63/frozen/A"

PIN_OMC="6ac2b1e7bd9b37f8800a0199960f9cb8170707d9fc58f51f3f00125a2d070173"
PIN_C5="063aa2377d560295fb59226ab4373ede85e0ab01c269b3e893edd1c8705d6ed1"

TMP="/tmp/test_patterns_$$"
PASS=0
FAIL=0

ok() {
  PASS=$((PASS + 1))
  printf "PASS  %s\n" "$1"
}

fail() {
  FAIL=$((FAIL + 1))
  printf "FAIL  %s\n" "$1"
}

check_sha() {
  label="$1"
  path="$2"
  want="$3"
  got=$(sha256sum "$path" 2>/dev/null | awk '{print $1}')
  if [ "$got" = "$want" ]; then
    ok "$label ($got)"
  else
    fail "$label (got=$got want=$want)"
  fi
}

flip_byte() {
  src="$1"
  dst="$2"
  off="$3"
  cp "$src" "$dst"
  b=$(od -An -tu1 -j "$off" -N 1 "$src" | tr -d ' \n')
  nb=$(( (b + 1) % 256 ))
  oct=$(printf "%03o" "$nb")
  printf "\\$oct" | dd of="$dst" bs=1 seek="$off" count=1 conv=notrunc 2>/dev/null
}

rm -rf "$TMP"
mkdir -p "$TMP" "$REPO/build"

# 1. Pre-run immutable PIN & read-only source hashes
check_sha "pre_pin_omc" "$OMC" "$PIN_OMC"
check_sha "pre_pin_c5_frozen_A" "$C5" "$PIN_C5"
PRE_C5MVO=$(sha256sum "$MVO/c5_n1229.tsv" | awk '{print $1}')
PRE_C3MVO=$(sha256sum "$MVO/c3_n3612.tsv" | awk '{print $1}')
PRE_ATLAS=$(sha256sum "$ATLAS" | awk '{print $1}')

# 2. Pure Seeded OM-2 compile & strict omega-inspector audit
if [ "$(head -n 1 "$REPO/om/pattern_miner.om")" = "om2" ]; then
  ok "om2_header_pattern_miner"
else
  fail "om2_header_pattern_miner"
fi

if timeout 60s taskset -c 0-5,9-12 "$OMC" < "$REPO/om/pattern_miner.om" > "$REPO/build/pattern_miner.tmp" 2>"$TMP/omc.err"; then
  chmod +x "$REPO/build/pattern_miner.tmp"
  mv -f "$REPO/build/pattern_miner.tmp" "$REPO/build/pattern_miner"
  ok "compile_pattern_miner"
else
  rm -f "$REPO/build/pattern_miner.tmp"
  fail "compile_pattern_miner ($(cat "$TMP/omc.err"))"
fi

if timeout 60s "$INSP" scan --strict "$REPO/om/pattern_miner.om" --json > "$TMP/pm.insp.json" 2>&1 && \
   grep -q '"verdict":"CLEAN"' "$TMP/pm.insp.json" && \
   grep -q '"reg_over":0' "$TMP/pm.insp.json" && \
   grep -q '"decl_after_fn":0' "$TMP/pm.insp.json" && \
   grep -q '"witt_xor_guard":0' "$TMP/pm.insp.json"; then
  ok "inspector_strict_clean_pattern_miner"
else
  fail "inspector_strict_clean_pattern_miner ($(cat "$TMP/pm.insp.json"))"
fi

if OMEGA_INSPECTOR_STRICT=1 sh /home/drakestapleton/workspace/omega-harness/scripts/check-omega-inspector.sh "$REPO/om/pattern_miner.om" > "$TMP/hook.out" 2>&1 && \
   grep -q "clean=1 advisory=0 blocked=0" "$TMP/hook.out"; then
  ok "check_omega_inspector_hook_zero_advisory"
else
  fail "check_omega_inspector_hook_zero_advisory ($(cat "$TMP/hook.out"))"
fi

BIN="$REPO/build/pattern_miner"

# 3. Built-in negative controls self-test
VCOUT=$(timeout 60s taskset -c 0-5,9-12 "$BIN" verify-controls 2>&1)
VCRC=$?
if [ "$VCRC" -eq 0 ] && printf "%s\n" "$VCOUT" | grep -q "VERIFY_CONTROLS_PASS	passed=6	failed=0"; then
  ok "builtin_verify_controls_6_of_6"
else
  fail "builtin_verify_controls_6_of_6 (rc=$VCRC out=$VCOUT)"
fi

# 4. Live Wave 1 open-dev mining (3-arg, without Step 6 summary)
MDEV=$(timeout 60s taskset -c 0-5,9-12 "$BIN" mine-0c "$MVO" "$ATLAS" "$TMP/patterns_dev.tsv" 2>&1)
MDEV_RC=$?
if [ "$MDEV_RC" -eq 0 ] && \
   printf "%s\n" "$MDEV" | grep -q "pat001=OPERATOR_FIRST	pat004=DETECTED	pat006=NOT_DETECTED	mae_cold=255	mae_atlas=65	mae_improve_pct=74" && \
   grep -q "^PAT-001	OPERATOR_FIRST	" "$TMP/patterns_dev.tsv" && \
   grep -q "^PAT-002	DETECTED	" "$TMP/patterns_dev.tsv" && \
   grep -q "^PAT-003	DETECTED	" "$TMP/patterns_dev.tsv" && \
   grep -q "^PAT-004	DETECTED	" "$TMP/patterns_dev.tsv" && \
   grep -q "^PAT-005	DETECTED	" "$TMP/patterns_dev.tsv" && \
   grep -q "^PAT-006	NOT_DETECTED	" "$TMP/patterns_dev.tsv" && \
   grep -q "^PAT-007	DETECTED	" "$TMP/patterns_dev.tsv" && \
   grep -q "^PAT-008	DETECTED	" "$TMP/patterns_dev.tsv" && \
   grep -q "^PAT-009	DETECTED	" "$TMP/patterns_dev.tsv"; then
  ok "live_mine_0c_open_dev_baseline"
else
  fail "live_mine_0c_open_dev_baseline (rc=$MDEV_RC out=$MDEV)"
fi

# 5. Live Wave 1 + Step 6 OMPT01 pack, grade, verify, export-tsv, check-pred
PKOUT=$(timeout 60s taskset -c 0-5,9-12 "$BIN" pack-ompt "$MVO" "$ATLAS" "$TMP/pre.ompt01" "$S6" 2>&1)
PKRC=$?
if [ "$PKRC" -eq 0 ] && printf "%s\n" "$PKOUT" | grep -q "OMPT01_PACK_OK	bytes=1568	patterns=9	edges=10"; then
  ok "ompt01_pack_under_2kib_1568B"
else
  fail "ompt01_pack_under_2kib_1568B (rc=$PKRC out=$PKOUT)"
fi

GROUT=$(timeout 60s taskset -c 0-5,9-12 "$BIN" grade-ompt "$TMP/pre.ompt01" "$OBS" "$TMP/graded.ompt01" 2>&1)
GRRC=$?
if [ "$GRRC" -eq 0 ] && printf "%s\n" "$GROUT" | grep -q "OMPT01_GRADE_OK	graded=6	confirmed=5	partial=1	refuted=0"; then
  ok "ompt01_grade_step6_5conf_1part_0ref"
else
  fail "ompt01_grade_step6_5conf_1part_0ref (rc=$GRRC out=$GROUT)"
fi

if cmp -s "$TMP/graded.ompt01" "$REPO/docs/evidence/patterns.ompt01"; then
  ok "ompt01_committed_binary_reproducible_bit_exact"
else
  fail "ompt01_committed_binary_reproducible_bit_exact"
fi

VOUT=$(timeout 60s taskset -c 0-5,9-12 "$BIN" verify-ompt "$REPO/docs/evidence/patterns.ompt01" 2>&1)
VRC=$?
if [ "$VRC" -eq 0 ] && \
   printf "%s\n" "$VOUT" | grep -q "OMPT01_VERIFY_OK	bytes=1568	patterns=9	edges=10" && \
   printf "%s\n" "$VOUT" | grep -q "id=PAT-005.*gr_code=5	gr_param=1024	pred_verdict=PRE_REGISTERED" && \
   printf "%s\n" "$VOUT" | grep -q "id=PAT-006.*gr_code=6	gr_param=1	pred_verdict=CONFIRMED	pred_milli=500	obs_milli=1000" && \
   printf "%s\n" "$VOUT" | grep -q "id=PAT-008.*pred_verdict=CONFIRMED	pred_milli=1	obs_milli=3"; then
  ok "ompt01_verify_decoded_guardrails_and_grades"
else
  fail "ompt01_verify_decoded_guardrails_and_grades (rc=$VRC)"
fi

timeout 60s taskset -c 0-5,9-12 "$BIN" export-tsv "$REPO/docs/evidence/patterns.ompt01" "$TMP/patterns_sync.tsv" >/dev/null 2>&1
if cmp -s "$TMP/patterns_sync.tsv" "$REPO/docs/evidence/patterns.tsv"; then
  ok "patterns_tsv_synced_bit_exact_with_ompt01"
else
  fail "patterns_tsv_synced_bit_exact_with_ompt01"
fi

CPOUT=$(timeout 60s taskset -c 0-5,9-12 "$BIN" check-pred "$REPO/docs/evidence/patterns.tsv" "$OBS" 2>&1)
CPRC=$?
if [ "$CPRC" -eq 0 ] && printf "%s\n" "$CPOUT" | grep -q "CHECK_PRED_SUMMARY	graded=6	confirmed=5	partial=1	refuted=0	ungraded=3"; then
  ok "check_pred_step6_summary_exact"
else
  fail "check_pred_step6_summary_exact (rc=$CPRC out=$CPOUT)"
fi

# 6. Self-verifying Pure-OM-2 native data module export (om/patterns_data.om) + bit-exact parity
timeout 60s taskset -c 0-5,9-12 "$BIN" export-om "$REPO/docs/evidence/patterns.ompt01" "$TMP/patterns_data.om" >/dev/null 2>&1
if cmp -s "$TMP/patterns_data.om" "$REPO/om/patterns_data.om"; then
  ok "export_om_reproducible_bit_exact"
else
  fail "export_om_reproducible_bit_exact"
fi

if timeout 60s "$INSP" scan --strict "$REPO/om/patterns_data.om" --json > "$TMP/pd.insp.json" 2>&1 && \
   grep -q '"verdict":"CLEAN"' "$TMP/pd.insp.json" && \
   grep -q '"reg_over":0' "$TMP/pd.insp.json" && \
   grep -q '"spill_regs":0' "$TMP/pd.insp.json" && \
   grep -q '"witt_xor_guard":0' "$TMP/pd.insp.json"; then
  ok "inspector_strict_clean_patterns_data_om"
else
  fail "inspector_strict_clean_patterns_data_om ($(cat "$TMP/pd.insp.json"))"
fi

if timeout 60s taskset -c 0-5,9-12 "$OMC" < "$REPO/om/patterns_data.om" > "$REPO/build/patterns_data.tmp" 2>"$TMP/pd.err"; then
  chmod +x "$REPO/build/patterns_data.tmp"
  mv -f "$REPO/build/patterns_data.tmp" "$REPO/build/patterns_data"
  ok "compile_patterns_data_om"
else
  rm -f "$REPO/build/patterns_data.tmp"
  fail "compile_patterns_data_om ($(cat "$TMP/pd.err"))"
fi

OMPT_SHA=$(sha256sum "$REPO/docs/evidence/patterns.ompt01" | awk '{print $1}')
PDOUT=$(timeout 60s taskset -c 0-5,9-12 "$REPO/build/patterns_data" 2>&1)
PDRC=$?
if [ "$PDRC" -eq 0 ] && \
   printf "%s\n" "$PDOUT" | grep -q "OMPT01_DATA_SELF_VERIFY PASS n_patterns=9 n_edges=10 total_bytes=1568 gr5_param=1024 gr6_param=1" && \
   printf "%s\n" "$PDOUT" | grep -q "file_sha256=$OMPT_SHA"; then
  ok "patterns_data_self_verify_bit_exact_sha256"
else
  fail "patterns_data_self_verify_bit_exact_sha256 (rc=$PDRC out=$PDOUT want=$OMPT_SHA)"
fi

# Negative control on exported .om: flip 1 hex digit in word 10 -> ompt_self_verify MUST fail closed (rc=65)
sed 's/put ompt_words 10 ulong 0x\(.\)/put ompt_words 10 ulong 0xf/' "$REPO/om/patterns_data.om" > "$TMP/tampered_data.om"
if cmp -s "$TMP/tampered_data.om" "$REPO/om/patterns_data.om"; then
  sed 's/put ompt_words 10 ulong 0x\(.\)/put ompt_words 10 ulong 0x0/' "$REPO/om/patterns_data.om" > "$TMP/tampered_data.om"
fi
if timeout 60s taskset -c 0-5,9-12 "$OMC" < "$TMP/tampered_data.om" > "$TMP/tampered_data" 2>/dev/null; then
  chmod +x "$TMP/tampered_data"
  timeout 60s taskset -c 0-5,9-12 "$TMP/tampered_data" >/dev/null 2>&1
  TDRC=$?
  if [ "$TDRC" -eq 65 ]; then
    ok "neg_ctrl_patterns_data_om_1bit_tamper_rejected_rc65"
  else
    fail "neg_ctrl_patterns_data_om_1bit_tamper_rejected_rc65 (rc=$TDRC)"
  fi
else
  fail "neg_ctrl_patterns_data_om_1bit_tamper_compile"
fi

# 7. File-level Negative Controls
# NC1: Synthetic meaning-clustered TSV flips PAT-001 -> MEANING_FIRST and PAT-007 -> NOT_DETECTED
mkdir -p "$TMP/mvo_meaning"
cat > "$TMP/mvo_meaning/synth_meaning.tsv" << 'EOF'
MEANING_VS_OP_PROBE	ckpt=C5	neuron=9999
idx	arm	var	mask	top_tok	m_native	m_patched	patch_delta	n_pre_relu	n_act	native_n_act
0	1	0	623	482	10.000	18.000	8.000	8.400	8.400	0.000
1	2	0	623	482	9.500	17.500	8.000	8.100	8.100	0.000
2	3	2	623	297	-5.000	-5.000	0.000	-0.500	0.000	0.000
LAYER_COSINE	depth	cos_a1_a2_meaning	cos_a2_a3_op	cos_a1_a3_diff	cos_phrase	cos_swap	layer_regime
9	0.910	0.660	0.620	0.930	0.940	MEANING_CLUSTER
19	0.920	0.640	0.610	0.940	0.950	MEANING_CLUSTER
CLASSIFICATION	ckpt=C5	neuron_regime=SEMANTIC_REPRESENTATION	layer_split=NO	phrase_shift_milli=100	swap_shift_milli=100
EOF
timeout 60s taskset -c 0-5,9-12 "$BIN" mine-0c "$TMP/mvo_meaning" "$ATLAS" "$TMP/out_meaning.tsv" >/dev/null 2>&1
if grep -q "^PAT-001	MEANING_FIRST	MEANING_CLUSTERED_INVARIANT	" "$TMP/out_meaning.tsv" && \
   grep -q "^PAT-007	NOT_DETECTED	" "$TMP/out_meaning.tsv"; then
  ok "neg_ctrl_synthetic_meaning_tsv_flips_pat001_and_pat007"
else
  fail "neg_ctrl_synthetic_meaning_tsv_flips_pat001_and_pat007 ($(cat "$TMP/out_meaning.tsv"))"
fi

# NC2: Flat/zero atlas fails PAT-002..PAT-005 and PAT-008
cat > "$TMP/flat_atlas.tsv" << 'EOF'
run_id	step	outcome	ckpt	d1_pos	d2_dest	d3_sh	d4_red	d5_ctx	d6_dep	d7_rec	pred_cold	pred_atlas	flips	gains	label
1	2	1	5	0	0	0	0	0	0	0	0	0	0	0	flat_1
2	2	1	5	0	0	0	0	0	0	0	0	0	0	0	flat_2
3	2	1	5	0	0	0	0	0	0	0	0	0	0	0	flat_3
4	2	1	5	0	0	0	0	0	0	0	0	0	0	0	flat_4
5	3	1	5	0	0	0	0	0	0	0	0	0	0	0	flat_5
6	4	1	5	0	0	0	0	0	0	0	0	0	0	0	flat_6
7	4	1	5	0	0	0	0	0	0	0	0	0	0	0	flat_7
8	5	1	5	0	0	0	0	0	0	0	0	0	0	0	flat_8
EOF
timeout 60s taskset -c 0-5,9-12 "$BIN" mine-0c "$MVO" "$TMP/flat_atlas.tsv" "$TMP/out_flat.tsv" >/dev/null 2>&1
if grep -q "^PAT-002	NOT_DETECTED	" "$TMP/out_flat.tsv" && \
   grep -q "^PAT-003	NOT_DETECTED	" "$TMP/out_flat.tsv" && \
   grep -q "^PAT-004	NOT_DETECTED	" "$TMP/out_flat.tsv" && \
   grep -q "^PAT-005	NOT_DETECTED	" "$TMP/out_flat.tsv" && \
   grep -q "^PAT-008	NOT_DETECTED	" "$TMP/out_flat.tsv"; then
  ok "neg_ctrl_flat_zero_atlas_fails_pat002_to_pat005_and_pat008"
else
  fail "neg_ctrl_flat_zero_atlas_fails_pat002_to_pat005_and_pat008"
fi

# NC3: Clean Step 6 table without Arm3 collapse fails PAT-006
cat > "$TMP/clean_s6.tsv" << 'EOF'
checkpoint	total_pass	m1_arm1	m1_arm2	arm3_xor	m2_cnt	ret_cut
c5_frozen_A	22	6	0	6	5	5
c5_comp_naive	22	6	0	6	5	5
c5_comp_omia	22	6	0	6	5	5
EOF
timeout 60s taskset -c 0-5,9-12 "$BIN" mine-0c "$MVO" "$ATLAS" "$TMP/out_cleans6.tsv" "$TMP/clean_s6.tsv" >/dev/null 2>&1
if grep -q "^PAT-006	NOT_DETECTED	" "$TMP/out_cleans6.tsv"; then
  ok "neg_ctrl_clean_step6_fails_pat006"
else
  fail "neg_ctrl_clean_step6_fails_pat006"
fi

# NC4: Falsified prediction caught by check-pred (rc=1, REFUTED) & grade-ompt (pred_verdict=REFUTED)
cat > "$TMP/refuted_obs.tsv" << 'EOF'
pattern_id	pred_target	observed_val	note
PAT-001	M0C_STEP6:pat001_arm2_collapse_milli	100	deliberate_falsification_control
EOF
RFOUT=$(timeout 60s taskset -c 0-5,9-12 "$BIN" check-pred "$REPO/docs/evidence/patterns.tsv" "$TMP/refuted_obs.tsv" 2>&1)
RFRC=$?
if [ "$RFRC" -eq 1 ] && printf "%s\n" "$RFOUT" | grep -q "PRED_STATUS=REFUTED"; then
  ok "neg_ctrl_check_pred_refutes_falsified_observation"
else
  fail "neg_ctrl_check_pred_refutes_falsified_observation (rc=$RFRC out=$RFOUT)"
fi

timeout 60s taskset -c 0-5,9-12 "$BIN" grade-ompt "$REPO/docs/evidence/patterns.ompt01" "$TMP/refuted_obs.tsv" "$TMP/refuted.ompt01" >/dev/null 2>&1
if timeout 60s taskset -c 0-5,9-12 "$BIN" verify-ompt "$TMP/refuted.ompt01" | grep -q "id=PAT-001.*pred_verdict=REFUTED	pred_milli=800	obs_milli=100"; then
  ok "neg_ctrl_grade_ompt_records_refuted_verdict"
else
  fail "neg_ctrl_grade_ompt_records_refuted_verdict"
fi

# NC5: Truncated / malformed TSVs fail closed (rc=65)
head -c 180 "$ATLAS" > "$TMP/trunc_atlas.tsv"
timeout 60s taskset -c 0-5,9-12 "$BIN" mine-0c "$MVO" "$TMP/trunc_atlas.tsv" "$TMP/bad1.tsv" >/dev/null 2>&1
if [ "$?" -eq 65 ]; then
  ok "neg_ctrl_truncated_atlas_tsv_fails_closed_rc65"
else
  fail "neg_ctrl_truncated_atlas_tsv_fails_closed_rc65"
fi

sed '2s/7882/78x2/' "$ATLAS" > "$TMP/bad_num_atlas.tsv"
timeout 60s taskset -c 0-5,9-12 "$BIN" mine-0c "$MVO" "$TMP/bad_num_atlas.tsv" "$TMP/bad2.tsv" >/dev/null 2>&1
if [ "$?" -eq 65 ]; then
  ok "neg_ctrl_malformed_int_atlas_tsv_fails_closed_rc65"
else
  fail "neg_ctrl_malformed_int_atlas_tsv_fails_closed_rc65"
fi

mkdir -p "$TMP/mvo_trunc"
head -n 5 "$MVO/c5_n1229.tsv" > "$TMP/mvo_trunc/trunc.tsv"
timeout 60s taskset -c 0-5,9-12 "$BIN" mine-0c "$TMP/mvo_trunc" "$ATLAS" "$TMP/bad3.tsv" >/dev/null 2>&1
if [ "$?" -eq 65 ]; then
  ok "neg_ctrl_truncated_mvo_tsv_fails_closed_rc65"
else
  fail "neg_ctrl_truncated_mvo_tsv_fails_closed_rc65"
fi

printf "pattern_id\tpred_target\tobserved_val\nPAT-001\tfoo\t10\n" > "$TMP/bad_obs.tsv"
timeout 60s taskset -c 0-5,9-12 "$BIN" check-pred "$REPO/docs/evidence/patterns.tsv" "$TMP/bad_obs.tsv" >/dev/null 2>&1
if [ "$?" -eq 65 ]; then
  ok "neg_ctrl_malformed_observed_tsv_fails_closed_rc65"
else
  fail "neg_ctrl_malformed_observed_tsv_fails_closed_rc65"
fi

# NC6: OMPT01 binary tamper & truncation fail closed (rc=65)
flip_byte "$REPO/docs/evidence/patterns.ompt01" "$TMP/tamper_hdr.ompt01" 24
timeout 60s taskset -c 0-5,9-12 "$BIN" verify-ompt "$TMP/tamper_hdr.ompt01" >/dev/null 2>&1
if [ "$?" -eq 65 ]; then
  ok "neg_ctrl_ompt01_1bit_header_flip_rc65"
else
  fail "neg_ctrl_ompt01_1bit_header_flip_rc65"
fi

flip_byte "$REPO/docs/evidence/patterns.ompt01" "$TMP/tamper_pay.ompt01" 200
timeout 60s taskset -c 0-5,9-12 "$BIN" verify-ompt "$TMP/tamper_pay.ompt01" >/dev/null 2>&1
if [ "$?" -eq 65 ]; then
  ok "neg_ctrl_ompt01_1bit_payload_flip_rc65"
else
  fail "neg_ctrl_ompt01_1bit_payload_flip_rc65"
fi

timeout 60s taskset -c 0-5,9-12 "$BIN" export-om "$TMP/tamper_pay.ompt01" "$TMP/bad_exp.om" >/dev/null 2>&1
if [ "$?" -eq 65 ]; then
  ok "neg_ctrl_ompt01_export_om_refuses_tampered_rc65"
else
  fail "neg_ctrl_ompt01_export_om_refuses_tampered_rc65"
fi

flip_byte "$REPO/docs/evidence/patterns.ompt01" "$TMP/tamper_sha.ompt01" 1560
timeout 60s taskset -c 0-5,9-12 "$BIN" verify-ompt "$TMP/tamper_sha.ompt01" >/dev/null 2>&1
if [ "$?" -eq 65 ]; then
  ok "neg_ctrl_ompt01_1bit_digest_flip_rc65"
else
  fail "neg_ctrl_ompt01_1bit_digest_flip_rc65"
fi

head -c 1567 "$REPO/docs/evidence/patterns.ompt01" > "$TMP/trunc.ompt01"
timeout 60s taskset -c 0-5,9-12 "$BIN" verify-ompt "$TMP/trunc.ompt01" >/dev/null 2>&1
if [ "$?" -eq 65 ]; then
  ok "neg_ctrl_ompt01_1byte_truncation_rc65"
else
  fail "neg_ctrl_ompt01_1byte_truncation_rc65"
fi

cp "$REPO/docs/evidence/patterns.ompt01" "$TMP/trail.ompt01"
printf "X" >> "$TMP/trail.ompt01"
timeout 60s taskset -c 0-5,9-12 "$BIN" verify-ompt "$TMP/trail.ompt01" >/dev/null 2>&1
if [ "$?" -eq 65 ]; then
  ok "neg_ctrl_ompt01_trailing_byte_rc65"
else
  fail "neg_ctrl_ompt01_trailing_byte_rc65"
fi

# 8. Receipt linter & zero em/en dash hygiene
if timeout 60s node "$LINT" all "$REPO/spec/OMPT01.md" "$REPO/docs/PATTERNS.md" > "$TMP/lint.out" 2>&1; then
  ok "receipt_lint_all_ompt01_and_patterns_md"
else
  fail "receipt_lint_all_ompt01_and_patterns_md ($(cat "$TMP/lint.out"))"
fi

if grep -nP '[\x{2013}\x{2014}]' "$REPO/spec/OMPT01.md" "$REPO/docs/PATTERNS.md" > "$TMP/dash.out" 2>&1; then
  fail "zero_em_en_dashes_docs ($(cat "$TMP/dash.out"))"
else
  ok "zero_em_en_dashes_docs"
fi

# 9. Post-run read-only integrity check
check_sha "post_pin_c5_frozen_A" "$C5" "$PIN_C5"
check_sha "post_ro_c5_n1229_tsv" "$MVO/c5_n1229.tsv" "$PRE_C5MVO"
check_sha "post_ro_c3_n3612_tsv" "$MVO/c3_n3612.tsv" "$PRE_C3MVO"
check_sha "post_ro_m0c_atlas_tsv" "$ATLAS" "$PRE_ATLAS"

rm -rf "$TMP"

printf "PATTERN_TESTS_SUMMARY pass=%d fail=%d\n" "$PASS" "$FAIL"
if [ "$FAIL" -ne 0 ]; then
  exit 1
fi
exit 0
