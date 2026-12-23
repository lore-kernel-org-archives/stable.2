Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.165.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798055582;
	b=MZnlC+K0WWuNzkCIfYwt1b5NEIgj0ExQzkDBXkUCmh8LKOA47b8vD5580VnShASfe+92
	 JYcBpW+ZLOb7H6zzzxlo+UpDcj3soJnRX7rk2Y2FHsbjV4I09XxMwQMWubffkT7nLEtvA
	 CBUWupF2dSg2kSgfbL5WPSEOK263/sADPdrUa1eSvVMh5gRDa6z5FrUuCoBF/d56dRzEH
	 xER1mpfCWU6mD9SSPQ0dp1QdxQKKshObL7pZrOf6jCsEWwolc6RRSW3SkBjEzX8D9l93v
	 9tKflhcCtozQnNda6fdVkjqMmhiROBhn+3/0NW1Rb4ccuot8Sj6jfn/kGG5dSyNvY8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798055582;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Reinject:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info;
	bh=UfSpA26Z3JVyNp9z/N+tRx3iRKYmTNX2p2MfyFVfNmY=;
	b=n+SHD0UW9GTUMT5d3VPPlS54PGWw1Ak29Y6ZAirG4BbPtvi++GD5iN+J0FHibsmOdj3Z
	 /GbYuORaL+kwzFYqI9F/gyRwS+BcOmqC9VvyUw3ohb9KuE6fuCQbg3SKzFRdMIqNYEIQi
	 9BFfKSpZsRwlKoOPY+wZkPAkeTj9OEKAFHFaXNiqw84JAa1sxfrLBNdJGYhQ54j+omejS
	 WRAgyaDfTNJm9+IN3ztv2iKB7sCnmx/ykGCzbUdDLBgrrhubKpD1VHMXy3Yhnc29Ah7Lm
	 FVlyORw0KM/nHlQj6yv0Mkq5hz/j+vYlctjNrsjHmHqvIGVhzhyVHxoBye4YZMu8ang==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=rHBmH9mI;
	arc=none smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75325606A31F
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 19:53:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75325606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=rHBmH9mI
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNC10cV2200575;
	Wed, 23 Dec 2026 19:52:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=corp-2026-11-19; bh=UfSpA26Z3JVyNp9z/N+tRx3iRKYmT
	NX2p2MfyFVfNmY=; b=rHBmH9mI+dMZk5NTPQVW9VUkXo1MNzIGbXYLXUPHX3bR1
	ONoqybxv8384fwuP8PGuMSTdSLGOay7/py6vxUScXs4q/0vt9SbLTQwzTMj6PKJq
	LA5BfSg3KSEUKRkMhNXx1Yu2a33cKoHi1A8g2KP1cwNxQ3ir++UDm2iyKFrOx3Xx
	81iXtpb7bye5oIQ7BrTDlIEIaqHcEGYGe6aUcDHaDmJm1WH5FKMSIF5iwkxOPzwj
	9+ALMOF1jPvdB+a1CxJjS/crp5Cigmb1Jgl7q72Ly0Ou1dZGjjHIvfGQ0BX42qPA
	elhOxzWrvFdALM6a7LNhTBcuvknAW4U+bZNiMJR6Q==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jnkd2dkcv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Wed, 23 Dec 2026 19:52:52 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNJO5xE150081;
	Wed, 23 Dec 2026 19:52:52 GMT
Received: from ca-dev112.us.oracle.com (ca-dev112.us.oracle.com [10.129.136.47])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id 4jrk7f32gv-1;
	Wed, 23 Dec 2026 19:52:52 +0000 (GMT)
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
To: stable@vger.kernel.org, gregkh@linuxfoundation.org, sashal@kernel.org
Cc: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Subject: [RFC stable-queue 00/16] stable-queue: add AI-assisted backport review
Date: Wed, 23 Dec 2026 11:52:27 -0800
Message-ID: <20261223195246.860138-1-harshit.m.mogalapalli@oracle.com>
X-Mailer: git-send-email 2.55.0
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
X-Proofpoint-GUID: Vg36tKYjT5mdQm7vNmWy2LGCHt8gQPbW
X-Proofpoint-ORIG-GUID: Vg36tKYjT5mdQm7vNmWy2LGCHt8gQPbW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA3NyBTYWx0ZWRfX38kucdDiJSSW
 UxD8Xm4dDKUlHhUrp9K4ATwHLXWEvwlJf9NbZHPc9MGKV3A40jc9zz0rhJm5+96FOquTMJCM556
 9/y+KL9oVw9l0BY5okp0ea4UjCBTyGIPIz8FNx0FhVM7JeqnAtXAOUCxgokH8/l0jIIMQINA4e+
 SJTs5bXHUN7Rjalr4sNmrCFRuxmTMzAG+MFembgRQedmYJO8MysurxEO0eYVviGAhCLVB42jOZR
 jBoAPTRsFitg2ngcQhAwhWQwxejjKQQE/j56pqRa/49O4tO3ALO6xQrhvhb0JXMuxhSg5sU2DZ7
 qIcb1I6mDGZpLBa+KzZGiyExwLe4WWjikRZL0e0towRVLsdd1WxGlv4lBkvaHhn/QDBZj684Hl8
 EiHhGLl7/wuo/t05GchrxneORI9qxCtBDozhPTxBI3vzYvHeHmMvMFOl13v4sRs8qOu8qzUeojX
 eg1ZOuqbHsp1vSLbOvg==
