Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.177.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798055592;
	b=hHw/FFvEt+1xnpsX0AxBUBrm66hm0aZTDHzVXC5xKXgFCtPZ3N9JzU2FWz/Bn0Bvn4ZT
	 CbJI5NyZulc5Z1OZ+oFaCe4Q0zsZECO/4TFCQku2oiCid3VnynoV8UJCil8r6difS1uO5
	 kRwTGN0UTvEk/BGVDrtnWxy00ZfG+/wS/EUEzAPKxT1lm/mwB0RYHF1lqmGRDRaefF7AC
	 qssxzYYQ/666tY+tOq6eRnC/1XIBZB5+vlz4IKccFoc0riPaT5N5yBa/+axra4lq1+GoG
	 mUEeQ48qHgJJuxYd4lZCp4zL6T+dSm/lfCqkPpU62DIjnQrur4VttghNqDPOtTIdz9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798055592;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Reinject:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info;
	bh=KMgkHKV/wl/CtAyO4GnJEC6Qxumg2DtTraIdTSCGzcw=;
	b=ddGBP0KDoHkQgi9t5WC0m3Y+bxft8F9bhEU9xF4rGMQB5bP8vZfZ0AcRkPA/j49ndLSK
	 H4OvnKteIU2W8Wp52wsDFTuVrqhHDmInLFABOr2U00wxDTEl5i8VYX6PINAe2qLOV1lUS
	 Xm91U0aIqYk6s2Xjj6agS29lcW+J3kZEfZZlfDsK3gqHCykjzvktHOpUXH2mpoDw1azSw
	 bFNSknppwRNdk5L9l7TVGP/1XOGKKPvEb5e0656o2U9+VHGPa+m4bJwCbmNuZFJp0fSXN
	 eC8D3YJ1DjU8LPt29zNst0O6oN9y6P+ZespedNcDqAr5KuG85OMC2bwEoxs69KpL36Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b="Uxsmc/+W";
	arc=none smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D071606A336
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 19:53:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D071606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=Uxsmc/+W
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNBxxll2970461;
	Wed, 23 Dec 2026 19:53:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=KMgkHKV/wl/CtAyO4GnJEC6Qxumg2DtTraIdTSCGzcw=; b=
	Uxsmc/+WKiU9OhTNFGgOY6x+65/lO+xasGxoq1IQw3geXSetxe3ENb7iVJFONux/
	mtT/gUVImLMp0XjEj5dQLHFbWe+r9LUiTlEurSYZoB/RUlGwc3M8X06D+7Lwh90t
	R+NbMY40GNQlrAXmEnvRQlTBsu+HKn5xUQAZYL7xYtd17E5B2JzTH0BOWf5h6Ll9
	kDtwR7PnJ+ASy5h+cmSo5wg/iqW78kD5dg1j2id1J6lXDbCPsECa/2CLqEkyRUge
	7nb23ZZaKTLUkU6LpaJbD9G9hmW2OSWs9dTN+2CAvYYOpqwyZLVKHH4SR8VC/Fxb
	zcGBLf4xeRneK6HzfAK2XQ==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jnkb1new5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Wed, 23 Dec 2026 19:53:06 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNJO613150110;
	Wed, 23 Dec 2026 19:53:06 GMT
