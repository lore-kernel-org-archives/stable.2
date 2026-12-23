Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.177.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798055590;
	b=RGf7N3GHnFlGcoZvvRgU6k3JNxtxYNU16E8BsO/swYZSKkqsufAAsw1lSAMtxeLti0Dp
	 uchoJNRRk349b598Be5N38NIoI9WWkvrrnJAa47x2mm3gjq/6OnSlTF3bX5CjPV9dLpxV
	 VS+opjnq0zCHfevMLG/HxlehA1Y2C5QLdI6y6QCU0T+scu1YsSY57+NJrIOFTlJZlOyiY
	 gDFaTItlDnB5aSrPHNGbTxTX3OWDOkJ6IyPIqz+rSbA6E4Bass/oeLAYED9D+ju9LjzTe
	 +NP0PZTKJ8NjIXJ0Stl7upZRo1xWwoe0CNWfOOhGZyRoqefTPVYqueSVfFaS+Jbjxmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798055590;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Proofpoint-Reinject:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis;
	bh=zWIOhz5VJTcmBPgRi6uJvLm+8HnIcYosiBF3x/6OEmU=;
	b=Nmw1NwRsUJvWg/5mmLYWa8y54pzW5t7XgsKq+RnTrP0Ucu1ZGM1hz8T8CT2Ayqr8Hxya
	 QsLe0n+JEwNb+BMQYGDSjpqgt1hxQO+wX4WgZxg/LIy7GYlwyjtpF54wjfSHPNt3d1foc
	 yZKso3UDNTSxPq29EYC5njZcSfPlYd0c11PImMAJM//bsFoeas8XudC11CuRbo7DEydrF
	 4kMtPR9zfyU0ZgLZR0qangnhqgTY4eQVqb6v0g+J1D+ff7DTjPYGbPbs8uVZsfu4/LSS3
	 7yum2o742mzvC/CILGdVocxc2jYclLxzbu8skeUl31T0HyOXx5noVpuacJzF0JpUgrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=A2sjkqfD;
	arc=none smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA78606A334
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 19:53:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFA78606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=A2sjkqfD
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNBxsOG3473978;
	Wed, 23 Dec 2026 19:53:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=corp-2026-11-19; bh=zWIOh
	z5VJTcmBPgRi6uJvLm+8HnIcYosiBF3x/6OEmU=; b=A2sjkqfDIzPSvXEAw5ncu
	/ASeFo6UvYm/gqzptZJSu5JGSP1NFdP4geqGnt2E/4eIU+MuepCJi+lg6XlPuKHG
	sNZtW8VCNpbf+It2lBZsQ7bCM+iabza4yjImpO2L+vX+CeM0yZ+KrfDs1wpPhoq9
	uTafarVnA+AH4p3rc7oOZahRgp8c2jOQ8UzeBYUw2wkHNwKACYZmHggUp/KXU4+0
	yLZ5j+CD2GkL+mjTBUMI+fLshjhCcCh/4asr1H+G4zLIZR0uXQy8tNs4zI6mdLpa
	NZmdROcIVmMbYwtk0qU1m3L6OcsucSJOWCUbTPYhop3wZWYZ3Fo+d+yf4P1+LjI4
	w==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jnkdh5gyc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Wed, 23 Dec 2026 19:53:02 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNJO6Gw150137;
	Wed, 23 Dec 2026 19:53:01 GMT
Received: from ca-dev112.us.oracle.com (ca-dev112.us.oracle.com [10.129.136.47])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id 4jrk7f32gv-8;
	Wed, 23 Dec 2026 19:53:01 +0000 (GMT)
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
To: stable@vger.kernel.org, gregkh@linuxfoundation.org, sashal@kernel.org
Cc: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Subject: [RFC stable-queue 07/16] scripts: ai-review: bundle review instructions and report templates
Date: Wed, 23 Dec 2026 11:52:34 -0800
Message-ID: <20261223195246.860138-8-harshit.m.mogalapalli@oracle.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261223195246.860138-1-harshit.m.mogalapalli@oracle.com>
References: <20261223195246.860138-1-harshit.m.mogalapalli@oracle.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 spamscore=0 phishscore=0 suspectscore=0 lowpriorityscore=0 mlxscore=0
 malwarescore=0 bulkscore=0 adultscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612230077
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA3NyBTYWx0ZWRfX3QGvPVPxQIe8
 TbC0pOjimI6Ryg8OP/gF82nJiZ3dR2m7VyMrZdM1vPoSaQcMzmdO/bHeP4eBARHveRSKR9HLzDK
 4Ix8Gen1DnZ+TQ5/pPPa/6/z5jvcxAzg8EVfw1UsV/4nv1/Fg8iNnkgX++op1gacZCkPtbYpcJD
 3rVaiIpthljFuluxaMAiRjciDsHYAauPwlMqrP3IY6LUFoQWZSnMYrqQPhOHEq2QlGML9Q9TgW3
 42zIT3KkEbF7B798MBzO+cskK6KLGjUNrafKcc6YIp3YfFc+HCKJGGIhLtyj1el4VB1+42j+Mz5
 DOLUBbS08IgNYsSlQImXv3y2+elzkCry3sGkFUCLaG0QpYszE7DCjopGzCNV0WvA0kjCNvJOwUb
 UN/zAq9l0ej/HKdymX3Q5SMzBzxXPWosi2DfupMwwQtIdFhibqbWih7jPd477x+q0MNQusRi9+G
 8bjkNeXxtjjIUMzF4aw==
X-Proofpoint-ORIG-GUID: mpkIh8EVCbeQ8kRNFpSrOTeAtttlJd0z
X-Proofpoint-GUID: mpkIh8EVCbeQ8kRNFpSrOTeAtttlJd0z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA3NyBTYWx0ZWRfX7DTdK7V3Tbwt
 brJQGrV3kU7048Oa2hpR2fhB9vqjlmg65ONwuGRAUgMaVtdULdRa7DjcQEtsqntRky1IGyMdBbn
 C8jIcboTL0I01HYphkBZJutUWwAQ+Bt8cRMzCjLwlJY3c54wPQ5M
X-Authority-Analysis: v=2.4 cv=Ao97T+9P c=1 sm=1 tr=0 ts=6b2c269e cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=BqU2WV_vvsyTyxaotp0D:22 a=yPCof4ZbAAAA:8 a=VwQbUJbxAAAA:8
 a=gUmTgKSQ4YWOVddlQlcA:9 a=KyNij0fFSqC97Sht:21 a=O8hF6Hzn-FEA:10

Include the instructions and templates for checking backports,
re-auditing findings and reviewing the resulting reports.

Record checksums for the imported files and keep guidance specific
to the review runner in a separate document so the originals can
be checked against their sources.

Assisted-by: Codex:gpt-6.1-sol
Signed-off-by: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
---
 .../backport-correctness-review/SKILL.md      | 315 +++++++++++++
 .../references/review-checklist.md            |  98 ++++
 .../references/verdict-template.md            |  68 +++
 .../skills/broken-backport-re-audit/SKILL.md  | 125 ++++++
 .../references/code-evidence-format.md        |  38 ++
 .../references/report-template.md             |  71 +++
 .../skills/reaudit-report-reviewer/SKILL.md   | 420 ++++++++++++++++++
 scripts/ai-review/skills/runner-adapter.md    | 118 +++++
 scripts/ai-review/skills/source-manifest.json |  13 +
 9 files changed, 1266 insertions(+)
 create mode 100644 scripts/ai-review/skills/backport-correctness-review/SKILL.md
 create mode 100644 scripts/ai-review/skills/backport-correctness-review/references/review-checklist.md
 create mode 100644 scripts/ai-review/skills/backport-correctness-review/references/verdict-template.md
 create mode 100644 scripts/ai-review/skills/broken-backport-re-audit/SKILL.md
 create mode 100644 scripts/ai-review/skills/broken-backport-re-audit/references/code-evidence-format.md
 create mode 100644 scripts/ai-review/skills/broken-backport-re-audit/references/report-template.md
 create mode 100644 scripts/ai-review/skills/reaudit-report-reviewer/SKILL.md
 create mode 100644 scripts/ai-review/skills/runner-adapter.md
 create mode 100644 scripts/ai-review/skills/source-manifest.json

