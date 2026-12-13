#!/bin/sh
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
# Pure Seeded OM-2 Pattern Discovery & OMPT01 verification suite (Wave 1 + Phase 1 + Phase 2; zero C/gcc/Python).
# Strictly read-only on Astra/0c/phase1/phase2 runs and Qwen manifest; never opens /home/drakestapleton/work/omega-immortal-sealed/.

set -u

REPO="/home/drakestapleton/workspace/omega-immortal"
RUNS0C="/home/drakestapleton/work/omega-immortal-runs/0c"
RUNSP1="/home/drakestapleton/work/omega-immortal-runs/phase1"
RUNSP2="/home/drakestapleton/work/omega-immortal-runs/phase2"
MVO="$RUNS0C/meaning_vs_op"
ATLAS0C="$RUNS0C/exp/atlas/m0c_atlas_dump.tsv"
ATLASP1="$RUNSP1/phase1_atlas_dump.tsv"
STAGESP1="$RUNSP1/phase1_stage_metrics.tsv"
PRIMSP1="$RUNSP1/phase1_primitives_summary.tsv"
QWENMVO="$RUNSP2/qwen_meaning_vs_op.tsv"
P2ROS="$RUNSP2/phase2_rosetta_controls.tsv"
P2EXP="$RUNSP2/qwen_dev_experts.tsv"
ATLASP2="$RUNSP2/phase2_atlas_dump.tsv"
S6="$REPO/docs/evidence/m0c_step6_summary.tsv"
P1S="$REPO/docs/evidence/p1_sealed_summary.tsv"
P2S="$REPO/docs/evidence/p2_sealed_summary.tsv"
OBSP1="$REPO/docs/evidence/p1_observed.tsv"
OBSP2="$REPO/docs/evidence/p2_observed.tsv"
OMC="/home/drakestapleton/omega-mv/seed/out/omc"
INSP="$HOME/.local/bin/omega-inspector"
LINT="/home/drakestapleton/workspace/omega-harness/cli/dist/receipt-lint-cli.js"
C5="/home/drakestapleton/work/omega-coder-20261211-SIDxkJhV/wsp-astra-63/frozen/A"
QWEN_LFS="/home/drakestapleton/models/qwen3.6-35b-a3b-fp8-95a723d0/.lfs-sha256"

PIN_OMC="6ac2b1e7bd9b37f8800a0199960f9cb8170707d9fc58f51f3f00125a2d070173"
PIN_C5="063aa2377d560295fb59226ab4373ede85e0ab01c269b3e893edd1c8705d6ed1"
PIN_QWEN_LFS="69e59015a6f6d1c1f168ff2ee229da34b46b1f5242e1fbae0d5bb190ed3860c7"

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
check_sha "pre_pin_qwen_lfs_manifest" "$QWEN_LFS" "$PIN_QWEN_LFS"
PRE_C5MVO=$(sha256sum "$MVO/c5_n1229.tsv" | awk '{print $1}')
PRE_C3MVO=$(sha256sum "$MVO/c3_n3612.tsv" | awk '{print $1}')
PRE_ATLAS0C=$(sha256sum "$ATLAS0C" | awk '{print $1}')
PRE_ATLASP1=$(sha256sum "$ATLASP1" | awk '{print $1}')
PRE_STAGESP1=$(sha256sum "$STAGESP1" | awk '{print $1}')
PRE_PRIMSP1=$(sha256sum "$PRIMSP1" | awk '{print $1}')
PRE_QWENMVO=$(sha256sum "$QWENMVO" | awk '{print $1}')
PRE_P2ROS=$(sha256sum "$P2ROS" | awk '{print $1}')
PRE_P2EXP=$(sha256sum "$P2EXP" | awk '{print $1}')
PRE_ATLASP2=$(sha256sum "$ATLASP2" | awk '{print $1}')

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

# 3. Built-in negative controls self-test (11/11)
VCOUT=$(timeout 60s taskset -c 0-5,9-12 "$BIN" verify-controls 2>&1)
VCRC=$?
if [ "$VCRC" -eq 0 ] && printf "%s\n" "$VCOUT" | grep -q "VERIFY_CONTROLS_PASS	passed=11	failed=0"; then
  ok "builtin_verify_controls_11_of_11"
else
  fail "builtin_verify_controls_11_of_11 (rc=$VCRC out=$VCOUT)"
