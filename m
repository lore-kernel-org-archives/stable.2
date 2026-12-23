Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.165.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798055583;
	b=Yiz7YyAFmrt3HObJ4CHslYdSMRHNEygduhWYU1fjrWtQgOWZVMxJLBb19QU8gX3OyCvd
	 W1PHCwzrkeh72YF3VGClvgrCpQCKQrqaYRJ91vReLk+GtxEDjv2C0eYGt1gWuNx1ovWkh
	 GpRWk4dkylf4biuqiyRmiz9l0S65QghescKi+wR15bvSLHYToSG+kbfwioewZoPa+PE6R
	 5VFQT8IHthyAuiCOV6tu6NUmM9ItlszdiVgW4c096C0W8ocRlriK7ZXI0dR0QQIrpaGk5
	 dF7pImm5iZ/peqwWLY07lvBNe6AON32G6Kt2ob4nqaaaHJ3guYMNspC3kVb6Ww4k5mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798055583;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Proofpoint-Reinject:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc;
	bh=HwgSME2J1u7YLUi82nkBl/6TLwd9d0wwQpx+Mq2WTvQ=;
	b=SAj6zLaQDs8w8NDx157HfqNje2VSErFwuBSRTgiATZq/9Bb22oihUN4sOaMHdz3SsMCQ
	 +R6J+khKvx4tsn1WiQ9njPonSNZx+Bs3vMkSiiCfP3L7tK05hngW+CiDzSYwD5pxltWQd
	 aZu59jt9USB8cSKiH9Ds3AoNSF/JaUUknzm/wgKzC8EhuJD3B7nuftkz4++WpN7IAqaph
	 23iv/Sg3eu6gaqtVCI9x+54WI6Cq8CdXKxFU+ORdjE0kb7S7/MuChufEp1juYrdnvUAgm
	 LFDTqIb3bFHDhu3WUtZVhGlK1ZwbTuaG6uDjbbFePGCvKAENZ02Cq2qqcfuBKnDw9jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=lXcbq+dJ;
	arc=none smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94484606A31F
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 19:53:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94484606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=lXcbq+dJ
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNC02Wt2388540;
	Wed, 23 Dec 2026 19:52:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=corp-2026-11-19; bh=HwgSM
	E2J1u7YLUi82nkBl/6TLwd9d0wwQpx+Mq2WTvQ=; b=lXcbq+dJHmT2KMAyTBNxi
	kmPeWZul55BQe8ShB3XiDTzpLKvkurj5NXG1RhTZtjvs0rhX0fzyn5gQBGZ8PD+F
	nS5KMJ3F6av7rsPQT1ztxypbxBYEQ5zX3QyNVCVhiTXsixKRPXfOHn+MUivZmNP0
	IWyNbJ6uiFDI7TUTTTeTbgWbN+B8I7rWG8qD4eOy8zGGeHPa01PRqHtkL950O7zD
	fksLqFxRLrlj6j+tAka6GybM5cNojUizfLxgN8mvdRwu+NkF1Ezg5grSJxxgV+l8
	jv0M8VhcAnGjoZhK8TkKHFWl7YtAcHCUs27ihuEy9TiEizSlM7tVN9tzRGviyPHk
	A==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jnkkcwhgx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Wed, 23 Dec 2026 19:52:54 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNJO660150157;
	Wed, 23 Dec 2026 19:52:53 GMT
Received: from ca-dev112.us.oracle.com (ca-dev112.us.oracle.com [10.129.136.47])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id 4jrk7f32gv-2;
	Wed, 23 Dec 2026 19:52:53 +0000 (GMT)
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
To: stable@vger.kernel.org, gregkh@linuxfoundation.org, sashal@kernel.org
Cc: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Subject: [RFC stable-queue 01/16] scripts: ai-review: add common helpers for stable queue review
Date: Wed, 23 Dec 2026 11:52:28 -0800
Message-ID: <20261223195246.860138-2-harshit.m.mogalapalli@oracle.com>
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
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=928
 spamscore=0 phishscore=0 suspectscore=0 lowpriorityscore=0 mlxscore=0
 malwarescore=0 bulkscore=0 adultscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612230077
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA3NyBTYWx0ZWRfX0r9LGNVcC4Zg
 50szJ15tEin9dlN9fH14hhhU3HtIkLgd7sGWgmPHbFWv5jeRfuU92CO4YHbuwd+qkzakV6Gh9A4
 Sz1XsKkuWdjr5bwNat/YTCw7aK8tKhRc0SXVVMQ6hOPSdyUxEzJi
