Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.165.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798055595;
	b=zagntoguSyRPd6vXUOyIa8rYs+k9a9qx0rS9kyb3lYlGv+u8RDdAZapTcL1HLKU6bLRo
	 eTTBzoLgKmx0YBeYRxuq0xRdOmndYs4EhDeCNS0aUKT946S6gJbtCNY4gFt0GyJUrGyBe
	 IZxIIO5ojt+tMTzZkk92OTyD67fmrjFoBxuqATWHIPSlmzzTffckqbEwCNcBXcsFS9TRi
	 AA1rllr2o4exzswvium44LdfoQuY+rSRqoiWhSItexMYqpqiAuaPiF6S7j3HzCDGWALnS
	 kKYZvQ+wbY2uV9hF7uXqGTfXsDmPdY2IIyKmNwc2b5cHi1eMFjY573SEsjiZESmnS7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798055595;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Proofpoint-Reinject:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info;
	bh=THbJSmZV2dUFQ8Ga1nwFRra+w6KOwp0i1gXo7P6Aq4I=;
	b=h6USdSvqFkyZUCesLy6PyyNbfNmUiPs2QCuxPrOwRBSqFVUO/JdvsCtv/5syGgp+rXdt
	 0ildJAgR9+1dzH4JOY6VE8OrzPblvdnaCkYbSIWfVUifBXY5tfzpJaCyk41C8iudm2B5L
	 J0KucHOydGv56hTHnupnTjxPhrOdI2PM/o61ZjFhwHO2JpsZZ3TECo+jM1065CNrXkwol
	 ER7lHpm1n4GOlN9B8r/l3EjpWuEZr4IsfaFxe4YTIb3pITTNS6RfJKqopCxdtTvaHSI4B
	 VOm9PnKGAu2Zl0TJ+ctthWYRSVvL8IIzMHXYQslM4/tWH4ViNuZwQPVPJfZvGwXFOkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=g4QIvOXb;
	arc=none smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC317606A339
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 19:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC317606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=g4QIvOXb
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNC10cX2200575;
	Wed, 23 Dec 2026 19:53:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=corp-2026-11-19; bh=THbJS
	mZV2dUFQ8Ga1nwFRra+w6KOwp0i1gXo7P6Aq4I=; b=g4QIvOXbstpOhu5px3Mi2
	p3VUHMTMoWDZITfKMa30Lwr0d651kkd0yzJt/IWYQpQcWcHFbhMPRC6xKu5HeAh+
	4rsAQpfQbhdXI0xysIHVoIu2lBc1BjFkuPVb4OollZ2GEVdSzBMrdD5MtoRmC/sZ
	wvjiioOFBWsq7bMIbHb1f0nJ3H/YZz5eGAYcvLDb+dWC3VlIzH+6WwVzVtq5hEqX
	C72yzsGoRqm93P9cpEDeGrU2jLeLceQTba6uQPSAnslY4ZRTv0vaQVS08RwoPUIQ
	X+0JunbTrU/SosHCbWc7ZKO88dnz0L9o9sSSGbl1dMoW/uzk8nKd0eRh/eYAkXIq
	g==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jnkd2dkdc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Wed, 23 Dec 2026 19:53:10 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNJO6vt150154;
	Wed, 23 Dec 2026 19:53:09 GMT
Received: from ca-dev112.us.oracle.com (ca-dev112.us.oracle.com [10.129.136.47])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id 4jrk7f32gv-14;
	Wed, 23 Dec 2026 19:53:09 +0000 (GMT)
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
To: stable@vger.kernel.org, gregkh@linuxfoundation.org, sashal@kernel.org
Cc: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Subject: [RFC stable-queue 13/16] scripts: ai-review: retry failed stages from a saved run
Date: Wed, 23 Dec 2026 11:52:40 -0800
Message-ID: <20261223195246.860138-14-harshit.m.mogalapalli@oracle.com>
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
X-Proofpoint-GUID: ZVLGmN4alIrOzkHo0R6_arrmnIqcb0dz
X-Proofpoint-ORIG-GUID: ZVLGmN4alIrOzkHo0R6_arrmnIqcb0dz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA3NyBTYWx0ZWRfX2JN70t6Blb5o
 nrr76Xp2WEH+xCe7FUPFQvhObLpXrB+A+aUyB8tmBoGMmWGF+i+j5z3MIygjLBXt8yKjc5hqNjj
 cDvbCr4mhQxVBrAb4bcRND5to6v7VCapvku3jFt1T/bU8RYv5ug+0OqS6oLHrUdftQiZnDCaftP
 MIUXJhySJ4+gMbXs/syWe1j9MdrGsaotgD3eA9S4AZSGP/g9CtgMGl7XmcMaxTn3fuY7dlFieX0
 2xvEiyPBpSdMkN4uLuKP8O+dBJE9FNizQ4OYLLhTmYlqRQZvxLXMdIbEG0Y8i7Q3yUJeceLFDO/
 8p7qj2bW80ThcDdq4a5jiyo99+RRpXBJ3SpaHLAmk7pydE7j//fLi6bRUAlZYLiIJb3y4gWlqyE
 Fha3ZE9eM+eR8rxtxvfoJOpu2Pl8D6HCY8wwZsB2ZqY6nmPrcHRwn4UQmVxKLG9IQ3phLxqhIGL
 X8++cAKOWpj/cUqT0Sw==
X-Authority-Analysis: v=2.4 cv=CtAq4X4D c=1 sm=1 tr=0 ts=6b2c26a6 cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=7Gl3-_t3PgB9XO-mQDs3:22 a=yPCof4ZbAAAA:8 a=bEJJzAe90fLsJrWttQUA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA3NyBTYWx0ZWRfXzFvOz7+x1WyL
 RQgpJX1A7Nl+zUf/MvfExDlqqw5xgjus66xXpONk0wrt0jErHyWTvoyTvk82B9PXe1HSARz/4b7
 bQmgkDsHKLN5yhF9amA3kWGVHwuzwNqSvpMLl9CsEBOfFqWs8UYA