fi

# 4. Backward-compatible Wave 1 (mine-0c) and Phase 1 (mine-p1 / pack-ompt-p1) checks
MDEV=$(timeout 60s taskset -c 0-5,9-12 "$BIN" mine-0c "$MVO" "$ATLAS0C" "$TMP/patterns_dev.tsv" 2>&1)
MDEV_RC=$?
if [ "$MDEV_RC" -eq 0 ] && \
   printf "%s\n" "$MDEV" | grep -q "pat001=OPERATOR_FIRST	pat004=DETECTED	pat006=NOT_DETECTED	mae_cold=255	mae_atlas=65	mae_improve_pct=74" && \
   grep -q "^PAT-001	OPERATOR_FIRST	" "$TMP/patterns_dev.tsv" && \
   grep -q "^PAT-006	NOT_DETECTED	" "$TMP/patterns_dev.tsv"; then
  ok "live_mine_0c_wave1_backward_compat"
else
  fail "live_mine_0c_wave1_backward_compat (rc=$MDEV_RC out=$MDEV)"
fi

MP1=$(timeout 60s taskset -c 0-5,9-12 "$BIN" mine-p1 "$MVO" "$ATLASP1" "$STAGESP1" "$PRIMSP1" "$S6" "$P1S" "$TMP/p1_pre.tsv" 2>&1)
MP1_RC=$?
if [ "$MP1_RC" -eq 0 ] && \
   printf "%s\n" "$MP1" | grep -q "MINE_P1_OK	patterns=14	edges=16	pat010=DETECTED	pat013=DETECTED	pat014=DETECTED	mae_improve_pct=78	mae18_improve_pct=82"; then
  ok "live_mine_p1_backward_compat_14_patterns_16_edges"
else
  fail "live_mine_p1_backward_compat_14_patterns_16_edges (rc=$MP1_RC out=$MP1)"
fi

PK1=$(timeout 60s taskset -c 0-5,9-12 "$BIN" pack-ompt-p1 "$MVO" "$ATLASP1" "$STAGESP1" "$PRIMSP1" "$S6" "$P1S" "$TMP/pre_p1.ompt01" 2>&1)
PK1_RC=$?
if [ "$PK1_RC" -eq 0 ] && printf "%s\n" "$PK1" | grep -q "OMPT01_PACK_OK	bytes=2400	patterns=14	edges=16"; then
  ok "ompt01_pack_p1_backward_compat_2400B"
else
  fail "ompt01_pack_p1_backward_compat_2400B (rc=$PK1_RC out=$PK1)"
fi

# 5. Live combined Wave 1 + Phase 1 + Phase 2 mining, OMPT01 pack (< 4 KiB = 3232 B), grading, verify, export-tsv
MP2=$(timeout 60s taskset -c 0-5,9-12 "$BIN" mine-p2 "$MVO" "$ATLASP1" "$STAGESP1" "$PRIMSP1" "$S6" "$P1S" "$QWENMVO" "$P2ROS" "$P2EXP" "$ATLASP2" "$P2S" "$TMP/p2_pre.tsv" 2>&1)
MP2_RC=$?
if [ "$MP2_RC" -eq 0 ] && \
   printf "%s\n" "$MP2" | grep -q "MINE_P2_OK	patterns=19	edges=22	pat015=DETECTED	pat016=DETECTED	pat017=DETECTED	pat018=DETECTED	pat019=DETECTED	mae_improve_pct=87	mae18_improve_pct=94"; then
  ok "live_mine_p2_19_patterns_22_edges_87_94pct_mae"
else
  fail "live_mine_p2_19_patterns_22_edges_87_94pct_mae (rc=$MP2_RC out=$MP2)"
fi

PKOUT=$(timeout 60s taskset -c 0-5,9-12 "$BIN" pack-ompt-p2 "$MVO" "$ATLASP1" "$STAGESP1" "$PRIMSP1" "$S6" "$P1S" "$QWENMVO" "$P2ROS" "$P2EXP" "$ATLASP2" "$P2S" "$TMP/pre.ompt01" 2>&1)
PKRC=$?
if [ "$PKRC" -eq 0 ] && printf "%s\n" "$PKOUT" | grep -q "OMPT01_PACK_OK	bytes=3232	patterns=19	edges=22"; then
  ok "ompt01_pack_p2_under_4kib_3232B"