diff --git a/scripts/ai-review/skills/backport-correctness-review/SKILL.md b/scripts/ai-review/skills/backport-correctness-review/SKILL.md
new file mode 100644
index 000000000000..e5e0fc266999
--- /dev/null
+++ b/scripts/ai-review/skills/backport-correctness-review/SKILL.md
@@ -0,0 +1,315 @@
+---
+name: backport-correctness-review
+description: Review an applied or lore-sourced Linux kernel backport on a destination branch and determine whether it preserves upstream fix semantics. Use when given a target branch plus a backport commit/range or a lore.kernel.org patch link, with an upstream fix SHA or CVE ID when available, and you need a commit-pinned PASS/FAIL/BAIL correctness verdict.
+---
+
+# Backport Correctness Review
+
+## Overview
+
+Use this skill to audit whether an existing backport is semantically correct for a specific destination branch. The goal is to prove behavioral equivalence to upstream fix intent, not only patch/application success.
+
+## Required Inputs
+
+- repo path
+- destination branch/ref
+- one of:
+  - backport commit SHA or ordered backport commit range
+  - `lore.kernel.org` message/thread URL to apply with `b4 shazam`
+- optional upstream source (required for high-confidence verdict):
+  - upstream fix commit SHA
+  - CVE ID (to resolve canonical fix commit)
+- optional build/test commands for the destination branch
+
+## Hard Gates
+
+- If a lore link is provided, apply it with `b4 shazam` on a disposable branch from destination branch and record resulting SHAs.
+- Pin canonical upstream fix SHA before final verdict; if not possible from input or lore metadata, return `BAIL`.
+- Verify reviewed backport commit(s) are present on the destination branch (or disposable review branch created from it).
+- Enumerate every upstream semantic delta, then map each to destination code.
+- Build a destination symbol-location matrix for all upstream touched functions/helpers by symbol name, not by upstream file path.
+- If an upstream-touched symbol exists on destination in a different file, omission is not safe by default; map that delta to the relocated symbol implementation or mark `missing-or-incorrect`.
+- For each upstream delta that cannot be mapped directly by symbol/file, run semantic-neighbor search on destination (hunk anchors + callers/callees + vector fallback) before classification.
+- Allow `intentionally-omitted-safe` only when symbol-level evidence proves the upstream-touched behavior is absent or unreachable on destination and no equivalent local helper/caller path requires the same semantic change.
+- Do not mark `intentionally-omitted-safe` without negative semantic-neighbor evidence for that delta.
+- For each mapped delta, assign exactly one class:
+  - `present-exact`
+  - `present-adapted-equivalent`
+  - `intentionally-omitted-safe`
+  - `missing-or-incorrect`
+  - `ambiguous`
+- For each non-exact delta, tag the primary cause as one of:
+  - `missing-required`
+  - `present-equivalent`
+  - `not-required-downstream`
+  - `pure-branch-drift`
+- If any non-exact delta is caused by `missing-required` or `present-equivalent`, include a commit-pinned causality list (upstream SHA+subject, destination status, and affected delta IDs/locations) in the final report.
+- Require line/function evidence for every non-exact mapping.
+- Inspect caller/callee behavior when API/helper/state-machine drift could change semantics.
+- For omitted or relocated-helper deltas, inspect caller chains to prove that moved helpers, wrapper helpers, or duplicated local static helpers are handled.
+- Review additional backport-only changes and assess risk.
+- Return `FAIL` if any upstream-touched symbol remains unmapped while existing in destination.
+- Return `FAIL` if semantic-neighbor search finds destination-equivalent code paths for a delta but the backport does not apply equivalent semantics there.
+- Return `FAIL` if any mapping is `missing-or-incorrect`.
+- Return `BAIL` if required mapping evidence stays ambiguous.
+- Do not return `PASS` without a complete per-delta evidence table.
+
+## Workflow
+
+1. Resolve source input and establish reviewed backport commit(s).
+2. Pin canonical upstream fix and provenance.
+3. Extract upstream semantic deltas.
+4. Build a symbol-location matrix for upstream-touched functions/helpers on destination.
+5. Run semantic-neighbor search for unmapped or renamed/split deltas.
+6. Map each upstream delta to destination backport code.
+7. Validate adaptation safety and dependency context.
+8. Check scope and branch-specific regression risk.
+9. Run branch-appropriate build/test checks when available.
+10. Emit a structured PASS/FAIL/BAIL verdict.
+
+## Step 0: Optional Lore Apply via `b4 shazam`
+
+Use this step when the input source is a `lore.kernel.org` URL and reviewed backport SHAs are not pre-provided.
+
+```bash
+git -C <repo> switch <dest_branch>
+git -C <repo> switch -c review-b4-$(date +%s)
+b4 shazam <lore_url>
+git -C <repo> log --oneline --decorate -n <count>
+```
+
+Record:
+
+- lore URL and resolved message-id
+- exact `b4 shazam` command
+- resulting backport commit SHA list/range used for review
+
+If `b4 shazam` fails, applies unrelated commits, or leaves unclear scope, return `BAIL`.
+
+## Step 1: Pin Inputs and Provenance
+
+If input is a CVE ID, resolve canonical fix commit first:
+
+- `vulnsmcp.get_latest_fixed_commit`
+- `vulnsmcp.get_vulnerable_fixed_commits`
+- `vulnsmcp.get_cve`
+
+Validate references and branch containment:
+
+```bash
+git -C <repo> rev-parse <dest_branch> <backport_sha> <fix_sha>
+git -C <repo> branch --contains <backport_sha>
+git -C <repo> show -s --format='%H%n%s%n%b' <backport_sha>
+git -C <repo> show -s --format='%H%n%s%n%b' <fix_sha>
+```
+
+If source is lore URL and no fix SHA was provided, attempt to pin canonical upstream fix from:
+
+- `(cherry picked from commit <sha>)` trailer in the applied commit(s)
+- explicit upstream SHA in patch metadata
+
+If canonical fix SHA remains ambiguous, return `BAIL`.
+
+If one upstream fix was backported as multiple downstream commits, define explicit mapping order before deeper review.
+
+## Step 2: Extract Upstream Semantic Deltas
+
+Preferred tools:
+
+- `gitmcp.git_show_commit`
+- `gitmcp.git_show_commit_function`
+- `gitmcp.git_show_commit_lines`
+
+Capture the semantic intent per touched file/function:
+
+- guards and precondition changes
+- memory lifetime and reference ownership changes
+- locking or ordering changes
+- error-path and return-value behavior changes
+- state transition changes
+
+## Step 3: Build Destination Symbol-Location Matrix
+
+Before classifying any omission, locate each upstream-touched function/helper on destination by symbol name.
+Do not assume unchanged file paths.
+
+Preferred tools:
+
+- `semcode.find_function`
+- `gitmcp.git_grep`
+- `gitmcp.git_show_commit_function`
+
+Minimum required evidence per upstream-touched symbol:
+
+- upstream symbol name and upstream file/function location
+- destination symbol status: `same-file`, `relocated-file`, or `absent`
+- if relocated, destination file/function location and evidence snippet
+- if absent, evidence that no equivalent helper path is reachable for the affected delta
+
+Practical checks:
+
+```bash
+# symbol lookup on destination ref
+git -C <repo> grep -n "<function_name>" -- net/ include/ drivers/
+
+# optional semantic lookup
+# semcode.find_function(name=<function_name>, git_sha=<dest_ref>)
+```
+
+If symbol search returns likely collisions (for example static helpers with same name), disambiguate using surrounding code/callers before classification.
+
+## Step 4: Semantic-Neighbor Search for Renamed/Split Code
+
+Use this step when direct symbol mapping is absent/ambiguous or when helper/function names changed downstream.
+
+Goal:
+
+- detect equivalent code that still needs the upstream semantic fix even if function names/paths differ
+- prevent false `intentionally-omitted-safe` due to rename/split/rewrite drift
+
+Preferred tools:
+
+- `gitmcp.git_grep`
+- `semcode.grep_functions`
+- `semcode.vgrep_functions`
+- `semcode.find_callers`
+- `semcode.find_calls`
+- `semcode.find_callchain`
+
+Method per unmapped delta:
+
+1. Build a hunk fingerprint from upstream semantics:
+   - key guard predicates
+   - key state/flag/ownership mutations
+   - key macros/fields/constants
+2. Run exact and near-exact regex searches over destination function bodies.
+3. Trace caller/callee paths from upstream and destination analogs to locate moved helper logic.
+4. If regex/path search is sparse, run semantic vector search (`vgrep_functions`) for behavior-level matches.
+5. Record each candidate and classify:
+   - equivalent candidate fixed -> map as `present-adapted-equivalent`
+   - equivalent candidate not fixed -> `missing-or-incorrect`
+   - no credible candidate after documented negative search -> may be `intentionally-omitted-safe`
+
+Minimum evidence for omission safety:
+
+- at least one exact/regex search result set (or empty result) captured
+- at least one call-path search captured
+- optional vector search result captured when rename/split risk is high
+
+## Step 5: Map Deltas to Destination Backport
+
+For each upstream semantic delta, find destination implementation with:
+
+- `gitmcp.git_show_commit`
+- `gitmcp.git_blame_lines`
+- `gitmcp.git_blame_function`
+- `semcode.find_function`
+
+Record each mapping using `references/review-checklist.md`.
+For each non-exact mapping, also capture a cause tag (`missing-required`, `present-equivalent`, `not-required-downstream`, `pure-branch-drift`) and commit-pinned evidence.
+Include symbol-location evidence for the mapped destination location.
+For deltas requiring semantic-neighbor search, include search queries and candidate disposition.
+
+## Step 6: Validate Adaptations and Dependencies
+
+For non-exact mappings, prove why branch drift required adaptation and why it is still equivalent:
+
+- API/helper differences
+- structure/layout differences
+- state-machine differences
+- prerequisite availability differences (missing upstream dependencies vs already present-equivalent downstream commits)
+
+Review context with:
+
+- `semcode.find_calls`
+- `semcode.find_callers`
+- `semcode.find_callchain`
+- `gitmcp.git_grep`
+
+Additional omission safety gate:
+
+- If a delta is marked `intentionally-omitted-safe`, prove both:
+  - no required destination symbol implementation remains unpatched for that semantic delta
+  - caller/callee paths do not reintroduce the upstream bug behavior through a relocated or equivalent helper
+  - semantic-neighbor search did not find equivalent unfixed code paths
+
+If equivalence depends on behavior missing from destination branch and not supplied by the backport series, classify as `missing-or-incorrect`.
+
+## Step 7: Scope and Regression Checks
+
+Check backport scope versus upstream intent:
+
+```bash
+git -C <repo> show --stat <backport_sha>
+git -C <repo> diff --stat <backport_sha>^..<backport_sha>
+git -C <repo> range-diff <fix_sha>^..<fix_sha> <backport_sha>^..<backport_sha>
+```
+
+For multi-commit backports, compare full ranges with `range-diff`.
+
+Evaluate extra downstream-only changes for correctness risk:
+
+- dropped checks or side effects
+- widened behavior not required by upstream fix
+- weakened lifetime/locking guarantees
+
+## Step 8: Build/Test Confirmation
+
+Run destination-branch build/test commands when available.
+
+Minimum evidence:
+
+- build status
+- targeted test status when relevant tests exist
+- failures that affect verdict or confidence
+
+If tests are unavailable, include that as residual risk in final report.
+
+## Step 9: Verdict and Report
+
+Use `references/verdict-template.md`.
+
+Verdict policy:
+
+- `PASS`: all upstream semantic deltas are exact or justified equivalent, with no risky extras.
+- `FAIL`: one or more deltas are missing/incorrect, or backport-introduced differences create correctness risk.
+- `BAIL`: evidence is insufficient to establish semantic mapping confidently.
+
+Required report content:
+
+- source input (`CVE`, `FIX_SHA`, or `LORE_URL`)
+- `b4 shazam` evidence when lore input was used
+- destination branch and reviewed commit(s)
+- symbol-location matrix for upstream-touched functions/helpers (`same-file`/`relocated-file`/`absent`)
+- semantic-neighbor search evidence for each unmapped/renamed delta (queries, candidates, dispositions)
+- per-delta mapping table with classifications
+- causality table for non-exact deltas (missing upstream commits and present-equivalent mappings, with upstream->destination SHA mapping where applicable)
+- explicit omission-safety evidence for each `intentionally-omitted-safe` row
+- deviations and rationale
+- build/test evidence
+- residual risks and follow-up actions
+
+## Resources
+
+- `references/review-checklist.md`
+- `references/verdict-template.md`
+
+## Regression Tests
+
+Run the skill regression suite after changing this skill:
+
+```bash
+/path/to/skills/_shared/regression/run_skill_regressions.sh --skill backport-correctness-review
+```
+
+Optional live skill check (Codex execution + assertion for the `f72fb3be...` case):
+
+```bash
+/path/to/skills/_shared/regression/run_skill_regressions.sh --skill backport-correctness-review --live --repo /path/to/kernel/repo
+```
+
+Compatibility wrapper (same behavior, forwards to the shared harness):
+
+```bash
+/path/to/skills/backport-correctness-review/scripts/run_regression_tests.sh
+```
diff --git a/scripts/ai-review/skills/backport-correctness-review/references/review-checklist.md b/scripts/ai-review/skills/backport-correctness-review/references/review-checklist.md
new file mode 100644
index 000000000000..f5e78fe69707
--- /dev/null
+++ b/scripts/ai-review/skills/backport-correctness-review/references/review-checklist.md
@@ -0,0 +1,98 @@
+# Backport Correctness Review Checklist
+
+## 1. Input Sanity
+
+- [ ] Source input type captured: `CVE` | `FIX_SHA` | `LORE_URL`.
+- [ ] Canonical upstream fix SHA pinned.
+- [ ] Backport commit SHA/range pinned.
+- [ ] Destination branch pinned.
+- [ ] Backport commit(s) confirmed on destination branch.
+- [ ] Review scope states whether this is CVE-linked or direct fix review.
+
+## 1b. Lore Apply Evidence (if used)
+
+- [ ] `lore.kernel.org` URL and message-id recorded.
+- [ ] Exact `b4 shazam` command recorded.
+- [ ] Resulting backport commit SHA list/range recorded.
+- [ ] Apply branch ancestry from destination branch recorded.
+
+## 2. Upstream Intent Summary
+
+- [ ] One-paragraph upstream intent statement written.
+- [ ] Touched files/functions listed.
+- [ ] Security/correctness property being restored explicitly stated.
+
+## 2b. Symbol Relocation Gate
+
+- [ ] For every upstream-touched function/helper, destination symbol lookup by name is completed.
+- [ ] Symbol-location matrix recorded (`same-file` | `relocated-file` | `absent`).
+- [ ] Any relocated symbol has explicit upstream->destination file/function mapping evidence.
+- [ ] No omission is marked safe only because the upstream file path differs.
+- [ ] For each `intentionally-omitted-safe` candidate, evidence shows the relevant destination symbol is absent or unreachable for the affected behavior.
+- [ ] Caller/callee checks were run for relocated or omitted helper deltas.
+
+## 2c. Semantic-Neighbor Gate (Renamed/Split Helpers)
+
+- [ ] For each unmapped upstream delta, hunk fingerprint anchors were extracted (guards, key mutations, fields/macros).
+- [ ] Regex/function-body searches were run on destination (`git_grep`/`grep_functions`) and recorded.
+- [ ] Caller/callee path searches were run for the delta and recorded.
+- [ ] If rename/split risk is high, semantic vector search (`vgrep_functions`) was run or explicitly waived with rationale.
+- [ ] Candidate similar-code locations are listed with disposition (`equivalent-fixed`, `equivalent-unfixed`, `not-equivalent`).
+- [ ] `intentionally-omitted-safe` is used only after negative semantic-neighbor evidence.
+
+## 3. Delta Mapping Matrix
+
+Use one row per upstream semantic delta.
+
+| Delta ID | Upstream location | Upstream semantic change | Destination location | Class | Cause tag | Evidence (commit/function/lines) | Notes |
+|---|---|---|---|---|---|---|---|
+| D1 | `<file>:<function>:<lines>` | `<what changed and why>` | `<file>:<function>:<lines>` | `present-exact` | `pure-branch-drift` | `<sha + lines>` | |
+
+Class values:
+
+- `present-exact`
+- `present-adapted-equivalent`
+- `intentionally-omitted-safe`
+- `missing-or-incorrect`
+- `ambiguous`
+
+Cause tag values (required for non-exact classes):
+
+- `missing-required`
+- `present-equivalent`
+- `not-required-downstream`
+- `pure-branch-drift`
+
+## 4. Adaptation Safety Questions
+
+For each non-exact row, answer all:
+
+- [ ] Why exact code could not be applied on this branch.
+- [ ] Which destination API/helper/structure difference required adaptation.
+- [ ] Which destination code preserves the same guard/ownership/locking/error-path behavior.
+- [ ] Which evidence proves equivalence in caller/callee context.
+- [ ] If cause is `missing-required` or `present-equivalent`, the responsible upstream commit SHA+subject is recorded.
+- [ ] If cause is `present-equivalent`, upstream SHA -> destination equivalent SHA mapping is recorded with proof.
+- [ ] If class is `intentionally-omitted-safe`, omission safety is proven with symbol-location and call-path evidence (not only file-path mismatch).
+- [ ] If direct symbol mapping failed, semantic-neighbor evidence is attached and evaluated.
+
+## 5. Scope and Risk Checks
+
+- [ ] Backport-only extra changes identified.
+- [ ] Each extra change marked as required, harmless, or risky.
+- [ ] Any risky extra change linked to a `FAIL` verdict unless disproven.
+
+## 6. Validation Evidence
+
+- [ ] Build status captured.
+- [ ] Targeted tests captured or explicitly unavailable.
+- [ ] Missing validation called out as residual risk.
+
+## 7. Verdict Gate
+
+- `PASS` only if all rows are `present-exact`, `present-adapted-equivalent`, or `intentionally-omitted-safe`, with no unresolved risk.
+- `FAIL` if any row is `missing-or-incorrect`, or if extra changes introduce risk.
+- `BAIL` if any required row remains `ambiguous`.
+- `FAIL` if an upstream-touched symbol exists on destination but its semantic delta is not mapped.
+- `FAIL` if semantic-neighbor search finds equivalent unfixed destination code for any upstream delta.
+- Final report must include a non-exact-delta causality list when any row uses cause `missing-required` or `present-equivalent`.
diff --git a/scripts/ai-review/skills/backport-correctness-review/references/verdict-template.md b/scripts/ai-review/skills/backport-correctness-review/references/verdict-template.md
new file mode 100644
index 000000000000..10575dd96562
--- /dev/null
+++ b/scripts/ai-review/skills/backport-correctness-review/references/verdict-template.md
@@ -0,0 +1,68 @@
+# Backport Correctness Verdict
+
+## Scope
+
+- Destination branch: `<branch>`
+- Reviewed backport commit(s): `<sha or range>`
+- Upstream source: `CVE-XXXX-YYYY` or `FIX_SHA=<sha>` or `LORE_URL=<url>`
+- Canonical fix SHA: `<sha>`
+- Lore apply evidence (if used): `b4 shazam <url-or-msgid>`, resulting commits `<sha/range>`
+
+## Upstream Fix Intent
+
+`<2-5 lines describing the bug/security property and what the upstream fix enforces>`
+
+## Symbol Relocation Matrix
+
+| Upstream symbol | Upstream location | Destination status | Destination location | Evidence |
+|---|---|---|---|---|
+| `<func/helper>` | `<file:function>` | `same-file` \| `relocated-file` \| `absent` | `<file:function or n/a>` | `<find_function/git_grep/git_show refs>` |
+
+## Semantic-Neighbor Search Evidence (for unmapped/renamed deltas)
+
+| Delta ID | Search query/fingerprint | Candidate location(s) | Disposition | Evidence |
+|---|---|---|---|---|
+| `<D#>` | `<guards + key mutations + fields/macros>` | `<file:function[:line] or none>` | `equivalent-fixed` \| `equivalent-unfixed` \| `not-equivalent` | `<grep_functions/find_callchain/vgrep refs>` |
+
+## Delta Mapping Table
+
+| Delta ID | Upstream location | Destination location | Class | Cause tag | Evidence | Conclusion |
+|---|---|---|---|---|---|---|
+| D1 | `<file:function:lines>` | `<file:function:lines>` | `<class>` | `<missing-required|present-equivalent|not-required-downstream|pure-branch-drift>` | `<sha + lines/tools>` | `<why equivalent or not>` |
+
+## Missing-Commit Causality (if applicable)
+
+- `<upstream_sha> <subject>; STATUS=<missing-required|present-equivalent|not-required-downstream>; DEST_EQUIV=<sha|none>; DELTAS=<D1,D2,...>; EVIDENCE=<blame/show/range-diff refs>`
+- none
+
+## Adaptations and Omissions
+
+- `<adaptation or omission>`
+- Evidence:
+- Reasoning:
+- Risk:
+- Omission safety proof (required for `intentionally-omitted-safe`):
+- Semantic-neighbor negative evidence:
+
+## Extra Backport-Only Changes
+
+- `<change>`
+- Classification: `required` | `harmless` | `risky`
+- Rationale:
+
+## Build/Test Evidence
+
+- Build:
+- Tests:
+- Gaps:
+
+## Verdict
+
+- Result: `PASS` | `FAIL` | `BAIL`
+- Confidence: `high` | `medium` | `low`
+- Rationale:
+
+## Follow-up Actions
+
+1. `<action>`
+2. `<action>`
diff --git a/scripts/ai-review/skills/broken-backport-re-audit/SKILL.md b/scripts/ai-review/skills/broken-backport-re-audit/SKILL.md
new file mode 100644
index 000000000000..eb8ed65ce45c
--- /dev/null
+++ b/scripts/ai-review/skills/broken-backport-re-audit/SKILL.md
@@ -0,0 +1,125 @@
+---
+name: broken-backport-re-audit
+description: Revalidate suspected broken Linux kernel backports with deep, commit-pinned root-cause and impact analysis. Use when a user provides BAIL/FAIL report folders (for example `~/ai-artifacts/bail-fail-*`), broken backport SHAs, or commit ranges and asks for independent verification of backport problems.
+---
+
+# Broken Backport Re-Audit
+
+## Overview
+
+Use this skill to independently revalidate reported backport breakage and establish its root cause and impact with commit-pinned evidence. Skip exploitability scoring and reproducer design.
+
+When the user asks for "deep security analysis" or "security-researcher style", switch to high-depth mode:
+- reconstruct exact trigger-to-sink control flow,
+- prove object lifetime/refcount transitions,
+- distinguish source-proven effects from runtime observations.
+
+## Inputs
+
+Collect these before analysis:
+
+- Kernel repo path.
+- One or more report inputs:
+  - directory containing `*_last_message.md`, or
+  - merged report markdown.
+- Destination branch/tag window (for example `v6.12.77..v6.12.78`).
+- Optional but preferred: canonical upstream fix SHA(s), CVE ID, build/test command.
+
+## Workflow
+
+1. Inventory cases quickly.
+- Use `scripts/extract_bail_fail_cases.py` to summarize verdicts and candidate broken SHAs.
+- Prioritize `FAIL` entries; treat `BAIL` as unresolved confidence gaps, not confirmed breakage.
+
+2. Revalidate each `FAIL` with commit-pinned evidence.
+- Confirm reviewed commit and upstream fix pinning (`[ Upstream commit ... ]` trailers or explicit SHA).
+- Recheck semantic mismatch in destination code (missing prerequisite, contract drift, error-path mismatch, type/endianness mismatch).
+- Record file/function evidence for every claim.
+- Capture side-by-side code snippets for each key delta:
+  - one upstream snippet (canonical intent),
+  - one destination snippet (actual behavior).
+- Keep snippets short and focused (around 5-20 lines each) with exact file:line references.
+
+3. Classify breakage mode.
+- Use one primary class per case:
+  - `missing-required-prereq`
+  - `error-path-corruption-or-leak`
+  - `locking-or-lifetime-contract-break`
+  - `endianness-or-type-mismatch`
+  - `behavioral-no-op-or-regression`
+- Map to impact: boot delay, leak, WARN/OOPS risk, refcount imbalance, potential memory corruption.
+
+4. Perform deep security drilldown (mandatory in high-depth mode).
+- Build a privilege-annotated entry path map from user-triggerable interfaces to the broken sink function.
+- Add a causality timeline with exact transitions (for example `alloc -> init -> get -> put -> free`) and pinpoint where branch drift violates invariants.
+- Decide and state security relevance explicitly:
+  - `security-relevant`,
+  - `correctness-only (non-security)`,
+  - `undetermined (evidence gap)`.
+- Label the strongest demonstrated primitive:
+  - `dos-only`
+  - `refcount-leak-or-imbalance`
+  - `uaf-or-invalid-free-signal`
+  - `oob-or-type-confusion-signal`
+- Distinguish:
+  - observed deterministic outcomes,
+  - source-level effects that have not been observed at runtime.
+
+5. Report with strict structure.
+- Use `references/report-template.md`.
+- For each case, include:
+  - concrete brokenness and impact,
+  - paired upstream/destination evidence and commit-pinned causality,
+  - confidence and remaining evidence gaps.
+
+## Required Output Rules
+
+- Put findings first, ordered by severity.
+- Distinguish clearly:
+  - `Confirmed broken (FAIL)`,
+  - `Unproven due to evidence gap (BAIL)`.
+- For each `FAIL`, include `Security relevance:` with one of:
+  - `security-relevant`,
+  - `correctness-only (non-security)`,
+  - `undetermined (evidence gap)`.
+- For each `FAIL`, state the required privileges and affected configurations.
+- Even when `correctness-only (non-security)`, still provide:
+  - a concrete brokenness statement,
+  - upstream-vs-destination snippet pair,
+  - commit-pinned causality.
+- Destination snippet evidence must be pinned to the reviewed backport context (destination branch/tag window and reviewed SHA), not only current `HEAD`.
+- Do not finalize a `FAIL` without at least one upstream-vs-destination snippet pair for the primary broken delta.
+
+## Commands
+
+Summarize report cases:
+
+```bash
+python3 scripts/extract_bail_fail_cases.py ~/ai-artifacts/bail-fail-6.12.77..78
+```
+
+Scan multiple report sets and emit JSON:
+
+```bash
+python3 scripts/extract_bail_fail_cases.py \
+  ~/ai-artifacts/bail-fail-6.12.76..77 \
+  ~/ai-artifacts/bail-fail-6.12.77..78 \
+  --format json
+```
+
+Use the generated list as the queue for deeper per-case analysis.
+
+Grab focused code context by file and line:
+
+```bash
+python3 scripts/extract_code_context.py \
+  --repo /home/opc/linux \
+  --file drivers/scsi/scsi_scan.c \
+  --line 356 \
+  --context 8
+```
+
+## References
+
+- `references/code-evidence-format.md`
+- `references/report-template.md`
diff --git a/scripts/ai-review/skills/broken-backport-re-audit/references/code-evidence-format.md b/scripts/ai-review/skills/broken-backport-re-audit/references/code-evidence-format.md
new file mode 100644
index 000000000000..b15bbfeeea72
--- /dev/null
+++ b/scripts/ai-review/skills/broken-backport-re-audit/references/code-evidence-format.md
@@ -0,0 +1,38 @@
+# Code Evidence Format
+
+Use this format to show how badly a broken backport diverges from upstream intent.
+
+## Minimum per `FAIL` case
+
+- One primary broken delta.
+- One upstream snippet (canonical intent).
+- One destination snippet (actual behavior).
+- One short causality explanation tied to the snippets.
+
+## Snippet Rules
+
+- Keep each snippet focused: usually `5-20` lines.
+- Avoid huge function dumps unless strictly needed.
+- Include exact file and starting line for each snippet.
+- Prefer same logical location across upstream and destination when possible.
+- Highlight only relevant lines in explanation; do not rely on reader inference.
+
+## Good Example Shape
+
+1. Upstream snippet shows required precondition:
+```c
+if (!pp->use_linkup_irq)
+    dw_pcie_wait_for_link(pci);
+```
+2. Destination snippet shows missing semantic support:
+```c
+ret = dw_pcie_wait_for_link(pci);
+```
+3. Causality statement:
+- Upstream requires guarded wait, destination is unconditional, so backported flag assignment is a no-op in practice.
+
+## Evidence Quality
+
+- Use commit-pinned source for upstream snippet whenever possible.
+- Use current destination code (or reviewed backport commit snapshot) for destination snippet.
+- If snippet extraction is ambiguous, mark case as lower confidence and state the gap.
diff --git a/scripts/ai-review/skills/broken-backport-re-audit/references/report-template.md b/scripts/ai-review/skills/broken-backport-re-audit/references/report-template.md
new file mode 100644
index 000000000000..3403fef40975
--- /dev/null
+++ b/scripts/ai-review/skills/broken-backport-re-audit/references/report-template.md
@@ -0,0 +1,71 @@
+# Broken Backport Re-Audit Report
+
+Use this template for final output.
+
+## Scope
+
+- Repository:
+- Destination range/branch:
+- Report inputs:
+- Date/time (UTC):
+
+## Severity-Ordered Findings
+
+### 1. `<CASE-ID or REVIEWED-SHA>` (`FAIL`)
+
+- Brokenness statement:
+- Security relevance: `security-relevant` / `correctness-only (non-security)` / `undetermined (evidence gap)`
+- Canonical upstream fix:
+- Missing or incorrect semantic delta(s):
+- Commit-pinned causality:
+- Why this is dangerous:
+
+#### Code Snippet Evidence
+
+- Primary broken delta ID:
+- Upstream intent snippet (`<upstream-sha>:<abs-path>:<line>`):
+```c
+/* paste focused upstream snippet */
+```
+- Destination/backport behavior snippet (`<reviewed-sha or dest-ref>:<abs-path>:<line>`):
+```c
+/* paste focused destination snippet */
+```
+- Why these snippets prove semantic mismatch:
+
+#### Deep Causality Drilldown
+
+- Entry path map (interface -> call chain -> sink):
+- Lifetime/refcount timeline (`alloc/get/put/free` sequence):
+- Strongest demonstrated primitive (`dos-only` / `refcount-leak-or-imbalance` / `uaf-or-invalid-free-signal` / `oob-or-type-confusion-signal`):
+- Observed deterministic outcomes:
+- Source-level effects that have not been observed at runtime:
+
+#### Impact Boundary
+
+- Reachability (local/remote, privileges required):
+- Corruption potential:
+- Confidence:
+
+### 2. `<CASE-ID or REVIEWED-SHA>` (`FAIL`)
+
+- Repeat the same structure for each confirmed broken case.
+
+## Unresolved Cases (`BAIL`)
+
+- Case:
+- Missing evidence:
+- What is needed to move to PASS/FAIL:
+
+## Cross-Case Notes
+
+- Common missing prerequisites:
+- Shared subsystem risk:
+- Regression window:
+
+## Residual Risk and Next Actions
+
+1. Immediate containment action:
+2. Validation action:
+3. Backport/fix action:
+4. Monitoring action:
diff --git a/scripts/ai-review/skills/reaudit-report-reviewer/SKILL.md b/scripts/ai-review/skills/reaudit-report-reviewer/SKILL.md
new file mode 100644
index 000000000000..7404075dc3fb
--- /dev/null
+++ b/scripts/ai-review/skills/reaudit-report-reviewer/SKILL.md
@@ -0,0 +1,420 @@
+---
+name: reaudit-report-reviewer
+description: Verify Linux stable/backport re-audit findings, distinguish incorrect adaptations and missing dependencies from pre-existing downstream or inherited upstream issues, and draft simple, readable maintainer emails with concise downstream/upstream code evidence and verified fix status. Use for re-audit reports, FAIL/BAIL artifacts, or stable-review patch links when asked to explain findings or draft a review reply.
+---
+
+# Reaudit Report Reviewer
+
+## Purpose
+
+Use this skill after an AI-assisted re-audit or backport review has produced a
+suspected stable-tree problem. Independently verify each finding, establish
+where the problem originated, and draft a concise reply covering the affected
+path, concrete consequence, downstream versus upstream code, and known fix
+status. A re-audit finding is not automatically a defect introduced by the
+reviewed backport.
+
+Distinguish four situations:
+
+1. An incomplete or incorrect backport caused by a bad conflict resolution or
+   adaptation.
+2. A missing prerequisite or dependency leaves the backport ineffective or
+   incorrect.
+3. An issue already existed in the downstream branch and is being highlighted
+   by this review.
+4. The same issue exists or existed upstream and downstream inherits it; upstream may
+   still be affected or may have a verified later fix.
+
+These situations can overlap. Record the origin of each finding and its
+upstream status separately; for example, a pre-existing downstream issue may
+also be inherited from upstream. Explain any effect of the reviewed patch on
+that existing issue without attributing its introduction to the patch.
+An upstream defect may also arrive downstream with the reviewed patch; state
+that timing explicitly and distinguish it from an adaptation error.
+
+Lead with verified backport defects when present, then cover other verified
+findings with accurate attribution. Keep the detailed review report separate
+from the short maintainer email. Both must include relevant downstream and
+upstream code, but the email needs only the excerpts that demonstrate each
+finding. Keep prerequisite and independent later fixes distinct; explain
+these beside the finding in the email unless a separate section improves
+clarity. Repair instructions, revision requests, drop recommendations, and
+successful checks are not part of the default email. Include recommendations
+only when asked.
+
+If the user asks to "only point out problems", include verified findings with
+their origin, code comparison, consequence, and necessary uncertainty. Omit
+separate prerequisite, fix-status, and recommendation sections unless also
+requested, but retain any upstream status essential to explain the finding.
+Do not force a closing question.
+
+## Required Inputs
+
+Collect or infer:
+
+- Re-audit report path, pasted report text, or FAIL/BAIL artifact directory.
+- Stable review patch URL/message-id or applied backport commit SHA.
+- Target downstream branch or series, for example `6.12.y`.
+- Suspected upstream fix/prerequisite SHA(s), if the report names them.
+- Kernel repository path and the corresponding upstream repository/ref.
+
+If the stable review patch is on lore, fetch the message with `b4`:
+
+```bash
+b4 -n mbox --single-message -o - '<message-id-or-lore-url>'
+```
+
+Use the full thread only when reply context or reviewer discussion matters:
+
+```bash
+b4 -n mbox -o - '<message-id-or-lore-url>'
+```
+
+## Verification Workflow
+
+1. Read the report and extract actionable claims: reviewed patch, target
+   branch, upstream source commit, suspected dependency or adaptation error,
+   affected files/functions, and claimed consequence. Treat these as claims to
+   verify rather than established facts.
+
+2. Fetch the stable-review patch with `b4` when a lore reference is available.
+   Record its subject, branch/version, upstream commit trailer, touched
+   files/functions, and To/Cc context if drafting a reply.
+
+3. Pin and compare the relevant source states in git:
+   - Downstream immediately before the reviewed backport and after it. For an
+     unapplied patch, inspect its result in an isolated temporary checkout and
+     distinguish that result from the released branch state.
+   - The original upstream commit's parent and result, to establish the
+     intended fix semantics and any difference caused by adaptation.
+   - A verified current upstream ref and relevant later fixes, to determine
+     whether upstream still has the issue. Record the exact ref inspected;
+     an old upstream snapshot cannot establish current upstream status.
+   - Each suspected prerequisite or later fix, including its parent/result
+     and whether equivalent behavior already exists downstream.
+   Use `git show`, `git grep`, and focused `git log`/`git blame` history. Trace
+   callers, lifetime, locking, or error paths as needed to prove the outcome.
+
+4. Establish causality before classifying:
+   - Did the reviewed patch introduce or worsen the defect, or fail to supply
+     the upstream fix's intended behavior?
+   - Does a missing dependency supply an invariant actually required by this
+     patch? Prove the absence of equivalent downstream behavior; missing
+     ancestry alone is insufficient.
+   - Was the same failing path already reachable before the reviewed patch?
+     Similar code alone does not prove a pre-existing issue.
+   - Does upstream have the same reachable failing path and violated
+     invariant? Account for surrounding helpers and guards; identical lines
+     alone do not prove inherited behavior. Determine whether that upstream
+     defect was already downstream or arrived with the reviewed patch.
+   - If upstream fixed it later, is that a prerequisite for this patch or an
+     independent follow-up fix? Verify relevance and downstream equivalents
+     before calling a commit missing.
+
+5. Classify each finding using the definitions below. Keep origin, upstream
+   status, and confidence explicit. If multiple findings have different
+   causes, give each its own classification instead of forcing one verdict.
+
+6. Draft only confirmed findings or clearly labeled maintainer-confirmation
+   cases. Include all verified situations, even when none was introduced by
+   the backport. Do not turn inherited or pre-existing issues into objections
+   to the backport. Drafting does not authorize sending the email.
+
+## Finding Classification
+
+| Classification | Required evidence and email attribution |
+| --- | --- |
+| `confirmed-wrong-adaptation` | A conflict resolution, omitted hunk, or adaptation loses upstream fix semantics or introduces a defect. Identify the exact downstream/upstream difference and consequence. |
+| `confirmed-incomplete` | A required prerequisite/dependency behavior is missing downstream and the reviewed backport depends on it, leaving the intended fix ineffective or incorrect. Identify the missing invariant and verified commit/equivalent status. |
+| `confirmed-pre-existing-downstream` | The affected path and failure existed before the reviewed backport. State whether the patch leaves it unchanged, worsens it, or only partly addresses it, and whether upstream also has it. |
+| `confirmed-inherited-upstream` | Upstream has or had the same semantic defect and downstream inherits it. State whether it predates this downstream patch or arrives with it, whether inspected upstream remains affected or has a verified later fix, and whether downstream has equivalent fixed behavior. |
+| `needs-maintainer-confirmation` | A code issue is supported, but origin, required subsystem intent, or upstream status remains unresolved. State the specific uncertainty without asserting a backport regression. |
+| `bail` | The patch/state or necessary semantics cannot be verified sufficiently to support an email finding. |
+
+The first two classifications describe backport defects. The next two explain
+pre-existing downstream or inherited upstream behavior and may both apply to
+one finding. If requested, recommendations
+may additionally use `drop-recommended` or `take-prerequisite-recommended`;
+these do not replace the finding's classification.
+
+## Required Code Evidence
+
+For every finding, retain the full causal evidence in the review report.
+In the email, show the smallest directly verified downstream/upstream
+comparison that demonstrates the issue. Do not copy the full investigation
+into the reply. In the report, use this source-label pattern. In the email,
+a short prose lead-in such as "Upstream <SHA12> uses scoped cleanup:" can
+serve as the source label when the source state and location remain clear:
+
+```text
+Downstream (<branch/tag and pinned commit reference>):
+<path>:<function>:
+    <Relevant actual lines after the backport.>
+
+Upstream (<inspected ref and pinned commit reference>):
+<path>:<function>:
+    <Corresponding actual lines, preserving relative indentation.>
+```
+
+Use the commit reference rules below for each deliverable. Label each
+snippet's source and pin each source state once; subsequent labels may use
+its established role. If both snippets use the same file and function,
+identify that location once above the pair instead of repeating it.
+Keep downstream-before code in the report when it establishes origin or
+reachability; include it in the email only when needed to explain the claim.
+For a later upstream fix, distinguish upstream at the original fix from
+upstream after the follow-up. Show the relevant change rather than silently
+substituting newer code. If upstream remains affected, show its matching
+failing code and explain why the surrounding behavior is equivalent.
+
+Keep snippets small but retain any caller, guard, cleanup, or locking context
+needed for the claim. Do not invent code, present pseudocode as source, or use
+a text diff alone as proof. If a required source state is unavailable, state
+the evidence gap and use a qualified result or `bail` instead of asserting the
+comparison was verified.
+
+Establish these points for each finding in the review report, then summarize
+the relevant facts in the email without repeating the evidence:
+
+- What upstream fixed or assumed, or why the same bug remains upstream.
+- What downstream actually does before and after the reviewed patch.
+- Whether the patch caused, worsened, failed to fix, or simply exposed an
+  existing problem, and the invariant/code path proving that attribution.
+- The concrete bad outcome: UAF, NULL dereference, uninitialized return,
+  leak, WARN/OOPS risk, ineffective fix, regression, or test failure.
+- Whether upstream has a verified fix and whether downstream has equivalent
+  behavior; distinguish source evidence from an observed runtime failure.
+
+## Email Style
+
+### Keep the Reply Short
+
+Write a maintainer note, not a second review report. Use plain words and
+exact function names. Prefer "the backport leaves the pointer unset" to
+"the adaptation violates the initialization invariant". Keep classification
+labels, confidence scores, investigation history, and full causal traces in
+the report.
+
+- For one finding, use this flow: brief opening identifying the problem,
+  upstream/downstream excerpts, then a short causal explanation and relevant
+  fix status. Put either tree first, whichever makes the difference easier
+  to understand. Do not repeat the full explanation before and after code.
+- For several findings, keep the opening to one sentence identifying the
+  review scope. Then use one numbered point per finding, with its evidence
+  directly below it. State each finding's origin within that point.
+- Explain each issue in two or three short sentences: trigger and affected
+  path, consequence, and responsibility of the reviewed patch. Include
+  relevant upstream status beside the issue; use one additional sentence
+  when needed to distinguish a prerequisite from an independent later fix.
+- Aim for 80-140 words of prose for a single finding, excluding code, source
+  labels, and commit titles. This is a guide, not a quota or a reason to
+  omit necessary evidence or uncertainty.
+- Usually show 3-8 source lines per excerpt. Retain guards, locking, and
+  cleanup needed to prove the claim, even when that needs more lines.
+  Share evidence for related findings. If both trees have identical failing
+  code, show it once with both verified source states in the label.
+- Omit unrelated history, repeated conclusions, standalone summaries,
+  successful checks, and repair suggestions unless requested. Put verified
+  fix status beside the finding, without separate email sections by default.
+- State confirmed defects directly. Qualify only the unresolved claim;
+  distinguish source-based consequences from observed failures. Describe
+  inspected upstream state and search limits instead of asserting no fix
+  exists. Avoid exploit detail beyond the defensive consequence.
+- End with the causal explanation and necessary fix status, then the
+  sign-off. When the user requests a proposed action or supplies one in
+  their model reply, allow one concise, evidence-backed closing suggestion.
+  Do not force a closing question or repeat the conclusion.
+
+### Opening, Indentation, and Wrapping
+
+Start with `Hi Greg/Sasha,` unless the thread has different maintainers.
+After a blank line, use a natural opening such as "I ran an AI-assisted
+backport review and verified <problem> in <target>, <SHA12> (<title>)."
+Identify the reviewed patch and downstream version in the opening; do not
+require a fixed sentence or word order. Use the actual reviewed commit's
+12-character SHA, and include its verified title inline only when useful.
+For multiple findings, keep the opening to the review scope and explain
+individual problems below. Attribute existing or inherited issues accurately.
+Tie version claims to the specific bug or prerequisite change they describe.
+
+For an unapplied patch without a downstream commit, identify the verified
+upstream source commit and say its posted backport was checked on the target.
+Never invent a reviewed commit identifier.
+
+Every draft email must be plain text in a fenced `text` block. Saved email
+files contain only the plain-text body, without the Markdown fence. Use this
+layout consistently:
+
+- Greeting, ordinary paragraphs, source labels or prose lead-ins, and
+  sign-off start in column one. Use one blank line between paragraphs and
+  evidence blocks. A lead-in can replace a formal source heading.
+- Indent source excerpts by four spaces beneath their labels. Use spaces
+  instead of tabs and preserve relative code nesting; never flatten a
+  function body or align nested statements with their guards.
+- For numbered findings, use `1. ` and indent continuation lines and source
+  labels by three spaces. Code starts four spaces beyond its source label
+  (seven spaces total). Do not indent the whole email as a numbered list.
+- Keep a file/function label on its own line when it makes the source label
+  too long. If shared by both snippets, give it once above the comparison.
+  Mark omitted source lines with `/* ... */` at the code indentation level.
+- If source whitespace is normalized or reflowed, say so once beside the
+  comparison. Change only whitespace where semantics are unchanged; do not
+  split identifiers, change literals, or invent source lines.
+
+Hard-wrap every physical line to at most 72 characters, including spaces,
+indentation, code, commit references, URLs, and signature. Wrap prose and
+commit titles at whitespace; align continuation lines with their paragraph.
+For long source lines, use shorter verified excerpts or safe whitespace
+reflow while keeping the necessary context. Use a shorter verified reference
+instead of an overlong URL. Do not rely on mail-client wrapping.
+
+### Commit References Without Repetition
+
+In the review report, give each commit's full reference at first mention:
+
+```text
+commit: <12-character SHA> ("<complete verified title>")
+```
+
+Obtain complete titles with `git show --format=%s`; do not paraphrase them.
+In the email, identify the reviewed backport in the opening, with its title
+inline if useful. Pin other comparison states with a short SHA in the label
+or prose lead-in. Mention a prerequisite or independent later fix inline as
+`<SHA12> ("<complete verified title>")`, beside the sentence explaining its
+relevance. Avoid standalone `commit:` paragraphs in the email. Reuse an
+established short SHA or role instead of repeating the full reference.
+
+After identifying a commit, use its established role or short SHA when
+needed to distinguish source states. Do not repeat titles or full SHAs.
+Every excerpt must still map unambiguously to a verified pinned source.
+
+### Final Email Check
+
+Before returning or saving the draft, check every physical line for the
+72-character limit and inspect the rendered plain-text indentation. Confirm
+that each finding retains its trigger, consequence, origin, verified code
+comparison, and relevant fix status. Remove sentences that repeat those
+facts. Keep extra investigation detail in the report, not in the email.
+
+## Missing Prerequisite Fixes and Upstream Fix Status
+
+In the review report, place `Missing prerequisite fixes` after the findings
+when verified missing behavior is necessary for the reviewed patch. In the
+email, normally explain it beside the finding without a separate heading:
+
+- Follow the commit reference rules, with titles checked in git.
+- Link it to the finding/function and exact behavior it supplies.
+- Verify both commit absence and absence of equivalent destination behavior.
+- Distinguish needing that behavior from needing the entire commit. State
+  when a local equivalent would suffice without prescribing code changes.
+- Exclude optional refactors, unrelated history, and already-equivalent code.
+
+In the report, use `Upstream fix status` for a verified independent later fix
+or when shared upstream status needs additional explanation. In the email,
+normally include that status beside the finding. Identify the relevant
+upstream commit/ref, how it addresses the same path, and whether downstream
+contains the fix or equivalent behavior. If no fix was verified, describe the inspected
+upstream state and search limits rather than claiming no fix exists.
+
+A later commit fixing an inherited or pre-existing issue is not automatically
+a prerequisite. Only place it under prerequisites if the reviewed patch
+actually depends on its behavior. Listing either type of commit documents
+the situation; it does not automatically recommend cherry-picking it.
+
+## Recommendations Only When Requested
+
+In the report, keep requested recommendations in a separate
+`Suggested action` section after the findings and fix evidence. In the
+email, use one brief closing suggestion when requested, including when the
+user supplies an action-oriented model reply. Choose an evidence-backed
+action; do not require one for every review or call a fix simple without
+checking what it needs.
+
+Suggest taking a prerequisite when it directly establishes the required
+invariant, is small and stable-suitable, and the target has the same affected
+path after applying it. Suggest dropping the reviewed patch when it remains
+unsafe without a large unsuitable prerequisite stack or the target needs a
+custom fix that the posted patch does not supply. An unrelated pre-existing
+or inherited issue alone is not evidence that this patch should be dropped.
+
+Suggest maintainer confirmation when the mismatch is real but intended stable
+policy or a custom minimal fix requires subsystem judgment.
+
+Return `BAIL` instead of an objection email when the reviewed patch/branch
+cannot be pinned, the target state cannot be verified, or the finding lacks
+a proven semantic failure or necessary dependency. If only origin or current
+upstream status remains uncertain but the defect is proven, explain that
+specific limitation under `needs-maintainer-confirmation`.
+
+Discard unnecessary or already-equivalent prerequisite claims and assess the
+remaining findings. If no defect is confirmed, report that result instead of
+drafting an objection. A confirmed existing or inherited issue still deserves
+an accurately attributed reply when a draft is requested.
+
+## Output Format
+
+When asked to review and draft, produce:
+
+1. `Verdict:` classification(s) per finding, with confidence and upstream
+   status where relevant.
+2. `Findings:` verified defects with origin, path, consequence, and labeled
+   downstream/upstream code comparisons; downstream-before evidence when
+   needed to establish causality.
+3. `Missing prerequisite fixes:` only when verified.
+4. `Upstream fix status:` when relevant; keep independent fixes separate from
+   prerequisites.
+5. `Suggested action:` only when requested.
+6. `Draft reply:` a short plain-text email covering the same findings with
+   accurate attribution, compact code comparisons, and relevant fix status.
+   Follow the email style rather than copying the report structure.
+
+When asked only for the email, output just the draft. Respect a problems-only
+request as described above.
+
+## Email Template
+
+Use this single-finding outline as a layout guide, not fixed wording.
+Replace placeholders with verified facts and omit optional material. Use
+short prose lead-ins for the snippets; identify a shared file/function once
+when needed. If source whitespace is changed, note that once beside the
+comparison. Keep commit titles inline and wrap them as needed.
+
+```text
+Hi Greg/Sasha,
+
+I ran an AI-assisted backport review and verified <problem> in
+<target>, <SHA12> ("<optional complete verified patch title>").
+
+Upstream <SHA12> uses <relevant behavior> in <function>:
+
+    <verified source lines, with relative indentation preserved>
+
+But <target> retains <contrasting behavior>:
+
+    <verified corresponding lines, preserving relative indentation>
+
+<Trigger and concrete consequence. Why the patch is responsible, or
+why the issue is inherited/pre-existing. Relevant prerequisite or
+later fix, with its inline reference and downstream equivalent status.>
+
+<Optional, when requested: one brief, supported proposed action.>
+
+Thanks,
+<sender>
+```
+
+For multiple findings, use this layout after the one-sentence opening.
+Repeat the point for each issue, retaining the three-space continuation
+indent and seven-space code indent. Do not copy the report's headings.
+
+```text
+1. <Trigger and consequence. Why the patch is or is not responsible.>
+   <Necessary upstream status or uncertainty, without repetition.>
+
+   <shared path>:<function>():
+   Downstream (<target>, reviewed backport):
+       <verified source lines>
+
+   Upstream (<verified ref>, <SHA12>):
+       <verified corresponding source lines>
+```
diff --git a/scripts/ai-review/skills/runner-adapter.md b/scripts/ai-review/skills/runner-adapter.md
new file mode 100644
index 000000000000..f37280188c62
--- /dev/null
+++ b/scripts/ai-review/skills/runner-adapter.md
@@ -0,0 +1,118 @@
+# Direct API runner adapter
+
+This adapter takes precedence over execution examples and output transport in
+the original skill. Preserve its semantic checks, evidence gates and report
+detail. The original Markdown files are bundled verbatim with hashes in
+`source-manifest.json`; the adapter supplies this runner's environment.
+
+## Inputs and inspection
+
+The case provides an already-applied commit, parent, base and completed queue
+tip. Verify provenance using commit metadata. Do not apply lore patches,
+create branches, write files, build, execute reproducers or send mail. There
+is no shell, MCP server, web search, vector index or script executor here.
+All bundled Markdown references are already in the prompt.
+
+Translate inspection examples into `inspect_git` operations:
+
+| Original operation | Available equivalent |
+|---|---|
+| git show / git_show_commit | `commit` for metadata and parent IDs, then `diff` against the parent |
+| git show lines / find_function | `search` for the symbol, then `file` to read its entire implementation |
+| git grep / grep_functions | `search`, with `regex=true` for extended regex; omit path for tree-wide lookup |
+| find_calls / find_callers / find_callchain | search symbol references and inspect each relevant caller and callee at the pinned revision |
+| git log / find_commit | `history`, optionally with a literal `query` to find changes in occurrence count (`git log -S`) |
+| blame / dependency provenance | `blame`, then `commit` and `diff` for the identified commits |
+| branch containment | `ancestor` with explicit commit IDs |
+| range-diff | inspect both parent-to-result diffs and account for every semantic delta and downstream-only change |
+
+Read continuation pages using `next_offset` for non-file output. For files,
+advance `start_line` by `lines` until the relevant implementation is complete.
+Search all destination paths before classifying a symbol as absent. For
+renamed or split code, use several hunk fingerprints (guards, fields, state
+mutations, constants) and inspect caller paths. Record searches and candidate
+dispositions. These searches do not provide vector-search equivalence. If
+renamed behavior or a required call path remains unresolved, use the
+stage-specific unresolved-evidence verdict: BAIL for correctness/re-audit,
+bail for the final reviewer. Do not assert safe omission. Never claim an
+unavailable tool was used.
+
+## Verdict scope and report content
+
+Report both the isolated reviewed commit and the completed queue. For each
+defect say whether it is introduced by adaptation, inherited from upstream,
+pre-existing downstream, repaired later in the queue, or still present at the
+tip. Include the repairing commit and source evidence when applicable.
+
+For correctness and re-audit only, the top-level JSON verdict addresses the
+completed queue: FAIL for a proven remaining backport defect, BAIL for
+unresolved required evidence, and PASS when all intended deltas are preserved
+and no backport defect remains. A repaired intermediate defect must remain
+visible in the report even when the top-level verdict is PASS. The final
+reviewer instead uses exactly one of confirmed-incomplete,
+confirmed-wrong-adaptation, confirmed-pre-existing-downstream,
+confirmed-inherited-upstream, needs-maintainer-confirmation, bail, or
+no-confirmed-defect as the top-level JSON verdict, applying the original
+reviewer classification definitions to the completed queue. Lead with a
+backport-defect classification when one is verified; otherwise use the
+verified existing or inherited issue's classification. Preserve overlapping
+classifications per finding in the report. Never use PASS, FAIL, or BAIL as
+the reviewer routing verdict. An unrelated pre-existing or inherited bug
+alone does not establish a broken backport or justify dropping it. Review
+non-code patches against their full intended change too.
+
+Correctness reports must retain the original verdict-template structure:
+scope/provenance, upstream intent, symbol-location matrix, semantic-neighbor
+search evidence where needed, complete per-delta table, non-exact causality,
+omission proofs, downstream-only changes, validation limits, and confidence.
+Do not return PASS with unmapped deltas, unresolved equivalents, unread
+consequential evidence, or unsupported omission claims. Mark inapplicable
+sections explicitly and explain why.
+
+Re-audits must first challenge each earlier claim independently. Include
+paired upstream/destination snippets, parent comparison, concrete consequence,
+privilege/configuration constraints, and security relevance. Missing evidence
+is not confirmation. Distinguish source-level findings from runtime evidence;
+use `not reproduced` for unobserved runtime effects. Do not request
+exploitability scoring or reproducer plans.
+
+The final reviewer independently checks remaining findings at the queue tip
+and follows the original skill's evidence and email style requirements.
+Keep the detailed report separate from the short draft, with verified source
+comparisons and accurate origin attribution in both. Explain prerequisites
+and independent later fixes beside the relevant email finding. Use
+`no-confirmed-defect` when no reported defect is confirmed at the queue tip,
+and produce no draft in that case or for `bail`. A verified pre-existing or
+inherited issue may have an accurately attributed draft; do not present it
+as a backport regression. Do not invent mail recipients, a thread or a
+sender. Drafting does not send anything.
+
+Return the runner's JSON envelope. Put the complete human-readable report in
+`report`; only the final reviewer may populate `draft_reply`, as a plain-text
+email body without Markdown fences. For correctness and re-audit, begin the
+report with `Verdict: PASS`, `Verdict: FAIL`, or
+`Verdict: BAIL`, matching the top-level verdict. For the final reviewer, begin
+the report with `Verdict: <classification>`, using the exact same
+classification as the top-level JSON verdict. Historical commit-level verdicts
+belong inside the report, never in the routing field.
+
+## Focused context checks
+
+For each new early return, continue, or skip predicate, enumerate the
+downstream checks that it bypasses. Compare independent upstream guards in
+caller and callee paths with their destination equivalents, including guards
+outside the changed hunks. Before returning PASS, trace concrete access and
+state combinations through the parent, upstream, applied commit, and final
+queue source to establish whether the bypass preserves the intended checks.
+
+When common cleanup, reset, or ownership handling is removed or responsibility
+is transferred to callbacks, inventory the affected destination implementations.
+Verify every relevant success and error contract against upstream and the
+parent, including branch-specific implementations outside the changed hunks.
+Check who initializes, transfers, releases, or clears each affected resource
+or state value on every relevant exit path.
+
+Inspect the isolated applied commit before using a later repair as proof of
+correctness. Establish its behavior against the parent and upstream first,
+then inspect final queue source separately. Preserve any intermediate defect
+and its repairing commit in the report even when the final queue passes.
diff --git a/scripts/ai-review/skills/source-manifest.json b/scripts/ai-review/skills/source-manifest.json
new file mode 100644
index 000000000000..a2137aea027b
--- /dev/null
+++ b/scripts/ai-review/skills/source-manifest.json
@@ -0,0 +1,13 @@
+{
+  "source": "~/.codex/skills",
+  "captured": "2026-12-06",
+  "sha256": {
+    "backport-correctness-review/SKILL.md": "194840e2b04947174325b55b0bf290894939accf05b9f6c478703407cdd28c2e",
+    "backport-correctness-review/references/review-checklist.md": "c9d11945916d20a5c946b75979a1f3d5c0917dfc6751b1d36f6a7876aa3baf20",
+    "backport-correctness-review/references/verdict-template.md": "442353210d59ce8b8877ff701a3accf3c8bbad64a9683be9ccefa8db96d1689d",
+    "broken-backport-re-audit/SKILL.md": "984b6f488171d509701c50cbd9411a26363e1b8ee1ab250ef9494dddd83c559a",
+    "broken-backport-re-audit/references/code-evidence-format.md": "6162a1f8237192cfd9483e34d602e1f0c5e65428dd0ad858d2b25b7324efef44",
+    "broken-backport-re-audit/references/report-template.md": "95d069954483e1d3eea41a9f885add5d8bcd7bb89fff1e61aebcb0ae94484258",
+    "reaudit-report-reviewer/SKILL.md": "868794844ae61a6ae5e2c5d2b0b906f47e7bfe4207862b2bed41f95654f2b8e7"
+  }
+}
-- 
2.55.0