A patch may leave the queue before a failed review can be retried.
Use the queue and kernel revisions recorded in the saved run so the
retry examines the same source even after the queue advances.

Allow higher request and token limits on retry. Keep completed
reviews and run any follow-up stages the new verdict requires.

Add --reviewer-only to revisit re-audit FAIL results with new
reviewer settings without repeating the earlier stages.

Assisted-by: Codex:gpt-6.1-sol
Signed-off-by: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
---
 scripts/ai-review/README.md                |  68 ++++-
 scripts/ai-review/queue_review/agent.py    |   4 +-
 scripts/ai-review/queue_review/cli.py      | 150 +++++++++--
 scripts/ai-review/queue_review/retry.py    | 282 +++++++++++++++++++++
 scripts/ai-review/queue_review/workflow.py |  38 ++-
 scripts/ai-review/tests/test_cli.py        | 213 +++++++++++++++-
 6 files changed, 721 insertions(+), 34 deletions(-)
 create mode 100644 scripts/ai-review/queue_review/retry.py

diff --git a/scripts/ai-review/README.md b/scripts/ai-review/README.md
index 7eb27c85d538..1957070fe5c8 100644
--- a/scripts/ai-review/README.md
+++ b/scripts/ai-review/README.md
@@ -59,6 +59,11 @@ python3 scripts/ai-review/run_review.py run \
 python3 scripts/ai-review/run_review.py run \
   --config "$HOME/.config/stable-queue-review/config.toml"
 
+# Preview an error-only retry; remove --dry-run to execute it.
+python3 scripts/ai-review/run_review.py run \
+  --config "$HOME/.config/stable-queue-review/config.toml" \
+  --retry-errors-only --dry-run
+
 # Restrict an invocation explicitly, or stop after one review phase.
 python3 scripts/ai-review/run_review.py run \
   --config "$HOME/.config/stable-queue-review/config.toml" \
@@ -184,7 +189,13 @@ are not reusable. Results from the old Codex workflow are not imported.
 # Deliberately reassess all patches, including unchanged identities.
 python3 scripts/ai-review/run_review.py run --config /path/to/config.toml --force
 
-# Reassess only the final reviewer; normal prerequisite stages still run/resume.
+# Reassess saved reaudit FAIL reports; never run correctness or reaudit.
+python3 scripts/ai-review/run_review.py run --config /path/to/config.toml \
+  --reviewer-only --retry-from /path/to/saved/summary.json --dry-run
+# Remove --dry-run to execute. Omit --retry-from to use latest-summary.json.
+
+# Force the final reviewer within a normal full pipeline run.
+# Earlier stages run again if code/settings changes invalidate their caches.
 python3 scripts/ai-review/run_review.py run --config /path/to/config.toml \
   --force-stage reviewer
 
@@ -213,6 +224,44 @@ reusable. Unselected series retain their previous inventory. There is no
 automatic history deletion or destructive database trimming. `status --history`
 shows the latest 50 snapshots and attempts, including artifact locations.
 
+### Retrying errors after increasing budgets
+
+`run --reviewer-only` loads a saved summary using the same pinned snapshot and
+artifact validation as error-only retries. It reassesses every completed reaudit
+FAIL, including reports with an existing reviewer result. It preserves earlier
+stage results and errors without scheduling them, and never prepares the current
+queue. It accepts `--retry-from` and `--dry-run`. Historical reports retain their
+original model and instruction provenance; the reviewer uses current settings.
+Source configuration, pinned snapshots, report integrity and patch/tree identity
+are validated. Original reports remain available in their run directories.
+
+`run --retry-errors-only` uses `latest-summary.json` by default. It retries
+errored or interrupted stages and any follow-up stages required by their new
+verdicts. Completed PASS, FAIL, BAIL, and final reviewer results are retained.
+For older runs that stopped at correctness BAIL, it schedules the missing
+re-audit while preserving that correctness result.
+`--retry-from /path/to/summary.json` selects a specific baseline; `--through`
+limits the stages considered. With `--dry-run`, this mode prints the retry
+plan without preparing sources, writing state, or making API calls.
+
+This is explicit reuse of the baseline reports, including across runner-code
+updates, rather than reassessment under the updated engine. The saved queue
+revision, source pins, review instructions, artifact integrity, models and other review
+settings are verified. Only increases to `max_request_bytes` and
+`max_total_tokens`, plus worker-count or credential-variable changes, are
+allowed. Historical reports retain their original provenance and cache keys.
+New summaries record settings and per-result context for repeated retries.
+The current checkout's HEAD may advance: retries use the saved snapshot and
+retained kernel objects, without preparing or fetching the current queue.
+The baseline must record review context or have verified migration metadata
+in a `retry-context.json` sidecar bound to the exact summary. Older artifacts
+are validated against their original cache keys and are not rewritten.
+
+This mode cannot combine with `--force`, `--force-stage`, `--retry-bail`,
+`--refresh`, or `--prepare-only`. A normal run keeps the existing conservative
+cache invalidation behavior. ERROR is an incomplete execution, not a patch
+verdict; a retained re-audit BAIL still requires an explicit reassessment.
+
 ## Artifacts, limits, and scheduling
 
 The workspace contains:
@@ -243,6 +292,23 @@ error messages are not logged; bounded error code/type/parameter, request ID,
 request size, output-token setting, and fixed diagnostic descriptions are
 included when available. Errors and artifact paths are printed at completion.
 