Received: from ca-dev112.us.oracle.com (ca-dev112.us.oracle.com [10.129.136.47])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id 4jrk7f32gv-11;
	Wed, 23 Dec 2026 19:53:05 +0000 (GMT)
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
To: stable@vger.kernel.org, gregkh@linuxfoundation.org, sashal@kernel.org
Cc: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Subject: [RFC stable-queue 10/16] scripts: ai-review: add run, status and report commands
Date: Wed, 23 Dec 2026 11:52:37 -0800
Message-ID: <20261223195246.860138-11-harshit.m.mogalapalli@oracle.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 spamscore=0 phishscore=0 suspectscore=0 lowpriorityscore=0 mlxscore=0
 malwarescore=0 bulkscore=0 adultscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612230077
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA3NyBTYWx0ZWRfX6RRdYsYOeRze
 hDP40OwkyqrN6OmsAsrYng3+efoet2sA3P05OKCmo6fQ1H63+VbWZPnaU2omeQNQruGV2V7PdaF
 z8kHp2ofLeOjCLSe9Z8umk1BMs4B11V8AsiK//0mEQ6j7AoXB/JXO3wBQLYYxThc/Tp6hoE7Wh1
 FPChHA3pzyWvDLiFNZzViTNtx0aQtCsBLgs33NLl5QRErJ1nx7dMevdkfEoM1Bz+E/096r5PpEQ
 6kHMptcn1wRDaMseRQkIPqqNyA7XsOyBoNCGmqbyiJo4KYPYim60eiTIRtGU+aPKkdK/435p5qw
 3KLyew85uir9sHdC8GEPbu63w4ex4ENc7LLzkW+6GNUjL0XhfmpKdiuo3SsYDHGXfurzqpPfCMs
 EsAR02KS89a/OqhUKRMs5bXO30DAHlvUJJnCEVT5Cq3zfNLOn9rS+aV3H8ZzxfPCwtCVGtuV8bI
 a9tHtbo5c2tjnFstRYA==
X-Authority-Analysis: v=2.4 cv=dP4zC+Zb c=1 sm=1 tr=0 ts=6b2c26a2 cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=x4eqshVgHu-cdnggieHk:22 a=yPCof4ZbAAAA:8
 a=a-nx3HGg6xzbPieu7WIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: Nirn0XI92Glnypw1Fhc6B_ISh7snRBuH
X-Proofpoint-GUID: Nirn0XI92Glnypw1Fhc6B_ISh7snRBuH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA3NyBTYWx0ZWRfX70FjTcfe78Ov
 c1wPeB8fUhSW/k5SdybOscClCSY/fWeczeoZIy9IAEsyjw9uz+wv/9ZxJJA8Ur9qrK53cTBwfmU
 IiHnTSkPQk+2gS4RSqfm5FjIUeyOVbbnDH1hSBxbfgEneDXpUjHH

Add run_review.py to prepare queues, run reviews and inspect saved
results. Let users list patches with --dry-run or prepare the kernel
trees with --prepare-only before making any API calls.

Include draft replies in local reports so maintainers can read them
without rerunning a review. The tool never sends mail.

Assisted-by: Codex:gpt-6.1-sol
Signed-off-by: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
---
 scripts/ai-review/queue_review/cli.py      | 167 ++++++++++++++++
 scripts/ai-review/queue_review/state.py    |  13 ++
 scripts/ai-review/queue_review/workflow.py |  53 ++++-
 scripts/ai-review/run_review.py            |  12 ++
 scripts/ai-review/tests/test_cli.py        | 220 +++++++++++++++++++++
 scripts/ai-review/tests/test_workflow.py   |  36 +++-
 6 files changed, 497 insertions(+), 4 deletions(-)
 create mode 100644 scripts/ai-review/queue_review/cli.py
 create mode 100755 scripts/ai-review/run_review.py
 create mode 100644 scripts/ai-review/tests/test_cli.py

