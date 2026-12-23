Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.177.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798055597;
	b=fnRRwD8mjNe8jZ3pS5IMyhn1Y1qKlbUxlZ7QMVvSrKBJjJelAb3mtX5J5uBxoU+tK4Iy
	 I8FFSKSdwUgb2k2Zww6aCcVqRURbNL7vqxk7/pzt84KI60I5tdSzXCNL+GZ0PrV+3kiWt
	 KaWHQpgNbE0OobV/a7nDC5yOFMPlJBKi6J24B3kcp8tCLB3+nQMkev+bOCT66DbFoUxgR
	 p9xWTs/HqfA3l0ncmZyh+TjSTzXdvKmwsn4+hpGHv8UKXNsjiyfEQV9d8lqC1xRhjvIll
	 6IaXarQDHfuhlI+opVKJMJAQlm4nEtWghxRUnblaBeWfya6PWgM2awojqYjwazFq8GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798055597;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Proofpoint-Reinject:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis;
	bh=JeHsqLVWgzNofL46sUnPWOylpg9zXlBKAQzY0Fghdlo=;
	b=cncSd6KqKE+dk9UUUEhvggGxu/h5o8hwBVksZvaiozTS8bb6xKm9sin2F3th5Tg0D9/3
	 AHjdkCDhK7vhndly3qSGPjfZB3DGW3dhuT1XnrtoQxrdqT6tUel9crxwP/c2E0jd3Bu0R
	 faymDtAysx8/4eO1kMXq6R6nmkH/fiaTmHEbbLTlGr8kg/koXxck89WPVuKgAuXDOSQ/K
	 x/Yshh37T7+6VyPaFNg+wggZdqngbvW/fXF7RX1JOqRTqN8loQCZmObo4GbF7zlOIs8tF
	 Di75KNPGU8ZShgdG9LGvEWMmPCZlk5LXieXnfzsqksUhWHTNrReB9pWMq9O+caSGALw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=pWegWTVf;
	arc=none smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B240606A334
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 19:53:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B240606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=pWegWTVf
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNBxsOI3473978;
	Wed, 23 Dec 2026 19:53:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=corp-2026-11-19; bh=JeHsq
	LVWgzNofL46sUnPWOylpg9zXlBKAQzY0Fghdlo=; b=pWegWTVfGKba9tVGfYGa3
	dQV8G1ac5bIbl47ONHVHywM8opB+IRozqoDanXaVBxMRp4Gj/I83OdRgPDiw8ywn
	PPUAQzN+w2Q+BxzirHZIPHxC0DS5/Dtc+CxDL5pCKMvqNqHKdOW1dYHIW0WHJObg
	QM246/YfBkSubeNjI4Y1jDr6TevIfTIoj5X5p+4xBf4mIVOLn4TLD2/fnADWtC5K
	JwQ7HzxhxLC7ZaBEjjyf1Wl4dgf3hfx3Au2jRdp3/qhNe5BFCksYI8gNWwaGN7Em
	O+K/rQhxNVzqKfFTgw7BKECElOol3o2eNGNazH1Spn8uohoC+sy/2KX8j9H7Qdab
	w==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jnkdh5gym-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Wed, 23 Dec 2026 19:53:13 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNJO5xP150081;
	Wed, 23 Dec 2026 19:53:13 GMT
Received: from ca-dev112.us.oracle.com (ca-dev112.us.oracle.com [10.129.136.47])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id 4jrk7f32gv-17;
	Wed, 23 Dec 2026 19:53:12 +0000 (GMT)
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
To: stable@vger.kernel.org, gregkh@linuxfoundation.org, sashal@kernel.org
Cc: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Subject: [RFC stable-queue 16/16] scripts: ai-review: add prompt caching and reasoning controls
Date: Wed, 23 Dec 2026 11:52:43 -0800
Message-ID: <20261223195246.860138-17-harshit.m.mogalapalli@oracle.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA3NyBTYWx0ZWRfX1lHOsaj7EvZS
 4YU0bnuEKMxt5vy+0Wg6U6cmfjjaz0IidhKNqJt6nes7pN+UwE651MXNIO5gc8ORTUjh5zRbs7+
 n92qngwk/vtkheaXfFtZn+8P9qQAuJrNK/8z/RgwTYdfn6/s1N13Xu5nrINvjuPWj4grEKyCRO7
 pPZblmPlmDGaSwHISPkUF1NG3/DCbJgwBkK11XFkmJqbCIj/Yr093EsbaoHd/97/a9H8jFwYiUm
 mbzzNehiBhc03IC3onKC2XLJbzk6EgfFb03M3PcAoir5IGojMKrIHj6z2V3ebXFw+oI/tXKyCu7
 ggFizx9vQhbQ3uDSYQ0s+L+5eOWCIjrFEeSjefD/cdpfw69B8GPxveeFCL1ZdXG2U0YQT0OEfO6
 aBy9hf0nbBt9ClFzbZHxWUkT25vMeFkEwXLmlPNTHnRty5o6Gxsr8qZ1B9ikxbS4I92Tz0w6SiW
 FktV7UTGQEM/meUDW/Q==