+For HTTP 400 errors, retry the failed stages with diagnostics while retaining
+completed reviews (including BAIL):
+
+```sh
+python3 run_review.py run --config ~/.config/stable-queue/config.toml --series 6.12 \
+  --retry-errors-only --retry-from /path/to/run/summary.json --dry-run
+# Remove --dry-run to execute the displayed plan.
+```
+
+HTTP 400 is not retried automatically: unchanged invalid requests usually fail
+again. Use the reported parameter/reason to correct provider settings or request
+handling. `max_total_tokens` is cumulative usage across requests, and
+`max_request_bytes` is a local byte limit; increasing either does not enlarge a
+model's context window. Reducing workers addresses concurrency/rate limits,
+not a confirmed invalid request. Changing model or analysis settings requires a
+normal run; error-only retries deliberately validate the original settings.
+
 The runner prints each completion and a heartbeat while waiting on AI work.
 Exit codes: **0** for completed selected work without unresolved findings,
 **1** for preparation/review errors or unresolved findings, **2** for setup
diff --git a/scripts/ai-review/queue_review/agent.py b/scripts/ai-review/queue_review/agent.py
index 5d23389c0b85..97fa7baa6d20 100644
--- a/scripts/ai-review/queue_review/agent.py
+++ b/scripts/ai-review/queue_review/agent.py
@@ -63,7 +63,7 @@ def engine_digest():
     return digest({p.name: p.read_text() for p in sorted(root.glob("*.py"))})
 
 
-def cache_key(case, stage, cfg, previous, skill):
+def cache_key(case, stage, cfg, previous, skill, *, engine=None):
     # Worker count and credentials do not change analysis semantics.
     settings = {k: v for k, v in cfg.items() if k not in ("workers", "api_key_env")}
     return digest(
@@ -75,7 +75,7 @@ def cache_key(case, stage, cfg, previous, skill):
             settings,
             CONTRACT,
             skill,
-            engine_digest(),
+            engine_digest() if engine is None else engine,
             previous.get("result_digest") if previous else None,
         ]
     )
diff --git a/scripts/ai-review/queue_review/cli.py b/scripts/ai-review/queue_review/cli.py
index be8ca410d96c..ceebd134216c 100644
--- a/scripts/ai-review/queue_review/cli.py
+++ b/scripts/ai-review/queue_review/cli.py
@@ -12,6 +12,7 @@ from pathlib import Path
 from .common import ReviewError, atomic_json, atomic_text, digest, git
 from .config import STAGES, load
 from .queue import fetch_evidence, inventory, kernel_repo, prepare, snapshot
+from .retry import ErrorRetry, review_context
 from .state import State, workspace_lock
 from .workflow import Redactor, Workflow, markdown, needs_attention, summary_rows
 
@@ -39,6 +40,21 @@ def parser():
     cli.add_argument("--force", action="store_true", help="Ignore completed stage caches")
     cli.add_argument("--force-stage", choices=STAGES)
     cli.add_argument("--retry-bail", action="store_true")