diff --git a/scripts/ai-review/queue_review/cli.py b/scripts/ai-review/queue_review/cli.py
new file mode 100644
index 000000000000..be8ca410d96c
--- /dev/null
+++ b/scripts/ai-review/queue_review/cli.py
@@ -0,0 +1,167 @@
+# SPDX-License-Identifier: GPL-2.0-only
+# Copyright (c) 2026 Oracle and/or its affiliates.
+from __future__ import annotations
+
+import argparse
+import json
+import sqlite3
+import sys
+import time
+from pathlib import Path
+
+from .common import ReviewError, atomic_json, atomic_text, digest, git
+from .config import STAGES, load
+from .queue import fetch_evidence, inventory, kernel_repo, prepare, snapshot
+from .state import State, workspace_lock
+from .workflow import Redactor, Workflow, markdown, needs_attention, summary_rows
+
+
+def parser():
+    cli = argparse.ArgumentParser(
+        description="Review every stable queue patch using API-key LLM providers."
+    )
+    cli.add_argument("command", choices=("run", "status", "report"))
+    cli.add_argument("--config", required=True, type=Path)
+    cli.add_argument("--queue", type=Path, default=Path(__file__).resolve().parents[3])
+    cli.add_argument("--series", nargs="+", help="Override configured X.Y series")
+    cli.add_argument(
+        "--refresh", action="store_true", help="Fetch and fast-forward the clean queue checkout"
+    )
+    cli.add_argument(
+        "--dry-run",
+        action="store_true",
+        help="Inventory pinned queue without writes, fetches, or API calls",
+    )
+    cli.add_argument(
+        "--prepare-only", action="store_true", help="Prepare all selected queues without API calls"
+    )
+    cli.add_argument("--through", choices=STAGES, default="reviewer", help="Last stage to execute")
+    cli.add_argument("--force", action="store_true", help="Ignore completed stage caches")
+    cli.add_argument("--force-stage", choices=STAGES)
+    cli.add_argument("--retry-bail", action="store_true")
+    cli.add_argument(
+        "--history",
+        action="store_true",
+        help="Include the latest 50 archived snapshots and attempts in status",
+    )
+    return cli
+
+
+def main(argv=None):
+    args = parser().parse_args(argv)
+    redact = None
+    try:
+        cfg = load(args.config, args.queue)
+        if args.series:
+            import re
+
+            if any(not re.fullmatch(r"\d+\.\d+", s) for s in args.series):
+                raise ReviewError("--series requires X.Y versions")
+            cfg["series"] = list(dict.fromkeys(args.series))
+        redact = Redactor(cfg)
+        root = cfg["workspace"]
+        if args.command != "run":
+            if not (root / "reviews.sqlite3").is_file():
+                raise ReviewError("no review database exists in the configured workspace")
+            if args.command == "status":
+                state = State(root, readonly=True)
+                result = state.counts()
+                if args.history:
+                    result["history"] = state.history()
+                print(json.dumps(result, indent=2))
+            else:
+                summary = json.loads((root / "latest-summary.json").read_text())
+                print(redact.text(markdown(summary, State(root, readonly=True))))
+            return 0
+        if args.dry_run:
+            revision = snapshot(args.queue, require_clean=False)
+            counts = {s: len(inventory(args.queue, revision, s)) for s in cfg["series"]}
+            print(
+                json.dumps(
+                    {
+                        "queue_revision": revision,
+                        "series": counts,
+                        "total_patches": sum(counts.values()),
+                        "note": "HEAD only; uncommitted edits ignored; no fetch, apply or API calls",
+                    },
+                    indent=2,
+                )
+            )
+            return 0
+        with workspace_lock(root):
+            revision = snapshot(args.queue, refresh=args.refresh)
+            inventories = {s: inventory(args.queue, revision, s) for s in cfg["series"]}
+            state = State(root)
+            state.recover()
+            repo = None
+            if any(inventories.values()):
+                repo = kernel_repo(cfg)
+                if cfg["upstream_url"]:
+                    git(
+                        repo,
+                        "fetch",
+                        "--no-tags",
+                        cfg["upstream_url"],
+                        "+refs/heads/master:refs/ai-review/upstream",
+                        timeout=1800,
+                    )
+                    fetch_evidence(repo, inventories, cfg["kernel_url"])
+            prepared, errors = [], []
+            for series, patches in inventories.items():
+                print(f"prepare: {series}: {len(patches)} patches", flush=True)
+                try:
+                    if patches:
+                        item = prepare(args.queue, revision, series, patches, cfg, repo)
+                    else:
+                        item = {
+                            "id": digest([revision, series, "empty"]),
+                            "series": series,
+                            "queue_revision": revision,
+                            "cases": [],
+                        }
+                    state.activate(item)
+                    prepared.extend(item["cases"])
+                except ReviewError as exc:
+                    message = redact.text(str(exc))
+                    errors.append(message)
+                    print(f"preparation error: {message}", file=sys.stderr, flush=True)
+            rows = [{"case": c, "stages": {}} for c in prepared]
+            if not args.prepare_only and prepared:
+                rows = Workflow(cfg, state, repo, args).run(
+                    prepared, emit=lambda message: print(redact.text(message), flush=True)
+                )
+            summaries = summary_rows(rows)
+            stage_results = [v for row in summaries for v in row["stages"].values()]
+            unique_attempts = {
+                value.get("attempt", value.get("artifact")): value
+                for value in stage_results
+                if not value.get("reused")
+            }
+            summary = {
+                "queue_revision": revision,
+                "series": cfg["series"],
+                "created": time.time(),
+                "prepared_only": args.prepare_only,
+                "cases": summaries,
+                "errors": errors,
+                "inventory": state.counts(),
+                "new_tokens": sum(v.get("total_tokens", 0) for v in unique_attempts.values()),
+                "cached_results": sum(bool(v.get("reused")) for v in stage_results),
+            }
+            summary = redact.value(summary)
+            report = redact.text(markdown(summary, state))
+            output = root / "runs" / str(time.time_ns())
+            atomic_json(output / "summary.json", summary)
+            atomic_text(output / "summary.md", report)
+            atomic_json(root / "latest-summary.json", summary)
+            atomic_text(root / "latest-summary.md", report)
+            print(f"Report: {output / 'summary.md'}")
+            print(json.dumps(state.counts(), sort_keys=True))
+            return 1 if errors or (not args.prepare_only and needs_attention(rows)) else 0
+    except KeyboardInterrupt:
+        print("Interrupted; completed stages are retained for resume.", file=sys.stderr)
+        return 130
+    except (ReviewError, OSError, ValueError, sqlite3.Error) as exc:
+        text = str(exc)
+        print("error: " + (redact.text(text) if redact else text), file=sys.stderr)
+        return 2
diff --git a/scripts/ai-review/queue_review/state.py b/scripts/ai-review/queue_review/state.py
index aa597b36e67a..f6ac467c205a 100644
--- a/scripts/ai-review/queue_review/state.py
+++ b/scripts/ai-review/queue_review/state.py
@@ -124,12 +124,25 @@ class State:
             ).fetchone()
         if not row or (retry_bail and row["verdict"].upper() == "BAIL"):
             return None
