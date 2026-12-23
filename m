Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.177.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798055596;
	b=S0Nv4I3F7nBEoPJTYFpHR4pojDwb+2cZ7eWxlHM9U+ALR8oXnEwFgUsnOO+YIttAFqxW
	 Q3MhOsJd8JErmeCCmekYgUTiV3ieYDUeTnWPoPfjS5ap++wdk+UrtUI/d9fuI9xSlG+ce
	 D6W1D0bb4GcpGXAYoETGHFMYWFxoigU3aBAaxclZZNciXPxNwXtyTq92Y+6pSFVErzI2x
	 ZXHQ6KVJqyWTrkuwM/sTAlzzGModoFBAEvhyLKgtriHIKz1D5eTcUycw8i7/D00NDyQkW
	 o0GmCjnmwV6LDgUhjvxHg+v5CCwuxZgPe8s7Z8l8axCV5XDlwGAyAsIawsDQGm13WVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798055596;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Proofpoint-Reinject:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis;
	bh=ACQ0G2tRt6vf7NnAnpuvvqhk+C421lmdVQvIVmwnyCQ=;
	b=MDdGKAyv9HYa92wut8e6MqxBHM07KoTQOAWzJRMNMgNxtSLcxeTUyTWuIDmwoiLlt+hw
	 CoZgu8CKhDSE+XNOnezUJ/nHQhjGkvgsCOirvGz2LAIkwDdHk9jiVzWSpQkDeqUqahgJ2
	 dLzQSlMvcFtsIuTEnqVeFGL0du93mu5Nu/Oe9U+3UsFyzl5feb9zuB1MZ+D3ZdBViHIGl
	 7eDDLgS08pLkJY4EdOnru1PdLJCw8MudjXKygj7Op1xlILOA3aPQ6CBsDLpqls02wCBXN
	 KcAw0POr1LAW98rkgUnY3mBV45+EZOwP8ZGGkPVLqok4ZI7eLhxosuzvBz0XUbeo/Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=ag4R7MO3;
	arc=none smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C04606A31A
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 19:53:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53C04606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=ag4R7MO3
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNC0AuR3474849;
	Wed, 23 Dec 2026 19:53:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=corp-2026-11-19; bh=ACQ0G
	2tRt6vf7NnAnpuvvqhk+C421lmdVQvIVmwnyCQ=; b=ag4R7MO3jSLA2vEVtrJT+
	3FpxAIym11yOPRBGV6ORK/fyI/RWVXP2Ie6YE8T3p8L0fvmr+LMAZXgIDbQj7leE
	ZnzpjD/vjJGHaCIDaSNfu9YY60YlsDgMbR+HwhAG49vEtPnZ7NZ0pQmOkIT2Ft62
	/6I9H9CD0L813f6qvNviu+2ZE4gysA5vwc341XmeAoxGU83W23iBqo8KvXgRfk3i
	otnJeGMbRw1FejzpxZnp2QB2aYBZdvWPcyprEX6YaQWcbWvQnSmmIz3xwMfNd70z
	71807a7s4x5Fje26n7SLhLT8zWByJwR6xTVvOT2rA6R4gGE5is87LtA+retvxG5j
	w==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jnkdh5gyk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Wed, 23 Dec 2026 19:53:12 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNJO7ar150284;
	Wed, 23 Dec 2026 19:53:12 GMT