+    cli.add_argument(
+        "--reviewer-only",
+        action="store_true",
+        help="Reassess saved reaudit FAIL reports without running correctness or reaudit",
+    )
+    cli.add_argument(
+        "--retry-errors-only",
+        action="store_true",
+        help="Retry errors from a saved run; retain completed results, including BAIL",
+    )
+    cli.add_argument(
+        "--retry-from",
+        type=Path,
+        help="Baseline for --retry-errors-only or --reviewer-only (default: latest-summary.json)",
+    )
     cli.add_argument(
         "--history",
         action="store_true",
@@ -47,10 +63,106 @@ def parser():
     return cli
 
 
+def write_summary(cfg, redact, revision, rows, errors, *, prepared_only=False, retry_from=None):
+    root = cfg["workspace"]
+    state = State(root, readonly=True)
+    summaries = summary_rows(rows)
+    stage_results = [v for row in summaries for v in row["stages"].values()]
+    unique_attempts = {
+        value.get("attempt", value.get("artifact")): value
+        for value in stage_results
+        if not value.get("reused")
+    }
+    summary = {
+        "queue_revision": revision,
+        "series": cfg["series"],
+        "created": time.time(),
+        "prepared_only": prepared_only,
+        "cases": summaries,
+        "errors": errors,
+        "inventory": state.counts(),
+        "new_tokens": sum(v.get("total_tokens", 0) for v in unique_attempts.values()),
+        "cached_results": sum(
+            v["status"] == "complete" and bool(v.get("reused")) for v in stage_results
+        ),
+        "review_context": review_context(cfg),
+    }
+    if retry_from is not None:
+        summary["retry_from"] = str(retry_from)
+    summary = redact.value(summary)
+    report = redact.text(markdown(summary, state))
+    output = root / "runs" / str(time.time_ns())
+    atomic_json(output / "summary.json", summary)
+    atomic_text(output / "summary.md", report)
+    atomic_json(root / "latest-summary.json", summary)
+    atomic_text(root / "latest-summary.md", report)
+    print(f"Report: {output / 'summary.md'}")
+    print(json.dumps(state.counts(), sort_keys=True))
+    return 1 if errors or (not prepared_only and needs_attention(rows)) else 0
+
+
+def retry_errors(cfg, args, redact):
+    root = cfg["workspace"]
+    baseline = args.retry_from or root / "latest-summary.json"
+
+    def prepare_retry(readonly):
+        state = State(root, readonly=readonly)
+        retry = ErrorRetry(cfg, state, baseline, args.through, reviewer_only=args.reviewer_only)
+        print(json.dumps(redact.value(retry.plan()), indent=2), flush=True)
+        return state, retry
+
+    if args.dry_run:
+        prepare_retry(readonly=True)
+        return 0
+    with workspace_lock(root):
+        state, retry = prepare_retry(readonly=False)
+        if args.reviewer_only:
+            args.force_stage = "reviewer"
+        state.recover()
+        rows = Workflow(cfg, state, root / "kernel.git", args, retry=retry).run(
+            retry.cases, emit=lambda message: print(redact.text(message), flush=True)
+        )
+        return write_summary(
+            cfg,
+            redact,
+            retry.summary["queue_revision"],
+            rows,
+            [],
+            retry_from=baseline,
+        )
+
+
 def main(argv=None):
     args = parser().parse_args(argv)
     redact = None
     try:
+        if args.retry_from and not (args.retry_errors_only or args.reviewer_only):
+            raise ReviewError("--retry-from requires --retry-errors-only or --reviewer-only")
+        if args.reviewer_only and (
+            args.command != "run"
+            or args.retry_errors_only
+            or args.force
+            or args.force_stage
+            or args.retry_bail
+            or args.refresh
+            or args.prepare_only
+            or args.through != "reviewer"
+        ):
+            raise ReviewError(
+                "--reviewer-only cannot combine with retry-errors-only, force, retry-bail, "
+                "refresh, prepare-only or an earlier --through stage"
+            )
+        if args.retry_errors_only and (
+            args.command != "run"
+            or args.force
+            or args.force_stage
+            or args.retry_bail
+            or args.refresh
+            or args.prepare_only
+        ):
+            raise ReviewError(
+                "--retry-errors-only cannot combine with force, retry-bail, refresh or prepare-only"
+            )
         cfg = load(args.config, args.queue)
         if args.series:
             import re
@@ -60,6 +172,8 @@ def main(argv=None):
             cfg["series"] = list(dict.fromkeys(args.series))
         redact = Redactor(cfg)
         root = cfg["workspace"]
+        if args.retry_errors_only or args.reviewer_only:
+            return retry_errors(cfg, args, redact)
         if args.command != "run":
             if not (root / "reviews.sqlite3").is_file():
                 raise ReviewError("no review database exists in the configured workspace")
@@ -130,34 +244,14 @@ def main(argv=None):
                 rows = Workflow(cfg, state, repo, args).run(
                     prepared, emit=lambda message: print(redact.text(message), flush=True)
                 )
-            summaries = summary_rows(rows)
-            stage_results = [v for row in summaries for v in row["stages"].values()]
-            unique_attempts = {
-                value.get("attempt", value.get("artifact")): value
-                for value in stage_results
-                if not value.get("reused")
-            }
-            summary = {
-                "queue_revision": revision,
-                "series": cfg["series"],
-                "created": time.time(),
-                "prepared_only": args.prepare_only,
-                "cases": summaries,
-                "errors": errors,
-                "inventory": state.counts(),
-                "new_tokens": sum(v.get("total_tokens", 0) for v in unique_attempts.values()),
-                "cached_results": sum(bool(v.get("reused")) for v in stage_results),
-            }
-            summary = redact.value(summary)
-            report = redact.text(markdown(summary, state))
-            output = root / "runs" / str(time.time_ns())
-            atomic_json(output / "summary.json", summary)
-            atomic_text(output / "summary.md", report)
-            atomic_json(root / "latest-summary.json", summary)
-            atomic_text(root / "latest-summary.md", report)
-            print(f"Report: {output / 'summary.md'}")
-            print(json.dumps(state.counts(), sort_keys=True))
-            return 1 if errors or (not args.prepare_only and needs_attention(rows)) else 0
+            return write_summary(
+                cfg,
+                redact,
+                revision,
+                rows,
+                errors,
+                prepared_only=args.prepare_only,
+            )
     except KeyboardInterrupt:
         print("Interrupted; completed stages are retained for resume.", file=sys.stderr)
         return 130
diff --git a/scripts/ai-review/queue_review/retry.py b/scripts/ai-review/queue_review/retry.py
new file mode 100644
index 000000000000..7b7542507a28
--- /dev/null
+++ b/scripts/ai-review/queue_review/retry.py
@@ -0,0 +1,282 @@
+# SPDX-License-Identifier: GPL-2.0-only
+# Copyright (c) 2026 Oracle and/or its affiliates.
+from __future__ import annotations
+
+import json
+import re
+from pathlib import Path
+
+from .agent import CONTRACT, cache_key, engine_digest, skill_text
+from .common import ReviewError, digest, git_text
+from .config import PREDECESSOR_VERDICTS, STAGES
+
+RETRYABLE = {"error", "interrupted", "cancelled", "deferred"}
+BUDGETS = {"max_request_bytes", "max_total_tokens"}
+
+
+def review_context(cfg):
+    return {
+        "engine": engine_digest(),
+        "contract": digest(CONTRACT),
+        "sources": digest({key: cfg.get(key) for key in ("kernel_url", "upstream_url", "base")}),
+        "stages": {
+            stage: {
+                "skill": digest(skill_text(stage)),
+                "settings": {
+                    key: value
+                    for key, value in cfg[stage].items()
+                    if key not in ("workers", "api_key_env")
+                },
+            }
+            for stage in STAGES
+        },
+    }
+
+
+def check_context(old, new):
+    for field in ("contract", "sources"):
+        if old[field] != new[field]:
+            raise ReviewError(f"retry baseline {field} changed")
+    for stage in STAGES:
+        previous = old["stages"][stage]
+        current = new["stages"][stage]
+        if previous["skill"] != current["skill"]:
+            raise ReviewError(f"retry baseline {stage} instructions changed")
+        before, after = previous["settings"], current["settings"]
+        if before.keys() != after.keys():
+            raise ReviewError(f"retry baseline {stage} settings changed")
+        for key, value in before.items():
+            if key in BUDGETS:
+                if type(value) is not int or value <= 0 or after[key] < value:
+                    raise ReviewError(f"retry baseline {stage}.{key} must not decrease")
+            elif after[key] != value:
+                raise ReviewError(f"retry baseline {stage}.{key} changed")
+
+
+def case_key(case):
+    return case["snapshot"], case["position"]
+
+
+class ErrorRetry:
+    def __init__(self, cfg, state, baseline, through, *, reviewer_only=False):
+        baseline = Path(baseline)
+        self.path = baseline
+        self.through = STAGES.index(through)
+        self.reviewer_only = reviewer_only
+        self.cases = []
+        self.saved = {}
+        self.pending = {}
+        self.skills = {stage: skill_text(stage) for stage in STAGES}
+        try:
+            self.summary = json.loads(baseline.read_text())
+            revision = self.summary["queue_revision"]
+            context = self.summary.get("review_context")
+            legacy_context = None
+            if context is None:
+                sidecar = baseline.with_name("retry-context.json")
+                if not sidecar.is_file():
+                    raise ReviewError("retry baseline predates recorded review context")
+                migration = json.loads(sidecar.read_text())
+                if migration["summary_digest"] != digest(self.summary):
+                    raise ReviewError("legacy retry context does not match the baseline summary")
+                context = legacy_context = migration["review_context"]
+            current = review_context(cfg)
+            if reviewer_only:
+                if context["sources"] != current["sources"]:
+                    raise ReviewError("reviewer baseline sources changed")
+            else:
+                check_context(context, current)
+            if self.summary["series"] != cfg["series"]:
+                raise ReviewError("retry must use the original series selection")
+            if self.summary["prepared_only"] or self.summary["errors"]:
+                raise ReviewError("retry requires a run with complete source preparation")
+
+            repo = cfg["workspace"] / "kernel.git"
+            if self.summary["cases"] and not repo.is_dir():
+                raise ReviewError("prepared kernel.git is missing; cannot retry pinned reviews")
+            manifests = {}
+            for row in self.summary["cases"]:
+                identity = row["snapshot"]
+                if identity not in manifests:
+                    manifests[identity] = self.manifest(cfg, repo, identity, revision)
+                case = manifests[identity][row["position"]]
+                if (
+                    case["series"] not in cfg["series"]
+                    or any(case[key] != row[key] for key in ("series", "name", "patch_id"))
+                    or row.get("source_digest", digest(case) if legacy_context else None)
+                    != digest(case)
+                    or case_key(case) in self.saved
+                ):
+                    raise ReviewError("retry baseline case does not match its pinned snapshot")
+                self.cases.append(case)
+                self.load_stages(state, case, row["stages"], current, legacy_context)
+            if len(self.cases) != sum(len(cases) for cases in manifests.values()):
+                raise ReviewError("retry baseline is missing pinned queue cases")
+            if reviewer_only:
+                for key, stages in self.saved.items():
+                    reaudit = stages.get("reaudit", {}).get("result")
+                    self.pending[key] = (
+                        {"reviewer"} if reaudit and reaudit["verdict"] == "FAIL" else set()
+                    )
+        except (KeyError, TypeError, AttributeError, ValueError) as exc:
+            raise ReviewError(f"invalid retry baseline: {baseline}") from exc
+
+    @staticmethod
+    def manifest(cfg, repo, identity, revision):
+        if not re.fullmatch(r"[0-9a-f]{64}", identity):
+            raise ReviewError("invalid retry snapshot identifier")
+        path = cfg["workspace"] / "snapshots" / (identity + ".json")
+        manifest = json.loads(path.read_text())
+        base, tip = manifest["base"], manifest["tip"]
+        pin = f"refs/ai-review/snapshots/{identity}"
+        if (
+            manifest["id"] != identity
+            or manifest["queue_revision"] != revision
+            or digest([revision, manifest["series"], base]) != identity
+            or git_text(repo, "rev-parse", "--verify", pin + "^{commit}") != tip
+        ):
+            raise ReviewError(f"retry snapshot pin changed: {identity}")
+        base_ref = cfg["base"].get(manifest["series"])
+        if (
+            base_ref
+            and git_text(repo, "rev-parse", "--verify", "--end-of-options", base_ref + "^{commit}")
+            != base
+        ):
+            raise ReviewError(f"configured retry base changed: {manifest['series']}")
+
+        cases = {case["position"]: case for case in manifest["cases"]}
+        objects = {
+            oid
+            for case in cases.values()
+            for oid in (
+                case["base"],
+                case["parent"],
+                case["commit"],
+                case["tip"],
+                case["parent_tree"],
+                case["result_tree"],
+                case["final_tree"],
+            )
+        }
+        if any(not re.fullmatch(r"[0-9a-f]{40}|[0-9a-f]{64}", oid) for oid in objects):
+            raise ReviewError(f"invalid source object in retry snapshot: {identity}")
+        lines = git_text(
+            repo, "cat-file", "--batch-check", data=("\n".join(objects) + "\n").encode()
+        ).splitlines()
+        if len(lines) != len(objects) or any(
+            len(line.split()) != 3 or line.split()[1] not in ("commit", "tree") for line in lines
+        ):
+            raise ReviewError(f"missing source objects in retry snapshot: {identity}")
+        return cases
+
+    def load_stages(self, state, case, stages, current, legacy_context=None):
+        if stages.keys() - set(STAGES) or "correctness" not in stages:
+            raise ReviewError("invalid stages in retry baseline")
+        saved, pending = {}, set()
+        previous = None
+        for index, stage in enumerate(STAGES):
+            outcome = stages.get(stage)
+            if outcome is None:
+                # Older runs stopped at correctness BAIL. Preserve that review
+                # and schedule its newly eligible re-audit on an explicit retry.
+                if (
+                    not self.reviewer_only
+                    and stage == "reaudit"
+                    and previous
+                    and previous["verdict"] == "BAIL"
+                ):
+                    saved[stage] = {"status": "deferred"}
+                    pending.update(STAGES[index:])
+                continue
+            if index and (
+                previous is None or previous["verdict"] not in PREDECESSOR_VERDICTS[stage]
+            ):
+                raise ReviewError(f"invalid predecessor for retry baseline {stage}")
+            if outcome["status"] in RETRYABLE:
+                pending.update(STAGES[index:])
+                saved[stage] = {
+                    key: outcome[key]
+                    for key in ("status", "error", "artifact", "attempt", "total_tokens")
+                    if key in outcome
+                }
+                saved[stage]["reused"] = True
+                previous = None
+                continue
+            if outcome["status"] != "complete":
+                raise ReviewError(f"invalid retry baseline status for {stage}")
+
+            result = state.completed(outcome["attempt"])
+            if not result or any(
+                outcome[key] != result[key] for key in ("verdict", "artifact", "provider", "model")
+            ):
+                raise ReviewError(f"missing or invalid completed retry artifact for {stage}")
+            original = result.get("review_context", outcome.get("review_context", legacy_context))
+            if (
+                result["stage"] != stage
+                or original is None
+                or original != outcome.get("review_context", legacy_context)
+            ):
+                raise ReviewError(f"retry artifact provenance changed for {stage}")
+            if self.reviewer_only:
+                # These are historical evidence, not cache hits under current
+                # instructions/settings. State.completed checks artifact integrity;
+                # bind that evidence to the saved source trees and patch bytes.
+                if any(
+                    result["case"][key] != case[key]
+                    for key in (
+                        "series",
+                        "patch_id",
+                        "parent_tree",
+                        "result_tree",
+                        "final_tree",
+                        "raw_hash",
+                    )
+                ):
+                    raise ReviewError(f"reviewer evidence does not match pinned case for {stage}")
+                expected = result["cache_key"]
+            else:
+                check_context(original, current)
+                expected = cache_key(
+                    case,
+                    stage,
+                    original["stages"][stage]["settings"],
+                    previous,
+                    self.skills[stage],
+                    engine=original["engine"],
+                )
+            if (
+                result["cache_key"] != expected
+                or outcome["reviewed_snapshot"] != result["case"]["snapshot"]
+            ):
+                raise ReviewError(f"retry artifact does not match the pinned case for {stage}")
+            saved[stage] = {"status": "complete", "reused": True, "result": result}
+            if "review_context" not in result:
+                saved[stage]["result"] = result = {**result, "review_context": original}
+            previous = result
+        self.saved[case_key(case)] = saved
+        self.pending[case_key(case)] = pending
+
+    def includes(self, case, stage):
+        return stage in self.pending[case_key(case)]
+
+    def plan(self):
+        if self.reviewer_only:
+            return {
+                "baseline": str(self.path),
+                "queue_revision": self.summary["queue_revision"],
+                "reviewer_only": {
+                    "correctness": 0,
+                    "reaudit": 0,
+                    "reviewer": sum("reviewer" in stages for stages in self.pending.values()),
+                },
+            }
+        counts = dict.fromkeys(STAGES[: self.through + 1], 0)
+        for stages in self.saved.values():
+            for stage in counts:
+                if stage in stages and stages[stage]["status"] in RETRYABLE:
+                    counts[stage] += 1
+        return {
+            "baseline": str(self.path),
+            "queue_revision": self.summary["queue_revision"],
+            "retry": counts,
+        }
diff --git a/scripts/ai-review/queue_review/workflow.py b/scripts/ai-review/queue_review/workflow.py
index fc7049f47f01..f836bcd703ec 100644
--- a/scripts/ai-review/queue_review/workflow.py
+++ b/scripts/ai-review/queue_review/workflow.py
@@ -14,6 +14,7 @@ from .common import ReviewCancelled, ReviewError, atomic_json, atomic_text, dige
 from .config import PREDECESSOR_VERDICTS, STAGES
 from .git_tools import GitTools
 from .providers import ProviderConfigurationError
+from .retry import case_key, review_context
 
 
 class Redactor:
@@ -42,9 +43,11 @@ def context_flags(case, result):
 
 
 class Workflow:
-    def __init__(self, cfg, state, repo, options, agent=run_agent):
+    def __init__(self, cfg, state, repo, options, agent=run_agent, retry=None):
         self.cfg, self.state, self.repo, self.options = cfg, state, repo, options
         self.agent = agent
+        self.retry = retry
+        self.context = review_context(cfg)
         self.redact = Redactor(cfg)
         self.stop = threading.Event()
 
@@ -89,6 +92,7 @@ class Workflow:
                 model=settings["model"],
                 artifact=str(root),
                 completed_at=time.time(),
+                review_context=self.context,
             )
             atomic_text(root / "report.md", result["report"] + "\n")
             if result["draft_reply"]:
