Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.165.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798055585;
	b=umb1akjevsjOHi6WiaDYLqOLjLXpIbH92kLzxhoazuYttaqrj3hW9ZD4izvvc9cctkgH
	 ZmuqIIRF2rPYZ9ZG4nbwNHGhsYRCuWcDOv6I/M6/FF/eXiNi8rhBMcOkcZ9zztpQv1sON
	 USlRtDHivZmckOYRrfLYmISJoTPc6p1u36f3lNvgIGcTrqM8lnkRNjWSDhNDUadycq3ta
	 v0wpjfJxh/5CVluZKTKC0B6t14kiOiVtxV5EihrsDgkRMwspw/FrdbtIRZzkRIbm6q6fM
	 BLOLSaE4HxZ7M7228a5dMJq1QAzq+WqbpAxzI/WJvH3k9e1bDntLiOGW427+rtGSWpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798055585;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Proofpoint-Reinject:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc;
	bh=J6Mvu7ZpQjemmRbtLThCgkpC7W+vWLFuAlTsBJySByo=;
	b=kjQBuBhk6M4skqlJfEIxsxpI8+aZRPmvsx82u9pgQoyXDa3ucsze9q0rMWziwWDi8zGh
	 cjqDP6iYQSzzDVyFMMpywI/wE3BZ60cMGrmyhXqV0UAYNGLdrDBMv3w7YLVE99ACFGiCO
	 cPzfzrRicln3ltSee+UgEf0qDPwAO5bfgrYTaoxIWoHCf+i60f5QjLc9RKel+elwqWlnq
	 5lIaVxoKpTAuPafVHxQ+HOwjH1db7N4S16lWdEKAvQD0uKuZRzsB6uAGuHFTNKRHJPjyX
	 M5rEbNDAmqcCOMgXF+V1BzYsoE0uXWDEFarOLLCHzOzQaUGgBITGfmWvsZu4VoTrLvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=aXrL9EZH;
	arc=none smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE403606A31A
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 19:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE403606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=aXrL9EZH
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNC02d12388533;
	Wed, 23 Dec 2026 19:52:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=corp-2026-11-19; bh=J6Mvu
	7ZpQjemmRbtLThCgkpC7W+vWLFuAlTsBJySByo=; b=aXrL9EZHNPF1gGTFDf6pI
	5+mJwi9Kc0bFaaAVAcxkDCr8wKh9z0cMdcWzVg+zxPL2BBIMvNY7monXi+toOtTd
	wqpJ/4TvKvME37i1DrZ7jDclX0SOFwpTXtWD+zG+U3w9si3nhVdY9lk1APKCvdLO
	de4/cmm/M17G170wYZMidP2U9/Kmb7o1tzKD3KF5SUm6ZIywnAG6uiEbpyyho3NK
	B//ZLvA6lYNSGHuDofN07vpxQe5CVStFPaH0BLBldt2CDEF5tqVLUghLcOtSCOk6
	Zv3ZYD87tdtP5fwGWxtnt7cTVf2uHVp9IE70h6WsUuviRNbJrEM7I5Mqoj+nRab+
	w==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jnkkcwhh1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Wed, 23 Dec 2026 19:52:55 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNJO6tT150131;
	Wed, 23 Dec 2026 19:52:55 GMT
Received: from ca-dev112.us.oracle.com (ca-dev112.us.oracle.com [10.129.136.47])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id 4jrk7f32gv-3;
	Wed, 23 Dec 2026 19:52:54 +0000 (GMT)
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
To: stable@vger.kernel.org, gregkh@linuxfoundation.org, sashal@kernel.org
Cc: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Subject: [RFC stable-queue 02/16] scripts: ai-review: add per-stage review configuration
Date: Wed, 23 Dec 2026 11:52:29 -0800
Message-ID: <20261223195246.860138-3-harshit.m.mogalapalli@oracle.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA3NyBTYWx0ZWRfX5uZ4I6Vjw67X
 doJYJ3LiObvSde08OWziFyI+ggSZ9dfE3i69eelo+qFzxeNgfA7NfRRfZZklHfioTZhqFqFlIyl
 vZCQPB1jZwvAGUbPpmgQ/2HpUdGYqUaO+mDKRcKhfVCSgX1fTg7O
