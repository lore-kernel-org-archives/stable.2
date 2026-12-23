Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.177.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798055593;
	b=CJg/yB6zWpRf9cid/M4GYMSZxYUpCyvTKuOHU7dAgCKs6D6AaxsnJUc1536QNXW9V6Vr
	 WRkl4O1J6vcEzac9cDXpwZwGwxs/lkbBsDkwmZ+rbwf/+5ckEEPD93m9FpdJVC4avVMeH
	 +0VOuVRxfCK43Z3ttfhqI6Jo2/QfSM95ArjQz1UgVfAZebkkYCM1xT/x+3Tzkm/RKnXOi
	 eoQpb61RAmr7LOvouIqEajX+D/0b6qW1QgFD1ZcDCp7YfgX7T4hQf3yUxKdJf+41QYhid
	 RhOlzuEEg+aV9VIMMZxpRdVxuNEF5LpMhZY9LrG9m5oG9XtttWooT11zrlqxzSnF6/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798055593;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Proofpoint-Reinject:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID;
	bh=GKbKbClZ4VEVkZB11N8DGaHaRcBnMPehUgbw4NRTdoI=;
	b=Rs7HHl5ETztXIJ9Pkrzs7Flo0p0D1+Aelllt3SgC3Ei2YYENDaNrGWuzHlMNZC81HUOD
	 WZtLfk5e4wND58aY9DFer9OdYymt/qob9AVtHHPH36ByK5eGbSPa0S84x0gkGgRwhgFgW
	 lmIr2/fc9vcmiF80g5GGt1uQY7rHFEB98KqOL6hpEyEgtQ8IfgGE9FCUHZKxi3Ua9Vf+z
	 unZ+eZ/JX4giZGsM24/xJr3Z5yyBw/q7AD7OKgVsuR3q1vqBGKhSdzQ05Z+PbGHJeCQ3P
	 ezVQRwlXWfCue2mzagJLdXDZRXfDAQQrD5rSkiIPtqHALJg2CHVRLm0vbU9LL5CGzTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=sXUTvoOp;
	arc=none smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3973606A334
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 19:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3973606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=sXUTvoOp
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNC0Awr3961012;
	Wed, 23 Dec 2026 19:53:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=corp-2026-11-19; bh=GKbKb
	ClZ4VEVkZB11N8DGaHaRcBnMPehUgbw4NRTdoI=; b=sXUTvoOpmjaqoPrRK3xQU
	weCsG+Qroabi0h4zeO7EQgRhWGOhoiZ6qnyPfZajP3dAeN/SM6yVsxB9lgro+Fei
	KOBy+odYDyjvKcv5Q1pO4M+DjHECioCZdsW94wR1G1e5ERU43xq0Z+iuPyGYj8Gc
	jF7ytreczM6ug/n8cZ4dCmAKnR35PalmGHGlPWuS9cYd/NetVd8XQV/ZjaSd62p2
	h7WkWxdow/40LkB43Zwr47r+34fc7iGhVFb7MARIWpyCMNQwcYwCMCe6i5NgcCSc
	I0t/PGFFDan1UHNb9HxalMubtwayWA/suTNTMfSry/jybjM1A9kLUh7KsnMnTy+Q
	Q==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jnkddnfut-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Wed, 23 Dec 2026 19:53:08 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNJO5XY150090;
	Wed, 23 Dec 2026 19:53:07 GMT
Received: from ca-dev112.us.oracle.com (ca-dev112.us.oracle.com [10.129.136.47])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id 4jrk7f32gv-12;
	Wed, 23 Dec 2026 19:53:07 +0000 (GMT)
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
To: stable@vger.kernel.org, gregkh@linuxfoundation.org, sashal@kernel.org
Cc: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Subject: [RFC stable-queue 11/16] scripts: ai-review: document how to run and resume reviews
Date: Wed, 23 Dec 2026 11:52:38 -0800
Message-ID: <20261223195246.860138-12-harshit.m.mogalapalli@oracle.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA3NyBTYWx0ZWRfX1dutkwG5e1wn
 vg7OSJtlKWI6ek1FZtTuVG1deryk7+qQZ4+Tx4iblyqq3ZI2/WRzAp3PRPuqw3BqzgVQ/GT69rG
 voGrTfXqmoeyPij2F9hTA4UMETLtXA/sSzrn+BV41WG33LcC+7wX