@@ -110,6 +114,7 @@ class Workflow:
             self.state.finish(attempt, status)
             return {
                 "status": status,
+                "attempt": attempt,
                 "error": error,
                 "artifact": str(root),
                 "total_tokens": usage_tokens,
@@ -117,6 +122,13 @@ class Workflow:
 
     def run(self, cases, emit=print):
         rows = [{"case": case, "stages": {}} for case in cases]
+        if self.retry is not None:
+            for row in rows:
+                case = row["case"]
+                for stage, saved in self.retry.saved[case_key(case)].items():
+                    outcome = row["stages"][stage] = saved.copy()
+                    if "result" in outcome:
+                        outcome.update(context_flags(case, outcome["result"]))
         last = STAGES.index(self.options.through)
         for stage in STAGES[: last + 1]:
             self.stop.clear()
@@ -125,6 +137,8 @@ class Workflow:
             # Duplicate patch occurrences share one review per cache key.
             groups = {}
             for row in rows:
+                if self.retry is not None and not self.retry.includes(row["case"], stage):
+                    continue
                 previous = None
                 if stage != "correctness":
                     predecessor = "correctness" if stage == "reaudit" else "reaudit"
@@ -196,6 +210,17 @@ class Workflow:
                     for future in futures:
                         future.cancel()
                     raise
+        if self.retry is not None and last < len(STAGES) - 1:
+            deferred = STAGES[last + 1]
+            for row in rows:
+                prior = row["stages"].get(STAGES[last], {}).get("result")
+                if (
+                    deferred not in row["stages"]
+                    and self.retry.includes(row["case"], deferred)
+                    and prior
+                    and prior["verdict"] in PREDECESSOR_VERDICTS[deferred]
+                ):
+                    row["stages"][deferred] = {"status": "deferred"}
         return rows
 
 
@@ -209,6 +234,7 @@ def summary_rows(rows):
             "name": case["name"],
             "patch_id": case["patch_id"],
             "snapshot": case["snapshot"],
+            "source_digest": digest(case),
             "stages": {},
         }
         for stage, outcome in row["stages"].items():