Received: from ca-dev112.us.oracle.com (ca-dev112.us.oracle.com [10.129.136.47])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id 4jrk7f32gv-16;
	Wed, 23 Dec 2026 19:53:11 +0000 (GMT)
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
To: stable@vger.kernel.org, gregkh@linuxfoundation.org, sashal@kernel.org
Cc: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Subject: [RFC stable-queue 15/16] scripts: ai-review: make compact evidence optional per stage
Date: Wed, 23 Dec 2026 11:52:42 -0800
Message-ID: <20261223195246.860138-16-harshit.m.mogalapalli@oracle.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA3NyBTYWx0ZWRfX8hgTzqpBrLbZ
 04N9DCIo27XWbxe1ejkorgU7nsJV240ya6yXoV4oHrdUrhY6PxaZUMM7EsrqPU/4JI3D78z7oON
 3zQ0Qm1Ubs05MkvzYTFMBt5DuDPyIDSM9Nml16BisnpL+DU1UlT4K59wOa2bxj8QV3njm6b3N1n
 7zzbg2R8LAq0hN2AztcugpnT0Rvi2B8znBvcLkdmrd8riGZ8Vr5kO4qs+01YHps7aB2LQmnFz+i
 Jh+I8Tn8I2ofh5J4HQ9dWUbA9RMwDtZ5yMhPcuaHr7jjPUA0obuFoJ5FyEqb/3FtqbWIjEXqGIb
 zwKnj5+WFjTFVgyXaSISprXrDxOKMTTdeXJO6XmYNd3KhDMLLLCV3U1o3++N773cP+U0rts+aa+
 eK4MMJJXD7D5gg7k8fA1UyJkF/AZwpilz/pvACfT8O3tINS6z5FtdW+IA423197q7PnkoI2WC0K
 MxnRs/nMRZ3vT8axHxw==
X-Proofpoint-ORIG-GUID: JeqWtHC8p9Si_cmlz-C8oMGDPldpZA-W
X-Proofpoint-GUID: JeqWtHC8p9Si_cmlz-C8oMGDPldpZA-W
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA3NyBTYWx0ZWRfX9ZqFlXuTSOmm
 Y87G0wKZmzsPpoeCF1KnKcjALdWDNf85h5tpstsfZI5p4DwSCWgdtY+SjlhWDhg+gj8wuE2v0MV
 Nth2+ztL2nftHwxOTD/PN2yIYfmy9/uJVvaIPObP8C5aCXZpEVab
X-Authority-Analysis: v=2.4 cv=Ao97T+9P c=1 sm=1 tr=0 ts=6b2c26a9 cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=BqU2WV_vvsyTyxaotp0D:22 a=yPCof4ZbAAAA:8 a=5lpKJGxzyAj4UVfuKMkA:9

Add compact_evidence to reduce the amount of text sent to the model.
Limit initial file reads to 80 lines and let the model request
more context when needed.

Pass along the previous verdict and full report without the extra
metadata. Leave existing stages unchanged unless they opt in.

Assisted-by: Codex:gpt-6.1-sol
Signed-off-by: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
---
 scripts/ai-review/README.md                 |  4 ++++
 scripts/ai-review/config.example.toml       |  1 +
 scripts/ai-review/queue_review/agent.py     | 15 ++++++++++++---
 scripts/ai-review/queue_review/config.py    |  3 +++
 scripts/ai-review/queue_review/git_tools.py |  8 ++++++--
 scripts/ai-review/queue_review/workflow.py  |  2 +-
 scripts/ai-review/tests/test_agent.py       | 15 +++++++++++----
 scripts/ai-review/tests/test_queue.py       | 15 +++++++++++++++
 8 files changed, 53 insertions(+), 10 deletions(-)

diff --git a/scripts/ai-review/README.md b/scripts/ai-review/README.md
index 013f342893b1..23c5cdb8edfd 100644
--- a/scripts/ai-review/README.md
+++ b/scripts/ai-review/README.md
@@ -295,6 +295,10 @@ error messages are not logged; bounded error code/type/parameter, request ID,
 request size, output-token setting, and fixed diagnostic descriptions are
 included when available. Errors and artifact paths are printed at completion.
 
+Enable `compact_evidence = true` per stage to start Git file inspection with
+80-line reads and pass only the preceding verdict and full report to the next
+stage. Wider reads remain available for verification.
+
 For HTTP 400 errors, retry the failed stages with diagnostics while retaining
 completed reviews (including BAIL):
 
diff --git a/scripts/ai-review/config.example.toml b/scripts/ai-review/config.example.toml
index 413242774599..d8df543cfc8b 100644
--- a/scripts/ai-review/config.example.toml
+++ b/scripts/ai-review/config.example.toml
@@ -19,6 +19,7 @@ max_rounds = 40
 max_total_tokens = 500000
 max_request_bytes = 600000
 # reasoning_effort = "medium"