else
  fail "ompt01_pack_p2_under_4kib_3232B (rc=$PKRC out=$PKOUT)"
fi

GROUT=$(timeout 60s taskset -c 0-5,9-12 "$BIN" grade-ompt "$TMP/pre.ompt01" "$OBSP2" "$TMP/graded.ompt01" 2>&1)
GRRC=$?
if [ "$GRRC" -eq 0 ] && printf "%s\n" "$GROUT" | grep -q "OMPT01_GRADE_OK	graded=15	confirmed=12	partial=1	refuted=2"; then
  ok "ompt01_grade_p2_12conf_1part_2refuted"
else
  fail "ompt01_grade_p2_12conf_1part_2refuted (rc=$GRRC out=$GROUT)"
fi

if cmp -s "$TMP/graded.ompt01" "$REPO/docs/evidence/patterns.ompt01"; then
  ok "ompt01_committed_binary_reproducible_bit_exact"
else
  fail "ompt01_committed_binary_reproducible_bit_exact"
fi

VOUT=$(timeout 60s taskset -c 0-5,9-12 "$BIN" verify-ompt "$REPO/docs/evidence/patterns.ompt01" 2>&1)
VRC=$?
if [ "$VRC" -eq 0 ] && \
   printf "%s\n" "$VOUT" | grep -q "OMPT01_VERIFY_OK	bytes=3232	patterns=19	edges=22" && \
   printf "%s\n" "$VOUT" | grep -q "id=PAT-002.*pred_verdict=REFUTED	pred_milli=4	obs_milli=14" && \
   printf "%s\n" "$VOUT" | grep -q "id=PAT-005.*gr_code=5	gr_param=1024	pred_verdict=CONFIRMED	pred_milli=1024	obs_milli=1024" && \
   printf "%s\n" "$VOUT" | grep -q "id=PAT-007.*pred_verdict=CONFIRMED	pred_milli=0	obs_milli=23" && \
   printf "%s\n" "$VOUT" | grep -q "id=PAT-009.*pred_verdict=CONFIRMED	pred_milli=3403	obs_milli=212" && \
   printf "%s\n" "$VOUT" | grep -q "id=PAT-013.*gr_code=7	gr_param=1	pred_verdict=CONFIRMED	pred_milli=1	obs_milli=1" && \
   printf "%s\n" "$VOUT" | grep -q "id=PAT-014.*gr_code=14	gr_param=15000	pred_verdict=PRE_REGISTERED" && \
   printf "%s\n" "$VOUT" | grep -q "id=PAT-015.*gr_code=15	gr_param=15	pred_verdict=CONFIRMED	pred_milli=0	obs_milli=0" && \
   printf "%s\n" "$VOUT" | grep -q "id=PAT-016.*gr_code=16	gr_param=256	pred_verdict=PRE_REGISTERED" && \
   printf "%s\n" "$VOUT" | grep -q "id=PAT-017.*gr_code=17	gr_param=21	pred_verdict=CONFIRMED	pred_milli=10	obs_milli=21" && \
   printf "%s\n" "$VOUT" | grep -q "id=PAT-018.*gr_code=18	gr_param=2	pred_verdict=REFUTED	pred_milli=900	obs_milli=0" && \
   printf "%s\n" "$VOUT" | grep -q "id=PAT-019.*gr_code=19	gr_param=495	pred_verdict=PRE_REGISTERED"; then
  ok "ompt01_verify_decoded_p2_guardrails_and_honest_refutations"
else
  fail "ompt01_verify_decoded_p2_guardrails_and_honest_refutations (rc=$VRC)"
fi

timeout 60s taskset -c 0-5,9-12 "$BIN" export-tsv "$REPO/docs/evidence/patterns.ompt01" "$TMP/patterns_sync.tsv" >/dev/null 2>&1
if cmp -s "$TMP/patterns_sync.tsv" "$REPO/docs/evidence/patterns.tsv"; then
  ok "patterns_tsv_synced_bit_exact_with_ompt01"
else
  fail "patterns_tsv_synced_bit_exact_with_ompt01"
fi