X-Authority-Analysis: v=2.4 cv=CtAq4X4D c=1 sm=1 tr=0 ts=6b2c2694 cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=7Gl3-_t3PgB9XO-mQDs3:22 a=VwQbUJbxAAAA:8 a=yPCof4ZbAAAA:8
 a=o726dSgr18YaY4Okfy0A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA3NyBTYWx0ZWRfXyGAFe7GyxU2F
 rfFxXHFcTT7KAKQmsJEGB5mj3unY2O091WBRxJkSpbaOpiE+6QmXYLx1QIgsbQF0RlckbPoIh/X
 PWJjbvQ7+y5nxWBQnTGw/7H+tS/5IK9LKgdRZPLU7cuUhbXdceCU

I'm submitting the AI-assisted backport review workflow under
scripts/ai-review/. Running it as patches land in stable-queue gives
us more time to check findings with the authors and get fixes into
the same release.

Since April, I've been running these AI assisted reviews on the stable
backports, some of the reports can be found here [1]. One example is
the mlx5 backport I reported on 6.12.y [2]. The new locking helpers
checked for NULL, which was enough upstream. On 6.12.y, registration
could still return an error pointer. By the time the stable kernel
6.12.123 had already shipped [3], so Sasha queued up a followup.

Even a clean cherry-pick can depend on code outside the diff. In
nvmem, for example, an early return relied on the upstream iterator
to release a child node. The older tree needed of_node_put() [4].

This is the first version. I wanted to keep the setup simple, so the
runner uses Git directly. Once it's working reliably in the stable
workflow, we could add support for the GitMCP and Semcode MCP servers
to help trace changes through history and follow callers across the
tree. I expect the review instructions will need regular updates as
we see what the runner catches, what it misses and which reports we find
useful.

How it works
------------

The runner applies each selected series in order on its stable base
in a temporary Git worktree. It pins the revisions for later review
and runs three passes.

  1. Compare each backport with upstream using read-only Git tools.
     Check the queue tip too, since a later patch may fix the issue.
  2. Recheck suspected problems and inconclusive results in a
     separate pass against the source.
  3. If a problem still appears to be present, verify the report
     and draft a reply for the reviewer to consider.

I check the code myself before raising a finding. The runner never
sends mail or modifies the queued patches. All three skills are part of
skills/ folder in ai-review directory. The key of the AI review are
skills but this series also focuses on building workflow which can just
rely on API key.

Trying it on 6.12.y
-------------------

You'll need Python 3.11+ and Git 2.45+ on Linux. From a clean
stable-queue checkout with this series applied, run

    cd scripts/ai-review
    cfg="$HOME/.config/stable-queue-review/config.toml"
    mkdir -p "$(dirname "$cfg")"
    cp -n config.example.toml "$cfg"
    python3 run_review.py run --config "$cfg" --series 6.12 --dry-run

This counts the patches. Use --prepare-only to apply them without
an API key. Preparation creates a full kernel clone unless one is
already in the workspace. Set kernel_url to use a local mirror.

I've tested the workflow end to end only with OpenAI. The tests for
Gemini and Anthropic are not performed. I haven't run reviews
against either live API.

To use OpenAI for all three stages, set provider = "openai" and
api_key_env = "OPENAI_API_KEY" in each stage of "$cfg" and choose
a model for each. Set OPENAI_API_KEY in your environment. A full run
sends patch and source excerpts to the API and can incur charges.

    python3 run_review.py run --config "$cfg" --series 6.12
    python3 run_review.py report --config "$cfg" | less -S


Sample output
-------------
$ python3 run_review.py run --config ~/.config/config.toml --series 6.12