+        return self._read_result(row)
+
+    def completed(self, attempt):
+        """Read and validate an exact historical result, without changing its key."""
+        with self.connect() as db:
+            row = db.execute(
+                "SELECT * FROM attempts WHERE id=? AND status='complete'", (attempt,)
+            ).fetchone()
+        return self._read_result(row) if row else None
+
+    def _read_result(self, row):
+        key = row["cache_key"]
         root = Path(row["artifact"])
         try:
             result = json.loads((root / "result.json").read_text())
             payload = {name: result[name] for name in ("verdict", "report", "draft_reply")}
             if (
                 result["cache_key"] != key
+                or result["attempt"] != row["id"]
                 or result["verdict"] != row["verdict"]
                 or result["result_digest"] != digest(payload)
                 or (root / "report.md").read_text() != result["report"] + "\n"
diff --git a/scripts/ai-review/queue_review/workflow.py b/scripts/ai-review/queue_review/workflow.py
index 4088cbf5bb00..fc7049f47f01 100644
--- a/scripts/ai-review/queue_review/workflow.py
+++ b/scripts/ai-review/queue_review/workflow.py
@@ -240,7 +240,10 @@ def needs_attention(rows):
     return False
 
 
-def markdown(summary):
+def markdown(summary, state):
+    reviewers = {}
+    drafts = {}
+    unavailable = False
     lines = [
         "# Stable queue review",
         "",
@@ -248,8 +251,8 @@ def markdown(summary):
         "",
         "All series entries are included. Cached reviews retain their original evidence.",
         "",
-        "| Series | Position | Patch | Correctness | Re-audit | Reviewer |",
-        "| --- | ---: | --- | --- | --- | --- |",
+        "| Series | Position | Patch | Correctness | Re-audit | Reviewer | Reply draft |",
+        "| --- | ---: | --- | --- | --- | --- | --- |",
     ]
     for case in summary["cases"]:
         cells = []
@@ -272,10 +275,54 @@ def markdown(summary):
                     else text
                 )
             cells.append(text)