X-Proofpoint-ORIG-GUID: uCjRZkE8bSS7W2amF8bfBjH5E7NKJdLd
X-Proofpoint-GUID: uCjRZkE8bSS7W2amF8bfBjH5E7NKJdLd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA3NyBTYWx0ZWRfX0gppi8cwAquB
 Bu9dZxP2AcyrJiPmfJAnlPLMDbYkvlei+3qLlkTkkfnpx3WLaH7ACP/Jral0IpTElVNY2YrxIi0
 obBTPz5WCZnn7KC7DSFfVTdSHuAQpXUDCfvbRktROfxVvNuDD9xN
X-Authority-Analysis: v=2.4 cv=Ao97T+9P c=1 sm=1 tr=0 ts=6b2c26aa cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=BqU2WV_vvsyTyxaotp0D:22 a=yPCof4ZbAAAA:8 a=Kq_Hg9FotsHAo6FNcbEA:9

Put shared GPT-6.2 instructions in the developer message so requests
can reuse the same prompt prefix. Let users enable prompt caching
for Claude.

Map Anthropic reasoning effort to adaptive thinking and allow an
explicit Gemini thinking budget, including zero. Reject settings
that specify both a budget and a reasoning effort for one stage.

Assisted-by: Codex:gpt-6.1-sol
Signed-off-by: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
---
 scripts/ai-review/README.md                 |  6 +++-
 scripts/ai-review/config.example.toml       |  3 ++
 scripts/ai-review/queue_review/config.py    | 33 +++++++++++++--------
 scripts/ai-review/queue_review/providers.py | 19 +++++++++++-
 scripts/ai-review/tests/test_providers.py   | 24 +++++++++++++--
 5 files changed, 68 insertions(+), 17 deletions(-)

diff --git a/scripts/ai-review/README.md b/scripts/ai-review/README.md
index 23c5cdb8edfd..b70d5bef5a02 100644
--- a/scripts/ai-review/README.md
+++ b/scripts/ai-review/README.md
@@ -297,7 +297,11 @@ included when available. Errors and artifact paths are printed at completion.
 
 Enable `compact_evidence = true` per stage to start Git file inspection with
 80-line reads and pass only the preceding verdict and full report to the next
-stage. Wider reads remain available for verification.
+stage. Wider reads remain available for verification. On GPT-6.2, the runner
+places stable instructions in the cacheable developer message. The direct
+Anthropic API supports opt-in `prompt_cache = true` and adaptive thinking via
+`reasoning_effort`. Anthropic and Gemini accept `thinking_budget` for models
+that support manual budgets. Choose one reasoning option per stage.
 
 For HTTP 400 errors, retry the failed stages with diagnostics while retaining
 completed reviews (including BAIL):
diff --git a/scripts/ai-review/config.example.toml b/scripts/ai-review/config.example.toml
index d8df543cfc8b..2039f2a2d990 100644
--- a/scripts/ai-review/config.example.toml
+++ b/scripts/ai-review/config.example.toml
@@ -29,6 +29,8 @@ workers = 4
 max_output_tokens = 16384
 max_rounds = 60
 # thinking_budget = 8192
+# reasoning_effort = "high"  # Adaptive thinking, instead of thinking_budget.
+# prompt_cache = true       # Direct Claude API.
 
 [reviewer]
 provider = "gemini"
@@ -38,6 +40,7 @@ workers = 1
 max_output_tokens = 8192
 max_rounds = 40
 # reasoning_effort = "high"
+# thinking_budget = 1024  # For models that support budgets instead of levels.
 
 # Each stage also accepts base_url (HTTPS), timeout (seconds per HTTP request),
 # retries (0-10). Any stage can use any supported provider; keys need not differ.