prepare: 6.12: 474 patches
correctness: 474 pending unique patches; workers=60
status: correctness still running; remaining=474
status: correctness still running; remaining=474
status: correctness still running; remaining=474
status: correctness still running; remaining=474
status: correctness still running; remaining=474
status: correctness still running; remaining=474
status: correctness still running; remaining=474
correctness: [0042] 6.12 a2ae4306a7b3 verdict=PASS model=gpt-6.1-sol
correctness: [0032] 6.12 0068192e5f5b verdict=PASS model=gpt-6.1-sol
correctness: [0006] 6.12 raw-70e580d4 verdict=PASS model=gpt-6.1-sol
correctness: [0010] 6.12 raw-3eb9a935 verdict=PASS model=gpt-6.1-sol


Reading the report
------------------

The runner saves a Markdown report for each completed review stage.
It collects the results in summary.md and summary.json and prints
the path to summary.md. There's one row per patch in queue order.
Each verdict links to the report with the revisions and code excerpts
behind it. The report command above reads the saved results and shows
the draft replies under "Reply drafts" without making another API call.

Here's one sample entry from that summary:

    Series       6.12
    Position     226
    Patch        watchdog-orion-apply-a-new-pretimeout-immediately.patch
    Correctness  FAIL
    Re-audit     FAIL
    Reviewer     confirmed-incomplete
    Reply draft  View draft

The report flagged a difference in how orion_wdt_ping() handles a
zero pretimeout. I'd check that against the upstream and 6.12.y code
before sending a reply.

I have used AI assistance for building this workflow majorly. I have
tested this workflow on a couple of stable releases now. (eg: Reports
for 6.12.123 stable reviews are reviewed reports from this workflow)

Patch overview
--------------

  01/16: Add shared helpers for Git operations and review artifacts.
  02/16: Validate API configuration for each review stage.
  03/16: Expose paginated, read-only Git tools for gathering evidence.
  04/16: Preserve review state across stable-queue updates.
  05/16: Prepare complete patch queues at pinned revisions.
  06/16: Add direct adapters for the supported LLM APIs.
  07/16: Bundle the review skills and evidence templates.
  08/16: Run bounded reviews using the bundled instructions.
  09/16: Schedule review stages with support for resuming runs.
  10/16: Add the command-line interface for the review workflow.
  11/16: Document setup.
  12/16: Add configuration for archive comparison runs.
  13/16: Retry and reassess review stages from saved runs.
  14/16: Retain token usage from incomplete API responses.
  15/16: Add opt-in compact evidence for review stages.
  16/16: Add provider caching and reasoning controls.

I have isolated this to a new directory scripts/ai-review/.

Thanks,
Harshit

[1]
https://lore.kernel.org/stable/?q=f:harshit.m.mogalapalli@oracle.com+AND+b:%22AI+assisted%22+NOT+s:review
[2]
https://lore.kernel.org/all/84e0b8d1-fd1e-4eef-89fb-2a839dcad95d@oracle.com/
[3]
https://lore.kernel.org/all/2026-12-19-1-daily-reply-0002@kernel.org/
[4]
https://lore.kernel.org/all/f7b85d8f-ee5c-4cd5-84c2-f0e784a14866@oracle.com/