# Live Popperian falsification check: check-pred on p2_observed.tsv returns rc=1 because PAT-002 (Phase 1 <=4) and PAT-018 (Phase 2 bidir top-1) were honestly REFUTED!
CPOUT=$(timeout 60s taskset -c 0-5,9-12 "$BIN" check-pred "$REPO/docs/evidence/patterns.tsv" "$OBSP2" 2>&1)
CPRC=$?
if [ "$CPRC" -eq 1 ] && \
   printf "%s\n" "$CPOUT" | grep -q "GRADE	PAT-002	PHASE1:pat002_sort_neurons_le4	obs=14	rule=LE:4	PRED_STATUS=REFUTED" && \
   printf "%s\n" "$CPOUT" | grep -q "GRADE	PAT-007	PHASE2:pat007_ast_over_meaning_milli	obs=23	rule=GT:0	PRED_STATUS=CONFIRMED" && \
   printf "%s\n" "$CPOUT" | grep -q "GRADE	PAT-009	PHASE2:pat009_qwen_phrase_lt_c3	obs=212	rule=LT:3403	PRED_STATUS=CONFIRMED" && \
   printf "%s\n" "$CPOUT" | grep -q "GRADE	PAT-015	PHASE2:pat015_sealed_arm2_and_leak_milli	obs=0	rule=LE:0	PRED_STATUS=CONFIRMED" && \
   printf "%s\n" "$CPOUT" | grep -q "GRADE	PAT-017	PHASE2:pat017_sealed_min_ctrl_ratio_x	obs=21	rule=GE:10	PRED_STATUS=CONFIRMED" && \
   printf "%s\n" "$CPOUT" | grep -q "GRADE	PAT-018	PHASE2:pat018_sealed_bidir_top1_milli	obs=0	rule=GE:900	PRED_STATUS=REFUTED" && \
   printf "%s\n" "$CPOUT" | grep -q "CHECK_PRED_SUMMARY	graded=15	confirmed=12	partial=1	refuted=2	ungraded=4"; then
  ok "check_pred_p2_live_honest_refutations_and_12_confirmations"
else
  fail "check_pred_p2_live_honest_refutations_and_12_confirmations (rc=$CPRC out=$CPOUT)"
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
   printf "%s\n" "$PDOUT" | grep -q "OMPT01_DATA_SELF_VERIFY PASS n_patterns=19 n_edges=22 total_bytes=3232 gr5_param=1024 gr6_param=1 gr7_param=1 gr14_param=15000 gr15_param=15 gr16_param=256 gr17_param=21 gr18_param=2 gr19_param=495" && \
   printf "%s\n" "$PDOUT" | grep -q "file_sha256=$OMPT_SHA"; then
  ok "patterns_data_self_verify_bit_exact_sha256_and_gr5_to_gr19"
else
  fail "patterns_data_self_verify_bit_exact_sha256_and_gr5_to_gr19 (rc=$PDRC out=$PDOUT want=$OMPT_SHA)"
fi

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

# 7. Wave 1 File-Level Negative Controls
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
timeout 60s taskset -c 0-5,9-12 "$BIN" mine-0c "$TMP/mvo_meaning" "$ATLAS0C" "$TMP/out_meaning.tsv" >/dev/null 2>&1
if grep -q "^PAT-001	MEANING_FIRST	MEANING_CLUSTERED_INVARIANT	" "$TMP/out_meaning.tsv" && \
   grep -q "^PAT-007	NOT_DETECTED	" "$TMP/out_meaning.tsv"; then
  ok "neg_ctrl_synthetic_meaning_tsv_flips_pat001_and_pat007"
else
  fail "neg_ctrl_synthetic_meaning_tsv_flips_pat001_and_pat007"
fi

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

cat > "$TMP/clean_s6.tsv" << 'EOF'
checkpoint	total_pass	m1_arm1	m1_arm2	arm3_xor	m2_cnt	ret_cut
c5_frozen_A	22	6	0	6	5	5
c5_comp_naive	22	6	0	6	5	5
c5_comp_omia	22	6	0	6	5	5
EOF
timeout 60s taskset -c 0-5,9-12 "$BIN" mine-0c "$MVO" "$ATLAS0C" "$TMP/out_cleans6.tsv" "$TMP/clean_s6.tsv" >/dev/null 2>&1
if grep -q "^PAT-006	NOT_DETECTED	" "$TMP/out_cleans6.tsv"; then
  ok "neg_ctrl_clean_step6_fails_pat006"
else
  fail "neg_ctrl_clean_step6_fails_pat006"
