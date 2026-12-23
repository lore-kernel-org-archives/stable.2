Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.165.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798055595;
	b=XiCqqNf8CFE3Y6gtQlKwhVO4Op9F2nnhszjhLIj+7GuqdjsSIEjnfz6vj1zVOxNhwuGI
	 D8gj1sxQZSyOT8hou9tYP8Uxo4hN5KZj1mYF8ZMuQQT7JSQbZA8r+zCmJRP/5tQmptSe3
	 jWjSZ6Mr8kWpuNwz6l5vGd9j2ACah9hantWuUJmaKmVHfqyFgSSxHnPTaZTgnPwDi25zd
	 Xe+GWlTm3dOvAji+HUKmURf1nhRecbz/qQJTgOBeBxs0E0R3PohM1rFU4ps4Ie3xl/9uY
	 ERs/E3rKtHJhOKsgkNulsuKuUqOonIWYAm3uiiozaVYRgft7YaQmmOlmQ5XABaE5u4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798055595;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Proofpoint-Reinject:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc;
	bh=udUubFFTgqz7t50JxFJecrW3yJvYe4L9w8rblwVqxo0=;
	b=l6yoLUgeuCjh2pafuiju/1MW3DckQeLHVWPR3a7XiLRNEWnaaOYnjFzQMfujGNP6pOlQ
	 DKDHLDSLODzSv/vDz7qhuebUjobyJUoEO8xo5XA+txOCHrz4rbz9v03Pr8kLt+rJZ3FOj
	 MZ4AQLv316ELUSu2t8lN0tHK0VJYMPFHKZrq1d+T+p26LQRvozmdM4YXKhAUFlQT7w3hi
	 fgvFL4SG1ReigZ3yKe/YUwXLrwC8nurpdsrlwE80l6QC2ZcJGt1wZ/2gll/79KUUnMyVh
	 4imr8XG5WMy91dpyAXwuomTy+T1diYexW0CFkRragOzrniz+dY/y1j6fb5TVP7pY7Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=CLxj8s7u;
	arc=none smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A07606A333
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 19:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94A07606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=CLxj8s7u
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNC02Gq674951;
	Wed, 23 Dec 2026 19:53:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=corp-2026-11-19; bh=udUub
	FFTgqz7t50JxFJecrW3yJvYe4L9w8rblwVqxo0=; b=CLxj8s7uTxMS+E90gWnIK
	T8oP3Ocrdns88wFYcxYtYUbno+sA512/+zpVzcUGv5/dGN2Dolee5Tq3XGk7FI3l
	gf4aTQlq6JGfYJjYYDtgxtdhM6cxm+vvBA/pXFlRnceJat2S0UeSMqVwL6lw6IsB
	6TLVfvya6fZxqfg6fVhlDJVscMjvYXSy1H+8RHqOcg7AUMqGUDt3/s9ml1kDpFtE
	CcwCJj11NH6uCnq3tQ8ro17OU6w1h2fkIkPSM8hYd4OXEv6lkNK7Zgaq65eVKPaO
	qNayi+insSU5Eu/rWO72rL2qMG++Ad70bfM2cx+q1zKmGig0plcRpsIjNHfECpcO
	Q==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jnkd15hc5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Wed, 23 Dec 2026 19:53:11 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNJO5qG150084;
	Wed, 23 Dec 2026 19:53:10 GMT
Received: from ca-dev112.us.oracle.com (ca-dev112.us.oracle.com [10.129.136.47])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id 4jrk7f32gv-15;
	Wed, 23 Dec 2026 19:53:10 +0000 (GMT)
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
To: stable@vger.kernel.org, gregkh@linuxfoundation.org, sashal@kernel.org
Cc: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Subject: [RFC stable-queue 14/16] scripts: ai-review: account for tokens used by incomplete responses
Date: Wed, 23 Dec 2026 11:52:41 -0800
Message-ID: <20261223195246.860138-15-harshit.m.mogalapalli@oracle.com>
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
X-Proofpoint-GUID: tudf3nx0-s6wmO3niwuDFVepCFUg6iVQ
X-Proofpoint-ORIG-GUID: tudf3nx0-s6wmO3niwuDFVepCFUg6iVQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA3NyBTYWx0ZWRfX31abWgPwqaL7
 xMRTGxe4lylkBSoX0LeO3JAlqAL66r02K1FnT1BsX3pdIFAcnCuyF1WOhmojkHRAgkDyFCsQnR9
 ya2sczfJSlPmlADssJDWOFU+BSDC8h0CqohtX0G0eU6fIeuDe9yO