X-Proofpoint-GUID: 29XOTRJNY4tyCkBlYTajN7aJLhaOq3n1
X-Authority-Analysis: v=2.4 cv=XqVvqlF9 c=1 sm=1 tr=0 ts=6b2c26a4 cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=3I1J8UUJPc9JN9BFgKH3:22 a=LG5T7v2SAAAA:8 a=JI1JYfJhAAAA:8 a=lttwdoMQAAAA:8
 a=yPCof4ZbAAAA:8 a=6EuW3sXyL1YHlYVjeTgA:9 a=dooCaz2pC6urxjHRPqlL:22
 a=jOpe5vr1e9WYMlR5yvPs:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA3NyBTYWx0ZWRfX/VzFICwC2fGy
 lM3uR+bSbavvqE22FOoWxXUCPo9PkaAuiOm/FBw3pQEJPgqE0WwivqxW9YBqNKO0y5ENwLUm5nX
 j7GI/OdcdFx2cRPdKpVLhjQVfi7GiyqGxnBYLHsRMxFv55hQGjVEBpH9a2xcTCjid/khAVyNySV
 9LR8pVuH64iBjFf7bSyJuNZa15geSE96av6n4wgoVBVg31nms0fBE45ezs4ccyogLktL6y6QTDl
 OOj1VquBz0JMNpTbyhYJmTt4aPuNZ4Ltlxl4I/yTxqetuSlJY/3yhBMIU5LzTLWv6aSq/2Byl6l
 zu7l+ZjbRfhqGw5BZ2l85egn7HlFTUV4rYNu9pCbAzMC8gA+J1YiVQsZprjzmyxzL4Fn4iS9ggn
 d5Uwx9qpcCUcBib94cdqaIT+aSro5WLQDnRUOZ9AvpixaXvk8T8OKwd1NnZGyBZx9XJwWykxKVZ
 9h5hTVrokzXyOhN/9OA==
X-Proofpoint-ORIG-GUID: 29XOTRJNY4tyCkBlYTajN7aJLhaOq3n1

Walk through configuring providers, preparing kernel trees and
running reviews. Explain which findings need a second look, when
saved results can be reused and where to find the reports.

Include examples for scheduling reviews and checking the setup.

Assisted-by: Codex:gpt-6.1-sol
Signed-off-by: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
---
 scripts/ai-review/README.md | 282 ++++++++++++++++++++++++++++++++++++
 1 file changed, 282 insertions(+)
 create mode 100644 scripts/ai-review/README.md