fi

# 8. Phase 1 File-Level Negative Controls (PAT-010..PAT-014)
cat > "$TMP/clean_p1_sealed.tsv" << 'EOF'
candidate	branch	u8_pass	u8_tot	u32_pass	u32_tot	clean_cnt	pa_tot	pa_ret_cut	open_ret_pass	open_ret_tot
c5_frozen_A	BASE	0	4	0	4	0	22	5	24	24
1a_guided	1A	4	4	4	4	4	22	5	24	24
1a_guided_x1b	1A_X1B	4	4	4	4	4	22	5	24	24
1a_naive_nc	1A_NC	0	4	0	4	0	0	0	0	24
1b_independent	1B	4	4	4	4	4	22	5	24	24
EOF
timeout 60s taskset -c 0-5,9-12 "$BIN" mine-p1 "$MVO" "$ATLASP1" "$STAGESP1" "$PRIMSP1" "$S6" "$TMP/clean_p1_sealed.tsv" "$TMP/out_p1_clean_ret.tsv" >/dev/null 2>&1
if grep -q "^PAT-012	NOT_DETECTED	" "$TMP/out_p1_clean_ret.tsv" && \
   grep -q "^PAT-013	NOT_DETECTED	" "$TMP/out_p1_clean_ret.tsv"; then
  ok "neg_ctrl_p1_clean_sealed_ret_and_1b_parity_refute_pat012_pat013"
else
  fail "neg_ctrl_p1_clean_sealed_ret_and_1b_parity_refute_pat012_pat013"
fi

awk -F '\t' 'BEGIN{OFS="\t"} NR==1{print; next} {if($2=="v5_canonical"){$12=500; $17=1500} else if($2=="naive_ctrl"){$17=1500} print}' "$STAGESP1" > "$TMP/bad_p1_stages.tsv"
timeout 60s taskset -c 0-5,9-12 "$BIN" mine-p1 "$MVO" "$ATLASP1" "$TMP/bad_p1_stages.tsv" "$PRIMSP1" "$S6" "$P1S" "$TMP/out_p1_bad_stg.tsv" >/dev/null 2>&1
if grep -q "^PAT-010	NOT_DETECTED	" "$TMP/out_p1_bad_stg.tsv" && \
   grep -q "^PAT-014	NOT_DETECTED	" "$TMP/out_p1_bad_stg.tsv"; then
  ok "neg_ctrl_p1_leaking_and_equal_norm_stages_refute_pat010_pat014"
else
  fail "neg_ctrl_p1_leaking_and_equal_norm_stages_refute_pat010_pat014"
fi

timeout 60s taskset -c 0-5,9-12 "$BIN" mine-p1 "$MVO" "$TMP/flat_atlas.tsv" "$STAGESP1" "$PRIMSP1" "$S6" "$P1S" "$TMP/out_p1_flat_at.tsv" >/dev/null 2>&1
if grep -q "^PAT-011	NOT_DETECTED	" "$TMP/out_p1_flat_at.tsv"; then
  ok "neg_ctrl_p1_flat_atlas_refutes_pat011"
else
  fail "neg_ctrl_p1_flat_atlas_refutes_pat011"
fi

head -c 180 "$STAGESP1" > "$TMP/trunc_stg.tsv"
timeout 60s taskset -c 0-5,9-12 "$BIN" mine-p1 "$MVO" "$ATLASP1" "$TMP/trunc_stg.tsv" "$PRIMSP1" "$S6" "$P1S" "$TMP/bad_p1.tsv" >/dev/null 2>&1
if [ "$?" -eq 65 ]; then
  ok "neg_ctrl_truncated_p1_stages_tsv_rc65"
else
  fail "neg_ctrl_truncated_p1_stages_tsv_rc65"
fi

head -c 100 "$PRIMSP1" > "$TMP/trunc_prm.tsv"
timeout 60s taskset -c 0-5,9-12 "$BIN" mine-p1 "$MVO" "$ATLASP1" "$STAGESP1" "$TMP/trunc_prm.tsv" "$S6" "$P1S" "$TMP/bad_p2.tsv" >/dev/null 2>&1
if [ "$?" -eq 65 ]; then
  ok "neg_ctrl_truncated_p1_prims_tsv_rc65"
else
  fail "neg_ctrl_truncated_p1_prims_tsv_rc65"
fi

