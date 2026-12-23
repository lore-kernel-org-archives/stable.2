Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.177.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798055591;
	b=qpViKgShTJOt4HCQTokTxS0bhduv6G6m4PqCtETN5EWx9uBkrwf2nfs4Tb66IpbU5TPi
	 6hhRg9t5lE2uASG4dbUBsRseyqDVXz99Zohn+HEV49uAxBVYR3YBtqb1bkiXaZ794R12R
	 VVGPeRhLEfNS2rCRyxuE4kFOky1C+GQ+LSZvAY/1QkvlnVGAWSbRA754p3JAAu9YSlPF6
	 U5BEQaVOBMHplN03+kZ5lDjjrxaMGPbd9M/Eytc06Ex7xj5WBJO/OwwgoUhzeSb7ey2rC
	 MYC8C9fv7Ww24N0gCMS3J5TukBlgyRg7DQen0vXQtbWrwtZX/f4lMj/5TkDxFvO5w2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798055591;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Proofpoint-Reinject:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis;
	bh=Prg9sFpsAaaWdWuY6O4Xoe4y8PMBByPp0Yvsz4Mxyd4=;
	b=eY9fGX/298sfD/5cu2xF6HdfStbnZH5DLbgIsAEvoPFVWTP4Y0J2eGmzXbSI0BC0ZNcv
	 1ILPe/RIGPE7uYT14YWxYqdAfvZ01xHbif+JUDe9V0LGqGTSNT0MilkVVSSmJknJqMWoJ
	 pbkdCZJuOUuTFvs3AA81+UViDtMUpIlNG+EthHqSXnSrPLh8/AOm0nrPmCJjbnp30KxDS
	 nloQHQvS+zQBvT/Ds4FWlRgUHIYTiDNkLE6WrpUixzEBlighGMqaUNQYN4bwaeupjz4vE
	 mu4qZrg1U//vZM36qzucSqbm7FJek8u2C6meOdsvuMjPHFypDMPuBC3MQRao99FmotA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=X0WkDZGF;
	arc=none smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99851606A337
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 19:53:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99851606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=X0WkDZGF
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNBxvGk3474017;
	Wed, 23 Dec 2026 19:53:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=corp-2026-11-19; bh=Prg9s
	FpsAaaWdWuY6O4Xoe4y8PMBByPp0Yvsz4Mxyd4=; b=X0WkDZGF0RaX08t/OSQJh
	9wd08As1xbL1Opm6kfrS4oYh0+qjxS+6w2zA2YjBgz1Gl0JPUfGFTaIwnF+2KI7A
	ZCrWNkIsNnwb3Y7y/CxM0MgkEHtqfB58cTRs3r4zdbu34Vxo9YkaHUiZ4HFbcbiM
	LGhA/QfloO0xU7aoezili1X4h74MjdTZuh/Ub3Z6LNc50+LhEMVsLaq/3J38Otq4
	htMrFkRF+2FxF/bDfxTKG4+oVmbBe6yDYDrEme+jMvkRXOPR4nvArWsnEj5cN88B
	BSxRLzMBjtHOhK2OtbcAcFz8A1Rb+klLJLbN1IRuxS+JIy0UqcAUDwDHILwz79cB
	Q==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jnkdh5gyb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Wed, 23 Dec 2026 19:53:01 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNJO6Oc150158;
	Wed, 23 Dec 2026 19:53:00 GMT