diff --git a/scripts/ai-review/queue_review/config.py b/scripts/ai-review/queue_review/config.py
index dae4268f104a..9e5f777069d6 100644
--- a/scripts/ai-review/queue_review/config.py
+++ b/scripts/ai-review/queue_review/config.py
@@ -77,6 +77,7 @@ def load(path, queue):
             "reasoning_effort",
             "thinking_budget",
             "compact_evidence",
+            "prompt_cache",
         }
         if set(raw) - allowed_stage:
             raise ReviewError(f"unknown {stage} settings: {sorted(set(raw) - allowed_stage)}")
@@ -133,19 +134,25 @@ def load(path, queue):
                 raise ReviewError(f"{stage}.{name} must be a positive integer")
         if type(settings["retries"]) is not int or not 0 <= settings["retries"] <= 10:
             raise ReviewError(f"{stage}.retries must be between 0 and 10")
-        if "compact_evidence" in settings and type(settings["compact_evidence"]) is not bool:
-            raise ReviewError(f"{stage}.compact_evidence must be a boolean")
-        if provider == "anthropic" and "reasoning_effort" in settings:
-            raise ReviewError(
-                "Anthropic uses thinking_budget; reasoning_effort is not supported here"
-            )
-        if provider != "anthropic" and "thinking_budget" in settings:
-            raise ReviewError("thinking_budget is only supported for Anthropic")
-        if "thinking_budget" in settings and (
-            type(settings["thinking_budget"]) is not int
-            or not 1024 <= settings["thinking_budget"] < settings["max_output_tokens"]
-        ):
-            raise ReviewError("thinking_budget must be >=1024 and below max_output_tokens")
+        for name in ("compact_evidence", "prompt_cache"):
+            if name in settings and type(settings[name]) is not bool:
+                raise ReviewError(f"{stage}.{name} must be a boolean")
+        if "prompt_cache" in settings and provider != "anthropic":
+            raise ReviewError("prompt_cache is only supported for Anthropic")
+        if "thinking_budget" in settings:
+            budget = settings["thinking_budget"]
+            if "reasoning_effort" in settings:
+                raise ReviewError("choose either thinking_budget or reasoning_effort")
+            if provider == "anthropic":
+                if type(budget) is not int or not 1024 <= budget < settings["max_output_tokens"]:
+                    raise ReviewError(
+                        "Anthropic thinking_budget must be >=1024 and below max_output_tokens"
+                    )
+            elif provider == "gemini":
+                if type(budget) is not int or budget < -1:
+                    raise ReviewError("Gemini thinking_budget must be an integer >= -1")
+            else:
+                raise ReviewError("thinking_budget is only supported for Anthropic or Gemini")
         if "reasoning_effort" in settings and (
             not isinstance(settings["reasoning_effort"], str) or not settings["reasoning_effort"]
         ):
diff --git a/scripts/ai-review/queue_review/providers.py b/scripts/ai-review/queue_review/providers.py
index e40d7d6fe804..bd7ea77fc8ad 100644
--- a/scripts/ai-review/queue_review/providers.py
+++ b/scripts/ai-review/queue_review/providers.py
@@ -217,6 +217,9 @@ class Provider:
     def __init__(self, settings, system, prompt, tool, transport=None, stop_event=None):
         self.cfg, self.system, self.tool = settings, system, tool
         self.kind = settings["provider"]