X-Authority-Analysis: v=2.4 cv=ILiXmQvG c=1 sm=1 tr=0 ts=6b2c26a7 cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=EIcjfB9IiI4px24ztqRk:22 a=yPCof4ZbAAAA:8 a=ZGN6FVUP5d7U5iZh6SYA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA3NyBTYWx0ZWRfX5+o0R060Hm+v
 oQJFXnd7QSjiclaNw6rqSWKfvJIQpuMy+H7jk6hwKvfolm4+LQ7iXwSyyK2HZ4qSLgc0fJL7bm7
 w5ML9WTLBxWq5vrhaxhsmMcCTNsBq/I1ulcVN6j33Xt8pRbSpvrmCfW1fTfHnwbesa4xzLR18Oy
 kJxGvIwZW+tliTGB8A1jEAEoNmGhgj6zX4GVB6/aYVIEERXOGFNu2t5FVYsU8TiZTa218/Qv3AF
 znCIJNT+0qHx0OqikcDOXjb3w4hxl0Y2jL/K7NVJi7L2BJ+lzuDPFlEPMwPJsf4Zfn6dc0SV8Qp
 jSXZ3sNi2yejwi4IE48IgmcsxuXlzKR0mXJzaCfsk0H4Azt/kYfIaw0GKCtLqRRdHh+xdrIUYEM
 v0bB3Mw5OpJSWIVAzXJaIhqbQ+QWIrjluk1nU9TpBSTh2nJh0uNAdzC5tfOchNCrSQyHWf1lOFR
 ncXIAi12uXblmurdXZw==

An incomplete response can still consume tokens. Record usage before
rejecting the response so the transcript and error report include
that work. If the provider omits a usable total, mark the count as
incomplete and stop before sending another request.

Track peak input size separately from cumulative usage and count
cached Anthropic input toward the token limit.

Assisted-by: Codex:gpt-6.1-sol
Signed-off-by: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
---
 scripts/ai-review/README.md                 |   5 +-
 scripts/ai-review/queue_review/agent.py     |  10 +-
 scripts/ai-review/queue_review/providers.py | 110 +++++++++++++++-----
 scripts/ai-review/queue_review/workflow.py  |  24 ++++-
 scripts/ai-review/tests/test_agent.py       |  26 +++++
 scripts/ai-review/tests/test_providers.py   |  60 +++++++++--
 scripts/ai-review/tests/test_workflow.py    |  12 +++
 7 files changed, 206 insertions(+), 41 deletions(-)

diff --git a/scripts/ai-review/README.md b/scripts/ai-review/README.md
index 1957070fe5c8..013f342893b1 100644
--- a/scripts/ai-review/README.md
+++ b/scripts/ai-review/README.md
@@ -283,7 +283,10 @@ request on resume; exactly-once remote billing cannot be guaranteed.
 Each stage has worker, request-size, output-token, tool-round, and accumulated
 reported-token limits. `timeout` is per HTTP request, including retries.
 The accumulated-token limit stops the next request once reached; the final
-request can exceed it. Large evidence is explicitly truncated, never silently
+request can exceed it. A response without usable total usage ends the review
+before another request. Recorded responses include reported usage even for
+incomplete turns, with normalized input, output, cache, and reasoning counts
+where available. Large evidence is explicitly truncated, never silently
 summarized. Budget exhaustion is an execution error, not PASS or BAIL.
 Transient rate limits and server/network failures retry with bounded backoff.
 Authentication or provider-configuration failure stops further pending jobs
diff --git a/scripts/ai-review/queue_review/agent.py b/scripts/ai-review/queue_review/agent.py
index 97fa7baa6d20..08b6413bddb1 100644
--- a/scripts/ai-review/queue_review/agent.py
+++ b/scripts/ai-review/queue_review/agent.py
@@ -7,7 +7,7 @@ from pathlib import Path
 
 from .common import ReviewCancelled, ReviewError, digest
 from .git_tools import TOOL