+        reply = "—"
+        reviewer = case["stages"].get("reviewer", {})
+        if reviewer.get("status") == "complete":
+            attempt = reviewer.get("attempt")
+            if attempt not in reviewers:
+                reviewers[attempt] = state.completed(attempt) if attempt else None
+            result = reviewers[attempt]
+            if (
+                not result
+                or result.get("stage") != "reviewer"
+                or result["verdict"] != reviewer.get("verdict")
+            ):
+                reply = "unavailable"
+                unavailable = True
+            elif result["draft_reply"]:
+                reply = f"[View draft](<{result['artifact']}/draft-reply.txt>)"
+                drafts.setdefault(attempt, (case, result))
+        cells.append(reply)
         name = case["name"].replace("|", "\\|")
         lines.append(
             f"| {case['series']} | {case['position']} | {name} | " + " | ".join(cells) + " |"
         )
+    lines += ["", "## Reply drafts", ""]
+    if not drafts:
+        lines += ["No reply drafts available for this run.", ""]
+    if unavailable:
+        lines += [
+            "Some saved reviewer results are missing or damaged; their drafts are unavailable.",
+            "",
+        ]
+    for case, result in drafts.values():
+        body = result["draft_reply"]
+        fence = "```"
+        while fence in body:
+            fence += "`"
+        lines += [
+            f"### {case['series']} [{case['position']:04d}] {case['name']}",
+            "",
+            f"Classification: {result['verdict']}",
+            "",
+            f"[Draft file](<{result['artifact']}/draft-reply.txt>) · "
+            f"[Review evidence](<{result['artifact']}/report.md>)",
+            "",
+            f"{fence}text",
+            body,
+            fence,
+            "",
+        ]
     if summary["errors"]:
         lines += ["", "## Preparation errors", ""] + ["- " + error for error in summary["errors"]]
     lines += [
diff --git a/scripts/ai-review/run_review.py b/scripts/ai-review/run_review.py
new file mode 100755
index 000000000000..0cbd44487272
--- /dev/null
+++ b/scripts/ai-review/run_review.py
@@ -0,0 +1,12 @@
+#!/usr/bin/env python3
+# SPDX-License-Identifier: GPL-2.0-only
+# Copyright (c) 2026 Oracle and/or its affiliates.
+import sys
+
+if sys.version_info < (3, 11):
+    sys.exit("stable-queue AI review requires Python 3.11 or later")
+
+from queue_review.cli import main
+
+if __name__ == "__main__":
+    sys.exit(main())
diff --git a/scripts/ai-review/tests/test_cli.py b/scripts/ai-review/tests/test_cli.py
new file mode 100644
index 000000000000..d00e4244ca4f
--- /dev/null
+++ b/scripts/ai-review/tests/test_cli.py
@@ -0,0 +1,220 @@
+# SPDX-License-Identifier: GPL-2.0-only
+# Copyright (c) 2026 Oracle and/or its affiliates.
+"""Exercise the complete CLI with real Git and mocked HTTPS responses."""
+
+import contextlib
+import io
+import json
+import os
+import unittest
+from unittest.mock import patch
+
+import test_queue
+
+from queue_review.cli import main
+from queue_review.common import git
+from queue_review.providers import AuthenticationError
+from queue_review.state import State
+
+
+class CLITests(unittest.TestCase):
+    def setUp(self):
+        self.fixture = test_queue.QueueTests()
+        self.fixture.setUp()
+        self.addCleanup(self.fixture.doCleanups)
+        f = self.fixture
+        self.config = f.root / "settings.toml"
+        config = f'workspace = "{f.workspace}"\nseries = ["6.12"]\nupstream_url = ""\n'
+        config += f'[base]\n"6.12" = "{f.base}"\n'
+        for stage in ("correctness", "reaudit", "reviewer"):
+            config += f'[{stage}]\nprovider = "openai"\nmodel = "test-model"\nworkers = 1\napi_key_env = "TEST_QUEUE_KEY"\n'
+        self.config.write_text(config)
+        self.output = io.StringIO()
+
+    def cli(self, command="run", *args):
+        with contextlib.redirect_stdout(self.output), contextlib.redirect_stderr(self.output):
+            return main(
+                [command, "--queue", str(self.fixture.queue), "--config", str(self.config), *args]
+            )
+
+    def responses(self, reviewer_verdict="no-confirmed-defect", draft_reply=""):
+        for stage, verdict in enumerate(("FAIL", "FAIL", reviewer_verdict)):
+            yield {
+                "status": "completed",
+                "output": [
+                    {
+                        "type": "function_call",
+                        "call_id": "evidence",
+                        "name": "inspect_git",
+                        "arguments": json.dumps(
+                            {"operation": "file", "revision": self.fixture.base, "path": "sample.c"}
+                        ),
+                    }
+                ],
+                "usage": {"total_tokens": 10},
+            }
+            result = {
+                "verdict": verdict,
+                "report": "Source checked independently.",
+                "draft_reply": draft_reply if stage == 2 else "",
+            }
+            yield {
+                "status": "completed",
+                "output": [
+                    {
+                        "type": "message",
+                        "content": [{"type": "output_text", "text": json.dumps(result)}],
+                    }
+                ],
+                "usage": {"total_tokens": 15},
+            }
+
+    def test_full_pipeline_resume_retirement_and_reappearance(self):
+        with (
+            patch.dict(os.environ, {"TEST_QUEUE_KEY": "dummy-test-secret"}),
+            patch("queue_review.providers.HTTPTransport.post", side_effect=self.responses()) as api,
+        ):
+            self.assertEqual(self.cli(), 0, self.output.getvalue())
+            self.assertEqual(api.call_count, 6)
+            self.assertEqual(self.cli(), 0, self.output.getvalue())
+            self.assertEqual(api.call_count, 6)
+            state = State(self.fixture.workspace, readonly=True)
+            self.assertEqual(state.counts()["attempts"], {"complete": 3})
+            series = self.fixture.queue / "queue-6.12/series"
+            series.write_text("")
+            git(self.fixture.queue, "commit", "-am", "retire queue")
+            self.assertEqual(self.cli(), 0)
+            self.assertEqual(state.counts()["active"], 0)
+            self.assertEqual(state.counts()["archived_occurrences"], 1)
+            series.write_text("fix.patch\n")
+            git(self.fixture.queue, "commit", "-am", "restore queue")
+            self.assertEqual(self.cli(), 0)
+            self.assertEqual(api.call_count, 6)
+            summary = json.loads((self.fixture.workspace / "latest-summary.json").read_text())
+            self.assertEqual(summary["new_tokens"], 0)
+            self.assertEqual(summary["cached_results"], 3)
+            self.assertEqual(self.cli("status", "--history"), 0)
+            self.assertEqual(self.cli("report"), 0)
+            for transcript in (self.fixture.workspace / "artifacts").glob("*/transcript.jsonl"):
+                self.assertNotIn("dummy-test-secret", transcript.read_text())
+
+    def test_provider_setup_failure_reports_cancelled_patches(self):
+        f = self.fixture
+        (f.source / "sample.c").write_text("\nint value = 2;\n")
+        git(f.source, "commit", "-am", "change value again")
+        queue = f.queue / "queue-6.12"
+        (queue / "second.patch").write_bytes(git(f.source, "format-patch", "-1", "--stdout").stdout)
+        (queue / "series").write_text("fix.patch\nsecond.patch\n")
+        git(f.queue, "add", ".")
+        git(f.queue, "commit", "-m", "queue second patch")
+
+        error = "API authentication failed (HTTP 401)"
+        with (
+            patch.dict(os.environ, {"TEST_QUEUE_KEY": "dummy-test-secret"}),
+            patch(
+                "queue_review.providers.HTTPTransport.post", side_effect=AuthenticationError(error)
+            ) as api,
+        ):
+            self.assertEqual(self.cli(), 1, self.output.getvalue())
+            api.assert_called_once()
+
+        summary = json.loads((f.workspace / "latest-summary.json").read_text())
+        failed, cancelled = (item["stages"]["correctness"] for item in summary["cases"])
+        self.assertEqual(failed["status"], "error")
+        self.assertEqual(failed["error"], error)
+        self.assertEqual(cancelled["status"], "cancelled")
+        self.assertNotIn("artifact", cancelled)
+        output = self.output.getvalue()
+        self.assertIn(f"error: {error} artifact={failed['artifact']}", output)
+        self.assertIn(
+            "correctness: [0002] error: stage stopped after provider setup failure",
+            output.splitlines(),
+        )
+        self.assertTrue((f.workspace / "latest-summary.md").is_file())
+
+    def test_report_shows_existing_and_cached_drafts_and_excludes_superseded_drafts(self):
+        draft = (
+            "This backport misses the required reference release.\n\nPlease check the error path."
+        )
+        with (
+            patch.dict(os.environ, {"TEST_QUEUE_KEY": "dummy-test-secret"}),
+            patch(
+                "queue_review.providers.HTTPTransport.post",
+                side_effect=self.responses("confirmed-incomplete", draft),
+            ) as api,
+        ):
+            self.assertEqual(self.cli(), 1, self.output.getvalue())
+            report = self.fixture.workspace / "latest-summary.md"
+            self.assertIn(draft, report.read_text())
+            self.assertIn("draft-reply.txt", report.read_text())
+            self.assertEqual(self.cli(), 1, self.output.getvalue())
+            self.assertEqual(api.call_count, 6)
+            self.assertIn(draft, report.read_text())
+
+        # Old summaries already have the attempt references needed to find drafts.
+        report.write_text("Old report without drafts.\n")
+        self.output.seek(0)
+        self.output.truncate()
+        with patch("queue_review.providers.HTTPTransport.post") as api:
+            self.assertEqual(self.cli("report"), 0, self.output.getvalue())
+            self.assertIn(draft, self.output.getvalue())
+            api.assert_not_called()
+        self.assertEqual(report.read_text(), "Old report without drafts.\n")
+
+        with (
+            patch.dict(os.environ, {"TEST_QUEUE_KEY": "dummy-test-secret"}),
+            patch(
+                "queue_review.providers.HTTPTransport.post", side_effect=list(self.responses())[4:]
+            ),
+        ):
+            self.assertEqual(
+                self.cli("run", "--force-stage", "reviewer"), 0, self.output.getvalue()
+            )
+        self.output.seek(0)
+        self.output.truncate()
+        self.assertEqual(self.cli("report"), 0)
+        self.assertNotIn(draft, self.output.getvalue())
+        self.assertIn("No reply drafts available for this run.", self.output.getvalue())
+        self.assertTrue(list((self.fixture.workspace / "artifacts").glob("*/draft-reply.txt")))
+
+    def test_report_marks_missing_or_damaged_drafts_unavailable(self):
+        draft = "The downstream error path still leaks a reference."
+        with (
+            patch.dict(os.environ, {"TEST_QUEUE_KEY": "dummy-test-secret"}),
+            patch(
+                "queue_review.providers.HTTPTransport.post",
+                side_effect=self.responses("confirmed-wrong-adaptation", draft),
+            ),
+        ):
+            self.assertEqual(self.cli(), 1, self.output.getvalue())
+        path = next((self.fixture.workspace / "artifacts").glob("*/draft-reply.txt"))
+        for damaged in (False, True):
+            with self.subTest(damaged=damaged):
+                if damaged:
+                    path.write_text("damaged draft")
+                else:
+                    path.unlink()
+                self.output.seek(0)
+                self.output.truncate()
+                with patch("queue_review.providers.HTTPTransport.post") as api:
+                    self.assertEqual(self.cli("report"), 0, self.output.getvalue())
+                    api.assert_not_called()
+                self.assertIn("missing or damaged", self.output.getvalue())
+                self.assertNotIn(draft, self.output.getvalue())
+                self.assertNotIn("[View draft]", self.output.getvalue())
+
+    def test_dry_run_never_prepares_or_calls_api(self):
+        with (
+            patch("queue_review.cli.kernel_repo") as prepare,
+            patch("queue_review.providers.HTTPTransport.post") as api,
+        ):
+            self.assertEqual(self.cli("run", "--dry-run"), 0)
+            prepare.assert_not_called()
+            api.assert_not_called()
+        self.assertFalse((self.fixture.workspace / "reviews.sqlite3").exists())
+
+    def test_prepare_only_does_not_require_credentials(self):
+        with patch("queue_review.providers.HTTPTransport.post") as api:
+            self.assertEqual(self.cli("run", "--prepare-only"), 0, self.output.getvalue())
+            api.assert_not_called()
+        self.assertEqual(State(self.fixture.workspace).counts()["active"], 1)
diff --git a/scripts/ai-review/tests/test_workflow.py b/scripts/ai-review/tests/test_workflow.py
index 7076670511a7..50a437b96278 100644
--- a/scripts/ai-review/tests/test_workflow.py
+++ b/scripts/ai-review/tests/test_workflow.py
@@ -14,7 +14,7 @@ from queue_review.common import ReviewError
 from queue_review.config import STAGES
 from queue_review.providers import HTTPTransport
 from queue_review.state import State
-from queue_review.workflow import Redactor, Workflow, needs_attention, summary_rows
+from queue_review.workflow import Redactor, Workflow, markdown, needs_attention, summary_rows
 
 
 class WorkflowTests(unittest.TestCase):
@@ -188,3 +188,37 @@ class WorkflowTests(unittest.TestCase):
         )
         self.assertEqual(len(events), 6)
         self.assertEqual(len(rows), 3)