Received: from ca-dev112.us.oracle.com (ca-dev112.us.oracle.com [10.129.136.47])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id 4jrk7f32gv-7;
	Wed, 23 Dec 2026 19:53:00 +0000 (GMT)
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
To: stable@vger.kernel.org, gregkh@linuxfoundation.org, sashal@kernel.org
Cc: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Subject: [RFC stable-queue 06/16] scripts: ai-review: add OpenAI, Anthropic and Gemini API clients
Date: Wed, 23 Dec 2026 11:52:33 -0800
Message-ID: <20261223195246.860138-7-harshit.m.mogalapalli@oracle.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA3NyBTYWx0ZWRfX/z88qrKxLyJn
 pBsNpszswfF3ckG7DyXJA4VFrnxxko+L2mAijHv6JE2oYJ3suAXVL5dTTE6xw7McoYj2YuhpTOx
 6YsMruv3I8zyG41Apl5Ycq7kIptKzSH0g25/Rde127WPEUw/aBBhEOrqVBA/WxZB+/zDDiiidnJ
 nszFp54ORewdJK8Lmyz798T1ABAjICaGNa62Ow7iAJ9CAWj9UQPFosZ4vjIc4fc3CfGQwrDZcGD
 eVRx5HmQtCM7eNnE4pxp4FNgIqfD5MrhuErFpmSAlokAr+YiOUgI1OCklsV8r+gmY3sP3LmTWbB
 Md+Q8sotiXoCBXSCkMgbQ4dIrbXxWUAqWZx8HkiWZjBL/p0lv4bwC/Iv/lur0urpqmNOKab+438
 LNPA1aS7dqmTIIAXYGsuUL1Rz3tJ1Jko4RF8Ekj2NcqiEvOooYdL1koy09MqxDsmQNB/CnbC209
 KURVoAks4ZuzOcKYoMQ==
X-Proofpoint-ORIG-GUID: 6wGLJ_ZblyvjkoA_2OUUcc45H0Lmfpok
X-Proofpoint-GUID: 6wGLJ_ZblyvjkoA_2OUUcc45H0Lmfpok
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA3NyBTYWx0ZWRfX32qi9Gq8bDrZ
 93rtd18kGIhif/r+MP4fid4WPn2b8mLQJBOqKbanIKPDN5plSX2d/HWLxNCkmkuOXOWJmZQSylc
 GK4K+4CatXYJ70AJvtlnvZuuhJP5342HjCBPA+A6UvF49a3KUYMQ
X-Authority-Analysis: v=2.4 cv=Ao97T+9P c=1 sm=1 tr=0 ts=6b2c269d cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=BqU2WV_vvsyTyxaotp0D:22 a=yPCof4ZbAAAA:8 a=jVJboMNlogy0Wf5d040A:9

Give the review loop a common interface for sending requests and
returning Git results to the model. Preserve the tool call IDs and
reasoning data each provider needs on subsequent requests.

Retry transient failures with backoff. Treat HTTP 400 as a failure
of the individual request so other patches can still be reviewed.

Assisted-by: Codex:gpt-6.1-sol
Signed-off-by: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
---
 scripts/ai-review/queue_review/providers.py | 340 ++++++++++++++++++++
 scripts/ai-review/tests/test_providers.py   | 268 +++++++++++++++
 2 files changed, 608 insertions(+)
 create mode 100644 scripts/ai-review/queue_review/providers.py
 create mode 100644 scripts/ai-review/tests/test_providers.py