-from .providers import Provider
+from .providers import Provider, ProviderResponseError
 
 SKILLS = {
     "correctness": "backport-correctness-review",
@@ -124,7 +124,13 @@ def run_agent(
             raise ReviewCancelled("review cancelled")
         if tokens >= cfg["max_total_tokens"]:
             raise ReviewError("agent token budget exhausted")
-        response = provider.step()
+        try:
+            response = provider.step()
+        except ProviderResponseError as exc:
+            record(
+                {"event": "response", "round": round_number, "error": str(exc), **exc.accounting}
+            )
+            raise
         usage.append(response["usage"])
         tokens += response["tokens"]
         record({"event": "response", "round": round_number, **response})
diff --git a/scripts/ai-review/queue_review/providers.py b/scripts/ai-review/queue_review/providers.py
index a25b072d23f9..e40d7d6fe804 100644
--- a/scripts/ai-review/queue_review/providers.py
+++ b/scripts/ai-review/queue_review/providers.py
@@ -24,6 +24,12 @@ class AuthenticationError(ProviderConfigurationError):
     pass
 
 
+class ProviderResponseError(ReviewError):
+    def __init__(self, message, accounting):
+        super().__init__(message)
+        self.accounting = accounting
+
+
 class NoRedirect(HTTPRedirectHandler):
     def redirect_request(self, req, fp, code, msg, headers, newurl):
         return None  # Never forward an API key to a redirect destination.
@@ -150,6 +156,63 @@ class HTTPTransport:
         raise ReviewError("API request failed")
 
 
+def token_count(value):
+    return value if type(value) is int and value >= 0 else None
+
+
+def response_accounting(kind, response, rejection=None):
+    raw = response.get("usageMetadata" if kind == "gemini" else "usage")
+    usage = raw if isinstance(raw, dict) else {}
+    cache_write = None
+    if kind == "openai":
+        input_tokens = token_count(usage.get("input_tokens"))
+        output = token_count(usage.get("output_tokens"))
+        total = token_count(usage.get("total_tokens"))
+        if "total_tokens" not in usage and input_tokens is not None and output is not None:
+            total = input_tokens + output
+        input_details = usage.get("input_tokens_details")
+        output_details = usage.get("output_tokens_details")
+        if not isinstance(input_details, dict):
+            input_details = {}
+        if not isinstance(output_details, dict):
+            output_details = {}
+        cache_read = token_count(input_details.get("cached_tokens"))
+        cache_write = token_count(input_details.get("cache_write_tokens"))
+        reasoning = token_count(output_details.get("reasoning_tokens"))
+    elif kind == "anthropic":
+        uncached = token_count(usage.get("input_tokens"))
+        cache_read = token_count(usage.get("cache_read_input_tokens", 0))
+        cache_write = token_count(usage.get("cache_creation_input_tokens", 0))
+        output = token_count(usage.get("output_tokens"))
+        breakdown = (uncached, cache_read, cache_write)
+        input_tokens = sum(breakdown) if None not in breakdown else None
+        total = input_tokens + output if input_tokens is not None and output is not None else None
+        reasoning = None
+    else:
+        input_tokens = token_count(usage.get("promptTokenCount"))
+        output = token_count(usage.get("candidatesTokenCount"))
+        total = token_count(usage.get("totalTokenCount"))
+        cache_read = token_count(usage.get("cachedContentTokenCount"))
+        reasoning = token_count(usage.get("thoughtsTokenCount"))
+    accounting = {
+        "usage": usage,
+        "tokens": total,
+        "token_usage": {
+            "input_tokens": input_tokens,
+            "output_tokens": output,
+            "cache_read_tokens": cache_read,
+            "cache_write_tokens": cache_write,
+            "reasoning_tokens": reasoning,
+        },
+    }
+    if total is None:
+        message = "provider did not report valid total token usage"
+        raise ProviderResponseError(f"{rejection}; {message}" if rejection else message, accounting)
+    if rejection:
+        raise ProviderResponseError(rejection, accounting)
+    return accounting
+
+
 class Provider:
     def __init__(self, settings, system, prompt, tool, transport=None, stop_event=None):
         self.cfg, self.system, self.tool = settings, system, tool
@@ -189,8 +252,13 @@ class Provider:
             response = self.http.post(
                 base + "/responses", {"Authorization": "Bearer " + self.key}, payload
             )
-            if response.get("status") != "completed":
-                raise ReviewError("OpenAI response is incomplete or failed")
+            accounting = response_accounting(
+                self.kind,
+                response,
+                "OpenAI response is incomplete or failed"
+                if response.get("status") != "completed"
+                else None,
+            )
             blocks = response.get("output", [])
             self.messages.extend(blocks)
             calls = [
@@ -205,10 +273,6 @@ class Provider:
                 for p in b.get("content", [])
                 if p.get("type") == "output_text"
             )
-            usage = response.get("usage", {})
-            tokens = usage.get(
-                "total_tokens", usage.get("input_tokens", 0) + usage.get("output_tokens", 0)
-            )
         elif self.kind == "anthropic":
             payload = dict(
                 model=cfg["model"],
@@ -230,8 +294,13 @@ class Provider:
                 {"x-api-key": self.key, "anthropic-version": "2023-06-01"},
                 payload,
             )
-            if response.get("stop_reason") not in ("end_turn", "tool_use"):
-                raise ReviewError("Anthropic response did not complete normally")
+            accounting = response_accounting(
+                self.kind,
+                response,
+                "Anthropic response did not complete normally"
+                if response.get("stop_reason") not in ("end_turn", "tool_use")
+                else None,
+            )
             blocks = response.get("content", [])
             self.messages.append({"role": "assistant", "content": blocks})
             calls = [
@@ -240,16 +309,6 @@ class Provider:
                 if b.get("type") == "tool_use"
             ]
             text = "".join(b["text"] for b in blocks if b.get("type") == "text")
-            usage = response.get("usage", {})
-            tokens = sum(
-                usage.get(k, 0)
-                for k in (
-                    "input_tokens",
-                    "output_tokens",
-                    "cache_creation_input_tokens",
-                    "cache_read_input_tokens",
-                )
-            )
         elif self.kind == "gemini":
             payload = {
                 "systemInstruction": {"parts": [{"text": self.system}]},
@@ -277,8 +336,13 @@ class Provider:
                 payload,
             )
             candidates = response.get("candidates", [])
-            if not candidates or candidates[0].get("finishReason") != "STOP":
-                raise ReviewError("Gemini response is blocked, incomplete, or empty")
+            accounting = response_accounting(
+                self.kind,
+                response,
+                "Gemini response is blocked, incomplete, or empty"
+                if not candidates or candidates[0].get("finishReason") != "STOP"
+                else None,
+            )
             content = candidates[0]["content"]
             self.messages.append(content)  # Includes thoughtSignature fields.
             parts = content.get("parts", [])
@@ -293,13 +357,9 @@ class Provider:
                 if "functionCall" in p
             ]
             text = "".join(p.get("text", "") for p in parts if not p.get("thought"))
-            usage = response.get("usageMetadata", {})
-            tokens = usage.get("totalTokenCount", 0)
         else:
             raise ReviewError("unsupported provider")
-        if type(tokens) is not int or tokens < 0:
-            raise ReviewError("provider returned invalid token usage")
-        return dict(text=text, calls=calls, usage=usage, tokens=tokens)
+        return dict(text=text, calls=calls, **accounting)
 
     def results(self, results):
         if self.kind == "openai":
diff --git a/scripts/ai-review/queue_review/workflow.py b/scripts/ai-review/queue_review/workflow.py
index f836bcd703ec..8c3f38e77030 100644
--- a/scripts/ai-review/queue_review/workflow.py
+++ b/scripts/ai-review/queue_review/workflow.py
@@ -60,12 +60,21 @@ class Workflow:
         root.mkdir(parents=True)
         self.state.start(attempt, key, case, stage, root)
         usage_tokens = 0
+        peak_input_tokens = None
+        token_usage_incomplete = False
         try:
             with (root / "transcript.jsonl").open("w") as stream:
 
                 def record(value):
-                    nonlocal usage_tokens
-                    usage_tokens += value.get("tokens", 0)
+                    nonlocal usage_tokens, peak_input_tokens, token_usage_incomplete
+                    tokens = value.get("tokens", 0)
+                    if tokens is None:
+                        token_usage_incomplete = True
+                    else:
+                        usage_tokens += tokens
+                    input_tokens = value.get("token_usage", {}).get("input_tokens")
+                    if input_tokens is not None:
+                        peak_input_tokens = max(peak_input_tokens or 0, input_tokens)
                     stream.write(json.dumps(self.redact.value(value)) + "\n")
                     stream.flush()
 
@@ -92,6 +101,7 @@ class Workflow:
                 model=settings["model"],
                 artifact=str(root),
                 completed_at=time.time(),
+                peak_input_tokens=peak_input_tokens,
                 review_context=self.context,
             )
             atomic_text(root / "report.md", result["report"] + "\n")