X-Authority-Analysis: v=2.4 cv=KIjPn1Fo c=1 sm=1 tr=0 ts=6b2c2697 cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=RD47p0oAkeU5bO7t-o6f:22 a=VwQbUJbxAAAA:8 a=LG5T7v2SAAAA:8 a=6gl_cCoBAAAA:8
 a=3g80flMcAAAA:8 a=yPCof4ZbAAAA:8 a=2qPrwCJsdJxbsaRD4ooA:9
 a=Bor9z-CvbNo2M6AZn8_k:22 a=3urWGuTZa-U-TZ_dHwj2:22
X-Proofpoint-ORIG-GUID: ITPhrf9E4DYTVN85L244_A1ULdS3r_bz
X-Proofpoint-GUID: ITPhrf9E4DYTVN85L244_A1ULdS3r_bz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA3NyBTYWx0ZWRfXwEYcz12v9eBc
 RkZBTrIF6Ok8Wk0nif9i7HtMrtpsisvJCni/dQVA6A8oat22Ze/1dCHv1qqBSJ1B/s+O82ZXFul
 SWZ7PHldTSr2Xx5hTqtek18lsYrSjEqtbk4CybObBQZT2r9p5HbUaskDKCZT0p34LLsjfJRDc4M
 Rh5vGzgFhdOZgLMKqImEkw76QRLKdJzzAraBYN2rKMkSZ2GQdu/RboPjx2PcKyDc1UHzZw3bYQY
 mMsoDPYgJJWEJMl4TMHe7mPCH5PH7iHRD0WSCEeuYtUEp8KWA4BAahUNqIQ6bM3fmxWMfHVQoMP
 5fUM7fw0WrWEzvXwy/6p0hD1IqFaUoFZ/GPMH31HkHzh6u5du4xkcsO9/j1/kyxCmJa+kfJ11E3
 WvV+CuVsvF5TDD2ubeanbH3DoPuB4LxNXlQTHcZqLuLFsEy4mCKN2mYMvdizn7kfYuIfeFmQy3P
 WLeKrUCOsDBiYlsS2Bg==

Allow each review stage to use a different API provider, model and
resource limits through a TOML configuration file.

Validate the configuration before starting a review and reject unknown
settings. Keep API keys in environment variables and require the
workspace to reside outside the stable-queue checkout.

Include an example configuration and tests for invalid settings.

Assisted-by: Codex:gpt-6.1-sol
Signed-off-by: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
---
 scripts/ai-review/config.example.toml    |  42 +++++++
 scripts/ai-review/queue_review/config.py | 150 +++++++++++++++++++++++
 scripts/ai-review/tests/test_config.py   |  43 +++++++
 3 files changed, 235 insertions(+)
 create mode 100644 scripts/ai-review/config.example.toml
 create mode 100644 scripts/ai-review/queue_review/config.py
 create mode 100644 scripts/ai-review/tests/test_config.py

