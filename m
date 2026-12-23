Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.177.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798055590;
	b=U6TrjP2F0LSEN0+V6cOQaMbDtjKXTsrz1mL8gAr7BydaajPpW1WwgZsvGetLZU6qGSf8
	 gk8ar5oAphki0N5lyZEKDq9485kVKGGf+0iIyn0Gn0etElMqxaIaRYWI4LpTCgre9X0qN
	 tb2fcS8cacBtEmqltkqBErWw4wzpabeojsw5QHPB1R9CImrLEDX9md02l83zNorBJqqqt
	 CN1KByw79VllIPUn9I3iKidpS6w1Oxh0hp4Dc2ihs6otSExAHQR31SOQsfIKbvm/NXPJZ
	 dBp8kUwS/V4Gq1UD/aT1mYncqeSxDGIXGi7zd6y3SRE3ZRV8/X1AaOcSySjW++mRrQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798055590;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Proofpoint-Reinject:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc;
	bh=IlwrHOG9VzoCydP6asaatW8qiI5Kqs/8rrxOR33lkzQ=;
	b=vmYfX791ZeB+ilOutEVpwSbS+nCNb0yDcUOauLYQqItGiCBj+KD8mXn7Q+X5SN2Dl/i7
	 W5gV9dwSruxv0KbKFmyx1AsHiQqC6Unrbbt89Q3Oj5UBG6TNbLkjN1Tcd+YC5GRgxCPck
	 fCLlHYj1E1sim5zOE8gksGI7D68McIofauYfnVzzSM7lLbxQHF11AQS7NyuhOYfEAI1hq
	 QPAJN9QplcsfyfEyaCKT4jwjlQIXz2asT+cComJY9q9fRZ4dowTnGRUZP7xxYGc5+7J0o
	 6HhoPAfxMHTga7N1c9OZXiQxg33PqeWh7fy9pNwz35Bc1/jmk/hyJuYWkd7VOTHNgcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=gUEWKMWP;
	arc=none smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B5FE606A338
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 19:53:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B5FE606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=gUEWKMWP
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNC01RK4111098;
	Wed, 23 Dec 2026 19:53:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=corp-2026-11-19; bh=IlwrH
	OG9VzoCydP6asaatW8qiI5Kqs/8rrxOR33lkzQ=; b=gUEWKMWP9SrFJph3IubMf
	pYznuMZqk/A3u6T2oNzp5ZfwK8vxe5bO2IXApFBU8kzqv7tGRqWO8QpIIYtwNHzk
	mUm5+FJsa7sEkSHaL+d2RIND3MMoQg7OklxvDf14BWSy0z7C43IRU91AO0hIk7kh
	kTASeeISBW1wMysxcxR2V94Kb+Rn38EauVeX09opnH90BVJiGsgoWXNPBgpxKQDc
	ilXz1p/xIMDw4ygx/t0mjvViJMog6ytMhfJ0qRyjBzOTy1zWfPDMRiXK8CuSbe8D
	FiEvR/14EB34M5md0uXFxVTNSXQTcewlOeM04gfdkzOJ+J1Ntctyd1f9c0a8J2Ig
	w==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jnkk9neqk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Wed, 23 Dec 2026 19:52:59 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNJO7ak150284;
	Wed, 23 Dec 2026 19:52:59 GMT
Received: from ca-dev112.us.oracle.com (ca-dev112.us.oracle.com [10.129.136.47])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id 4jrk7f32gv-6;
	Wed, 23 Dec 2026 19:52:58 +0000 (GMT)
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
To: stable@vger.kernel.org, gregkh@linuxfoundation.org, sashal@kernel.org
Cc: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Subject: [RFC stable-queue 05/16] scripts: ai-review: prepare stable queues at pinned revisions
Date: Wed, 23 Dec 2026 11:52:32 -0800
Message-ID: <20261223195246.860138-6-harshit.m.mogalapalli@oracle.com>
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
X-Authority-Analysis: v=2.4 cv=Vs+2kO2n c=1 sm=1 tr=0 ts=6b2c269c cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=o5oIOnhZENCTenyL_yNV:22 a=yPCof4ZbAAAA:8 a=c_AWCKhX_q1nZ4JeYyQA:9
 a=43nv3vSCUFUF1mNi:21