@@ -109,7 +119,12 @@ class Workflow:
             if isinstance(exc, ProviderConfigurationError):
                 self.stop.set()
             error = self.redact.text(str(exc))
-            atomic_json(root / "error.json", {"error": error, "total_tokens": usage_tokens})
+            accounting = {
+                "total_tokens": usage_tokens,
+                "peak_input_tokens": peak_input_tokens,
+                "token_usage_incomplete": token_usage_incomplete,
+            }
+            atomic_json(root / "error.json", {"error": error, **accounting})
             status = "interrupted" if isinstance(exc, ReviewCancelled) else "error"
             self.state.finish(attempt, status)
             return {
@@ -117,7 +132,7 @@ class Workflow:
                 "attempt": attempt,
                 "error": error,
                 "artifact": str(root),
-                "total_tokens": usage_tokens,
+                **accounting,
             }
 
     def run(self, cases, emit=print):
@@ -250,6 +265,7 @@ def summary_rows(rows):
                         "provider",
                         "model",
                         "total_tokens",
+                        "peak_input_tokens",
                         "review_context",
                     )
                     if k in result
diff --git a/scripts/ai-review/tests/test_agent.py b/scripts/ai-review/tests/test_agent.py
index bd7b3c607381..e5ea8f9c5a81 100644
--- a/scripts/ai-review/tests/test_agent.py
+++ b/scripts/ai-review/tests/test_agent.py
@@ -9,6 +9,7 @@ from review_fixtures import case, settings
 
 from queue_review.agent import cache_key, run_agent, validate_result
 from queue_review.common import ReviewError