diff --git a/scripts/ai-review/config.example.toml b/scripts/ai-review/config.example.toml
new file mode 100644
index 000000000000..413242774599
--- /dev/null
+++ b/scripts/ai-review/config.example.toml
@@ -0,0 +1,42 @@
+# Python 3.11+, Git. API keys are read from environment variables only.
+# Copy this file outside the checkout and replace each model placeholder.
+series = ["7.3", "6.18", "6.12", "6.6", "6.1"]
+# workspace = "/srv/stable-queue-review"
+# kernel_url = "https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git"
+# upstream_url = "https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git"
+
+# Optional exact bases already present in the managed kernel repository:
+# [base]
+# "6.12" = "<commit-or-tag>"
+
+[correctness]
+provider = "openai"
+model = "REPLACE_WITH_YOUR_OPENAI_MODEL"
+api_key_env = "OPENAI_API_KEY"
+workers = 4
+max_output_tokens = 8192
+max_rounds = 40
+max_total_tokens = 500000
+max_request_bytes = 600000
+# reasoning_effort = "medium"
+
+[reaudit]
+provider = "anthropic"
+model = "REPLACE_WITH_YOUR_ANTHROPIC_MODEL"
+api_key_env = "ANTHROPIC_API_KEY"
+workers = 4
+max_output_tokens = 16384
+max_rounds = 60
+# thinking_budget = 8192
+
+[reviewer]
+provider = "gemini"
+model = "REPLACE_WITH_YOUR_GEMINI_MODEL"
+api_key_env = "GEMINI_API_KEY"
+workers = 1
+max_output_tokens = 8192
+max_rounds = 40
+# reasoning_effort = "high"
+
+# Each stage also accepts base_url (HTTPS), timeout (seconds per HTTP request),
+# retries (0-10). Any stage can use any supported provider; keys need not differ.
diff --git a/scripts/ai-review/queue_review/config.py b/scripts/ai-review/queue_review/config.py
new file mode 100644
index 000000000000..e118d5236e4b
--- /dev/null
+++ b/scripts/ai-review/queue_review/config.py
@@ -0,0 +1,150 @@
+# SPDX-License-Identifier: GPL-2.0-only
+# Copyright (c) 2026 Oracle and/or its affiliates.
+from __future__ import annotations
+
+import os
+import re
+import tomllib
+from pathlib import Path
+from urllib.parse import urlsplit
+
+from .common import ReviewError
+
+STAGES = ("correctness", "reaudit", "reviewer")
+PROVIDERS = {
+    "openai": ("https://api.openai.com/v1", "OPENAI_API_KEY"),
+    "anthropic": ("https://api.anthropic.com/v1", "ANTHROPIC_API_KEY"),
+    "gemini": ("https://generativelanguage.googleapis.com/v1beta", "GEMINI_API_KEY"),
+}
+SERIES = ["7.3", "6.18", "6.12", "6.6", "6.1"]
+
+
+def load(path, queue):
+    """Load a portable configuration and reject ambiguous or unsupported settings."""
+    with open(path, "rb") as stream:
+        cfg = tomllib.load(stream)
+    allowed = {"workspace", "series", "kernel_url", "upstream_url", "base", *STAGES}
+    if set(cfg) - allowed:
+        raise ReviewError("unknown configuration keys: " + ", ".join(sorted(set(cfg) - allowed)))
+    default = (
+        Path(os.environ.get("XDG_STATE_HOME", Path.home() / ".local/state")) / "stable-queue-review"
+    )
+    if "workspace" in cfg and not isinstance(cfg["workspace"], str):
+        raise ReviewError("workspace must be a path string")
+    cfg["workspace"] = Path(cfg.get("workspace", default)).expanduser().resolve()
+    if cfg["workspace"].is_relative_to(queue.resolve()):
+        raise ReviewError("workspace must be outside the stable-queue checkout")
+    cfg.setdefault("series", SERIES)
+    if (
+        not isinstance(cfg["series"], list)
+        or not cfg["series"]
+        or any(not isinstance(s, str) or not re.fullmatch(r"\d+\.\d+", s) for s in cfg["series"])
+    ):
+        raise ReviewError("series must be a nonempty list of X.Y versions")
+    cfg["series"] = list(dict.fromkeys(cfg["series"]))
+    cfg.setdefault("kernel_url", "https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git")
+    cfg.setdefault(
+        "upstream_url", "https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git"
+    )
+    cfg.setdefault("base", {})
+    if not isinstance(cfg["base"], dict) or any(
+        not re.fullmatch(r"\d+\.\d+", key) or not isinstance(value, str) or not value
+        for key, value in cfg["base"].items()
+    ):
+        raise ReviewError("base must map X.Y series to nonempty Git revision strings")
+    for name in ("kernel_url", "upstream_url"):
+        if not isinstance(cfg[name], str) or cfg[name].startswith("-"):
+            raise ReviewError(f"{name} must be a repository URL or path")
+    if not cfg["kernel_url"]:
+        raise ReviewError("kernel_url cannot be empty")
+    for stage in STAGES:
+        raw = cfg.get(stage, {})
+        if not isinstance(raw, dict):
+            raise ReviewError(f"{stage} must be a TOML table")
+        allowed_stage = {
+            "provider",
+            "model",
+            "api_key_env",
+            "base_url",
+            "workers",
+            "timeout",
+            "retries",
+            "max_output_tokens",
+            "max_rounds",
+            "max_request_bytes",
+            "max_total_tokens",
+            "reasoning_effort",
+            "thinking_budget",
+        }
+        if set(raw) - allowed_stage:
+            raise ReviewError(f"unknown {stage} settings: {sorted(set(raw) - allowed_stage)}")
+        provider, model = raw.get("provider"), raw.get("model")
+        if (
+            not isinstance(provider, str)
+            or provider not in PROVIDERS
+            or not isinstance(model, str)
+            or not model.strip()
+        ):
+            raise ReviewError(
+                f"{stage} requires provider (openai/anthropic/gemini) and explicit model"
+            )
+        url, key = PROVIDERS[provider]
+        settings = dict(
+            provider=provider,
+            model=model,
+            base_url=url,
+            api_key_env=key,
+            workers=4 if stage != "reviewer" else 1,
+            timeout=120,
+            retries=3,
+            max_output_tokens=8192,
+            max_rounds=40,
+            max_request_bytes=600000,
+            max_total_tokens=500000,
+        )
+        settings.update(raw)
+        if not isinstance(settings["base_url"], str):
+            raise ReviewError(f"{stage}.base_url must be an HTTPS URL")
+        parsed = urlsplit(settings["base_url"])
+        if (
+            parsed.scheme != "https"
+            or not parsed.netloc
+            or parsed.username
+            or parsed.password
+            or parsed.query
+            or parsed.fragment
+        ):
+            raise ReviewError(f"{stage}.base_url must be an HTTPS URL without credentials/query")
+        if not isinstance(settings["api_key_env"], str) or not re.fullmatch(
+            r"[A-Za-z_][A-Za-z0-9_]*", settings["api_key_env"]
+        ):
+            raise ReviewError(f"invalid {stage}.api_key_env")
+        for name in (
+            "workers",
+            "timeout",
+            "max_output_tokens",
+            "max_rounds",
+            "max_request_bytes",
+            "max_total_tokens",
+        ):
+            if type(settings[name]) is not int or settings[name] <= 0:
+                raise ReviewError(f"{stage}.{name} must be a positive integer")
+        if type(settings["retries"]) is not int or not 0 <= settings["retries"] <= 10:
+            raise ReviewError(f"{stage}.retries must be between 0 and 10")
+        if provider == "anthropic" and "reasoning_effort" in settings:
+            raise ReviewError(
+                "Anthropic uses thinking_budget; reasoning_effort is not supported here"
+            )
+        if provider != "anthropic" and "thinking_budget" in settings:
+            raise ReviewError("thinking_budget is only supported for Anthropic")
+        if "thinking_budget" in settings and (
+            type(settings["thinking_budget"]) is not int
+            or not 1024 <= settings["thinking_budget"] < settings["max_output_tokens"]
+        ):
+            raise ReviewError("thinking_budget must be >=1024 and below max_output_tokens")
+        if "reasoning_effort" in settings and (
+            not isinstance(settings["reasoning_effort"], str) or not settings["reasoning_effort"]
+        ):
+            raise ReviewError("reasoning_effort must be a nonempty string")
+        cfg[stage] = settings
+    return cfg
diff --git a/scripts/ai-review/tests/test_config.py b/scripts/ai-review/tests/test_config.py
new file mode 100644
index 000000000000..907755f152c2
--- /dev/null
+++ b/scripts/ai-review/tests/test_config.py
@@ -0,0 +1,43 @@
+# SPDX-License-Identifier: GPL-2.0-only
+# Copyright (c) 2026 Oracle and/or its affiliates.
+import tempfile
+import unittest
+from pathlib import Path
+
+from queue_review.common import ReviewError
+from queue_review.config import load
+
+
+class ConfigTests(unittest.TestCase):
+    def setUp(self):
+        self.tmp = tempfile.TemporaryDirectory()
+        self.addCleanup(self.tmp.cleanup)
+        self.root = Path(self.tmp.name)
+
+    def test_config_rejects_in_checkout_state_and_unknown_options(self):
+        example = Path(__file__).resolve().parents[1] / "config.example.toml"
+        cfg = load(example, Path("/tmp/queue"))
+        self.assertEqual(cfg["series"], ["7.3", "6.18", "6.12", "6.6", "6.1"])
+        path = self.root / "config.toml"
+        path.write_text('workspace = "/tmp/queue/state"\n' + example.read_text())
+        with self.assertRaisesRegex(ReviewError, "outside"):
+            load(path, Path("/tmp/queue"))
+        path.write_text("typo = 1\n" + example.read_text())
+        with self.assertRaisesRegex(ReviewError, "unknown"):
+            load(path, Path("/tmp/queue"))
+
+    def test_bad_configuration_types_are_actionable(self):
+        example = (Path(__file__).resolve().parents[1] / "config.example.toml").read_text()
+        path = self.root / "bad.toml"
+        variants = [
+            example.replace(
+                'series = ["7.3", "6.18", "6.12", "6.6", "6.1"]', "series = 5"
+            ),
+            example.replace("workers = 4", "workers = false"),
+            example.replace('api_key_env = "OPENAI_API_KEY"', "api_key_env = 7"),
+            example.replace('provider = "openai"', 'provider = ["openai"]'),
+        ]
+        for value in variants:
+            path.write_text(value)
+            with self.subTest(value=value[:20]), self.assertRaises(ReviewError):
+                load(path, Path("/tmp/queue"))
-- 
2.55.0

