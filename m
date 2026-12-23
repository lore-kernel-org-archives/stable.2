Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.165.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798055582;
	b=cAyNPbNayIazTTebP62PQS8SoXKLE3J65CwKnz+AuSfIcAgqIjPbfAOmIvuUhp6Jzhzq
	 Tzi+f6soJRtvNVqZFR2nWHA29HB765urXSRL3em/SDIGAo0VRIdqVogtDaf0h6mAnECnS
	 I/fZvoMNYNwR0HPK/HIheqIcC8XibHTTTGaAcjZ0v+ChXTEa3DxU4b3cpSgJixbblHYDN
	 zbvQmtXhGQ/P73AuIbLrksxLZKRNYmiD8U7WH9J4ARjut2zV7qzsHMg2IP5FVfRe4oZWY
	 OwuYpjd79Utc3+el4Rhd7+su6uJMWk6n227Ik0n36BVS6b2iwGYDPqVKZU8J+DE8fYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798055582;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Proofpoint-Reinject:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc;
	bh=U8kJKG1lnJunCb0DMTwl1hbNQKhGu30rtGjV/SCiBso=;
	b=o7G1bAGqsO8tJiri7WLqdFz+/kb8Zev4AGKtIEr2FLwDaXM1RK5oKegtEbAxC5segL89
	 y8soZU6jDudPPGi9NLCCvDKO5Q5igmSRNOwCrJLzvr75uqY8woPBIIaK4CTs1k/kJJnrh
	 phhPre23rL0JQAR/ZntOkC37Rw3ZGTl9AU0+i3W/b4Whp4mpRWE6EEhTeCvqglHSwu3rA
	 NLx8ra9ASZX4OovzC8wxbWUDZdXSQDIUzk8SgOg1PZ6sfXp7ICrI506Z5S3FDfDK5db62
	 qATD27RNy65ZYnlnm8cQ1t6PJ2+BLen7ve4q3jgcASNVTL1g92QdjgOPBi3QXKUj0zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=lY9qQiLX;
	arc=none smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 752AF606A31A
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 19:53:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 752AF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=lY9qQiLX
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNC0Apu675095;
	Wed, 23 Dec 2026 19:52:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=corp-2026-11-19; bh=U8kJK
	G1lnJunCb0DMTwl1hbNQKhGu30rtGjV/SCiBso=; b=lY9qQiLXGl6vz4hP/sVja
	x05YQ/GivqWp1Zpxy74m1OAlCwsbaOCF5fGO5Z4/Yu7tOURXX36wGVGS853lRqwk
	hAtBwGWHA+53ubsY9xe6n7jL6fgrmbw8J6WIOZVc0ZleaXG09rjIICsBYlE19MMy
	3L7pkWAvFx4CcjMkJxBOFCi2yYn7+5W02H5649a+wHIk7XDxXW3OUNBjdUUrtn6x
	o+CvrKZK139PGgWD0icbMwffhgZFPkQz4kL4o/+Oi9P8UnU+OMQS2ZNYby/Q0urY
	xhui6HtktqnLIjkWoxEUTnzpa86O6U387Qkviel8MFtn/d4IIDVC4HMFeoP7bzHi
	A==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jnkd15hbs-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Wed, 23 Dec 2026 19:52:58 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNJO6ws150204;
	Wed, 23 Dec 2026 19:52:57 GMT