+from queue_review.providers import ProviderResponseError
 
 
 class AgentTests(unittest.TestCase):
@@ -133,3 +134,28 @@ class AgentTests(unittest.TestCase):
                 provider_factory=Loop,
                 stop_event=stop,
             )
+
+    def test_failed_turn_accounting(self):
+        events = []
+        accounting = {"usage": {"total_tokens": 5}, "tokens": 5, "token_usage": {}}
+
+        class IncompleteProvider:
+            def __init__(self, *args, **kwargs):
+                pass
+
+            def step(self):
+                raise ProviderResponseError("incomplete response", accounting)
+
+        with self.assertRaisesRegex(ReviewError, "incomplete response"):
+            run_agent(
+                case(),
+                "reaudit",
+                self.cfg["reaudit"],
+                "skill",
+                None,
+                provider_factory=IncompleteProvider,
+                record=events.append,
+            )
+        self.assertEqual(len(events), 2)
+        self.assertEqual(events[-1]["tokens"], 5)
+        self.assertEqual(events[-1]["error"], "incomplete response")
diff --git a/scripts/ai-review/tests/test_providers.py b/scripts/ai-review/tests/test_providers.py
index 151c45d4a43f..f1937e841ffa 100644
--- a/scripts/ai-review/tests/test_providers.py
+++ b/scripts/ai-review/tests/test_providers.py
@@ -10,7 +10,13 @@ from urllib.error import HTTPError
 
 from queue_review.common import ReviewError
 from queue_review.git_tools import TOOL
-from queue_review.providers import AuthenticationError, HTTPTransport, NoRedirect, Provider
+from queue_review.providers import (
+    AuthenticationError,
+    HTTPTransport,
+    NoRedirect,
+    Provider,
+    ProviderResponseError,
+)
 
 
 def settings(provider="openai"):
@@ -47,6 +53,7 @@ class ProviderTests(unittest.TestCase):
                 {"status": "completed", "output": blocks, "usage": {"total_tokens": 17}},
                 {
                     "status": "completed",
+                    "usage": {"total_tokens": 21},
                     "output": [
                         {"type": "message", "content": [{"type": "output_text", "text": "done"}]}
                     ],
@@ -67,14 +74,27 @@ class ProviderTests(unittest.TestCase):
             {"type": "thinking", "thinking": "reasoning", "signature": "signed"},
             {"type": "tool_use", "id": "tool1", "name": "inspect_git", "input": {}},
         ]
+        usage = {
+            "input_tokens": 10,
+            "output_tokens": 20,
+            "cache_read_input_tokens": 30,
+            "cache_creation_input_tokens": 40,
+        }
         http = FakeHTTP(
             [
-                {"stop_reason": "tool_use", "content": blocks},
-                {"stop_reason": "end_turn", "content": [{"type": "text", "text": "done"}]},
+                {"stop_reason": "tool_use", "content": blocks, "usage": usage},
+                {
+                    "stop_reason": "end_turn",
+                    "content": [{"type": "text", "text": "done"}],
+                    "usage": usage,
+                },
             ]
         )
         provider = Provider(settings("anthropic"), "system", "prompt", TOOL, http)
         first = provider.step()