X-Proofpoint-ORIG-GUID: Icmanol_c4wPZ7UlZQjuSjc9tIghblJP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA3NyBTYWx0ZWRfX472L5wsfqGu/
 twbaPTGlFFDMKelYai9T57II6fPcKN3tlb/9CtGtErK2LPkPrzw9DP1jvKE+Yby3mOIhiXUukb/
 plRAERVWsx2lVmp8XOuXn+8BjxcnK3KOKStrTT9oA0C9aSY8CX3I
X-Proofpoint-GUID: Icmanol_c4wPZ7UlZQjuSjc9tIghblJP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA3NyBTYWx0ZWRfX86oySZcN+4K/
 iaUbh+y/FSXpxYTL53pwst/C45BTwxhSeVoLsL6DFP+dpwjZvf4Gs8Gn+HLpMmIyXkcfxYHqps4
 zj5HZanbcOPzyru05YqbjCCIgGnKLIMNzl+nfZtjqGWTuQhTGDBespGLjc8ssogWwV8tQfJVbTH
 DvpSPjtuwgZ/Pp2LMuhKOEaD8noATZITMsXwUwqGQ0IblljP0uNBREtxjvKoxTR8ecZ4Ih1e8yI
 HxabHSTq3B+2z+Iq9mOQEFX43TkURu3wzLGV8wO/Kr/88ax6PQ2aBlwNLXRoFP60nWvvGtP/QyW
 ZH1KAxh5mVLsdc+bkSKYbCuOdd2nBtIVwrVbPAwDgx6S4oNFMwNgl/BsUjYUuxtNbhrCxBenx4g
 fe00Zb2CYvu1yz0B8qosyEdqhliT6zT6B63dDQPuJ25Uk1WWu5dd6XAD8o/xVnKtDtkpNI8Sp5/
 z7TU0X0g4b9nv7hTfAQ==

Apply each queue in series order in a separate kernel worktree so
reviewers can inspect both individual patches and the final tree.
Record the exact revisions and stop if a patch fails to apply.

Use the stable series and patch ID to identify patches across queue
rebuilds, which can change the generated commit IDs.

Fetch missing upstream commits in one batch across all selected
queues. If the fetch fails, warn and continue with local history.

Assisted-by: Codex:gpt-6.1-sol
Signed-off-by: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
---
 scripts/ai-review/queue_review/queue.py | 256 ++++++++++++++++++++++
 scripts/ai-review/tests/test_queue.py   | 279 ++++++++++++++++++++++++
 2 files changed, 535 insertions(+)
 create mode 100644 scripts/ai-review/queue_review/queue.py
 create mode 100644 scripts/ai-review/tests/test_queue.py