+
+    def test_report_includes_each_series_draft_once_and_preserves_email_formatting(self):
+        def agent(item, stage, *args, **kwargs):
+            result = self.fake_agent(item, stage, *args, **kwargs)
+            if stage == "reviewer":
+                result.update(
+                    verdict="needs-maintainer-confirmation",
+                    draft_reply=f"Please check {item['series']}.\n\n> Earlier reply\n```c\ncode();\n```",
+                )
+            return result
+
+        cases = [case(), {**case(), "series": "6.6"}, {**case(), "position": 2}]
+        rows = Workflow(self.cfg, self.state, None, self.options, agent).run(
+            cases, emit=lambda message: None
+        )
+        report = markdown(
+            dict(
+                queue_revision="q",
+                cases=summary_rows(rows),
+                errors=[],
+                new_tokens=0,
+                cached_results=0,
+            ),
+            self.state,
+        )
+        self.assertEqual(report.count("[View draft]"), 3)
+        self.assertEqual(report.count("Please check 6.12."), 1)
+        self.assertEqual(report.count("Please check 6.6."), 1)
+        self.assertIn("### 6.12 [0001] fix.patch", report)
+        self.assertIn("### 6.6 [0001] fix.patch", report)
+        self.assertIn("Classification: needs-maintainer-confirmation", report)
+        self.assertIn(
+            "````text\nPlease check 6.12.\n\n> Earlier reply\n```c\ncode();\n```\n````", report
+        )
-- 
2.55.0