+# compact_evidence = true
 
 [reaudit]
 provider = "anthropic"
diff --git a/scripts/ai-review/queue_review/agent.py b/scripts/ai-review/queue_review/agent.py
index 08b6413bddb1..6c471ce4617c 100644
--- a/scripts/ai-review/queue_review/agent.py
+++ b/scripts/ai-review/queue_review/agent.py
@@ -6,7 +6,7 @@ import json
 from pathlib import Path
 
 from .common import ReviewCancelled, ReviewError, digest
-from .git_tools import TOOL
+from .git_tools import COMPACT_FILE_LINES, TOOL
 from .providers import Provider, ProviderResponseError
 
 SKILLS = {
@@ -113,10 +113,19 @@ def run_agent(
     record=lambda x: None,
     stop_event=None,
 ):
+    system = CONTRACT + "\n\n" + skill
+    if cfg.get("compact_evidence"):
+        system += (
+            f"\n\nFor each new file location, explicitly request at most {COMPACT_FILE_LINES} "
+            "lines around the relevant hunk or symbol first. Expand the range when needed "
+            "to verify a claim. Continue to inspect all evidence required by the review."
+        )
+        if previous is not None:
+            previous = {key: previous[key] for key in ("verdict", "report")}
     prompt_data = {"case": case, "stage": stage, "previous_result": previous}
     prompt = json.dumps(prompt_data, sort_keys=True)
-    provider = provider_factory(cfg, CONTRACT + "\n\n" + skill, prompt, TOOL, stop_event=stop_event)
-    record({"event": "input", "system": CONTRACT + "\n\n" + skill, "prompt": prompt_data})
+    provider = provider_factory(cfg, system, prompt, TOOL, stop_event=stop_event)
+    record({"event": "input", "system": system, "prompt": prompt_data})
     tokens, calls_made = 0, 0
     usage = []
     for round_number in range(cfg["max_rounds"]):
diff --git a/scripts/ai-review/queue_review/config.py b/scripts/ai-review/queue_review/config.py
index 942961d80c73..dae4268f104a 100644
--- a/scripts/ai-review/queue_review/config.py
+++ b/scripts/ai-review/queue_review/config.py
@@ -76,6 +76,7 @@ def load(path, queue):
             "max_total_tokens",
             "reasoning_effort",
             "thinking_budget",
+            "compact_evidence",
         }
         if set(raw) - allowed_stage:
             raise ReviewError(f"unknown {stage} settings: {sorted(set(raw) - allowed_stage)}")
@@ -132,6 +133,8 @@ def load(path, queue):
                 raise ReviewError(f"{stage}.{name} must be a positive integer")
         if type(settings["retries"]) is not int or not 0 <= settings["retries"] <= 10:
             raise ReviewError(f"{stage}.retries must be between 0 and 10")
+        if "compact_evidence" in settings and type(settings["compact_evidence"]) is not bool:
+            raise ReviewError(f"{stage}.compact_evidence must be a boolean")
         if provider == "anthropic" and "reasoning_effort" in settings:
             raise ReviewError(
                 "Anthropic uses thinking_budget; reasoning_effort is not supported here"
diff --git a/scripts/ai-review/queue_review/git_tools.py b/scripts/ai-review/queue_review/git_tools.py
index cb35b523db91..207e5912f3f3 100644
--- a/scripts/ai-review/queue_review/git_tools.py
+++ b/scripts/ai-review/queue_review/git_tools.py
@@ -46,10 +46,13 @@ TOOL = {
     },
 }
 
+COMPACT_FILE_LINES = 80
+
 
 class GitTools:
-    def __init__(self, repo):
+    def __init__(self, repo, *, compact_evidence=False):
         self.repo = repo
+        self.file_lines = COMPACT_FILE_LINES if compact_evidence else 200
 
     def revision(self, value):
         if not isinstance(value, str) or not re.fullmatch(r"[0-9a-f]{7,40}", value):
@@ -73,7 +76,8 @@ class GitTools:
             raise ReviewError("invalid repository path")
         if op in ("file", "blame") and not path:
             raise ReviewError("path is required")