+        self.cache_instructions = self.kind == "openai" and bool(
+            re.match(r"^gpt-6\.2(?:$|[-.])", settings["model"])
+        )
         self.key = os.environ.get(settings["api_key_env"], "")
         if not self.key and transport is None:
             raise AuthenticationError(
@@ -227,6 +230,8 @@ class Provider:
             self.messages = [{"role": "user", "parts": [{"text": prompt}]}]
         else:
             self.messages = [{"role": "user", "content": prompt}]
+        if self.cache_instructions:
+            self.messages.insert(0, {"role": "developer", "content": system})
 
     def step(self):
         try:
@@ -240,13 +245,14 @@ class Provider:
         if self.kind == "openai":
             payload = dict(
                 model=cfg["model"],
-                instructions=self.system,
                 input=self.messages,
                 tools=[{"type": "function", **tool, "strict": False}],
                 max_output_tokens=cfg["max_output_tokens"],
                 store=False,
                 include=["reasoning.encrypted_content"],
             )
+            if not self.cache_instructions:
+                payload["instructions"] = self.system
             if cfg.get("reasoning_effort"):
                 payload["reasoning"] = {"effort": cfg["reasoning_effort"]}
             response = self.http.post(
@@ -289,6 +295,13 @@ class Provider:
             )
             if cfg.get("thinking_budget"):
                 payload["thinking"] = {"type": "enabled", "budget_tokens": cfg["thinking_budget"]}
+            if cfg.get("reasoning_effort"):
+                payload["thinking"] = {"type": "adaptive"}
+                payload["output_config"] = {"effort": cfg["reasoning_effort"]}
+            if cfg.get("prompt_cache"):
+                cache = {"type": "ephemeral"}
+                payload["system"] = [{"type": "text", "text": self.system, "cache_control": cache}]
+                payload["cache_control"] = cache
             response = self.http.post(
                 base + "/messages",
                 {"x-api-key": self.key, "anthropic-version": "2023-06-01"},
@@ -330,6 +343,10 @@ class Provider:
                 payload["generationConfig"]["thinkingConfig"] = {
                     "thinkingLevel": cfg["reasoning_effort"].upper()
                 }
+            elif "thinking_budget" in cfg:
+                payload["generationConfig"]["thinkingConfig"] = {
+                    "thinkingBudget": cfg["thinking_budget"]
+                }
             response = self.http.post(
                 base + "/models/" + quote(cfg["model"], safe="") + ":generateContent",
                 {"x-goog-api-key": self.key},
diff --git a/scripts/ai-review/tests/test_providers.py b/scripts/ai-review/tests/test_providers.py
index f1937e841ffa..3dbbd04694c4 100644
--- a/scripts/ai-review/tests/test_providers.py
+++ b/scripts/ai-review/tests/test_providers.py
@@ -68,6 +68,15 @@ class ProviderTests(unittest.TestCase):
         self.assertEqual(sent[1:3], blocks)
         self.assertEqual(sent[3]["call_id"], "call1")
         self.assertFalse(http.requests[0][2]["store"])
+        self.assertEqual(http.requests[0][2]["instructions"], "system")
+
+        modern = FakeHTTP([{"status": "completed", "usage": {"total_tokens": 17}}])
+        Provider({**settings(), "model": "gpt-6.2-sol"}, "system", "prompt", TOOL, modern).step()
+        payload = modern.requests[0][2]
+        self.assertNotIn("instructions", payload)
+        self.assertEqual(payload["input"][0], {"role": "developer", "content": "system"})
+        self.assertEqual(payload["include"], ["reasoning.encrypted_content"])
+        self.assertFalse(payload["store"])
 
     def test_anthropic_preserves_thinking_and_groups_results(self):
         blocks = [
@@ -90,11 +99,17 @@ class ProviderTests(unittest.TestCase):
                 },
             ]
         )
-        provider = Provider(settings("anthropic"), "system", "prompt", TOOL, http)
+        cfg = {**settings("anthropic"), "reasoning_effort": "high", "prompt_cache": True}
+        provider = Provider(cfg, "system", "prompt", TOOL, http)
         first = provider.step()
         self.assertEqual(first["tokens"], 100)
         self.assertEqual(first["token_usage"]["input_tokens"], 80)
         self.assertEqual(first["token_usage"]["cache_read_tokens"], 30)
+        payload = http.requests[0][2]
+        self.assertEqual(payload["thinking"], {"type": "adaptive"})
+        self.assertEqual(payload["output_config"], {"effort": "high"})
+        self.assertEqual(payload["cache_control"], {"type": "ephemeral"})
+        self.assertEqual(payload["system"][0]["cache_control"], payload["cache_control"])
         provider.results([(first["calls"][0], {"output": "evidence"})])
         provider.step()
         sent = http.requests[1][2]["messages"]
@@ -128,7 +143,9 @@ class ProviderTests(unittest.TestCase):
                 },
             ]
         )
-        provider = Provider(settings("gemini"), "system", "prompt", TOOL, http)
+        provider = Provider(
+            {**settings("gemini"), "thinking_budget": 0}, "system", "prompt", TOOL, http
+        )
         first = provider.step()
         provider.results([(first["calls"][0], {"output": "evidence"})])
         provider.step()
@@ -141,6 +158,9 @@ class ProviderTests(unittest.TestCase):
         declaration = http.requests[0][2]["tools"][0]["functionDeclarations"][0]
         self.assertEqual(declaration["parametersJsonSchema"], TOOL["parameters"])
         self.assertNotIn("parameters", declaration)
+        self.assertEqual(
+            http.requests[1][2]["generationConfig"]["thinkingConfig"], {"thinkingBudget": 0}
+        )
 
     def test_incomplete_responses_never_become_verdicts(self):
         for name, response in [
-- 
2.55.0

