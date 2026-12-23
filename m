Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.177.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798055587;
	b=JPl+GH8tk17PyJxAZEeWfgDQROvdTAcgKKZ83Ymckc4VtNme0pJYaLZoQTNXffcPmu2L
	 Gc1GXvBpfNkMPKQGO94nRWiM5/aILtvUN3rpAX768Fq5jK0tooyfP7AXtjN+AEJIDJKqi
	 OGM65fidvHLeoNbS42DG5DCcrjRdzXD7pCUvpXEfV2EWuw5PmGSrUOS7dRSkIKFxQaW3y
	 vzS6Ze1jAPYsJSKyIVSNVEa1yQrAsO0msKLuK+n75Zv8+uD2p0MK6tUScXFVD/tchGiyI
	 0hHQZ2TuoMldSKZWOOMTuHcosi0FE47PEHMndWD1R09yiApSAH+Nr42+zQ09ZFZ8z2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798055587;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Proofpoint-Reinject:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis;
	bh=x5ih5HlHy9vIsFN/tJxRBH0JZPshSQRMvPBT+wdEtBA=;
	b=Vs//KZTGRIZn6mVgpkUYy4rD5zpuyDzXGlUiYy4NWp9OkKsPJQTTPa2wtjAKTlSYgDBw
	 CHQrtIo2ujZ7lApu5r3atfmb6I0LnR6Znj6h5eTO7eOJLwixSnU1mVDzIDJvgB6jthVHA
	 fPRagebtz4I5iZlx1szt0aWyRUw0lvOchDSLMPMhQLnLvEQYCIN8SJns/OV+/6w21JQG5
	 +lLOMB6Skup7XeoLSyW+qVPwU3PvQ0tHQq5/BfGMlYtOOQoHSD+79de4hfd8oLseCfeDn
	 zs64eh1qu63vCIzX5KixgRpcqMwcv7Uebg5UUPFX22doQ5lVqPbiPFJw2w1ZhHmI5zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=ELOY02h+;
	arc=none smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2130606A31A
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 19:53:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2130606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=ELOY02h+
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNC0Cml3474905;
	Wed, 23 Dec 2026 19:52:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=corp-2026-11-19; bh=x5ih5
	HlHy9vIsFN/tJxRBH0JZPshSQRMvPBT+wdEtBA=; b=ELOY02h+QOK0sKeM/YkyU
	M6Aw+ULgVWrzeb9uxJ+hza2AKxB3amBbzu8KIev93qSXSHTDaIDL7cPjf0mJhHnK
	T995V5XUO1XUyG1LJeivD2ZpoqJ5Uzr3kHrgZMRfpHF6BNe6ovzDuEhJb9F5DcLY
	ZmNEtyHdkmvxzkoKv/Mr8TwnLoDw8RYYpTRgJ0nPSshND0V9Snmv4mZ/o+0ypZ0z
	5oRKFjIt11HV3XAwHbVNbU1b2BZ0jj0dVullUZcmGt+bBRL3sNrAHoG3aSfVFplp
	TEvKUM1wgC7rQTVNc+87e5osMCH3bSy5688CLPibXFX7ET+kW4UE061bbiSVMame
	A==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jnkdh5gy9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Wed, 23 Dec 2026 19:52:57 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNJO5XV150090;
	Wed, 23 Dec 2026 19:52:56 GMT
Received: from ca-dev112.us.oracle.com (ca-dev112.us.oracle.com [10.129.136.47])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id 4jrk7f32gv-4;
	Wed, 23 Dec 2026 19:52:56 +0000 (GMT)
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
To: stable@vger.kernel.org, gregkh@linuxfoundation.org, sashal@kernel.org
Cc: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Subject: [RFC stable-queue 03/16] scripts: ai-review: add a read-only Git inspection tool
Date: Wed, 23 Dec 2026 11:52:30 -0800
Message-ID: <20261223195246.860138-4-harshit.m.mogalapalli@oracle.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA3NyBTYWx0ZWRfXwalc+oGu0O0c
 16UvusZiHlmWpBBUKvVPEuYJr5nnHng64ftLsBhocuUWMHmfQTfUAZlTB9kfvOE+BwEgU7w6oxR
 hE1NipVrA+5yeJRHVf/2oYuBJCCw217fe/GzkqCt4JzKIH3C7nDUtXP2+Dv5k3A2Y6ee+P1CgGD
 ZQkB2ScbeUbjQr04gPuCnVPuyTwDdx/GcsGUD6fkYgpEY0LDNwnsQBL9bJ6UCG0VLpDdo0+aHGL
 QVuEqXrRl1OvXu33zwK/rwsWdSMf9flukle8cDUF18HufV0ej0PiAumtp/Xc53veGQjqLb5RB3o
 rM4Uz+XYJURNWuX23IVNeyMTXd7wpcOOJSm6MdnPgo9aPMJvj4+p7p4DzP7bgPt5AGVjqZEgpho
 ce8FvDO12HCYAXqvrScIAafDgjDe0EwQI3qnhoqQ6xBdWNISEW0g4/QZGg3sgvem8HyBaPUM1sw
 duGZu8PNPy1PpyhslwA==