head -c 90 "$P1S" > "$TMP/trunc_p1s.tsv"
timeout 60s taskset -c 0-5,9-12 "$BIN" mine-p1 "$MVO" "$ATLASP1" "$STAGESP1" "$PRIMSP1" "$S6" "$TMP/trunc_p1s.tsv" "$TMP/bad_p3.tsv" >/dev/null 2>&1
if [ "$?" -eq 65 ]; then
  ok "neg_ctrl_truncated_p1_sealed_tsv_rc65"
else
  fail "neg_ctrl_truncated_p1_sealed_tsv_rc65"
fi

# 9. Phase 2 File-Level Negative Controls (PAT-015..PAT-019 + fail-closed truncations)
# P2-NC1: Non-crystallizing Qwen + symmetric swap refutes PAT-015 and PAT-019
awk -F'\t' 'BEGIN{OFS="\t"}
  /^MEANING_VS_OP_PROBE/ { blk=($3=="mode=guided_omega"?1:0); print; next }
  blk==1 && NF==12 && $1!="idx" { $9="1.000"; $11="211"; print; next }
  blk==1 && NF==7 && $1=="1" { $5="-1.400"; print; next }
  blk==1 && NF==7 && $1=="2" { $5="-1.350"; print; next }
  blk==1 && NF==8 && $1!="depth" { $3="0.960"; $4="0.962"; $5="0.960"; $8="MIXED_OR_TIE"; print; next }
  blk==1 && /^CLASSIFICATION/ { $8="phrase_shift_milli=250"; $9="swap_shift_milli=100"; print; next }
  { print }
' "$QWENMVO" > "$TMP/qwen_nc.tsv"
timeout 60s taskset -c 0-5,9-12 "$BIN" mine-p2 "$MVO" "$ATLASP1" "$STAGESP1" "$PRIMSP1" "$S6" "$P1S" "$TMP/qwen_nc.tsv" "$P2ROS" "$P2EXP" "$ATLASP2" "$P2S" "$TMP/out_p2_nc1.tsv" >/dev/null 2>&1
if grep -q "^PAT-015	NOT_DETECTED	" "$TMP/out_p2_nc1.tsv" && \
   grep -q "^PAT-019	NOT_DETECTED	" "$TMP/out_p2_nc1.tsv"; then
  ok "neg_ctrl_p2_flat_qwen_and_symmetric_swap_refute_pat015_pat019"
else
  fail "neg_ctrl_p2_flat_qwen_and_symmetric_swap_refute_pat015_pat019"
fi

# P2-NC2: Random-matching Rosetta + non-inhibitory E256 refutes PAT-016 and PAT-017
awk -F'\t' 'BEGIN{OFS="\t"} $3=="3" { $6="6"; $8="8500"; print; next } { print }' "$P2ROS" > "$TMP/ros_nc.tsv"
awk -F'\t' 'BEGIN{OFS="\t"} $2=="256" { $5="0.200"; $6="0.100"; $7="0.100"; print; next } { print }' "$P2EXP" > "$TMP/exp_nc.tsv"
timeout 60s taskset -c 0-5,9-12 "$BIN" mine-p2 "$MVO" "$ATLASP1" "$STAGESP1" "$PRIMSP1" "$S6" "$P1S" "$QWENMVO" "$TMP/ros_nc.tsv" "$TMP/exp_nc.tsv" "$ATLASP2" "$P2S" "$TMP/out_p2_nc2.tsv" >/dev/null 2>&1
if grep -q "^PAT-016	NOT_DETECTED	" "$TMP/out_p2_nc2.tsv" && \
   grep -q "^PAT-017	NOT_DETECTED	" "$TMP/out_p2_nc2.tsv"; then
  ok "neg_ctrl_p2_rand_match_and_pos_e256_refute_pat016_pat017"
else
  fail "neg_ctrl_p2_rand_match_and_pos_e256_refute_pat016_pat017"
fi

# P2-NC3: Symmetric 6/6 sealed summary refutes PAT-018
awk -F'\t' 'BEGIN{OFS="\t"}
  $2=="c5_rosetta_from_qwen" { $5="6"; $7="2500"; $8="6593"; print; next }
  $2=="c5_roundtrip" { $5="6"; $7="3000"; $8="7093"; print; next }
  { print }