diff --git a/scripts/ai-review/queue_review/providers.py b/scripts/ai-review/queue_review/providers.py
new file mode 100644
index 000000000000..a25b072d23f9
--- /dev/null
+++ b/scripts/ai-review/queue_review/providers.py
@@ -0,0 +1,340 @@
+# SPDX-License-Identifier: GPL-2.0-only
+# Copyright (c) 2026 Oracle and/or its affiliates.
+"""Small REST adapters; provider conversation blocks are replayed losslessly."""
+
+from __future__ import annotations
+
+import json
+import os
+import random
+import re
+import threading
+from urllib.error import HTTPError, URLError
+from urllib.parse import quote
+from urllib.request import HTTPRedirectHandler, Request, build_opener
+
+from .common import ReviewCancelled, ReviewError
+
+
+class ProviderConfigurationError(ReviewError):
+    """The stage needs configuration changes before any further requests."""
+
+
+class AuthenticationError(ProviderConfigurationError):
+    pass
+
+
+class NoRedirect(HTTPRedirectHandler):
+    def redirect_request(self, req, fp, code, msg, headers, newurl):
+        return None  # Never forward an API key to a redirect destination.
+
+
+class HTTPTransport:
+    def __init__(self, settings, stop_event=None):
+        self.stop_event = stop_event or threading.Event()
+        self.settings = settings
+        self.opener = build_opener(NoRedirect())
+
+    def rejection(self, exc, payload, request_bytes):
+        """Keep bounded diagnostic metadata, never the arbitrary error message/body."""
+        details = [f"request_bytes={request_bytes}"]
+        for name in ("max_output_tokens", "max_tokens"):
+            if type(payload.get(name)) is int:
+                details.append(f"{name}={payload[name]}")
+
+        def safe_label(value):
+            # Error fields can also echo credentials. Check configured keys even
+            # when the transport is used outside Workflow's final redaction.
+            names = (
+                self.settings.get("api_key_env"),
+                "OPENAI_API_KEY",
+                "ANTHROPIC_API_KEY",
+                "GEMINI_API_KEY",
+            )
+            secrets = [os.environ[n] for n in names if n and os.environ.get(n)]
+            return (
+                isinstance(value, str)
+                and re.fullmatch(r"[A-Za-z][A-Za-z0-9_.\[\]-]{0,127}", value)
+                and not any(secret in value for secret in secrets)
+            )
+
+        headers = exc.headers or {}
+        request_id = headers.get("x-request-id") or headers.get("request-id")
+        if safe_label(request_id):
+            details.append(f"request_id={request_id}")
+        try:
+            raw = exc.read(65537)
+            error = json.loads(raw).get("error", {}) if len(raw) <= 65536 else {}
+            if not isinstance(error, dict):
+                error = {}
+        except (OSError, ValueError, TypeError, AttributeError):
+            error = {}
+        for field in ("type", "code", "param"):
+            if safe_label(error.get(field)):
+                details.append(f"{field}={error[field]}")
+
+        # Emit only fixed descriptions for recognizable messages. The server's
+        # free-form text can contain source excerpts or credentials.
+        message = error.get("message", "")
+        message = message.lower() if isinstance(message, str) else ""
+        if error.get("code") == "context_length_exceeded" or any(
+            phrase in message
+            for phrase in ("maximum context length", "context window", "too many tokens")
+        ):
+            details.append(
+                "reason=context limit exceeded; increasing max_total_tokens or max_request_bytes does not enlarge the model context"
+            )
+        elif "max_output_tokens" in message or "max_tokens" in message:
+            details.append("reason=output-token setting rejected; check the model's output limit")
+        elif "encrypted" in message:
+            details.append(
+                "reason=encrypted reasoning rejected; check provider replay compatibility"
+            )
+        elif any(
+            phrase in message for phrase in ("tool output", "tool call", "function_call", "call_id")
+        ):
+            details.append("reason=tool conversation rejected; check call and result pairing")
+        elif "unsupported" in message or "not supported" in message:
+            details.append("reason=unsupported request setting; check the rejected parameter")
+        return "; ".join(details)
+
+    def post(self, url, headers, payload):
+        body = json.dumps(payload).encode()
+        if len(body) > self.settings["max_request_bytes"]:
+            raise ReviewError(
+                "request context exceeds max_request_bytes; increase the limit and retry"
+            )
+        for attempt in range(self.settings["retries"] + 1):
+            if self.stop_event.is_set():
+                raise ReviewCancelled("review cancelled")
+            delay = min(30, 2**attempt + random.random())
+            try:
+                request = Request(
+                    url, body, {"Content-Type": "application/json", **headers}, method="POST"
+                )
+                with self.opener.open(request, timeout=self.settings["timeout"]) as response:
+                    raw = response.read(16 * 1024 * 1024 + 1)
+                    if len(raw) > 16 * 1024 * 1024:
+                        raise ReviewError("API response exceeds 16 MiB")
+                    return json.loads(raw)
+            except HTTPError as exc:
+                # Bodies can echo prompts/credentials; do not put them in logs.
+                if exc.code in (401, 403):
+                    raise AuthenticationError(
+                        f"API authentication failed (HTTP {exc.code})"
+                    ) from None
+                if exc.code == 400:
+                    details = self.rejection(exc, payload, len(body))
+                    raise ReviewError(f"API rejected this request (HTTP 400); {details}") from None
+                if exc.code in (404, 422):
+                    details = self.rejection(exc, payload, len(body))
+                    raise ProviderConfigurationError(
+                        f"API configuration rejected (HTTP {exc.code}); {details}; check model and settings"
+                    ) from None
+                if exc.code not in (408, 429, 500, 502, 503, 504, 529):
+                    raise ReviewError(
+                        f"API rejected request (HTTP {exc.code}); check model and provider settings"
+                    ) from None
+                retry_after = (exc.headers or {}).get("Retry-After", "")
+                if retry_after.isdigit():
+                    delay = min(60, max(delay, int(retry_after)))
+                if attempt == self.settings["retries"]:
+                    raise ReviewError(f"API retries exhausted (HTTP {exc.code})") from None
+            except (URLError, TimeoutError, OSError):
+                if attempt == self.settings["retries"]:
+                    raise ReviewError("API connection retries exhausted") from None
+            except (ValueError, UnicodeError):
+                raise ReviewError("API returned malformed JSON") from None
+            if self.stop_event.wait(delay):
+                raise ReviewCancelled("review cancelled during API backoff")
+        raise ReviewError("API request failed")
+
+
+class Provider:
+    def __init__(self, settings, system, prompt, tool, transport=None, stop_event=None):
+        self.cfg, self.system, self.tool = settings, system, tool
+        self.kind = settings["provider"]
+        self.key = os.environ.get(settings["api_key_env"], "")
+        if not self.key and transport is None:
+            raise AuthenticationError(
+                f"missing API key environment variable {settings['api_key_env']}"
+            )
+        self.http = transport or HTTPTransport(settings, stop_event)
+        if self.kind == "gemini":
+            self.messages = [{"role": "user", "parts": [{"text": prompt}]}]
+        else:
+            self.messages = [{"role": "user", "content": prompt}]
+
+    def step(self):
+        try:
+            return self._step()
+        except (KeyError, TypeError, ValueError, AttributeError, IndexError) as exc:
+            raise ReviewError(f"{self.kind} returned an invalid response structure") from exc
+
+    def _step(self):
+        cfg, tool = self.cfg, self.tool
+        base = cfg["base_url"].rstrip("/")
+        if self.kind == "openai":
+            payload = dict(
+                model=cfg["model"],
+                instructions=self.system,
+                input=self.messages,
+                tools=[{"type": "function", **tool, "strict": False}],
+                max_output_tokens=cfg["max_output_tokens"],
+                store=False,
+                include=["reasoning.encrypted_content"],
+            )
+            if cfg.get("reasoning_effort"):
+                payload["reasoning"] = {"effort": cfg["reasoning_effort"]}
+            response = self.http.post(
+                base + "/responses", {"Authorization": "Bearer " + self.key}, payload
+            )
+            if response.get("status") != "completed":
+                raise ReviewError("OpenAI response is incomplete or failed")
+            blocks = response.get("output", [])
+            self.messages.extend(blocks)
+            calls = [
+                {"id": b["call_id"], "name": b["name"], "arguments": b["arguments"]}
+                for b in blocks
+                if b.get("type") == "function_call"
+            ]
+            text = "".join(
+                p.get("text", "")
+                for b in blocks
+                if b.get("type") == "message"
+                for p in b.get("content", [])
+                if p.get("type") == "output_text"
+            )
+            usage = response.get("usage", {})
+            tokens = usage.get(
+                "total_tokens", usage.get("input_tokens", 0) + usage.get("output_tokens", 0)
+            )
+        elif self.kind == "anthropic":
+            payload = dict(
+                model=cfg["model"],
+                system=self.system,
+                messages=self.messages,
+                tools=[
+                    {
+                        "name": tool["name"],
+                        "description": tool["description"],
+                        "input_schema": tool["parameters"],
+                    }
+                ],
+                max_tokens=cfg["max_output_tokens"],
+            )
+            if cfg.get("thinking_budget"):
+                payload["thinking"] = {"type": "enabled", "budget_tokens": cfg["thinking_budget"]}
+            response = self.http.post(
+                base + "/messages",
+                {"x-api-key": self.key, "anthropic-version": "2023-06-01"},
+                payload,
+            )
+            if response.get("stop_reason") not in ("end_turn", "tool_use"):
+                raise ReviewError("Anthropic response did not complete normally")
+            blocks = response.get("content", [])
+            self.messages.append({"role": "assistant", "content": blocks})
+            calls = [
+                {"id": b["id"], "name": b["name"], "arguments": b["input"]}
+                for b in blocks
+                if b.get("type") == "tool_use"
+            ]
+            text = "".join(b["text"] for b in blocks if b.get("type") == "text")
+            usage = response.get("usage", {})
+            tokens = sum(
+                usage.get(k, 0)
+                for k in (
+                    "input_tokens",
+                    "output_tokens",
+                    "cache_creation_input_tokens",
+                    "cache_read_input_tokens",
+                )
+            )
+        elif self.kind == "gemini":
+            payload = {
+                "systemInstruction": {"parts": [{"text": self.system}]},
+                "contents": self.messages,
+                "tools": [
+                    {
+                        "functionDeclarations": [
+                            {
+                                "name": tool["name"],
+                                "description": tool["description"],
+                                "parametersJsonSchema": tool["parameters"],
+                            }
+                        ]
+                    }
+                ],
+                "generationConfig": {"maxOutputTokens": cfg["max_output_tokens"]},
+            }
+            if cfg.get("reasoning_effort"):
+                payload["generationConfig"]["thinkingConfig"] = {
+                    "thinkingLevel": cfg["reasoning_effort"].upper()
+                }
+            response = self.http.post(
+                base + "/models/" + quote(cfg["model"], safe="") + ":generateContent",
+                {"x-goog-api-key": self.key},
+                payload,
+            )
+            candidates = response.get("candidates", [])
+            if not candidates or candidates[0].get("finishReason") != "STOP":
+                raise ReviewError("Gemini response is blocked, incomplete, or empty")
+            content = candidates[0]["content"]
+            self.messages.append(content)  # Includes thoughtSignature fields.
+            parts = content.get("parts", [])
+            calls = [
+                {
+                    "id": str(i),
+                    "name": p["functionCall"]["name"],
+                    "arguments": p["functionCall"].get("args", {}),
+                    "response_id": p["functionCall"].get("id"),
+                }
+                for i, p in enumerate(parts)
+                if "functionCall" in p
+            ]
+            text = "".join(p.get("text", "") for p in parts if not p.get("thought"))
+            usage = response.get("usageMetadata", {})
+            tokens = usage.get("totalTokenCount", 0)
+        else:
+            raise ReviewError("unsupported provider")
+        if type(tokens) is not int or tokens < 0:
+            raise ReviewError("provider returned invalid token usage")
+        return dict(text=text, calls=calls, usage=usage, tokens=tokens)
+
+    def results(self, results):
+        if self.kind == "openai":
+            self.messages.extend(
+                {"type": "function_call_output", "call_id": call["id"], "output": json.dumps(value)}
+                for call, value in results
+            )
+        elif self.kind == "anthropic":
+            self.messages.append(
+                {
+                    "role": "user",
+                    "content": [
+                        {
+                            "type": "tool_result",
+                            "tool_use_id": call["id"],
+                            "content": json.dumps(value),
+                            "is_error": "error" in value,
+                        }
+                        for call, value in results
+                    ],
+                }
+            )
+        else:
+            self.messages.append(
+                {
+                    "role": "user",
+                    "parts": [
+                        {
+                            "functionResponse": {
+                                "name": call["name"],
+                                "response": value,
+                                **({"id": call["response_id"]} if call.get("response_id") else {}),
+                            }
+                        }
+                        for call, value in results
+                    ],
+                }
+            )
diff --git a/scripts/ai-review/tests/test_providers.py b/scripts/ai-review/tests/test_providers.py
new file mode 100644
index 000000000000..151c45d4a43f
--- /dev/null
+++ b/scripts/ai-review/tests/test_providers.py
@@ -0,0 +1,268 @@
+# SPDX-License-Identifier: GPL-2.0-only
+# Copyright (c) 2026 Oracle and/or its affiliates.
+import copy
+import json
+import os
+import unittest
+from io import BytesIO
+from unittest.mock import patch
+from urllib.error import HTTPError
+
+from queue_review.common import ReviewError
+from queue_review.git_tools import TOOL
+from queue_review.providers import AuthenticationError, HTTPTransport, NoRedirect, Provider
+
+
+def settings(provider="openai"):
+    return dict(
+        provider=provider,
+        model="test-model",
+        api_key_env="TEST_API_KEY",
+        base_url="https://example.invalid/v1",
+        max_output_tokens=1000,
+        max_request_bytes=100000,
+        retries=1,
+        timeout=1,
+    )
+
+
+class FakeHTTP:
+    def __init__(self, responses):
+        self.responses = iter(responses)
+        self.requests = []
+
+    def post(self, url, headers, payload):
+        self.requests.append((url, headers, copy.deepcopy(payload)))
+        return next(self.responses)
+
+
+class ProviderTests(unittest.TestCase):
+    def test_openai_replays_reasoning_and_tool_ids(self):
+        blocks = [
+            {"type": "reasoning", "id": "r1", "encrypted_content": "opaque"},
+            {"type": "function_call", "call_id": "call1", "name": "inspect_git", "arguments": "{}"},
+        ]
+        http = FakeHTTP(
+            [
+                {"status": "completed", "output": blocks, "usage": {"total_tokens": 17}},
+                {
+                    "status": "completed",
+                    "output": [
+                        {"type": "message", "content": [{"type": "output_text", "text": "done"}]}
+                    ],
+                },
+            ]
+        )
+        provider = Provider(settings(), "system", "prompt", TOOL, http)
+        first = provider.step()
+        provider.results([(first["calls"][0], {"output": "evidence"})])
+        self.assertEqual(provider.step()["text"], "done")
+        sent = http.requests[1][2]["input"]
+        self.assertEqual(sent[1:3], blocks)
+        self.assertEqual(sent[3]["call_id"], "call1")
+        self.assertFalse(http.requests[0][2]["store"])
+
+    def test_anthropic_preserves_thinking_and_groups_results(self):
+        blocks = [
+            {"type": "thinking", "thinking": "reasoning", "signature": "signed"},
+            {"type": "tool_use", "id": "tool1", "name": "inspect_git", "input": {}},
+        ]
+        http = FakeHTTP(
+            [
+                {"stop_reason": "tool_use", "content": blocks},
+                {"stop_reason": "end_turn", "content": [{"type": "text", "text": "done"}]},
+            ]
+        )
+        provider = Provider(settings("anthropic"), "system", "prompt", TOOL, http)
+        first = provider.step()
+        provider.results([(first["calls"][0], {"output": "evidence"})])
+        provider.step()
+        sent = http.requests[1][2]["messages"]
+        self.assertEqual(sent[1]["content"], blocks)
+        self.assertEqual(sent[2]["content"][0]["tool_use_id"], "tool1")
+
+    def test_gemini_preserves_thought_signature(self):
+        content = {
+            "role": "model",
+            "parts": [
+                {
+                    "functionCall": {"name": "inspect_git", "args": {}},
+                    "thoughtSignature": "opaque-signature",
+                }
+            ],
+        }
+        http = FakeHTTP(
+            [
+                {"candidates": [{"finishReason": "STOP", "content": content}]},
+                {
+                    "candidates": [
+                        {
+                            "finishReason": "STOP",
+                            "content": {"role": "model", "parts": [{"text": "done"}]},
+                        }
+                    ]
+                },
+            ]
+        )
+        provider = Provider(settings("gemini"), "system", "prompt", TOOL, http)
+        first = provider.step()
+        provider.results([(first["calls"][0], {"output": "evidence"})])
+        provider.step()
+        self.assertEqual(http.requests[1][2]["contents"][1], content)
+        self.assertEqual(
+            http.requests[1][2]["contents"][2]["parts"][0]["functionResponse"]["name"],
+            "inspect_git",
+        )
+        self.assertNotIn("key=", http.requests[0][0])
+        declaration = http.requests[0][2]["tools"][0]["functionDeclarations"][0]
+        self.assertEqual(declaration["parametersJsonSchema"], TOOL["parameters"])
+        self.assertNotIn("parameters", declaration)
+
+    def test_incomplete_responses_never_become_verdicts(self):
+        for name, response in [
+            ("openai", {"status": "incomplete"}),
+            ("anthropic", {"stop_reason": "max_tokens"}),
+            ("gemini", {"candidates": [{"finishReason": "MAX_TOKENS"}]}),
+        ]:
+            with self.subTest(provider=name), self.assertRaises(ReviewError):
+                Provider(settings(name), "s", "p", TOOL, FakeHTTP([response])).step()
+
+    def test_auth_errors_not_retried_or_echoed(self):
+        transport = HTTPTransport(settings())
+        error = HTTPError("https://example.invalid", 401, "no", {}, BytesIO(b"secret echoed"))
+        with patch.object(transport.opener, "open", side_effect=error) as request:
+            with self.assertRaisesRegex(AuthenticationError, "401") as caught:
+                transport.post("https://example.invalid", {}, {})
+            self.assertEqual(request.call_count, 1)
+            self.assertNotIn("secret", str(caught.exception))
+
+    def test_rate_limits_retry_bounded(self):
+        for status in (429, 529):
+            transport = HTTPTransport(settings("anthropic"))
+            error = HTTPError("https://example.invalid", status, "", {}, BytesIO())
+            with (
+                self.subTest(status=status),
+                patch.object(transport.opener, "open", side_effect=error) as request,
+                patch.object(transport.stop_event, "wait", return_value=False),
+            ):
+                with self.assertRaisesRegex(ReviewError, f"retries exhausted .*{status}"):
+                    transport.post("https://example.invalid", {}, {})
+                self.assertEqual(request.call_count, 2)
+
+    def test_rejection_preserves_metadata_without_echoing_body_or_retrying(self):
+        cfg = settings()
+        transport = HTTPTransport(cfg)
+        payload = {"max_output_tokens": 16384, "input": "private source"}
+        body = json.dumps(
+            {
+                "error": {
+                    "type": "invalid_request_error",
+                    "code": "unsupported_value",
+                    "param": "max_output_tokens",
+                    "message": "max_output_tokens is unsupported: private source dummy-key",
+                }
+            }
+        ).encode()
+        error = HTTPError(
+            "https://example.invalid",
+            400,
+            "bad request",
+            {"x-request-id": "req_123"},
+            BytesIO(body),
+        )
+        with (
+            patch.dict(os.environ, {"TEST_API_KEY": "dummy-key"}),
+            patch.object(transport.opener, "open", side_effect=error) as request,
+        ):
+            with self.assertRaisesRegex(ReviewError, "HTTP 400") as caught:
+                transport.post("https://example.invalid", {}, payload)
+        text = str(caught.exception)
+        for value in (
+            "type=invalid_request_error",
+            "code=unsupported_value",
+            "param=max_output_tokens",
+            "request_id=req_123",
+            "max_output_tokens=16384",
+            "request_bytes=",
+            "reason=output-token setting rejected",
+        ):
+            self.assertIn(value, text)
+        self.assertNotIn("private source", text)
+        self.assertNotIn("dummy-key", text)
+        self.assertEqual(request.call_count, 1)
+
+    def test_rejection_omits_credentials_and_malformed_metadata(self):
+        transport = HTTPTransport(settings())
+        for body in (
+            b"private source dummy-key",
+            b"[]",
+            b'{"error": "private source"}',
+            b'{"error": {"type": "dummy-key", "code": "a\\nb", "param": ["secret"]}}',
+            b"x" * 65537,
+        ):
+            with self.subTest(body_size=len(body)):
+                stream = BytesIO(body)
+                error = HTTPError(
+                    "https://example.invalid",
+                    400,
+                    "bad request",
+                    {"x-request-id": "dummy-key"},
+                    stream,
+                )
+                with (
+                    patch.dict(os.environ, {"TEST_API_KEY": "dummy-key"}),
+                    patch.object(transport.opener, "open", side_effect=error),
+                ):
+                    with self.assertRaises(ReviewError) as caught:
+                        transport.post("https://example.invalid", {}, {})
+                self.assertEqual(
+                    str(caught.exception), "API rejected this request (HTTP 400); request_bytes=2"
+                )
+                self.assertLessEqual(stream.tell(), 65537)
+
+    def test_rejection_reasons_use_fixed_descriptions(self):
+        for message, reason in (
+            ("maximum context length exceeded", "context limit exceeded"),
+            ("encrypted content invalid", "encrypted reasoning rejected"),
+            ("No tool output found for function_call", "tool conversation rejected"),
+            ("reasoning effort is not supported", "unsupported request setting"),
+        ):
+            with self.subTest(message=message):
+                transport = HTTPTransport(settings())
+                error = HTTPError(
+                    "https://example.invalid",
+                    400,
+                    "bad request",
+                    {},
+                    BytesIO(
+                        json.dumps({"error": {"message": message + " private source"}}).encode()
+                    ),
+                )
+                with patch.object(transport.opener, "open", side_effect=error):
+                    with self.assertRaisesRegex(ReviewError, reason) as caught:
+                        transport.post("https://example.invalid", {}, {})
+                self.assertNotIn("private source", str(caught.exception))
+
+    def test_request_budget_and_redirect(self):
+        cfg = settings()
+        cfg["max_request_bytes"] = 2
+        with self.assertRaisesRegex(ReviewError, "context exceeds"):
+            HTTPTransport(cfg).post("https://example.invalid", {}, {"large": "value"})
+        self.assertIsNone(
+            NoRedirect().redirect_request(None, None, 302, "", {}, "https://other.invalid")
+        )
+
+    def test_malformed_response_and_cancelled_transport(self):
+        import threading
+
+        from queue_review.common import ReviewCancelled
+
+        with self.assertRaisesRegex(ReviewError, "invalid response structure"):
+            Provider(settings(), "s", "p", TOOL, FakeHTTP([[]])).step()
+        stop = threading.Event()
+        stop.set()
+        transport = HTTPTransport(settings(), stop)
+        with patch.object(transport.opener, "open") as request:
+            with self.assertRaises(ReviewCancelled):
+                transport.post("https://example.invalid", {}, {})
+            request.assert_not_called()
-- 
2.55.0