Harshit Mogalapalli (16):
  scripts: ai-review: add common helpers for stable queue review
  scripts: ai-review: add per-stage review configuration
  scripts: ai-review: add a read-only Git inspection tool
  scripts: ai-review: retain review history across queue updates
  scripts: ai-review: prepare stable queues at pinned revisions
  scripts: ai-review: add OpenAI, Anthropic and Gemini API clients
  scripts: ai-review: bundle review instructions and report templates
  scripts: ai-review: run reviews with the bundled instructions
  scripts: ai-review: schedule and resume reviews by stage
  scripts: ai-review: add run, status and report commands
  scripts: ai-review: document how to run and resume reviews
  scripts: ai-review: add a profile for comparison with archived reviews
  scripts: ai-review: retry failed stages from a saved run
  scripts: ai-review: account for tokens used by incomplete responses
  scripts: ai-review: make compact evidence optional per stage
  scripts: ai-review: add prompt caching and reasoning controls

 scripts/ai-review/.gitignore                  |   2 +
 scripts/ai-review/README.md                   | 368 +++++++++++++++
 scripts/ai-review/config.archive-parity.toml  |  38 ++
 scripts/ai-review/config.example.toml         |  46 ++
 scripts/ai-review/pyproject.toml              |   9 +
 scripts/ai-review/queue_review/__init__.py    |   3 +
 scripts/ai-review/queue_review/agent.py       | 169 +++++++
 scripts/ai-review/queue_review/cli.py         | 261 +++++++++++
 scripts/ai-review/queue_review/common.py      | 107 +++++
 scripts/ai-review/queue_review/config.py      | 161 +++++++
 scripts/ai-review/queue_review/git_tools.py   | 158 +++++++
 scripts/ai-review/queue_review/providers.py   | 417 +++++++++++++++++
 scripts/ai-review/queue_review/queue.py       | 256 +++++++++++
 scripts/ai-review/queue_review/retry.py       | 282 ++++++++++++
 scripts/ai-review/queue_review/state.py       | 200 ++++++++
 scripts/ai-review/queue_review/workflow.py    | 386 ++++++++++++++++
 scripts/ai-review/run_review.py               |  12 +
 .../backport-correctness-review/SKILL.md      | 315 +++++++++++++
 .../references/review-checklist.md            |  98 ++++
 .../references/verdict-template.md            |  68 +++
 .../skills/broken-backport-re-audit/SKILL.md  | 125 +++++
 .../references/code-evidence-format.md        |  38 ++
 .../references/report-template.md             |  71 +++
 .../skills/reaudit-report-reviewer/SKILL.md   | 420 +++++++++++++++++
 scripts/ai-review/skills/runner-adapter.md    | 118 +++++
 scripts/ai-review/skills/source-manifest.json |  13 +
 scripts/ai-review/tests/review_fixtures.py    |  34 ++
 scripts/ai-review/tests/test_agent.py         | 168 +++++++
 scripts/ai-review/tests/test_cli.py           | 431 ++++++++++++++++++
 scripts/ai-review/tests/test_config.py        |  43 ++
 scripts/ai-review/tests/test_providers.py     | 330 ++++++++++++++
 scripts/ai-review/tests/test_queue.py         | 294 ++++++++++++
 .../ai-review/tests/test_reviewer_contract.py | 111 +++++
 scripts/ai-review/tests/test_skills.py        |  29 ++
 scripts/ai-review/tests/test_state.py         |  30 ++
 scripts/ai-review/tests/test_workflow.py      | 236 ++++++++++
 36 files changed, 5847 insertions(+)
 create mode 100644 scripts/ai-review/.gitignore
 create mode 100644 scripts/ai-review/README.md
 create mode 100644 scripts/ai-review/config.archive-parity.toml
 create mode 100644 scripts/ai-review/config.example.toml
 create mode 100644 scripts/ai-review/pyproject.toml
 create mode 100644 scripts/ai-review/queue_review/__init__.py
 create mode 100644 scripts/ai-review/queue_review/agent.py
 create mode 100644 scripts/ai-review/queue_review/cli.py
 create mode 100644 scripts/ai-review/queue_review/common.py
 create mode 100644 scripts/ai-review/queue_review/config.py
 create mode 100644 scripts/ai-review/queue_review/git_tools.py
 create mode 100644 scripts/ai-review/queue_review/providers.py
 create mode 100644 scripts/ai-review/queue_review/queue.py
 create mode 100644 scripts/ai-review/queue_review/retry.py
 create mode 100644 scripts/ai-review/queue_review/state.py
 create mode 100644 scripts/ai-review/queue_review/workflow.py
 create mode 100755 scripts/ai-review/run_review.py
 create mode 100644 scripts/ai-review/skills/backport-correctness-review/SKILL.md
 create mode 100644 scripts/ai-review/skills/backport-correctness-review/references/review-checklist.md
 create mode 100644 scripts/ai-review/skills/backport-correctness-review/references/verdict-template.md
 create mode 100644 scripts/ai-review/skills/broken-backport-re-audit/SKILL.md
 create mode 100644 scripts/ai-review/skills/broken-backport-re-audit/references/code-evidence-format.md
 create mode 100644 scripts/ai-review/skills/broken-backport-re-audit/references/report-template.md
 create mode 100644 scripts/ai-review/skills/reaudit-report-reviewer/SKILL.md
 create mode 100644 scripts/ai-review/skills/runner-adapter.md
 create mode 100644 scripts/ai-review/skills/source-manifest.json
 create mode 100644 scripts/ai-review/tests/review_fixtures.py
 create mode 100644 scripts/ai-review/tests/test_agent.py
 create mode 100644 scripts/ai-review/tests/test_cli.py
 create mode 100644 scripts/ai-review/tests/test_config.py
 create mode 100644 scripts/ai-review/tests/test_providers.py
 create mode 100644 scripts/ai-review/tests/test_queue.py
 create mode 100644 scripts/ai-review/tests/test_reviewer_contract.py
 create mode 100644 scripts/ai-review/tests/test_skills.py
 create mode 100644 scripts/ai-review/tests/test_state.py
 create mode 100644 scripts/ai-review/tests/test_workflow.py

-- 
2.55.0