X-Proofpoint-ORIG-GUID: Ar7kGGa2Nbq5Xa-Dsn9cNfh_gre4x_oS
X-Proofpoint-GUID: Ar7kGGa2Nbq5Xa-Dsn9cNfh_gre4x_oS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA3NyBTYWx0ZWRfX7PUxzEIs2dyF
 7uuFEsISxseUmRB1Jgw8gMFOD1zXOkQI/rqBvYu9wLZKF5LTAx7azTRj/M0a7532C4OYHBsLMRh
 JVQhXMIz0I571eLv3d4zxdoA5XvgT7NUu5acd1l04R/4sMChynU3
X-Authority-Analysis: v=2.4 cv=Ao97T+9P c=1 sm=1 tr=0 ts=6b2c2699 cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=BqU2WV_vvsyTyxaotp0D:22 a=yPCof4ZbAAAA:8 a=dc3u9grfPtwtdyEesKIA:9

A patch alone may not show whether a backport has all the changes
it depends on. Let reviewers inspect source, diffs and history at
the revisions selected for review.

Limit the size of each response and return a continuation offset
so reviewers can request more context as needed.

Assisted-by: Codex:gpt-6.1-sol
Signed-off-by: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
---
 scripts/ai-review/queue_review/git_tools.py | 154 ++++++++++++++++++++
 1 file changed, 154 insertions(+)
 create mode 100644 scripts/ai-review/queue_review/git_tools.py