Received: from ca-dev112.us.oracle.com (ca-dev112.us.oracle.com [10.129.136.47])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id 4jrk7f32gv-5;
	Wed, 23 Dec 2026 19:52:57 +0000 (GMT)
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
To: stable@vger.kernel.org, gregkh@linuxfoundation.org, sashal@kernel.org
Cc: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Subject: [RFC stable-queue 04/16] scripts: ai-review: retain review history across queue updates
Date: Wed, 23 Dec 2026 11:52:31 -0800
Message-ID: <20261223195246.860138-5-harshit.m.mogalapalli@oracle.com>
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
X-Proofpoint-GUID: RTSnMzLh6bAVTkKnhcxNoDqK98huHYb6
X-Proofpoint-ORIG-GUID: RTSnMzLh6bAVTkKnhcxNoDqK98huHYb6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA3NyBTYWx0ZWRfX1N8lER8h2LOe
 3pmhjl9/6OXjsDH0SPD+x05ARejUyW3bL2HRcb+d/QDMjIcfWdLdlaBfCNOe0aRcMZwyx5FxLAj
 XM3rDNxJr9U7eEfD/KybK2JcXY8gCdFQRJ8m8XE3Kb/mGNdnFV/F
X-Authority-Analysis: v=2.4 cv=ILiXmQvG c=1 sm=1 tr=0 ts=6b2c269a cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=EIcjfB9IiI4px24ztqRk:22 a=yPCof4ZbAAAA:8 a=RLfBMg86HgtdCCLP_GQA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA3NyBTYWx0ZWRfXxO1EtVUG2D9/
 MJoyEiaMgL0bGdZxdWbUVQDJgGtIWOZYteppPOWZ04c2zcfP2yDri7RZw2niKRN3R9e+URH0Vuj
 AcZlLZ/nMJKL8GyvAEKYAnbBqoq9mVBk1fC+8R4R2lB04/PWZKHkfWS2xEfLCX/MLksnS1308zK
 eoGl1IKRc6UuKABy+p6azzpA0hrTUTKAw1DyRIQEGwnpzkijfQcqYk7qBbSmUmapMOrLoyC5w7w
 SMBetW4jJHLVA/MXd0vUE82zwc2JEK236xciZ8L9BdgS9kxs6g/8ElKNlwjOPZOcD0wq3OODhd/
 PHni/7lsikAvmamVkVqKnbC4dvNsqWuy5P25fEJu1nLhZAULv1me6wP7w5dxIy5HuXdCFybYe3z
 f9HOrq7lzGH+VfYtXDXjIcq3xw416f9batuJ8MRTYbC8/QhWRjT2B9J4APMBNeXZBi/BIim2W50
 p7pDPWoLXTc1QPIlpMg==

Patches can leave the queue and reappear later. Track queue snapshots
and review attempts in SQLite so refreshing the active patch list
preserves earlier reviews.

Check saved results before reusing them and lock the workspace to
prevent concurrent runs from updating it at the same time.

Assisted-by: Codex:gpt-6.1-sol
Signed-off-by: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
---
 scripts/ai-review/queue_review/state.py | 187 ++++++++++++++++++++++++
 scripts/ai-review/tests/test_state.py   |  30 ++++
 2 files changed, 217 insertions(+)
 create mode 100644 scripts/ai-review/queue_review/state.py
 create mode 100644 scripts/ai-review/tests/test_state.py