diff --git a/scripts/ai-review/queue_review/queue.py b/scripts/ai-review/queue_review/queue.py
new file mode 100644
index 000000000000..a48d515e7e49
--- /dev/null
+++ b/scripts/ai-review/queue_review/queue.py
@@ -0,0 +1,256 @@
+# SPDX-License-Identifier: GPL-2.0-only
+# Copyright (c) 2026 Oracle and/or its affiliates.
+from __future__ import annotations
+
+import json
+import re
+import sys
+import tempfile
+from email import policy
+from email.parser import BytesParser
+from pathlib import Path, PurePosixPath
+
+from .common import ReviewError, atomic_json, digest, git, git_text
+
+
+def snapshot(queue, refresh=False, require_clean=True):
+    if require_clean and git_text(queue, "status", "--porcelain", "--untracked-files=normal"):
+        raise ReviewError("queue checkout is dirty; commit or move local changes before running")
+    if refresh:
+        git(queue, "fetch", "origin", timeout=1800)
+        target = git_text(queue, "rev-parse", "--verify", "@{upstream}")
+        current = git_text(queue, "rev-parse", "HEAD")
+        if git(queue, "merge-base", "--is-ancestor", current, target, check=False).returncode:
+            raise ReviewError(
+                "queue does not fast-forward to upstream; fetch preserved local commits"
+            )
+        git(queue, "merge", "--ff-only", target)
+    return git_text(queue, "rev-parse", "HEAD")
+
+
+def inventory(queue, revision, series):
+    prefix = f"queue-{series}"
+    listing = git(queue, "show", f"{revision}:{prefix}/series", check=False)
+    if listing.returncode:
+        # A missing queue is retired only if the entire directory is absent.
+        directory = git(queue, "cat-file", "-e", f"{revision}:{prefix}", check=False)
+        if directory.returncode:
+            return []
+        raise ReviewError(f"{prefix} exists without a series file")
+    names = []
+    for line in listing.stdout.decode().splitlines():
+        name = line.split("#", 1)[0].strip()
+        if not name:
+            continue
+        parts = PurePosixPath(name)
+        if len(parts.parts) != 1 or name in (".", "..") or any(c.isspace() for c in name):
+            raise ReviewError(f"unsupported series entry: {name!r}")
+        names.append(name)
+    entries = {}
+    tree = git(queue, "ls-tree", "-z", revision, "--", prefix + "/").stdout
+    for entry in tree.split(b"\x00"):
+        if entry:
+            metadata, path = entry.split(b"\t", 1)
+            entries[path.decode()] = metadata.decode().split()
+    objects = []
+    for name in names:
+        entry = entries.get(f"{prefix}/{name}", [])
+        if len(entry) != 3 or entry[0] not in ("100644", "100755") or entry[1] != "blob":
+            raise ReviewError(f"{prefix}/{name}: missing or non-regular patch")
+        objects.append(entry[2])
+    # One object reader avoids thousands of Git process starts on large queues.
+    content = (
+        git(queue, "cat-file", "--batch", data=("\n".join(objects) + "\n").encode()).stdout
+        if objects
+        else b""
+    )
+    offset = 0
+    records = []
+    for name, oid in zip(names, objects, strict=True):
+        end = content.index(b"\n", offset)
+        header = content[offset:end].split()
+        if len(header) != 3 or header[0].decode() != oid or header[1] != b"blob":
+            raise ReviewError("invalid Git batch object response")
+        size = int(header[2])
+        patch = content[end + 1 : end + 1 + size]
+        offset = end + size + 2
+        if len(patch) != size:
+            raise ReviewError("truncated Git batch object response")
+        output = git_text(queue, "patch-id", "--stable", data=patch).split()
+        patch_id = output[0] if output else "raw-" + digest(patch)
+        message = BytesParser(policy=policy.default).parsebytes(patch)
+        upstream = re.findall(
+            rb"(?:[Uu]pstream commit\s+|\bcommit\s+)([0-9a-f]{40})(?:\s+upstream|\s|\])", patch
+        )
+        records.append(
+            dict(
+                series=series,
+                position=len(records) + 1,
+                name=name,
+                patch_id=patch_id,
+                raw_hash=digest(patch),
+                subject=str(message.get("Subject", name)),
+                upstream=list(dict.fromkeys(s.decode() for s in upstream)),
+                patch=patch,
+            )
+        )
+    return records
+
+
+def kernel_repo(cfg):
+    root = cfg["workspace"]
+    repo = root / "kernel.git"
+    root.mkdir(parents=True, exist_ok=True)
+    if not repo.exists():
+        git(
+            root,
+            "clone",
+            "--bare",
+            "--",
+            cfg["kernel_url"],
+            str(repo),
+            timeout=7200,
+        )
+    if git_text(repo, "rev-parse", "--is-bare-repository") != "true":
+        raise ReviewError("managed kernel repository must be bare")
+    return repo
+
+
+def fetch_evidence(repo, inventories, kernel_url):
+    # A cherry-pick trailer may name a subsystem commit outside mainline.
+    # Keep those IDs separate from the canonical upstream IDs in the manifest.
+    candidates = set()
+    for records in inventories.values():
+        for row in records:
+            candidates.update(row["upstream"])
+            message = row["patch"].split(b"\n---\n", 1)[0]
+            for oid in re.findall(rb"(?m)^\(cherry picked from commit ([0-9a-f]{40})\)", message):
+                candidates.add(oid.decode())
+    if not candidates:
+        return
+    objects = "".join(f"{oid}\n" for oid in sorted(candidates))
+    lines = git_text(repo, "cat-file", "--batch-check", data=objects.encode()).splitlines()
+    missing = [line.split()[0] for line in lines if line.endswith(" missing")]
+    if missing:
+        # Negotiate once against local history and retain the objects for retries.
+        refs = "".join(f"{oid}:refs/ai-review/evidence/{oid}\n" for oid in missing)
+        result = git(
+            repo,
+            "fetch",
+            "--no-tags",
+            "--no-write-fetch-head",
+            "--stdin",
+            kernel_url,
+            data=refs.encode(),
+            timeout=1800,
+            check=False,
+        )
+        if result.returncode:
+            print(
+                f"warning: could not fetch all {len(missing)} missing evidence commits; "
+                "reviews will use locally available evidence",
+                file=sys.stderr,
+            )
+
+
+def prepare(queue, revision, series, records, cfg, repo):
+    base_ref = cfg["base"].get(series)
+    if base_ref:
+        base = git_text(repo, "rev-parse", "--verify", "--end-of-options", f"{base_ref}^{{commit}}")
+    else:
+        ref = f"refs/ai-review/bases/linux-{series}.y"
+        git(
+            repo,
+            "fetch",
+            "--no-tags",
+            cfg["kernel_url"],
+            f"+refs/heads/linux-{series}.y:{ref}",
+            timeout=1800,
+        )
+        base = git_text(repo, "rev-parse", ref)
+    # Fetch canonical upstream once in the caller; this provides upstream parents/history.
+    identity = digest([revision, series, base])
+    pin = f"refs/ai-review/snapshots/{identity}"
+    manifest = cfg["workspace"] / "snapshots" / (identity + ".json")
+    if manifest.is_file():
+        try:
+            saved = json.loads(manifest.read_text())
+            actual_tip = git_text(repo, "rev-parse", "--verify", pin)
+            expected = [(row["name"], row["raw_hash"]) for row in records]
+            recorded = [(row["name"], row["raw_hash"]) for row in saved["cases"]]
+            if (
+                saved["id"] == identity
+                and saved["base"] == base
+                and saved["tip"] == actual_tip
+                and recorded == expected
+            ):
+                return saved
+        except (OSError, ValueError, KeyError, ReviewError):
+            pass  # Reconstruct incomplete or stale preparation artifacts.
+    git(queue, "update-ref", f"refs/ai-review/queues/{revision}", revision)
+    work_root = cfg["workspace"] / "worktrees"
+    work_root.mkdir(exist_ok=True)
+    with tempfile.TemporaryDirectory(dir=work_root) as tmp:
+        tree = Path(tmp) / "kernel"
+        # Legacy blobless clones need the files for this already-resolved base.
+        git(
+            repo,
+            "worktree",
+            "add",
+            "--detach",
+            str(tree),
+            base,
+            timeout=1800,
+            allow_lazy_fetch=True,
+        )
+        cases = []
+        try:
+            for row in records:
+                before = git_text(tree, "rev-parse", "HEAD")
+                try:
+                    git(
+                        tree,
+                        "am",
+                        "--no-3way",
+                        "--committer-date-is-author-date",
+                        data=row["patch"],
+                        timeout=300,
+                    )
+                except ReviewError as exc:
+                    git(tree, "am", "--abort", check=False)
+                    raise ReviewError(
+                        f"{series} patch {row['position']} {row['name']}: {exc}"
+                    ) from exc
+                after = git_text(tree, "rev-parse", "HEAD")
+                case = {k: v for k, v in row.items() if k != "patch"}
+                case.update(
+                    parent=before,
+                    commit=after,
+                    parent_tree=git_text(tree, "rev-parse", before + "^{tree}"),
+                    result_tree=git_text(tree, "rev-parse", after + "^{tree}"),
+                )
+                cases.append(case)
+            tip = git_text(tree, "rev-parse", "HEAD")
+            final_tree = git_text(tree, "rev-parse", "HEAD^{tree}")
+            git(repo, "update-ref", pin, tip)
+            for case in cases:
+                case.update(
+                    snapshot=identity,
+                    queue_revision=revision,
+                    base=base,
+                    tip=tip,
+                    final_tree=final_tree,
+                )
+            result = dict(
+                id=identity,
+                series=series,
+                queue_revision=revision,
+                base=base,
+                tip=tip,
+                final_tree=final_tree,
+                cases=cases,
+            )
+            atomic_json(manifest, result)
+            return result
+        finally:
+            git(repo, "worktree", "remove", "--force", str(tree), check=False, timeout=300)
diff --git a/scripts/ai-review/tests/test_queue.py b/scripts/ai-review/tests/test_queue.py
new file mode 100644
index 000000000000..62221c2d6a5c
--- /dev/null
+++ b/scripts/ai-review/tests/test_queue.py
@@ -0,0 +1,279 @@
+# SPDX-License-Identifier: GPL-2.0-only
+# Copyright (c) 2026 Oracle and/or its affiliates.
+import os
+import tempfile
+import unittest
+from pathlib import Path
+from unittest.mock import patch
+
+from queue_review.common import ReviewError, git, git_text
+from queue_review.git_tools import GitTools
+from queue_review.queue import fetch_evidence, inventory, kernel_repo, prepare, snapshot
+from queue_review.state import State
+
+
+class QueueTests(unittest.TestCase):
+    def setUp(self):
+        self.tmp = tempfile.TemporaryDirectory()
+        self.addCleanup(self.tmp.cleanup)
+        self.root = Path(self.tmp.name)
+        self.source = self.root / "source"
+        self.queue = self.root / "queue"
+        for repo in (self.source, self.queue):
+            repo.mkdir()
+            git(repo, "init", "-b", "master")
+        (self.source / "sample.c").write_text("\nint value = 0;\n")
+        git(self.source, "add", ".")
+        git(self.source, "commit", "-m", "base")
+        self.base = git_text(self.source, "rev-parse", "HEAD")
+        (self.source / "sample.c").write_text("\nint value = 1;\n")
+        git(self.source, "commit", "-am", "fix value")
+        self.patch = git(self.source, "format-patch", "-1", "--stdout").stdout
+        directory = self.queue / "queue-6.12"
+        directory.mkdir()
+        (directory / "series").write_text("fix.patch\n")
+        (directory / "fix.patch").write_bytes(self.patch)
+        git(self.queue, "add", ".")
+        git(self.queue, "commit", "-m", "queue")
+        self.rev = snapshot(self.queue)
+        self.workspace = self.root / "state"
+        self.workspace.mkdir()
+        self.repo = self.workspace / "kernel.git"
+        git(self.root, "clone", "--bare", str(self.source), str(self.repo))
+        self.cfg = {"workspace": self.workspace, "base": {"6.12": self.base}}
+
+    def prepared(self):
+        return prepare(
+            self.queue,
+            self.rev,
+            "6.12",
+            inventory(self.queue, self.rev, "6.12"),
+            self.cfg,
+            self.repo,
+        )
+
+    def test_legacy_partial_clone_keeps_worker_reads_local(self):
+        git(self.source, "config", "uploadpack.allowFilter", "true")
+        git(self.source, "config", "uploadpack.allowAnySHA1InWant", "true")
+        repo = self.root / "partial.git"
+        git(self.root, "clone", "--bare", "--filter=blob:none", self.source.as_uri(), str(repo))
+        git(self.source, "commit", "--allow-empty", "-m", "subsystem change")
+        missing = git_text(self.source, "rev-parse", "HEAD")
+        packs = repo / "objects/pack"
+        before = set(packs.iterdir())
+        tools = GitTools(repo)
+        with self.assertRaises(ReviewError):
+            tools.revision(missing)
+        with self.assertRaises(ReviewError):
+            tools.call("inspect_git", dict(operation="file", revision=self.base, path="sample.c"))
+        self.assertEqual(set(packs.iterdir()), before)
+        # Preparation can still check out the base in a legacy partial clone.
+        records = inventory(self.queue, self.rev, "6.12")
+        item = prepare(self.queue, self.rev, "6.12", records, self.cfg, repo)
+        self.assertEqual(tools.revision(item["tip"]), item["tip"])
+
+    def test_prepare_fetches_extra_history_once_for_all_series(self):
+        cfg = {"workspace": self.root / "fresh", "kernel_url": self.source.as_uri()}
+        git(self.source, "config", "uploadpack.allowFilter", "true")
+        repo = kernel_repo(cfg)
+        self.assertEqual(git_text(repo, "show", self.base + ":sample.c"), "int value = 0;")
+        git(self.source, "checkout", "-b", "subsystem")
+        (self.source / "sample.c").write_text("int value = 2;\n")
+        git(self.source, "commit", "-am", "subsystem fix")
+        extra = git_text(self.source, "rev-parse", "HEAD")
+        git(self.source, "checkout", "master")
+        git(self.source, "commit", "--allow-empty", "-m", "upstream")
+        upstream = git_text(self.source, "rev-parse", "HEAD")
+        row = {"upstream": [upstream], "patch": f"(cherry picked from commit {extra})\n".encode()}
+        inventories = {"6.1": [row], "6.12": [row]}
+        fetch_evidence(repo, inventories, cfg["kernel_url"])
+        for oid in (extra, upstream):
+            self.assertEqual(git_text(repo, "rev-parse", "refs/ai-review/evidence/" + oid), oid)
+        self.assertEqual(git_text(repo, "show", extra + ":sample.c"), "int value = 2;")
+        with patch("queue_review.queue.git") as fetch:
+            fetch_evidence(repo, inventories, cfg["kernel_url"])
+            fetch.assert_not_called()
+
+    def test_timeout_stops_git_helpers(self):
+        helper = self.root / "git"
+        helper.write_text(
+            '#!/bin/sh\ncd "$(dirname "$0")" || exit 1\n'
+            "(trap 'touch stopped; exit 0' TERM; touch ready; sleep 10) &\n"
+            "wait\n"
+        )
+        helper.chmod(0o755)
+        with (
+            patch.dict(os.environ, {"PATH": str(self.root) + os.pathsep + os.environ["PATH"]}),
+            self.assertRaisesRegex(ReviewError, "timed out"),
+        ):
+            git(self.repo, "fetch", timeout=0.5)
+        self.assertTrue((self.root / "ready").exists())
+        self.assertTrue((self.root / "stopped").exists())
+
+    def test_apply_and_pin(self):
+        result = self.prepared()
+        self.assertEqual(len(result["cases"]), 1)
+        self.assertEqual(git_text(self.repo, "show", result["tip"] + ":sample.c"), "int value = 1;")
+        self.assertEqual(
+            result["tip"],
+            git_text(self.repo, "rev-parse", "refs/ai-review/snapshots/" + result["id"]),
+        )
+        self.assertEqual(snapshot(self.queue), self.rev)
+        self.assertFalse(any((self.workspace / "worktrees").iterdir()))
+
+    def test_rebase_changes_commit_not_patch_id(self):
+        before = inventory(self.queue, self.rev, "6.12")[0]
+        data = self.patch.replace(b"Subject: [PATCH] fix value", b"Subject: [PATCH v2] fix value")
+        (self.queue / "queue-6.12/fix.patch").write_bytes(data)
+        git(self.queue, "commit", "-am", "refresh mail headers")
+        after = inventory(self.queue, snapshot(self.queue), "6.12")[0]
+        self.assertEqual(before["patch_id"], after["patch_id"])
+        self.assertNotEqual(before["raw_hash"], after["raw_hash"])
+
+    def test_changed_patch_gets_new_identity(self):
+        before = inventory(self.queue, self.rev, "6.12")[0]
+        (self.queue / "queue-6.12/fix.patch").write_bytes(
+            self.patch.replace(b"+int value = 1;", b"+int value = 2;")
+        )
+        git(self.queue, "commit", "-am", "change fix")
+        after = inventory(self.queue, snapshot(self.queue), "6.12")[0]
+        self.assertNotEqual(before["patch_id"], after["patch_id"])
+
+    def test_conflict_does_not_replace_inventory(self):
+        state = State(self.workspace)
+        state.activate(self.prepared())
+        (self.queue / "queue-6.12/fix.patch").write_bytes(
+            self.patch.replace(b"-int value = 0;", b"-int value = 999;")
+        )
+        git(self.queue, "commit", "-am", "bad patch")
+        rev = snapshot(self.queue)
+        with self.assertRaises(ReviewError):
+            prepare(
+                self.queue, rev, "6.12", inventory(self.queue, rev, "6.12"), self.cfg, self.repo
+            )
+        self.assertEqual(state.counts()["active"], 1)
+        self.assertFalse(any((self.workspace / "worktrees").iterdir()))
+
+    def test_retire_and_reappear_keeps_history(self):
+        state = State(self.workspace)
+        prepared = self.prepared()
+        state.activate(prepared)
+        state.activate({"id": "empty", "series": "6.12", "queue_revision": "new", "cases": []})
+        self.assertEqual(state.counts()["active"], 0)
+        self.assertEqual(state.counts()["archived_occurrences"], 1)
+        state.activate(prepared)
+        self.assertEqual(state.counts()["active"], 1)
+
+    def test_missing_patch_and_missing_series(self):
+        (self.queue / "queue-6.12/series").write_text("absent.patch\n")
+        git(self.queue, "commit", "-am", "missing patch")
+        with self.assertRaises(ReviewError):
+            inventory(self.queue, snapshot(self.queue), "6.12")
+        self.assertEqual(inventory(self.queue, self.rev, "9.99"), [])
+        (self.queue / "queue-6.12/series").unlink()
+        git(self.queue, "commit", "-am", "missing series")
+        with self.assertRaises(ReviewError):
+            inventory(self.queue, snapshot(self.queue), "6.12")
+
+    def test_dirty_checkout_rejected(self):
+        (self.queue / "untracked").touch()
+        with self.assertRaises(ReviewError):
+            snapshot(self.queue)
+
+    def test_file_lines_and_parent_are_available(self):
+        tool = GitTools(self.repo)
+        file = tool.call(
+            "inspect_git", {"operation": "file", "revision": self.base, "path": "sample.c"}
+        )
+        self.assertEqual(file["output"], "1: \n2: int value = 0;")
+        commit = tool.call(
+            "inspect_git",
+            {"operation": "commit", "revision": git_text(self.source, "rev-parse", "HEAD")},
+        )
+        self.assertIn("parents " + self.base, commit["output"])
+        with self.assertRaises(ReviewError):
+            tool.call(
+                "inspect_git", {"operation": "file", "revision": "--help", "path": "/etc/passwd"}
+            )
+        with self.assertRaises(ReviewError):
+            tool.call(
+                "inspect_git", {"operation": "file", "revision": self.base, "path": "../secret"}
+            )
+
+    def test_order_is_respected(self):
+        (self.source / "sample.c").write_text("\nint value = 2;\n")
+        git(self.source, "commit", "-am", "second fix")
+        second = git(self.source, "format-patch", "-1", "--stdout").stdout
+        git(self.repo, "fetch", str(self.source), "master")
+        (self.queue / "queue-6.12/second.patch").write_bytes(second)
+        (self.queue / "queue-6.12/series").write_text("fix.patch\nsecond.patch\n")
+        git(self.queue, "add", ".")
+        git(self.queue, "commit", "-m", "two patches")
+        self.rev = snapshot(self.queue)
+        result = self.prepared()
+        self.assertEqual(result["cases"][1]["parent"], result["cases"][0]["commit"])
+        self.assertIn("value = 2", git_text(self.repo, "show", result["tip"] + ":sample.c"))
+
+    def test_search_pages_preserve_all_matches_and_support_regex(self):
+        (self.source / "large.c").write_text(
+            "".join(f"int marker_{i} = {i};\n" for i in range(2000))
+        )
+        git(self.source, "add", "large.c")
+        git(self.source, "commit", "-m", "large searchable source")
+        rev = git_text(self.source, "rev-parse", "HEAD")
+        tool = GitTools(self.source)
+        args = dict(operation="search", revision=rev, query="marker_[0-9]+", regex=True)
+        output, offset = "", 0
+        while True:
+            page = tool.call("inspect_git", {**args, "offset": offset})
+            output += page["output"]
+            if page["next_offset"] is None:
+                break
+            self.assertGreater(page["next_offset"], offset)
+            offset = page["next_offset"]
+        self.assertEqual(len(output.splitlines()), 2000)
+        self.assertIn("marker_1999", output)
+        literal = tool.call("inspect_git", {**args, "regex": False})
+        self.assertEqual(literal["output"], "")
+        history = tool.call(
+            "inspect_git", dict(operation="history", revision=rev, query="marker_1999")
+        )
+        self.assertIn(rev, history["output"])
+        with self.assertRaises(ReviewError):
+            tool.call("inspect_git", {**args, "offset": -1})
+
+    def test_unchanged_preparation_reuses_snapshot(self):
+        first = self.prepared()
+        # A second preparation must not create another worktree.
+        with patch("queue_review.queue.tempfile.TemporaryDirectory") as directory:
+            second = self.prepared()
+            directory.assert_not_called()
+        self.assertEqual(first, second)
+
+    def test_empty_patch_uses_exact_content_identity(self):
+        path = self.queue / "queue-6.12/fix.patch"
+        path.write_text("Subject: empty message\n\nNo diff\n")
+        git(self.queue, "commit", "-am", "empty patch")
+        first = inventory(self.queue, snapshot(self.queue), "6.12")[0]
+        self.assertTrue(first["patch_id"].startswith("raw-"))
+        path.write_text("Subject: different empty message\n\nNo diff\n")
+        git(self.queue, "commit", "-am", "different empty patch")
+        second = inventory(self.queue, snapshot(self.queue), "6.12")[0]
+        self.assertNotEqual(first["patch_id"], second["patch_id"])
+
+    def test_refresh_never_discards_divergent_local_commits(self):
+        remote = self.root / "remote"
+        git(self.root, "clone", str(self.queue), str(remote))
+        git(self.queue, "remote", "add", "origin", str(remote))
+        git(self.queue, "fetch", "origin")
+        git(self.queue, "branch", "--set-upstream-to=origin/master")
+        (self.queue / "local").write_text("local work")
+        git(self.queue, "add", ".")
+        git(self.queue, "commit", "-m", "local feature")
+        local = snapshot(self.queue)
+        (remote / "remote").write_text("queue updated")
+        git(remote, "add", ".")
+        git(remote, "commit", "-m", "upstream update")
+        with self.assertRaisesRegex(ReviewError, "does not fast-forward"):
+            snapshot(self.queue, refresh=True)
+        self.assertEqual(snapshot(self.queue), local)
-- 
2.55.0

