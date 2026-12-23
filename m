Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.177.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798055590;
	b=K0iFxpvJQx0Fab4G4NuK5WOjZD5/81V6VcYIvg+8xLdKGTQR5OQq61ZLRWKK1bvhd/Hg
	 7ndVDQuk8uErEdGsAxGd7sbfh+ZoUsdKhphAawP2Mf+OQm/7qzvU3DMkcZHK2Xl7IhLEa
	 kH7L0zvwytbJdbtoWzV3N1tm3ldSNi2T2IQmlbWpPaWPXV1y+o3Jv2l5rIfn9LuDOP7zR
	 6TZfQqEh3PJS4tO0mRTDdHiVrNCig9n8tZJW8ficZdt8AaIWz93YdAvUMctREGZ8kVXkw
	 YLPAhMrU3B7+RVzzXhCTcVbv3OHO+vW+CVhs+8ig54sS4pFN2xQxUGu1agjoFtSpDrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798055590;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Reinject:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info;
	bh=JRxBRuNIUi+XvYL8Psb3ld0qNlsRHY7t0LIlP3T1d6U=;
	b=cQlndM0vGDys/VFzzXgr76cw2WGn/U2sHqbm/t8pIlffFerCkuNCfLFxJKqQpv9X18m7
	 vpaWltcF6DLQeOolxXWsnh7DF2/Vd40bkPRgvLIu/31KKBsYloSxR5zLAVpLQ9vlO7vhg
	 MWG1CV616MdrM49UJhjCjuKL/PtetGxrJfPqDbjXBX3f0AylRYrElMmAW4Fx93x6MMs8u
	 8O9p6v+i+1kuio653Homh2+xCfbP65JWQodn/cmVDK7PvDD/J0/xfJwUgVXtu3kG6dhpD
	 i6VdgS92x/LEZixIg2oEVY6QPUGXr1zizMsYZ8xS/VI7NIkaU5sPPtBxiq7SKK+gfzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=Hw5X8H82;
	arc=none smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60381606A337
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 19:53:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60381606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=Hw5X8H82
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNC06JT2970927;
	Wed, 23 Dec 2026 19:53:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=JRxBRuNIUi+XvYL8Psb3ld0qNlsRHY7t0LIlP3T1d6U=; b=
	Hw5X8H829M7+UtvlQlEPqS2Uh4oYYXh7kMOgu5lnRsM4noIjoZuaBqKUBJKLpUN9
	C+on3TLKCzoUDWnOuF1rNSPpO3UXMgk66v6l5lal/FPWVrlIC9h9bSQPb1i6CfZO
	DyC4CXjmOIOVgjWYO29wVXJJQKL7AC0eM+5A1kocsG1sc2tSp0UUGy7301y1zopw
	RXlExaFwsjVMHt5kt5AZASym5IJAvBl2SSVwqBXHXA0N17arpUGimf677NBB2qoq
	HGgn+S61UhNZRQDMzJT0lbY5lDqUoyG3zTZ4AcfO+ZP4t2MuhaQfWZYNx8gC0SMC
	6onBgiTAOKoSyEmEpmWPnw==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jnkb1new4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Wed, 23 Dec 2026 19:53:05 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNJO6MK150127;
	Wed, 23 Dec 2026 19:53:04 GMT