diff --git a/scripts/ai-review/queue_review/git_tools.py b/scripts/ai-review/queue_review/git_tools.py
new file mode 100644
index 000000000000..cb35b523db91
--- /dev/null
+++ b/scripts/ai-review/queue_review/git_tools.py
@@ -0,0 +1,154 @@
+# SPDX-License-Identifier: GPL-2.0-only
+# Copyright (c) 2026 Oracle and/or its affiliates.
+from __future__ import annotations
+
+import re
+from pathlib import PurePosixPath
+
+from .common import ReviewError, git, git_text
+
+TOOL = {
+    "name": "inspect_git",
+    "description": "Read pinned kernel Git evidence. No shell, filesystem writes, or moving refs. "
+    "Use full commit IDs returned by tools. File output has line numbers; "
+    "Use offset/next_offset to read every page of non-file output. Search supports literal or extended regex queries; omit path to search the tree.",
+    "parameters": {
+        "type": "object",
+        "properties": {
+            "operation": {
+                "type": "string",
+                "enum": ["commit", "file", "diff", "search", "history", "blame", "ancestor"],
+            },
+            "revision": {"type": "string", "description": "Hex commit ID, 7-40 characters"},
+            "other_revision": {
+                "type": "string",
+                "description": "Second commit ID for diff or ancestor",
+            },
+            "path": {
+                "type": "string",
+                "description": "Repository-relative path; required for file/blame, otherwise optional",
+            },
+            "query": {
+                "type": "string",
+                "description": "Search text; history uses literal -S pickaxe",
+            },
+            "regex": {"type": "boolean", "description": "Use extended regex for search"},
+            "offset": {
+                "type": "integer",
+                "minimum": 0,
+                "description": "Character offset for non-file output; use next_offset",
+            },
+            "start_line": {"type": "integer", "minimum": 1},
+            "lines": {"type": "integer", "minimum": 1, "maximum": 400},
+        },
+        "required": ["operation", "revision"],
+        "additionalProperties": False,
+    },
+}
+
+
+class GitTools:
+    def __init__(self, repo):
+        self.repo = repo
+
+    def revision(self, value):
+        if not isinstance(value, str) or not re.fullmatch(r"[0-9a-f]{7,40}", value):
+            raise ReviewError("revision must be a hex commit ID")
+        return git_text(self.repo, "rev-parse", "--verify", value + "^{commit}", timeout=30)
+
+    def call(self, name, args):
+        if name != TOOL["name"] or not isinstance(args, dict):
+            raise ReviewError("unknown tool or invalid arguments")
+        if set(args) - set(TOOL["parameters"]["properties"]):
+            raise ReviewError("unknown tool arguments")
+        op = args.get("operation")
+        rev = self.revision(args.get("revision"))
+        path = args.get("path", "")
+        if (
+            not isinstance(path, str)
+            or path.startswith(("/", ":", "-"))
+            or ".." in PurePosixPath(path).parts
+            or "\x00" in path
+        ):
+            raise ReviewError("invalid repository path")
+        if op in ("file", "blame") and not path:
+            raise ReviewError("path is required")
+        start, lines = args.get("start_line", 1), args.get("lines", 200)
+        if (
+            type(start) is not int
+            or type(lines) is not int
+            or not 1 <= start <= 1000000
+            or not 1 <= lines <= 400
+        ):
+            raise ReviewError("invalid line range")
+        offset = args.get("offset", 0)
+        regex = args.get("regex", False)
+        if type(offset) is not int or offset < 0 or type(regex) is not bool:
+            raise ReviewError("invalid offset or regex flag")
+        query = args.get("query")
+        if query is not None and (not isinstance(query, str) or not query or len(query) > 500):
+            raise ReviewError("query must contain 1-500 characters")
+        tail = ["--", path] if path else ["--"]
+        if op == "commit":
+            command = [
+                "show",
+                "--no-ext-diff",
+                "--no-textconv",
+                "--format=commit %H%nparents %P%nAuthor: %an <%ae>%nDate: %aI%n%n%B",
+                "--stat",
+                rev,
+                "--",
+            ]
+        elif op == "file":
+            size = int(git_text(self.repo, "cat-file", "-s", f"{rev}:{path}", timeout=30))
+            if size > 4 * 1024 * 1024:
+                raise ReviewError("blob exceeds 4 MiB inspection limit")
+            text = (
+                git(self.repo, "show", f"{rev}:{path}", timeout=30)
+                .stdout.decode(errors="replace")
+                .splitlines()
+            )
+            output = "\n".join(
+                f"{i + 1}: {line}" for i, line in enumerate(text) if start <= i + 1 < start + lines
+            )
+            return {
+                "revision": rev,
+                "output": output,
+                "total_lines": len(text),
+                "more": start + lines <= len(text),
+            }
+        elif op == "diff":
+            other = self.revision(args.get("other_revision"))
+            command = ["diff", "--no-ext-diff", "--no-textconv", "--no-renames", other, rev, *tail]
+        elif op == "search":
+            query = args.get("query")
+            if not isinstance(query, str) or not query or len(query) > 500:
+                raise ReviewError("query must contain 1-500 characters")
+            command = ["grep", "-n", "-I", "-E" if regex else "-F", "-e", query, rev, *tail]
+        elif op == "history":
+            command = ["log", "--format=%H %s", *(["-S", query] if query else []), rev, *tail]
+        elif op == "blame":
+            command = ["blame", "--line-porcelain", "-L", f"{start},+{lines}", rev, "--", path]
+        elif op == "ancestor":
+            other = self.revision(args.get("other_revision"))
+            result = git(
+                self.repo, "merge-base", "--is-ancestor", other, rev, check=False, timeout=30
+            )
+            if result.returncode not in (0, 1):
+                raise ReviewError("ancestry query failed")
+            return {"ancestor": result.returncode == 0, "revision": rev, "other_revision": other}
+        else:
+            raise ReviewError("unknown operation")
+        result = git(self.repo, *command, check=False, timeout=30)
+        if result.returncode and not (op == "search" and result.returncode == 1):
+            raise ReviewError(result.stderr.decode(errors="replace")[-1000:])
+        text = result.stdout.decode(errors="replace")
+        end = min(offset + 24000, len(text))
+        more = end < len(text)
+        return {
+            "revision": rev,
+            "output": text[offset:end],
+            "truncated": more,
+            "next_offset": end if more else None,
+            "total_characters": len(text),
+        }
-- 
2.55.0