@@ -217,7 +243,15 @@ def summary_rows(rows):
             item["stages"][stage].update(
                 {
                     k: result[k]
-                    for k in ("verdict", "artifact", "attempt", "provider", "model", "total_tokens")
+                    for k in (
+                        "verdict",
+                        "artifact",
+                        "attempt",
+                        "provider",
+                        "model",
+                        "total_tokens",
+                        "review_context",
+                    )
                     if k in result
                 }
             )
diff --git a/scripts/ai-review/tests/test_cli.py b/scripts/ai-review/tests/test_cli.py
index d00e4244ca4f..acca4c10cf8b 100644
--- a/scripts/ai-review/tests/test_cli.py
+++ b/scripts/ai-review/tests/test_cli.py
@@ -12,7 +12,7 @@ from unittest.mock import patch
 import test_queue
 
 from queue_review.cli import main
-from queue_review.common import git
+from queue_review.common import ReviewError, digest, git
 from queue_review.providers import AuthenticationError
 from queue_review.state import State
 
@@ -218,3 +218,214 @@ class CLITests(unittest.TestCase):
             self.assertEqual(self.cli("run", "--prepare-only"), 0, self.output.getvalue())
             api.assert_not_called()
         self.assertEqual(State(self.fixture.workspace).counts()["active"], 1)