' "$P2S" > "$TMP/p2s_sym.tsv"
timeout 60s taskset -c 0-5,9-12 "$BIN" mine-p2 "$MVO" "$ATLASP1" "$STAGESP1" "$PRIMSP1" "$S6" "$P1S" "$QWENMVO" "$P2ROS" "$P2EXP" "$ATLASP2" "$TMP/p2s_sym.tsv" "$TMP/out_p2_nc3.tsv" >/dev/null 2>&1
if grep -q "^PAT-018	NOT_DETECTED	" "$TMP/out_p2_nc3.tsv"; then
  ok "neg_ctrl_p2_symmetric_sealed_refutes_pat018"
else
  fail "neg_ctrl_p2_symmetric_sealed_refutes_pat018"
fi

# P2-NC4: Truncated Phase 2 TSVs fail closed (rc=65)
head -n 60 "$QWENMVO" > "$TMP/trunc_qwen.tsv"
timeout 60s taskset -c 0-5,9-12 "$BIN" mine-p2 "$MVO" "$ATLASP1" "$STAGESP1" "$PRIMSP1" "$S6" "$P1S" "$TMP/trunc_qwen.tsv" "$P2ROS" "$P2EXP" "$ATLASP2" "$P2S" "$TMP/bad_q.tsv" >/dev/null 2>&1
if [ "$?" -eq 65 ]; then
  ok "neg_ctrl_truncated_p2_qwen_mvo_tsv_rc65"
else
  fail "neg_ctrl_truncated_p2_qwen_mvo_tsv_rc65"
fi

head -n 5 "$P2ROS" | cut -f1-10 > "$TMP/trunc_ros.tsv"
timeout 60s taskset -c 0-5,9-12 "$BIN" mine-p2 "$MVO" "$ATLASP1" "$STAGESP1" "$PRIMSP1" "$S6" "$P1S" "$QWENMVO" "$TMP/trunc_ros.tsv" "$P2EXP" "$ATLASP2" "$P2S" "$TMP/bad_r.tsv" >/dev/null 2>&1
if [ "$?" -eq 65 ]; then
  ok "neg_ctrl_truncated_p2_rosetta_tsv_rc65"
else
  fail "neg_ctrl_truncated_p2_rosetta_tsv_rc65"
fi

head -n 3 "$P2EXP" | cut -f1-4 > "$TMP/trunc_exp.tsv"
timeout 60s taskset -c 0-5,9-12 "$BIN" mine-p2 "$MVO" "$ATLASP1" "$STAGESP1" "$PRIMSP1" "$S6" "$P1S" "$QWENMVO" "$P2ROS" "$TMP/trunc_exp.tsv" "$ATLASP2" "$P2S" "$TMP/bad_e.tsv" >/dev/null 2>&1
if [ "$?" -eq 65 ]; then
  ok "neg_ctrl_truncated_p2_experts_tsv_rc65"
else
  fail "neg_ctrl_truncated_p2_experts_tsv_rc65"
fi

head -n 6 "$P2S" > "$TMP/trunc_p2s.tsv"
timeout 60s taskset -c 0-5,9-12 "$BIN" mine-p2 "$MVO" "$ATLASP1" "$STAGESP1" "$PRIMSP1" "$S6" "$P1S" "$QWENMVO" "$P2ROS" "$P2EXP" "$ATLASP2" "$TMP/trunc_p2s.tsv" "$TMP/bad_s.tsv" >/dev/null 2>&1
if [ "$?" -eq 65 ]; then
  ok "neg_ctrl_truncated_p2_sealed_tsv_rc65"
else
  fail "neg_ctrl_truncated_p2_sealed_tsv_rc65"
fi

# 10. General TSV truncation/malformed & OMPT01 binary tamper fail-closed controls (3232 B)
cat > "$TMP/refuted_obs.tsv" << 'EOF'
pattern_id	pred_target	observed_val	note
PAT-001	M0C_STEP6:pat001_arm2_collapse_milli	100	deliberate_falsification_control
EOF
RFOUT=$(timeout 60s taskset -c 0-5,9-12 "$BIN" check-pred "$REPO/docs/evidence/patterns.tsv" "$TMP/refuted_obs.tsv" 2>&1)
RFRC=$?
if [ "$RFRC" -eq 1 ] && printf "%s\n" "$RFOUT" | grep -q "PRED_STATUS=REFUTED"; then
  ok "neg_ctrl_check_pred_refutes_falsified_observation"