Received: from ca-dev112.us.oracle.com (ca-dev112.us.oracle.com [10.129.136.47])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id 4jrk7f32gv-10;
	Wed, 23 Dec 2026 19:53:04 +0000 (GMT)
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
To: stable@vger.kernel.org, gregkh@linuxfoundation.org, sashal@kernel.org
Cc: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Subject: [RFC stable-queue 09/16] scripts: ai-review: schedule and resume reviews by stage
Date: Wed, 23 Dec 2026 11:52:36 -0800
Message-ID: <20261223195246.860138-10-harshit.m.mogalapalli@oracle.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA3NyBTYWx0ZWRfX5K6beHxxA79t
 XDKAq6ADJ97rN5yi/Wm6crTMi8U9GIYN7gDIMDvH4z9diJSGkJk3bCGQ2XfpyDMqBgcFa5CXZ3w
 PN/lfdd7gUjAvXCAEiawpC8DpNYtxNcKupTTnAKmaIbDaC0veMsA9fNVCKjFFwJ9MnLjPC+xyb4
 4FuOoR91+DP6L+HrjbCpqR6FnHnidU9dzZ1ysQUyG0itsBnhDYlllvxcZusEF+NQDBh4RuBbBrt
 FvaxMrma5s3UOBQutxvrPVToME0kX9Rjk2shMVtgGJoJWqcgu2xCYnAmQYrpzy7tW9tW+99wNR2
 ClIFGU18jSHOGcPMneO5rLM9kpZZZV38Ep0nSPAYdJZ1X9k9rnFcSvh0MqhttmZv6kiVFB52jRN
 xWZ1BNy0GehWPMH38dzYrVQzRGhOfqaIJimFsJZ8HUylq/LErQBzSOz+Nvx+JQIagMa04PDAPyD
 mcuGawoCTUKUlHgsjrg==
X-Authority-Analysis: v=2.4 cv=dP4zC+Zb c=1 sm=1 tr=0 ts=6b2c26a1 cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=x4eqshVgHu-cdnggieHk:22 a=LG5T7v2SAAAA:8
 a=6gl_cCoBAAAA:8 a=yPCof4ZbAAAA:8 a=O_twJ_G3TUQSr9jMAAsA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=Bor9z-CvbNo2M6AZn8_k:22
X-Proofpoint-ORIG-GUID: VG1xEMARcDxclaZTKppHRH863vtMh2jX
X-Proofpoint-GUID: VG1xEMARcDxclaZTKppHRH863vtMh2jX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA3NyBTYWx0ZWRfXwU98AOWuZNxI
 UnJays9o6EKyA5TXvFv8Gz8OMPl9jLaFGY8MU8Jyzy82kXsKN2hDQo4LwHhMLHwrW6JeUrHRVzj
 KEg9r63lJhudHdkhFfoYsobBYCPWnFogixUUYp59Pu4JpeC863uq

Run patch reviews in parallel up to each stage's worker limit.
Re-audit patches that receive FAIL or BAIL during the correctness
check. Once re-audits finish, send only FAIL results to the final
reviewer.

Save each attempt so an interrupted run can reuse completed reviews.
If provider setup fails, stop the stage and list cancelled reviews
in the summary.

Assisted-by: Codex:gpt-6.1-sol
Signed-off-by: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
---
 scripts/ai-review/queue_review/config.py   |   1 +
 scripts/ai-review/queue_review/workflow.py | 289 +++++++++++++++++++++
 scripts/ai-review/tests/test_workflow.py   | 190 ++++++++++++++
 3 files changed, 480 insertions(+)
 create mode 100644 scripts/ai-review/queue_review/workflow.py
 create mode 100644 scripts/ai-review/tests/test_workflow.py

diff --git a/scripts/ai-review/queue_review/config.py b/scripts/ai-review/queue_review/config.py
index e118d5236e4b..942961d80c73 100644
--- a/scripts/ai-review/queue_review/config.py
+++ b/scripts/ai-review/queue_review/config.py
@@ -11,6 +11,7 @@ from urllib.parse import urlsplit
 from .common import ReviewError
 
 STAGES = ("correctness", "reaudit", "reviewer")