diff --git a/scripts/ai-review/queue_review/state.py b/scripts/ai-review/queue_review/state.py
new file mode 100644
index 000000000000..aa597b36e67a
--- /dev/null
+++ b/scripts/ai-review/queue_review/state.py
@@ -0,0 +1,187 @@
+# SPDX-License-Identifier: GPL-2.0-only
+# Copyright (c) 2026 Oracle and/or its affiliates.
+from __future__ import annotations
+
+import fcntl
+import json
+import sqlite3
+import time
+from contextlib import contextmanager
+from pathlib import Path
+
+from .common import ReviewError, digest
+
+
+@contextmanager
+def workspace_lock(root):
+    root.mkdir(parents=True, exist_ok=True)
+    with (root / "run.lock").open("a") as handle:
+        try:
+            fcntl.flock(handle, fcntl.LOCK_EX | fcntl.LOCK_NB)
+        except BlockingIOError as exc:
+            raise ReviewError("another review invocation owns this workspace") from exc
+        yield
+
+
+class State:
+    def __init__(self, root, readonly=False):
+        self.path = Path(root) / "reviews.sqlite3"
+        self.readonly = readonly
+        with self.connect() as db:
+            version = db.execute("PRAGMA user_version").fetchone()[0]
+            if version not in (0, 1):
+                raise ReviewError(f"unsupported state schema version {version}")
+            if readonly:
+                if version != 1:
+                    raise ReviewError("review state is not initialized")
+                return
+            db.executescript("""
+                PRAGMA journal_mode=WAL;
+                CREATE TABLE IF NOT EXISTS snapshots (
+                    id TEXT PRIMARY KEY, series TEXT NOT NULL, revision TEXT NOT NULL,
+                    active INTEGER NOT NULL, created REAL NOT NULL);
+                CREATE INDEX IF NOT EXISTS active_series ON snapshots(series, active);
+                CREATE UNIQUE INDEX IF NOT EXISTS one_active_snapshot ON snapshots(series) WHERE active=1;
+                CREATE TABLE IF NOT EXISTS occurrences (
+                    snapshot TEXT NOT NULL, position INTEGER NOT NULL,
+                    series TEXT NOT NULL, patch_id TEXT NOT NULL, data TEXT NOT NULL,
+                    PRIMARY KEY(snapshot, position));
+                CREATE TABLE IF NOT EXISTS attempts (
+                    id TEXT PRIMARY KEY, cache_key TEXT NOT NULL, series TEXT NOT NULL,
+                    patch_id TEXT NOT NULL, stage TEXT NOT NULL, status TEXT NOT NULL,
+                    verdict TEXT, artifact TEXT NOT NULL, created REAL NOT NULL);
+                CREATE INDEX IF NOT EXISTS result_cache ON attempts(cache_key, status, created);
+                PRAGMA user_version=1;
+            """)
+
+    @contextmanager
+    def connect(self):
+        uri = self.path.as_uri() + "?mode=ro" if self.readonly else str(self.path)
+        db = sqlite3.connect(uri, timeout=30, uri=self.readonly)
+        db.row_factory = sqlite3.Row
+        try:
+            with db:
+                yield db
+        finally:
+            db.close()
+
+    def recover(self):
+        # Called only while holding the exclusive workspace lock.
+        with self.connect() as db:
+            db.execute("UPDATE attempts SET status='interrupted' WHERE status='running'")
+
+    def activate(self, snapshot):
+        """Atomically replace active inventory; old occurrences and reviews remain."""
+        with self.connect() as db:
+            db.execute("UPDATE snapshots SET active=0 WHERE series=?", (snapshot["series"],))
+            db.execute(
+                "INSERT INTO snapshots VALUES (?, ?, ?, 1, ?) "
+                "ON CONFLICT(id) DO UPDATE SET active=1",
+                (snapshot["id"], snapshot["series"], snapshot["queue_revision"], time.time()),
+            )
+            for case in snapshot["cases"]:
+                db.execute(
+                    "INSERT OR REPLACE INTO occurrences VALUES (?, ?, ?, ?, ?)",
+                    (
+                        snapshot["id"],
+                        case["position"],
+                        case["series"],
+                        case["patch_id"],
+                        json.dumps(
+                            {key: case[key] for key in ("name", "raw_hash")}, sort_keys=True
+                        ),
+                    ),
+                )
+
+    def start(self, attempt, key, case, stage, artifact):
+        with self.connect() as db:
+            db.execute(
+                "INSERT INTO attempts VALUES (?, ?, ?, ?, ?, ?, NULL, ?, ?)",
+                (
+                    attempt,
+                    key,
+                    case["series"],
+                    case["patch_id"],
+                    stage,
+                    "running",
+                    str(artifact),
+                    time.time(),
+                ),
+            )
+
+    def finish(self, attempt, status, verdict=None):
+        with self.connect() as db:
+            db.execute(
+                "UPDATE attempts SET status=?, verdict=? WHERE id=?", (status, verdict, attempt)
+            )
+
+    def cached(self, key, retry_bail=False):
+        with self.connect() as db:
+            row = db.execute(
+                "SELECT * FROM attempts WHERE cache_key=? AND status='complete' "
+                "ORDER BY created DESC LIMIT 1",
+                (key,),
+            ).fetchone()
+        if not row or (retry_bail and row["verdict"].upper() == "BAIL"):
+            return None
+        root = Path(row["artifact"])
+        try:
+            result = json.loads((root / "result.json").read_text())
+            payload = {name: result[name] for name in ("verdict", "report", "draft_reply")}
+            if (
+                result["cache_key"] != key
+                or result["verdict"] != row["verdict"]
+                or result["result_digest"] != digest(payload)
+                or (root / "report.md").read_text() != result["report"] + "\n"
+            ):
+                return None
+            if (
+                result["draft_reply"]
+                and (root / "draft-reply.txt").read_text() != result["draft_reply"] + "\n"
+            ):
+                return None
+            if not all(
+                name in result["case"]
+                for name in ("parent_tree", "result_tree", "final_tree", "raw_hash", "snapshot")
+            ):
+                return None
+            return result
+        except (OSError, ValueError, KeyError, TypeError):
+            return None
+
+    def history(self, limit=50):
+        """Compact archive index; evidence stays in immutable artifact files."""
+        with self.connect() as db:
+            return {
+                "snapshots": [
+                    dict(row)
+                    for row in db.execute(
+                        "SELECT s.*, COUNT(o.position) patches FROM snapshots s LEFT JOIN occurrences o "
+                        "ON o.snapshot=s.id GROUP BY s.id ORDER BY s.created DESC LIMIT ?",
+                        (limit,),
+                    )
+                ],
+                "attempts": [
+                    dict(row)
+                    for row in db.execute(
+                        "SELECT * FROM attempts ORDER BY created DESC LIMIT ?", (limit,)
+                    )
+                ],
+            }
+
+    def counts(self):
+        with self.connect() as db:
+            return {
+                "active": db.execute(
+                    "SELECT COUNT(*) FROM occurrences o JOIN snapshots s "
+                    "ON o.snapshot=s.id WHERE s.active=1"
+                ).fetchone()[0],
+                "archived_occurrences": db.execute(
+                    "SELECT COUNT(*) FROM occurrences o JOIN snapshots s "
+                    "ON o.snapshot=s.id WHERE s.active=0"
+                ).fetchone()[0],
+                "attempts": {
+                    row["status"]: row["n"]
+                    for row in db.execute("SELECT status, COUNT(*) n FROM attempts GROUP BY status")
+                },
+            }
diff --git a/scripts/ai-review/tests/test_state.py b/scripts/ai-review/tests/test_state.py
new file mode 100644
index 000000000000..b238adc90d67
--- /dev/null
+++ b/scripts/ai-review/tests/test_state.py
@@ -0,0 +1,30 @@
+# SPDX-License-Identifier: GPL-2.0-only
+# Copyright (c) 2026 Oracle and/or its affiliates.
+import tempfile
+import unittest
+from pathlib import Path
+
+from queue_review.common import ReviewError
+from queue_review.state import State, workspace_lock
+
+
+class StateTests(unittest.TestCase):
+    def setUp(self):
+        self.tmp = tempfile.TemporaryDirectory()
+        self.addCleanup(self.tmp.cleanup)
+        self.root = Path(self.tmp.name)
+        self.state = State(self.root)
+
+    def test_database_connections_close(self):
+        import sqlite3
+
+        with self.state.connect() as database:
+            database.execute("SELECT 1")
+        with self.assertRaises(sqlite3.ProgrammingError):
+            database.execute("SELECT 1")
+
+    def test_workspace_lock_excludes_another_owner(self):
+        with workspace_lock(self.root):
+            with self.assertRaises(ReviewError):
+                with workspace_lock(self.root):
+                    pass
-- 
2.55.0