-        start, lines = args.get("start_line", 1), args.get("lines", 200)
+        default_lines = self.file_lines if op == "file" else 200
+        start, lines = args.get("start_line", 1), args.get("lines", default_lines)
         if (
             type(start) is not int
             or type(lines) is not int
diff --git a/scripts/ai-review/queue_review/workflow.py b/scripts/ai-review/queue_review/workflow.py
index 8c3f38e77030..dd44b8c6ff87 100644
--- a/scripts/ai-review/queue_review/workflow.py
+++ b/scripts/ai-review/queue_review/workflow.py
@@ -83,7 +83,7 @@ class Workflow:
                     stage,
                     settings,
                     skill,
-                    GitTools(self.repo),
+                    GitTools(self.repo, compact_evidence=settings.get("compact_evidence", False)),
                     previous=previous,
                     record=record,
                     stop_event=self.stop,
diff --git a/scripts/ai-review/tests/test_agent.py b/scripts/ai-review/tests/test_agent.py
index e5ea8f9c5a81..1ae72f3e7a23 100644
--- a/scripts/ai-review/tests/test_agent.py
+++ b/scripts/ai-review/tests/test_agent.py
@@ -135,24 +135,31 @@ class AgentTests(unittest.TestCase):
                 stop_event=stop,
             )
 
-    def test_failed_turn_accounting(self):
+    def test_compact_prompt_and_failed_turn_accounting(self):
         events = []
+        previous = {"verdict": "BAIL", "report": "full evidence", "total_tokens": 55}
         accounting = {"usage": {"total_tokens": 5}, "tokens": 5, "token_usage": {}}
 
         class IncompleteProvider:
-            def __init__(self, *args, **kwargs):
-                pass
+            def __init__(self, cfg, system, prompt, *args, **kwargs):
+                self_test.assertIn("explicitly request at most 80 lines", system)
+                self_test.assertEqual(
+                    json.loads(prompt)["previous_result"],
+                    {"verdict": "BAIL", "report": "full evidence"},
+                )
 
             def step(self):
                 raise ProviderResponseError("incomplete response", accounting)
 
+        self_test = self
         with self.assertRaisesRegex(ReviewError, "incomplete response"):
             run_agent(
                 case(),
                 "reaudit",
-                self.cfg["reaudit"],
+                {**self.cfg["reaudit"], "compact_evidence": True},
                 "skill",
                 None,
+                previous=previous,
                 provider_factory=IncompleteProvider,
                 record=events.append,
             )
diff --git a/scripts/ai-review/tests/test_queue.py b/scripts/ai-review/tests/test_queue.py
index 62221c2d6a5c..e05fc8fda58b 100644
--- a/scripts/ai-review/tests/test_queue.py
+++ b/scripts/ai-review/tests/test_queue.py
@@ -110,6 +110,21 @@ class QueueTests(unittest.TestCase):
         self.assertTrue((self.root / "ready").exists())
         self.assertTrue((self.root / "stopped").exists())
 
+    def test_compact_file_default_keeps_explicit_wider_reads(self):
+        (self.source / "large.c").write_text("int value;\n" * 250)
+        git(self.source, "add", "large.c")
+        git(self.source, "commit", "-m", "add large file")
+        revision = git_text(self.source, "rev-parse", "HEAD")
+        args = {"operation": "file", "path": "large.c", "revision": revision}
+        normal = GitTools(self.source).call("inspect_git", args)
+        tools = GitTools(self.source, compact_evidence=True)
+        narrow = tools.call("inspect_git", args)
+        wide = tools.call("inspect_git", {**args, "lines": 225})
+        self.assertEqual(len(normal["output"].splitlines()), 200)
+        self.assertEqual(len(narrow["output"].splitlines()), 80)
+        self.assertTrue(narrow["more"])
+        self.assertEqual(len(wide["output"].splitlines()), 225)
+
     def test_apply_and_pin(self):
         result = self.prepared()
         self.assertEqual(len(result["cases"]), 1)
-- 
2.55.0