+
+    def test_error_only_dry_run_and_execution(self):
+        with (
+            patch.dict(os.environ, {"TEST_QUEUE_KEY": "dummy-test-secret"}),
+            patch("queue_review.providers.HTTPTransport.post", side_effect=ReviewError("HTTP 400")),
+        ):
+            self.assertEqual(self.cli(), 1)
+        self.config.write_text(
+            self.config.read_text().replace(
+                "[correctness]\n", "[correctness]\nmax_request_bytes = 1200000\n"
+            )
+        )
+        git(self.fixture.queue, "commit", "--allow-empty", "-m", "update retry runner")
+        with (
+            patch("queue_review.cli.kernel_repo") as prepare,
+            patch("queue_review.providers.HTTPTransport.post", side_effect=self.responses()) as api,
+            patch.dict(os.environ, {"TEST_QUEUE_KEY": "dummy-test-secret"}),
+        ):
+            self.assertEqual(
+                self.cli("run", "--retry-errors-only", "--dry-run"), 0, self.output.getvalue()
+            )
+            api.assert_not_called()
+            prepare.assert_not_called()
+            self.assertEqual(self.cli("run", "--retry-errors-only"), 0, self.output.getvalue())
+            self.assertEqual(api.call_count, 6)
+            self.assertEqual(self.cli("run", "--retry-errors-only"), 0, self.output.getvalue())
+            self.assertEqual(api.call_count, 6)
+            prepare.assert_not_called()
+
+    def test_reviewer_only_uses_saved_reports_after_engine_and_budget_changes(self):
+        with (
+            patch.dict(os.environ, {"TEST_QUEUE_KEY": "dummy-test-secret"}),
+            patch("queue_review.providers.HTTPTransport.post", side_effect=self.responses()),
+        ):
+            self.assertEqual(self.cli(), 0)
+        path = self.fixture.workspace / "latest-summary.json"
+        original = json.loads(path.read_text())
+        self.config.write_text(
+            self.config.read_text().replace(
+                "[correctness]\n", "[correctness]\nmax_request_bytes = 1200000\n"
+            )
+        )
+        git(self.fixture.queue, "commit", "--allow-empty", "-m", "update runner")
+        with (
+            patch.dict(os.environ, {"TEST_QUEUE_KEY": "dummy-test-secret"}),
+            patch("queue_review.agent.engine_digest", return_value="new-engine"),
+            patch("queue_review.agent.CONTRACT", "Updated reviewer contract"),
+            patch("queue_review.cli.kernel_repo") as prepare,
+            patch(
+                "queue_review.providers.HTTPTransport.post", side_effect=list(self.responses())[4:]
+            ) as api,
+        ):
+            self.assertEqual(self.cli("run", "--reviewer-only", "--dry-run"), 0)
+            api.assert_not_called()
+            self.assertEqual(json.loads(path.read_text()), original)
+            self.assertEqual(self.cli("run", "--reviewer-only"), 0, self.output.getvalue())
+            self.assertEqual(api.call_count, 2)
+            prepare.assert_not_called()
+        result = json.loads(path.read_text())
+        self.assertEqual(result["queue_revision"], original["queue_revision"])
+        for stage in ("correctness", "reaudit"):
+            self.assertEqual(
+                result["cases"][0]["stages"][stage]["attempt"],
+                original["cases"][0]["stages"][stage]["attempt"],
+            )
+        self.assertNotEqual(
+            result["cases"][0]["stages"]["reviewer"]["attempt"],
+            original["cases"][0]["stages"]["reviewer"]["attempt"],
+        )
+
+    def test_reviewer_only_does_not_retry_prerequisite_errors(self):
+        for completed in (0, 2):
+            with self.subTest(completed=completed):
+                with (
+                    patch.dict(os.environ, {"TEST_QUEUE_KEY": "dummy-test-secret"}),
+                    patch(
+                        "queue_review.providers.HTTPTransport.post",
+                        side_effect=[*list(self.responses())[:completed], ReviewError("HTTP 400")],
+                    ),
+                ):
+                    self.assertEqual(self.cli("run", "--force"), 1)
+                path = self.fixture.workspace / "latest-summary.json"
+                original = json.loads(path.read_text())
+                with patch("queue_review.providers.HTTPTransport.post") as api:
+                    self.assertEqual(self.cli("run", "--reviewer-only"), 1)
+                    api.assert_not_called()
+                stages = json.loads(path.read_text())["cases"][0]["stages"]
+                error_stage = "correctness" if completed == 0 else "reaudit"
+                self.assertEqual(stages[error_stage]["status"], "error")
+                self.assertEqual(
+                    stages[error_stage]["attempt"],
+                    original["cases"][0]["stages"][error_stage]["attempt"],
+                )
+
+    def test_error_only_retains_legacy_reports_without_rewriting_them(self):
+        with (
+            patch.dict(os.environ, {"TEST_QUEUE_KEY": "dummy-test-secret"}),
+            patch("queue_review.providers.HTTPTransport.post", side_effect=self.responses()),
+        ):
+            self.assertEqual(self.cli(), 0)
+        path = self.fixture.workspace / "latest-summary.json"
+        baseline = json.loads(path.read_text())
+        context = baseline.pop("review_context")
+        originals = {}
+        for row in baseline["cases"]:
+            row.pop("source_digest")
+            for outcome in row["stages"].values():
+                outcome.pop("review_context")
+                result_path = (
+                    self.fixture.workspace / "artifacts" / outcome["attempt"] / "result.json"
+                )
+                result = json.loads(result_path.read_text())
+                result.pop("review_context")
+                result_path.write_text(json.dumps(result))
+                originals[result_path] = result_path.read_bytes()
+        path.write_text(json.dumps(baseline))
+        sidecar = self.fixture.workspace / "retry-context.json"
+        sidecar.write_text(
+            json.dumps(
+                {
+                    "summary_digest": digest(baseline),
+                    "review_context": context,
+                }
+            )
+        )
+        with patch("queue_review.providers.HTTPTransport.post") as api:
+            self.assertEqual(
+                self.cli("run", "--retry-errors-only", "--dry-run"), 0, self.output.getvalue()
+            )
+            self.assertEqual(self.cli("run", "--retry-errors-only"), 0, self.output.getvalue())
+            self.assertEqual(self.cli("run", "--retry-errors-only"), 0, self.output.getvalue())
+            api.assert_not_called()
+        for result_path, original in originals.items():
+            self.assertEqual(result_path.read_bytes(), original)
+        path.write_text(json.dumps({**baseline, "created": 0}))
+        self.assertEqual(self.cli("run", "--retry-errors-only", "--dry-run"), 2)
+        self.assertIn("legacy retry context does not match", self.output.getvalue())
+
+    def test_error_only_rejects_changed_snapshot_pin(self):
+        with (
+            patch.dict(os.environ, {"TEST_QUEUE_KEY": "dummy-test-secret"}),
+            patch("queue_review.providers.HTTPTransport.post", side_effect=self.responses()),
+        ):
+            self.assertEqual(self.cli(), 0)
+        baseline = json.loads((self.fixture.workspace / "latest-summary.json").read_text())
+        identity = baseline["cases"][0]["snapshot"]
+        git(
+            self.fixture.repo,
+            "update-ref",
+            "refs/ai-review/snapshots/" + identity,
+            self.fixture.base,
+        )
+        with patch("queue_review.providers.HTTPTransport.post") as api:
+            self.assertEqual(self.cli("run", "--retry-errors-only", "--dry-run"), 2)
+            self.assertIn("retry snapshot pin changed", self.output.getvalue())
+            api.assert_not_called()
+
+    def test_error_only_uses_saved_snapshot_after_queue_head_advances(self):
+        self.assertEqual(self.cli("run", "--retry-errors-only", "--force"), 2)
+        with (
+            patch.dict(os.environ, {"TEST_QUEUE_KEY": "dummy-test-secret"}),
+            patch("queue_review.providers.HTTPTransport.post", side_effect=self.responses()),
+        ):
+            self.assertEqual(self.cli(), 0)
+        revision = json.loads((self.fixture.workspace / "latest-summary.json").read_text())[
+            "queue_revision"
+        ]
+        (self.fixture.queue / "queue-6.12/series").write_text("")
+        git(self.fixture.queue, "commit", "-am", "advance and retire current queue")
+        with patch("queue_review.providers.HTTPTransport.post") as api:
+            self.assertEqual(
+                self.cli("run", "--retry-errors-only", "--dry-run"), 0, self.output.getvalue()
+            )
+            self.assertEqual(self.cli("run", "--retry-errors-only"), 0, self.output.getvalue())
+            saved = json.loads((self.fixture.workspace / "latest-summary.json").read_text())
+            self.assertEqual(saved["queue_revision"], revision)
+            self.assertEqual(len(saved["cases"]), 1)
+            api.assert_not_called()
+
+    def test_error_only_preserves_predecessor_and_resumes_deferred_stage(self):
+        responses = list(self.responses())
+        with (
+            patch.dict(os.environ, {"TEST_QUEUE_KEY": "dummy-test-secret"}),
+            patch(
+                "queue_review.providers.HTTPTransport.post",
+                side_effect=[*responses[:2], ReviewError("HTTP 400")],
+            ),
+        ):
+            self.assertEqual(self.cli(), 1, self.output.getvalue())
+        path = self.fixture.workspace / "latest-summary.json"
+        original = json.loads(path.read_text())["cases"][0]["stages"]["correctness"]
+        self.config.write_text(
+            self.config.read_text().replace(
+                "[correctness]\n", "[correctness]\nmax_request_bytes = 1200000\n"
+            )
+        )
+        with (
+            patch.dict(os.environ, {"TEST_QUEUE_KEY": "dummy-test-secret"}),
+            patch("queue_review.providers.HTTPTransport.post", side_effect=responses[2:]) as api,
+        ):
+            self.assertEqual(
+                self.cli("run", "--retry-errors-only", "--through", "reaudit"),
+                1,
+                self.output.getvalue(),
+            )
+            self.assertEqual(api.call_count, 2)
+            stages = json.loads(path.read_text())["cases"][0]["stages"]
+            self.assertEqual(stages["correctness"]["attempt"], original["attempt"])
+            self.assertEqual(stages["reviewer"]["status"], "deferred")
+            self.assertEqual(self.cli("run", "--retry-errors-only"), 0, self.output.getvalue())
+            self.assertEqual(api.call_count, 4)
-- 
2.55.0