X-Authority-Analysis: v=2.4 cv=KIjPn1Fo c=1 sm=1 tr=0 ts=6b2c2696 cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=RD47p0oAkeU5bO7t-o6f:22 a=yPCof4ZbAAAA:8 a=Q3vQbam7YsNzljU309kA:9
X-Proofpoint-ORIG-GUID: J8kTRNsQJrfy7OaNq5_raLvl2k7jqzpB
X-Proofpoint-GUID: J8kTRNsQJrfy7OaNq5_raLvl2k7jqzpB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA3NyBTYWx0ZWRfX1nlaKsqKGmNe
 jw/sjsUK7uNs6yh/Vq5jhlPtFNchRrVp2lvcuhI9Cuq3eJlw8xT/7/jKl1lM2Swd8XdJcOeKdGe
 TU8VTbWA91dHdJMhTU3ghdabf0+lzsistp/yw/zd/ym4p/MVsSsVk+yfhd+xt5Jhl0oaEsqdlTV
 d+HLEEmq67ilkIxVkTodzdRAM1hXyPqJmPdw14O6SlbNh4dsjFtk1JlYJhUO7NI1H5abp4YEUMn
 7qSnb14i6HtFQ1XSEvYS2SVzizg1z/gnBB3tPHAHV+w7iFhBHEETH7570kU7M8WOZKudmkxG0Tn
 SEJGiHN9lJ+5oI7VMtyYGtpiFJmYteAtdy6QPMmueGKpwWNRyFidJTVmm7+rHDRI3f4NwwAQ9xd
 zx0STA0BuE3Nis8MvSB5GyNLRWTg8/MUPWwY7Y3gRAFYRD+4hu01wfW98qVAft4uQxNjgVouqNe
 ug3m5UzAPl0gA9Zx9jw==

Introduce a Python package for reviewing patches in the stable queue.
Add shared helpers to run Git commands, compute content digests and
write review artifacts atomically.

Disable lazy fetching by default to avoid unexpected downloads when
inspecting partial clones. Allow queue preparation to opt in when
needed.

On timeout or interruption, terminate the Git process group so that
fetch helpers can clean up temporary pack files.

Assisted-by: Codex:gpt-6.1-sol
Signed-off-by: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
---
 scripts/ai-review/.gitignore               |   2 +
 scripts/ai-review/pyproject.toml           |   9 ++
 scripts/ai-review/queue_review/__init__.py |   3 +
 scripts/ai-review/queue_review/common.py   | 107 +++++++++++++++++++++
 4 files changed, 121 insertions(+)
 create mode 100644 scripts/ai-review/.gitignore
 create mode 100644 scripts/ai-review/pyproject.toml
 create mode 100644 scripts/ai-review/queue_review/__init__.py
 create mode 100644 scripts/ai-review/queue_review/common.py