diff --git a/scripts/ai-review/README.md b/scripts/ai-review/README.md
new file mode 100644
index 000000000000..c9c135ae369f
--- /dev/null
+++ b/scripts/ai-review/README.md
@@ -0,0 +1,282 @@
+# Stable queue AI review
+
+Review **every patch** listed in selected `queue-X.Y/series` files using direct
+OpenAI, Anthropic, or Gemini APIs. There is no subsystem, language, or
+compiled-path filter. The implementation is Python and uses the standard
+library only: no Codex executable, provider SDK, account subscription, or
+external database service is required.
+
+The runner prepares complete queues, checks backport correctness, re-audits
+suspected problems, and independently verifies failed re-audits before writing
+maintainer reply drafts. It never sends mail or changes posted patches.
+AI results are evidence for human review, not a substitute for testing.
+
+## Requirements and first run
+
+Use Python **3.11 or newer**, Git **2.45 or newer** (for `--no-lazy-fetch`),
+and a Linux filesystem supporting `flock`.
+Kernel history, prepared worktrees, and retained reports can require substantial
+disk space. Keep the workspace on a local filesystem; network filesystems may
+not provide SQLite WAL and locking semantics.
+
+From the stable-queue checkout:
+
+```sh
+mkdir -p "$HOME/.config/stable-queue-review"
+cp scripts/ai-review/config.example.toml "$HOME/.config/stable-queue-review/config.toml"
+python3 scripts/ai-review/run_review.py run \
+  --config "$HOME/.config/stable-queue-review/config.toml" --dry-run
+```
+
+Edit the copied configuration to select actual model IDs available to your API
+account. The example selects the stable series active at the time of submission.
+Any stage can use any of the three providers, including the same provider and
+model for all stages. Models and reasoning capabilities are provider-specific;
+unsupported settings fail visibly rather than silently falling back.
+
+Set the configured API-key environment variables through your normal secret
+management. The defaults are `OPENAI_API_KEY`, `ANTHROPIC_API_KEY`, and
+`GEMINI_API_KEY`. Never put key values in TOML, Git, or command-line arguments.
+Keys are not required for inventory, preparation, status, reports, or cached
+reviews. Real model calls send patch information and inspected source evidence
+to the selected provider.
+
+```sh
+# First validate queue application without calling any model.
+python3 scripts/ai-review/run_review.py run \
+  --config "$HOME/.config/stable-queue-review/config.toml" --prepare-only
+
+# Review all patches in all configured series; repeat to resume.
+python3 scripts/ai-review/run_review.py run \
+  --config "$HOME/.config/stable-queue-review/config.toml"
+
+# Restrict an invocation explicitly, or stop after one review phase.
+python3 scripts/ai-review/run_review.py run \
+  --config "$HOME/.config/stable-queue-review/config.toml" \
+  --series 6.12 --through correctness
+```
+
+The default workspace is `$XDG_STATE_HOME/stable-queue-review`, falling back to
+`~/.local/state/stable-queue-review`. Set `workspace` to an absolute directory
+outside the stable-queue checkout to change it. Configured relative paths are
+resolved against the invoking working directory; absolute paths are preferable
+for scheduled execution. No runtime artifacts are written inside the checkout.
+
+## Queue preparation
+
+The default queue source is the checkout containing this script. `--queue`
+selects another checkout. Normal runs require it to be clean, including
+untracked files, and pin its current commit. Dry-run reads committed HEAD,
+ignores uncommitted edits, and does not fetch, write, apply patches, or call APIs.
+
+`--refresh` explicitly fetches `origin` and fast-forwards to the branch's
+configured upstream. Divergence stops the run without discarding local commits.
+While maintaining these scripts on a local feature branch, update or rebase
+that branch yourself and run without `--refresh`. Do not update the checkout
+concurrently with a review invocation.
+
+The runner creates a full bare `kernel.git` in the workspace. It fetches each
+selected `linux-X.Y.y` branch and canonical upstream history, then applies every
+series entry in order in a detached worktree. `[base]` allows explicit existing
+kernel revisions for reproducing a historical queue. `kernel_url` can point to
+a local mirror; `upstream_url = ""` disables the upstream fetch when the
+required objects are already present. Missing upstream evidence produces BAIL.
+
+With upstream fetching enabled, preparation checks the upstream IDs and
+`(cherry picked from commit ...)` trailers across all selected queues. It
+requests missing commits from `kernel_url` in one negotiated fetch and pins
+them under `refs/ai-review/evidence/` for retries. If the server declines the
+request, the runner warns and continues with local evidence.
+
+Review tools never fetch on demand. A missing object in a partial clone could
+otherwise cause each worker to download overlapping kernel history. Existing
+partial clones can still download files during the base checkout. For complete
+file history, use a full clone for new workspaces. Preserve the original
+repository and its snapshot refs when migrating existing reviews.
+
+The entire queue must apply. Conflicts are reported without fuzzy repair,
+three-way merges, or skipping entries; that series receives no AI reviews.
+Other successfully prepared series can continue. Previous active records are
+retained for a series whose preparation failed. A missing queue directory or
+an empty series is a successful empty inventory; an existing directory without
+its series file is an error.
+
+Prepared snapshots have retained Git refs and JSON manifests. Identical queue
+and base snapshots reuse preparation. Worktrees are removed after preparation;
+pinned commits remain available for historical evidence. A machine crash may
+leave an unused worktree under `worktrees/`; inspect it and use Git's worktree
+commands to remove it when no run is active.
+
+## Review stages
+
+1. **Correctness:** compare each applied backport with its upstream change and
+   inspect the completed queue. All queue entries are included, including docs
+   and patches without resolved upstream provenance; insufficient evidence is
+   BAIL, not an implicit skip.
+2. **Re-audit:** independently verify correctness FAIL and BAIL results with deep
+   root-cause and impact analysis, excluding exploitability scoring and
+   reproducer design. A correctness PASS stops. A re-audit BAIL remains
+   unresolved and can be retried explicitly.
+3. **Report reviewer:** after re-audits finish, run the bundled
+   `reaudit-report-reviewer` instructions for final re-audit FAIL cases only.
+
+Correctness and re-audit return PASS, FAIL, or BAIL. FAIL describes a verified
+backport defect remaining in the completed queue. Reports separately identify
+intermediate defects repaired by later queued patches. Reviewer classifications
+are `confirmed-incomplete`, `confirmed-wrong-adaptation`,
+`confirmed-pre-existing-downstream`, `confirmed-inherited-upstream`,
+`needs-maintainer-confirmation`, `bail`, and `no-confirmed-defect`.
+
+Only confirmed or explicitly qualified maintainer-confirmation findings can
+have reply drafts. Reports and drafts distinguish backport defects from
+pre-existing downstream and inherited upstream issues. Drafts use compact,
+verified source comparisons and explain prerequisite behavior and later fixes
+beside the relevant finding. The earlier FAIL remains visible even when the
+final reviewer disproves it. Without a posted stable-review message, the draft
+is unthreaded; no recipients or sender identity are invented.
+
+The bundled skills are full copies of the installed review skills, including
+all Markdown references. `skills/source-manifest.json` records their source
+and SHA-256 hashes. `skills/runner-adapter.md` translates their execution
+examples to this runner and takes precedence for tool use, JSON output, and
+completed-queue verdict scope. Reports retain isolated-commit defects and
+later repairs separately, complete semantic mapping and causality tables,
+and evidence-backed security assessments and unexecuted validation plans.
+
+Models receive a read-only `inspect_git` tool for commit metadata, source,
+diffs, literal/regex searches, history pickaxe queries, blame, and ancestry.
+Non-file output is paginated using `next_offset`; file reads use line ranges.
+Caller and renamed-symbol inspection uses pinned searches and source reads.
+There is no semantic vector index, automatic call graph, arbitrary shell,
+filesystem-writing, build, or exploit tool. Unresolved equivalence requires
+BAIL. Full skill text does not establish identical model behavior or accuracy;
+structural tests verify prompt inclusion, not real review quality.
+
+## Reuse, retirement, and history
+
+A patch identity is **stable series + `git patch-id --stable`**. Filenames,
+positions, generated commit IDs, and queue revisions are not its identity.
+Empty/unsupported patch-ID output falls back to an exact raw-content hash.
+
+An unchanged identity reuses completed stage results only when its parent,
+result and final-queue trees and exact patch bytes also match. Changes in
+surrounding code or metadata trigger fresh reviews, including when Git's
+whitespace-normalizing patch ID is unchanged. An identical source snapshot
+can reuse an earlier report; the report retains its original commit pins
+and snapshot rather than rewriting historical evidence.
+
+Results are never shared across stable series. Changed provider/model,
+endpoint, reasoning/budget settings, runner code, tool contract, skill contents,
+or preceding-stage evidence invalidate the affected stage's cache. Credential
+rotation and worker-count changes do not. Missing or damaged report artifacts
+are not reusable. Results from the old Codex workflow are not imported.
+
+```sh
+# Deliberately reassess all patches, including unchanged identities.
+python3 scripts/ai-review/run_review.py run --config /path/to/config.toml --force
+
+# Reassess only the final reviewer; normal prerequisite stages still run/resume.
+python3 scripts/ai-review/run_review.py run --config /path/to/config.toml \
+  --force-stage reviewer
+
+# Reassess completed BAIL results explicitly; correctness BAIL already advances to re-audit.
+python3 scripts/ai-review/run_review.py run --config /path/to/config.toml --retry-bail
+
+python3 scripts/ai-review/run_review.py status --config /path/to/config.toml --history
+python3 scripts/ai-review/run_review.py report --config /path/to/config.toml
+```
+
+`report` renders the latest saved run, with links to reply draft files and the
+draft bodies under **Reply drafts**. It reads saved reviewer results, so existing
+runs also show their drafts without new API calls. Missing or damaged reviewer
+artifacts are marked unavailable. A run covering several series includes their
+drafts together; separate runs keep separate summaries in `runs/<run>/`.
+
+SQLite is included with Python. It stores compact occurrence metadata, stage
+attempts, and report references with atomic transactions; transcripts live in
+files. Concurrent workers use separate short-lived connections. One workspace
+lock prevents overlapping invocations from starting duplicate work.
+
+When a patch leaves a successfully prepared queue, its occurrence leaves the
+active inventory. Its review records, snapshots, and evidence remain archived.
+If the patch returns unchanged to the same series, those results remain
+reusable. Unselected series retain their previous inventory. There is no
+automatic history deletion or destructive database trimming. `status --history`
+shows the latest 50 snapshots and attempts, including artifact locations.
+
+## Artifacts, limits, and scheduling
+
+The workspace contains:
+
+- `reviews.sqlite3`: indexed metadata and completion state.
+- `snapshots/`: immutable queue/base manifests.
+- `artifacts/<attempt>/`: tool transcript, validated result JSON, Markdown report,
+  and an optional reply draft. Failed attempts have an error record instead.
+- `runs/<run>/summary.{json,md}` and `latest-summary.{json,md}`: batch summaries.
+- `kernel.git` and temporary `worktrees/`: prepared source and retained Git refs.
+
+Completed artifacts are written atomically before the database marks success.
+Interrupted and failed attempts are never cache hits. Resume retains completed
+work. Ctrl+C cancels pending jobs and stops active agents between operations;
+an in-flight network request may take up to its configured timeout to return.
+A crash between an API response and durable completion can repeat that API
+request on resume; exactly-once remote billing cannot be guaranteed.
+
+Each stage has worker, request-size, output-token, tool-round, and accumulated
+reported-token limits. `timeout` is per HTTP request, including retries.
+The accumulated-token limit stops the next request once reached; the final
+request can exceed it. Large evidence is explicitly truncated, never silently
+summarized. Budget exhaustion is an execution error, not PASS or BAIL.
+Transient rate limits and server/network failures retry with bounded backoff.
+Authentication or provider-configuration failure stops further pending jobs
+in that stage. Keys are redacted from saved text. API error bodies and free-form
+error messages are not logged; bounded error code/type/parameter, request ID,
+request size, output-token setting, and fixed diagnostic descriptions are
+included when available. Errors and artifact paths are printed at completion.
+
+The runner prints each completion and a heartbeat while waiting on AI work.
+Exit codes: **0** for completed selected work without unresolved findings,
+**1** for preparation/review errors or unresolved findings, **2** for setup
+errors, **130** for interruption. Prepare-only success does not imply AI review.
+Use `--force` to repeat analysis even when the source and review settings match.
+
+Example cron entry (replace paths and supply keys securely in its environment):
+
+```cron
+17 */6 * * * /path/to/python3.11 /path/to/stable-queue/scripts/ai-review/run_review.py run --config /path/to/config.toml >> /path/to/review.log 2>&1
+```
+
+Do not put credentials in crontab. Add `--refresh` only on a branch that can
+fast-forward to its configured upstream.
+
+## Maintenance and tests
+
+Files have narrow responsibilities: `queue.py` prepares Git snapshots,
+`state.py` owns SQLite, `providers.py` implements the three HTTP protocols,
+`git_tools.py` exposes source inspection, `agent.py` drives one review,
+`workflow.py` schedules stages and renders summaries, and `cli.py` coordinates
+a run. `config.py` validates settings; `common.py` holds small shared helpers.
+There is no plugin discovery, agent framework, or migration service.
+
+Run the dependency-free tests from this directory:
+
+```sh
+python3 -m unittest discover -s tests -v
+```
+
+Tests use temporary Git repositories and mocked HTTP calls. They cover ordered
+application, conflicts, cache reuse and invalidation, retirement and reappearance,
+resume, provider conversation preservation, budgets, errors, redaction, and the
+complete CLI pipeline. They do not call live APIs. Optional developer checks:
+
+```sh
+ruff check .
+ruff format --check .
+```
+
+Provider protocol references:
+[OpenAI Responses function calling](https://developers.openai.com/api/docs/guides/function-calling),
+[Anthropic client tools](https://platform.claude.com/docs/en/agents-and-tools/tool-use/implement-tool-use),
+and [Gemini function calling](https://ai.google.dev/gemini-api/docs/function-calling).
+The bundled review instructions cover semantic equivalence, independent
+re-audit, and evidence-backed maintainer reply drafting.
-- 
2.55.0