+PREDECESSOR_VERDICTS = {"reaudit": {"FAIL", "BAIL"}, "reviewer": {"FAIL"}}
 PROVIDERS = {
     "openai": ("https://api.openai.com/v1", "OPENAI_API_KEY"),
     "anthropic": ("https://api.anthropic.com/v1", "ANTHROPIC_API_KEY"),
diff --git a/scripts/ai-review/queue_review/workflow.py b/scripts/ai-review/queue_review/workflow.py
new file mode 100644
index 000000000000..4088cbf5bb00
--- /dev/null
+++ b/scripts/ai-review/queue_review/workflow.py
@@ -0,0 +1,289 @@
+# SPDX-License-Identifier: GPL-2.0-only
+# Copyright (c) 2026 Oracle and/or its affiliates.
+from __future__ import annotations
+
+import json
+import os
+import threading
+import time
+import uuid
+from concurrent.futures import FIRST_COMPLETED, ThreadPoolExecutor, wait
+
+from .agent import cache_key, run_agent, skill_text
+from .common import ReviewCancelled, ReviewError, atomic_json, atomic_text, digest
+from .config import PREDECESSOR_VERDICTS, STAGES
+from .git_tools import GitTools
+from .providers import ProviderConfigurationError
+
+
+class Redactor:
+    def __init__(self, cfg):
+        names = {cfg[s]["api_key_env"] for s in STAGES}
+        names.update(("OPENAI_API_KEY", "ANTHROPIC_API_KEY", "GEMINI_API_KEY"))
+        self.secrets = [os.environ[n] for n in names if os.environ.get(n)]
+
+    def text(self, value):
+        for secret in sorted(self.secrets, key=len, reverse=True):
+            value = value.replace(secret, "[REDACTED]")
+        return value
+
+    def value(self, value):
+        return json.loads(self.text(json.dumps(value)))
+
+
+def context_flags(case, result):
+    old = result["case"]
+    return {
+        "context_changed": any(
+            case[k] != old[k] for k in ("parent_tree", "result_tree", "final_tree")
+        ),
+        "patch_bytes_changed": case["raw_hash"] != old["raw_hash"],
+    }
+
+
+class Workflow:
+    def __init__(self, cfg, state, repo, options, agent=run_agent):
+        self.cfg, self.state, self.repo, self.options = cfg, state, repo, options
+        self.agent = agent
+        self.redact = Redactor(cfg)
+        self.stop = threading.Event()
+
+    def review(self, case, stage, previous, key, skill):
+        if self.stop.is_set():
+            return {"status": "cancelled", "error": "stage stopped after provider setup failure"}
+        settings = self.cfg[stage]
+        attempt = uuid.uuid4().hex
+        root = self.cfg["workspace"] / "artifacts" / attempt
+        root.mkdir(parents=True)
+        self.state.start(attempt, key, case, stage, root)
+        usage_tokens = 0
+        try:
+            with (root / "transcript.jsonl").open("w") as stream:
+
+                def record(value):
+                    nonlocal usage_tokens
+                    usage_tokens += value.get("tokens", 0)
+                    stream.write(json.dumps(self.redact.value(value)) + "\n")
+                    stream.flush()
+
+                result = self.agent(
+                    case,
+                    stage,
+                    settings,
+                    skill,
+                    GitTools(self.repo),
+                    previous=previous,
+                    record=record,
+                    stop_event=self.stop,
+                )
+            result = self.redact.value(result)
+            result["result_digest"] = digest(
+                {k: result[k] for k in ("verdict", "report", "draft_reply")}
+            )
+            result.update(
+                case=case,
+                cache_key=key,
+                stage=stage,
+                attempt=attempt,
+                provider=settings["provider"],
+                model=settings["model"],
+                artifact=str(root),
+                completed_at=time.time(),
+            )
+            atomic_text(root / "report.md", result["report"] + "\n")
+            if result["draft_reply"]:
+                atomic_text(root / "draft-reply.txt", result["draft_reply"] + "\n")
+            atomic_json(root / "result.json", result)
+            self.state.finish(attempt, "complete", result["verdict"])
+            return {
+                "status": "complete",
+                "reused": False,
+                **context_flags(case, result),
+                "result": result,
+            }
+        except (ReviewError, OSError) as exc:
+            if isinstance(exc, ProviderConfigurationError):
+                self.stop.set()
+            error = self.redact.text(str(exc))
+            atomic_json(root / "error.json", {"error": error, "total_tokens": usage_tokens})
+            status = "interrupted" if isinstance(exc, ReviewCancelled) else "error"
+            self.state.finish(attempt, status)
+            return {
+                "status": status,
+                "error": error,
+                "artifact": str(root),
+                "total_tokens": usage_tokens,
+            }
+
+    def run(self, cases, emit=print):
+        rows = [{"case": case, "stages": {}} for case in cases]
+        last = STAGES.index(self.options.through)
+        for stage in STAGES[: last + 1]:
+            self.stop.clear()
+            skill = skill_text(stage)
+            pending = []
+            # Duplicate patch occurrences share one review per cache key.
+            groups = {}
+            for row in rows:
+                previous = None
+                if stage != "correctness":
+                    predecessor = "correctness" if stage == "reaudit" else "reaudit"
+                    prior = row["stages"].get(predecessor, {})
+                    previous = prior.get("result")
+                    if not previous or previous["verdict"] not in PREDECESSOR_VERDICTS[stage]:
+                        continue
+                case = row["case"]
+                key = cache_key(case, stage, self.cfg[stage], previous, skill)
+                forced = self.options.force or self.options.force_stage == stage
+                cached = None if forced else self.state.cached(key, self.options.retry_bail)
+                if cached:
+                    row["stages"][stage] = {
+                        "status": "complete",
+                        "reused": True,
+                        **context_flags(case, cached),
+                        "result": cached,
+                    }
+                    emit(
+                        f"{stage}: [{case['position']:04d}] {case['series']} {case['patch_id'][:12]} "
+                        f"verdict={cached['verdict']} cached=true "
+                        f"context_changed={context_flags(case, cached)['context_changed']}"
+                    )
+                else:
+                    if key not in groups:
+                        pending.append((key, case, previous))
+                    groups.setdefault(key, []).append(row)
+            if not pending:
+                continue
+            workers = self.cfg[stage]["workers"]
+            emit(f"{stage}: {len(pending)} pending unique patches; workers={workers}")
+            with ThreadPoolExecutor(max_workers=workers) as pool:
+                futures = {
+                    pool.submit(self.review, case, stage, previous, key, skill): key
+                    for key, case, previous in pending
+                }
+                try:
+                    while futures:
+                        done, _ = wait(futures, timeout=20, return_when=FIRST_COMPLETED)
+                        if not done:
+                            emit(f"status: {stage} still running; remaining={len(futures)}")
+                        for future in done:
+                            key = futures.pop(future)
+                            outcome = future.result()
+                            for row in groups[key]:
+                                row["stages"][stage] = dict(outcome)
+                                if outcome.get("result"):
+                                    row["stages"][stage].update(
+                                        context_flags(row["case"], outcome["result"])
+                                    )
+                            case = groups[key][0]["case"]
+                            verdict = outcome.get("result", {}).get(
+                                "verdict", outcome["status"].upper()
+                            )
+                            emit(
+                                f"{stage}: [{case['position']:04d}] {case['series']} "
+                                f"{case['patch_id'][:12]} verdict={verdict} "
+                                f"model={self.cfg[stage]['model']}"
+                            )
+                            if outcome.get("error"):
+                                message = (
+                                    f"{stage}: [{case['position']:04d}] error: {outcome['error']}"
+                                )
+                                if artifact := outcome.get("artifact"):
+                                    message += f" artifact={artifact}"
+                                emit(self.redact.text(message))
+                except BaseException:
+                    self.stop.set()
+                    for future in futures:
+                        future.cancel()
+                    raise
+        return rows
+
+
+def summary_rows(rows):
+    summaries = []
+    for row in rows:
+        case = row["case"]
+        item = {
+            "series": case["series"],
+            "position": case["position"],
+            "name": case["name"],
+            "patch_id": case["patch_id"],
+            "snapshot": case["snapshot"],
+            "stages": {},
+        }
+        for stage, outcome in row["stages"].items():
+            result = outcome.get("result", {})
+            item["stages"][stage] = {k: v for k, v in outcome.items() if k != "result"}
+            item["stages"][stage].update(
+                {
+                    k: result[k]
+                    for k in ("verdict", "artifact", "attempt", "provider", "model", "total_tokens")
+                    if k in result
+                }
+            )
+            if result:
+                item["stages"][stage]["reviewed_snapshot"] = result["case"]["snapshot"]
+        summaries.append(item)
+    return summaries
+
+
+def needs_attention(rows):
+    for row in rows:
+        stages = row["stages"]
+        if any(x["status"] != "complete" for x in stages.values()):
+            return True
+        final = next(
+            (stages[s]["result"]["verdict"] for s in reversed(STAGES) if s in stages), None
+        )
+        if final not in ("PASS", "no-confirmed-defect"):
+            return True
+    return False
+
+
+def markdown(summary):
+    lines = [
+        "# Stable queue review",
+        "",
+        f"Queue snapshot: `{summary['queue_revision']}`",
+        "",
+        "All series entries are included. Cached reviews retain their original evidence.",
+        "",
+        "| Series | Position | Patch | Correctness | Re-audit | Reviewer |",
+        "| --- | ---: | --- | --- | --- | --- |",
+    ]
+    for case in summary["cases"]:
+        cells = []
+        for stage in STAGES:
+            result = case["stages"].get(stage)
+            if not result:
+                cells.append("—")
+                continue
+            text = result.get("verdict", result["status"])
+            if result.get("reused"):
+                text += " (cached)"
+            if result.get("context_changed"):
+                text += " **source context changed**"
+            if result.get("patch_bytes_changed"):
+                text += " (patch bytes changed)"
+            if result.get("artifact"):
+                text = (
+                    f"[{text}]({result['artifact']}/report.md)"
+                    if result["status"] == "complete"
+                    else text
+                )
+            cells.append(text)
+        name = case["name"].replace("|", "\\|")
+        lines.append(
+            f"| {case['series']} | {case['position']} | {name} | " + " | ".join(cells) + " |"
+        )
+    if summary["errors"]:
+        lines += ["", "## Preparation errors", ""] + ["- " + error for error in summary["errors"]]
+    lines += [
+        "",
+        f"New API tokens reported: {summary['new_tokens']}",
+        f"Cached stage results: {summary['cached_results']}",
+        "",
+        "Inactive queue occurrences and their reviews remain archived in the workspace.",
+        "",
+    ]
+    return "\n".join(lines)
diff --git a/scripts/ai-review/tests/test_workflow.py b/scripts/ai-review/tests/test_workflow.py
new file mode 100644
index 000000000000..7076670511a7
--- /dev/null
+++ b/scripts/ai-review/tests/test_workflow.py
@@ -0,0 +1,190 @@
+# SPDX-License-Identifier: GPL-2.0-only
+# Copyright (c) 2026 Oracle and/or its affiliates.
+import os
+import tempfile
+import unittest
+from pathlib import Path
+from types import SimpleNamespace
+from unittest.mock import patch
+from urllib.error import HTTPError
+
+from review_fixtures import case, settings
+
+from queue_review.common import ReviewError
+from queue_review.config import STAGES
+from queue_review.providers import HTTPTransport
+from queue_review.state import State
+from queue_review.workflow import Redactor, Workflow, needs_attention, summary_rows
+
+
+class WorkflowTests(unittest.TestCase):
+    def setUp(self):
+        self.tmp = tempfile.TemporaryDirectory()
+        self.addCleanup(self.tmp.cleanup)
+        self.root = Path(self.tmp.name)
+        self.state = State(self.root)
+        self.cfg = settings(self.root)
+        self.options = SimpleNamespace(
+            through="reviewer", force=False, force_stage=None, retry_bail=False
+        )
+        self.calls = []
+
+    def fake_agent(self, item, stage, *args, **kwargs):
+        self.calls.append(stage)
+        return {
+            "verdict": "FAIL" if stage != "reviewer" else "no-confirmed-defect",
+            "report": "inspected evidence for " + stage,
+            "draft_reply": "",
+            "usage": [],
+            "total_tokens": 7,
+        }
+
+    def run_workflow(self, item=None, agent=None):
+        return Workflow(self.cfg, self.state, None, self.options, agent or self.fake_agent).run(
+            [item or case()], emit=lambda x: None
+        )
+
+    def test_routing_and_changed_context_requires_review(self):
+        first = self.run_workflow()
+        self.assertEqual(self.calls, list(STAGES))
+        self.assertFalse(needs_attention(first))
+        changed = {**case(), "snapshot": "new", "final_tree": "different", "raw_hash": "newraw"}
+        second = self.run_workflow(changed)
+        self.assertEqual(len(self.calls), 6)
+        self.assertTrue(all(not o["reused"] for o in second[0]["stages"].values()))
+        self.assertEqual(second[0]["stages"]["correctness"]["result"]["case"]["snapshot"], "new")
+        self.assertEqual(
+            summary_rows(second)[0]["stages"]["correctness"]["reviewed_snapshot"], "new"
+        )
+
+    def test_identical_source_and_patch_reuses_original_evidence(self):
+        self.run_workflow()
+        rows = self.run_workflow({**case(), "snapshot": "new"})
+        self.assertEqual(len(self.calls), 3)
+        self.assertTrue(all(o["reused"] for o in rows[0]["stages"].values()))
+
+    def test_series_and_patch_changes_require_reviews(self):
+        self.run_workflow()
+        self.run_workflow({**case(), "series": "6.6"})
+        self.run_workflow({**case(), "patch_id": "changed"})
+        self.assertEqual(len(self.calls), 9)
+
+    def test_reviewer_settings_invalidate_only_reviewer(self):
+        self.run_workflow()
+        self.cfg["reviewer"]["model"] = "other-model"
+        self.run_workflow()
+        self.assertEqual(self.calls, ["correctness", "reaudit", "reviewer", "reviewer"])
+
+    def test_pass_stops_and_bail_escalates_to_reaudit(self):
+        for verdict in ("PASS", "BAIL"):
+            with self.subTest(verdict=verdict):
+                self.calls.clear()
+
+                def agent(item, stage, *args, verdict=verdict, **kwargs):
+                    self.calls.append(stage)
+                    return dict(
+                        verdict=verdict, report="source assessment", draft_reply="", total_tokens=1
+                    )
+
+                item = {**case(), "patch_id": verdict}
+                first = self.run_workflow(item=item, agent=agent)
+                expected = ["correctness", "reaudit"] if verdict == "BAIL" else ["correctness"]
+                self.assertEqual(self.calls, expected)
+                self.assertEqual(needs_attention(first), verdict == "BAIL")
+                self.run_workflow(item=item, agent=agent)
+                self.assertEqual(self.calls, expected)
+                if verdict == "BAIL":
+                    self.options.retry_bail = True
+                    self.run_workflow(item=item, agent=agent)
+                    self.assertEqual(self.calls, expected * 2)
+                    self.options.retry_bail = False
+
+    def test_errors_are_not_cached(self):
+        def fail(*args, **kwargs):
+            raise ReviewError("transport failure")
+
+        self.assertTrue(needs_attention(self.run_workflow(agent=fail)))
+        self.run_workflow()
+        self.assertEqual(self.calls, list(STAGES))
+        self.assertEqual(self.state.counts()["attempts"]["error"], 1)
+
+    def test_http_400_leaves_next_patch_eligible_for_review_and_reaudit(self):
+        self.cfg["correctness"]["workers"] = 1
+        transport = HTTPTransport(dict(max_request_bytes=1000, retries=0, timeout=1))
+
+        def agent(item, stage, *args, **kwargs):
+            if item["position"] == 1:
+                transport.post("https://example.invalid", {}, {})
+            return self.fake_agent(item, stage, *args, **kwargs)
+
+        cases = [case(), {**case(), "patch_id": "second", "position": 2}]
+        rejection = HTTPError("https://example.invalid", 400, "bad request", {}, None)
+        messages = []
+        with patch.object(transport.opener, "open", side_effect=rejection):
+            first, second = Workflow(self.cfg, self.state, None, self.options, agent).run(
+                cases, emit=messages.append
+            )
+        self.assertEqual(list(first["stages"]), ["correctness"])
+        self.assertEqual(first["stages"]["correctness"]["status"], "error")
+        self.assertIn("HTTP 400", first["stages"]["correctness"]["error"])
+        self.assertTrue(
+            any("error: API rejected" in message and "artifact=" in message for message in messages)
+        )
+        self.assertEqual(second["stages"]["correctness"]["result"]["verdict"], "FAIL")
+        self.assertEqual(second["stages"]["reaudit"]["status"], "complete")
+
+    def test_recovery_and_atomic_retirement(self):
+        snap = {"id": "snap", "series": "6.12", "queue_revision": "q", "cases": [case()]}
+        self.state.activate(snap)
+        self.run_workflow()
+        self.state.start("interrupted", "key", case(), "correctness", self.root / "partial")
+        self.state.recover()
+        self.assertEqual(self.state.counts()["attempts"]["interrupted"], 1)
+        self.assertIsNone(self.state.cached("key"))
+        self.state.activate({**snap, "id": "empty", "cases": []})
+        self.assertEqual(self.state.counts()["active"], 0)
+        self.assertEqual(self.state.counts()["archived_occurrences"], 1)
+        self.state.activate(snap)
+        self.run_workflow()
+        self.assertEqual(len(self.calls), 3)
+
+    def test_redaction(self):
+        with patch.dict(os.environ, {"TEST_QUEUE_KEY": "super-secret-key"}):
+            redactor = Redactor(self.cfg)
+            self.assertEqual(
+                redactor.value({"nested": ["super-secret-key"]}), {"nested": ["[REDACTED]"]}
+            )
+
+    def test_corrupted_artifact_is_not_reused(self):
+        first = self.run_workflow()
+        artifact = Path(first[0]["stages"]["reviewer"]["result"]["artifact"])
+        (artifact / "report.md").write_text("damaged")
+        self.run_workflow()
+        self.assertEqual(self.calls, ["correctness", "reaudit", "reviewer", "reviewer"])
+
+    def test_force_only_one_stage(self):
+        self.run_workflow()
+        self.options.force_stage = "reviewer"
+        self.run_workflow()
+        self.assertEqual(self.calls, ["correctness", "reaudit", "reviewer", "reviewer"])
+
+    def test_stage_barrier_and_duplicate_identity(self):
+        events = []
+
+        def agent(item, stage, *args, **kwargs):
+            events.append((stage, item["patch_id"]))
+            if stage == "reviewer":
+                self.assertEqual(sum(s == "reaudit" for s, _ in events), 2)
+            return {
+                "verdict": "FAIL" if stage != "reviewer" else "no-confirmed-defect",
+                "report": "verified",
+                "draft_reply": "",
+                "total_tokens": 1,
+            }
+
+        cases = [case(), {**case(), "patch_id": "second", "position": 2}, {**case(), "position": 3}]
+        rows = Workflow(self.cfg, self.state, None, self.options, agent).run(
+            cases, emit=lambda x: None
+        )
+        self.assertEqual(len(events), 6)
+        self.assertEqual(len(rows), 3)
-- 
2.55.0