diff --git a/scripts/ai-review/.gitignore b/scripts/ai-review/.gitignore
new file mode 100644
index 000000000000..43ae0e2a6c6d
--- /dev/null
+++ b/scripts/ai-review/.gitignore
@@ -0,0 +1,2 @@
+__pycache__/
+*.py[cod]
diff --git a/scripts/ai-review/pyproject.toml b/scripts/ai-review/pyproject.toml
new file mode 100644
index 000000000000..6b5a25454ecd
--- /dev/null
+++ b/scripts/ai-review/pyproject.toml
@@ -0,0 +1,9 @@
+[tool.ruff]
+target-version = "py311"
+line-length = 100
+
+[tool.ruff.lint]
+select = ["E4", "E7", "E9", "F", "I", "UP", "B"]
+
+[tool.ruff.lint.per-file-ignores]
+"run_review.py" = ["E402", "UP036"]
diff --git a/scripts/ai-review/queue_review/__init__.py b/scripts/ai-review/queue_review/__init__.py
new file mode 100644
index 000000000000..9c82f4ca1815
--- /dev/null
+++ b/scripts/ai-review/queue_review/__init__.py
@@ -0,0 +1,3 @@
+# SPDX-License-Identifier: GPL-2.0-only
+# Copyright (c) 2026 Oracle and/or its affiliates.
+"""API-driven stable queue review."""
diff --git a/scripts/ai-review/queue_review/common.py b/scripts/ai-review/queue_review/common.py
new file mode 100644
index 000000000000..fecce96f2186
--- /dev/null
+++ b/scripts/ai-review/queue_review/common.py
@@ -0,0 +1,107 @@
+# SPDX-License-Identifier: GPL-2.0-only
+# Copyright (c) 2026 Oracle and/or its affiliates.
+from __future__ import annotations
+
+import hashlib
+import json
+import os
+import signal
+import subprocess
+import tempfile
+from contextlib import suppress
+from pathlib import Path
+
+
+class ReviewError(Exception):
+    """An actionable preparation, configuration, or execution error."""
+
+
+class ReviewCancelled(ReviewError):
+    """An in-flight review was cancelled before completion."""
+
+
+def digest(value):
+    data = value if isinstance(value, bytes) else json.dumps(value, sort_keys=True).encode()
+    return hashlib.sha256(data).hexdigest()
+
+
+def atomic_json(path, value):
+    atomic_text(path, json.dumps(value, indent=2, sort_keys=True) + "\n")
+
+
+def atomic_text(path, value):
+    path = Path(path)
+    path.parent.mkdir(parents=True, exist_ok=True)
+    fd, name = tempfile.mkstemp(dir=path.parent, prefix="." + path.name)
+    try:
+        with os.fdopen(fd, "w") as stream:
+            stream.write(value)
+            stream.flush()
+            os.fsync(stream.fileno())
+        os.replace(name, path)
+        directory = os.open(path.parent, os.O_RDONLY | os.O_DIRECTORY)
+        try:
+            os.fsync(directory)
+        finally:
+            os.close(directory)
+    finally:
+        if os.path.exists(name):
+            os.unlink(name)
+
+
+def git(repo, *args, data=None, check=True, timeout=300, allow_lazy_fetch=False):
+    env = {
+        **os.environ,
+        "GIT_TERMINAL_PROMPT": "0",
+        "GIT_CONFIG_NOSYSTEM": "1",
+        "GIT_CONFIG_GLOBAL": os.devnull,
+        "GIT_PAGER": "cat",
+        "LC_ALL": "C",
+    }
+    command = [
+        "git",
+        *([] if allow_lazy_fetch else ["--no-lazy-fetch"]),
+        "-c",
+        "core.hooksPath=/dev/null",
+        "-c",
+        "commit.gpgSign=false",
+        "-c",
+        "core.quotePath=false",
+        "-c",
+        "user.name=Stable queue reviewer",
+        "-c",
+        "user.email=stable-queue-review@localhost",
+        "-C",
+        str(repo),
+        *args,
+    ]
+    with subprocess.Popen(
+        command,
+        stdin=subprocess.PIPE if data is not None else subprocess.DEVNULL,
+        stdout=subprocess.PIPE,
+        stderr=subprocess.PIPE,
+        env=env,
+        start_new_session=True,
+    ) as process:
+        try:
+            stdout, stderr = process.communicate(data, timeout=timeout)
+        except (subprocess.TimeoutExpired, KeyboardInterrupt) as exc:
+            # Let fetch and index-pack remove temporary files before forcing exit.
+            with suppress(ProcessLookupError):
+                os.killpg(process.pid, signal.SIGTERM)
+            with suppress(subprocess.TimeoutExpired):
+                process.communicate(timeout=5)
+            # A surviving helper may already have closed the parent's pipes.
+            with suppress(ProcessLookupError):
+                os.killpg(process.pid, signal.SIGKILL)
+            if isinstance(exc, KeyboardInterrupt):
+                raise
+            raise ReviewError(f"git {args[0]} timed out") from exc
+        result = subprocess.CompletedProcess(command, process.returncode, stdout, stderr)
+    if check and result.returncode:
+        raise ReviewError(f"git {args[0]}: {result.stderr.decode(errors='replace')[-4000:]}")
+    return result
+
+
+def git_text(repo, *args, **kwargs):
+    return git(repo, *args, **kwargs).stdout.decode(errors="replace").strip()
-- 
2.55.0