+        self.assertEqual(first["tokens"], 100)
+        self.assertEqual(first["token_usage"]["input_tokens"], 80)
+        self.assertEqual(first["token_usage"]["cache_read_tokens"], 30)
         provider.results([(first["calls"][0], {"output": "evidence"})])
         provider.step()
         sent = http.requests[1][2]["messages"]
@@ -93,14 +113,18 @@ class ProviderTests(unittest.TestCase):
         }
         http = FakeHTTP(
             [
-                {"candidates": [{"finishReason": "STOP", "content": content}]},
                 {
+                    "candidates": [{"finishReason": "STOP", "content": content}],
+                    "usageMetadata": {"totalTokenCount": 15},
+                },
+                {
+                    "usageMetadata": {"totalTokenCount": 17},
                     "candidates": [
                         {
                             "finishReason": "STOP",
                             "content": {"role": "model", "parts": [{"text": "done"}]},
                         }
-                    ]
+                    ],
                 },
             ]
         )
@@ -120,12 +144,30 @@ class ProviderTests(unittest.TestCase):
 
     def test_incomplete_responses_never_become_verdicts(self):
         for name, response in [
-            ("openai", {"status": "incomplete"}),
-            ("anthropic", {"stop_reason": "max_tokens"}),
-            ("gemini", {"candidates": [{"finishReason": "MAX_TOKENS"}]}),
+            ("openai", {"status": "incomplete", "usage": {"total_tokens": 5}}),
+            (
+                "anthropic",
+                {"stop_reason": "max_tokens", "usage": {"input_tokens": 2, "output_tokens": 3}},
+            ),
+            (
+                "gemini",
+                {
+                    "candidates": [{"finishReason": "MAX_TOKENS"}],
+                    "usageMetadata": {"totalTokenCount": 5},
+                },
+            ),
         ]:
-            with self.subTest(provider=name), self.assertRaises(ReviewError):
+            with self.subTest(provider=name), self.assertRaises(ProviderResponseError) as caught:
                 Provider(settings(name), "s", "p", TOOL, FakeHTTP([response])).step()
+            self.assertEqual(caught.exception.accounting["tokens"], 5)
+
+    def test_missing_usage_is_unknown(self):
+        response = {"status": "completed", "usage": {"input_tokens": 4}}
+        provider = Provider(settings(), "s", "p", TOOL, FakeHTTP([response]))
+        with self.assertRaisesRegex(ProviderResponseError, "total token usage") as caught:
+            provider.step()
+        self.assertIsNone(caught.exception.accounting["tokens"])
+        self.assertEqual(caught.exception.accounting["token_usage"]["input_tokens"], 4)
 
     def test_auth_errors_not_retried_or_echoed(self):
         transport = HTTPTransport(settings())
diff --git a/scripts/ai-review/tests/test_workflow.py b/scripts/ai-review/tests/test_workflow.py
index 50a437b96278..9c04c6c15e0f 100644
--- a/scripts/ai-review/tests/test_workflow.py
+++ b/scripts/ai-review/tests/test_workflow.py
@@ -63,6 +63,18 @@ class WorkflowTests(unittest.TestCase):
         self.assertEqual(len(self.calls), 3)
         self.assertTrue(all(o["reused"] for o in rows[0]["stages"].values()))
 
+    def test_failed_review_keeps_known_usage_and_marks_unknown_usage(self):
+        def fail(*args, record, **kwargs):
+            record({"event": "response", "tokens": 18, "token_usage": {"input_tokens": 13}})
+            record({"event": "response", "tokens": None, "token_usage": {"input_tokens": 20}})
+            raise ReviewError("provider did not report valid total token usage")
+
+        outcome = self.run_workflow(agent=fail)[0]["stages"]["correctness"]
+        self.assertEqual(outcome["status"], "error")
+        self.assertEqual(outcome["total_tokens"], 18)
+        self.assertEqual(outcome["peak_input_tokens"], 20)
+        self.assertTrue(outcome["token_usage_incomplete"])
+
     def test_series_and_patch_changes_require_reviews(self):
         self.run_workflow()
         self.run_workflow({**case(), "series": "6.6"})
-- 
2.55.0