else
  fail "neg_ctrl_check_pred_refutes_falsified_observation (rc=$RFRC)"
fi

timeout 60s taskset -c 0-5,9-12 "$BIN" grade-ompt "$REPO/docs/evidence/patterns.ompt01" "$TMP/refuted_obs.tsv" "$TMP/refuted.ompt01" >/dev/null 2>&1
if timeout 60s taskset -c 0-5,9-12 "$BIN" verify-ompt "$TMP/refuted.ompt01" | grep -q "id=PAT-001.*pred_verdict=REFUTED	pred_milli=800	obs_milli=100"; then
  ok "neg_ctrl_grade_ompt_records_refuted_verdict"
else
  fail "neg_ctrl_grade_ompt_records_refuted_verdict"
fi

head -c 180 "$ATLAS0C" > "$TMP/trunc_atlas.tsv"
timeout 60s taskset -c 0-5,9-12 "$BIN" mine-0c "$MVO" "$TMP/trunc_atlas.tsv" "$TMP/bad1.tsv" >/dev/null 2>&1
if [ "$?" -eq 65 ]; then
  ok "neg_ctrl_truncated_atlas_tsv_fails_closed_rc65"
else
  fail "neg_ctrl_truncated_atlas_tsv_fails_closed_rc65"
fi

sed '2s/7882/78x2/' "$ATLAS0C" > "$TMP/bad_num_atlas.tsv"
timeout 60s taskset -c 0-5,9-12 "$BIN" mine-0c "$MVO" "$TMP/bad_num_atlas.tsv" "$TMP/bad2.tsv" >/dev/null 2>&1
if [ "$?" -eq 65 ]; then
  ok "neg_ctrl_malformed_int_atlas_tsv_fails_closed_rc65"
else
  fail "neg_ctrl_malformed_int_atlas_tsv_fails_closed_rc65"
fi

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

flip_byte "$REPO/docs/evidence/patterns.ompt01" "$TMP/tamper_sha.ompt01" 3224
timeout 60s taskset -c 0-5,9-12 "$BIN" verify-ompt "$TMP/tamper_sha.ompt01" >/dev/null 2>&1
if [ "$?" -eq 65 ]; then
  ok "neg_ctrl_ompt01_1bit_digest_flip_rc65"
else
  fail "neg_ctrl_ompt01_1bit_digest_flip_rc65"
fi

head -c 3231 "$REPO/docs/evidence/patterns.ompt01" > "$TMP/trunc.ompt01"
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

# 11. Receipt linter & zero em/en dash hygiene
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

# 12. Post-run read-only integrity check across C5, Qwen LFS, 0C, Phase 1, and Phase 2 raw TSVs
check_sha "post_pin_c5_frozen_A" "$C5" "$PIN_C5"
check_sha "post_pin_qwen_lfs_manifest" "$QWEN_LFS" "$PIN_QWEN_LFS"
check_sha "post_ro_c5_n1229_tsv" "$MVO/c5_n1229.tsv" "$PRE_C5MVO"
check_sha "post_ro_c3_n3612_tsv" "$MVO/c3_n3612.tsv" "$PRE_C3MVO"
check_sha "post_ro_m0c_atlas_tsv" "$ATLAS0C" "$PRE_ATLAS0C"
check_sha "post_ro_p1_atlas_tsv" "$ATLASP1" "$PRE_ATLASP1"
check_sha "post_ro_p1_stages_tsv" "$STAGESP1" "$PRE_STAGESP1"
check_sha "post_ro_p1_prims_tsv" "$PRIMSP1" "$PRE_PRIMSP1"
check_sha "post_ro_qwen_mvo_tsv" "$QWENMVO" "$PRE_QWENMVO"
check_sha "post_ro_p2_rosetta_tsv" "$P2ROS" "$PRE_P2ROS"
check_sha "post_ro_p2_experts_tsv" "$P2EXP" "$PRE_P2EXP"
check_sha "post_ro_p2_atlas_tsv" "$ATLASP2" "$PRE_ATLASP2"

rm -rf "$TMP"

printf "PATTERN_TESTS_SUMMARY pass=%d fail=%d\n" "$PASS" "$FAIL"
if [ "$FAIL" -ne 0 ]; then
  exit 1
fi
exit 0
