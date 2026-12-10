Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907348;
	b=M30jRCpQKH4BPr+QdqleWXVMMsGz9eigcsRAf5g64VpXyVuGyTgqI38fdIDQE41ESmfG
	 VBohLtKK3s9tyXNfnE/m/hQv63dTFSAYSi7F0JI6RY88eERd+vLJ2fA5pW+FAPB0tD+tB
	 WBChvaJVFvQYVvSpPS4FjVp3DDcn7m2X5x/MAol4l+BzeTPDqJW1ylMloCeg2nlfG/5AI
	 8FBPXBMqUZxxIppv7dxcy0UpdcBw4WY9IxhIlQaufb+hsA4XmuoCtcKL18fQGMLfX5T6g
	 67QgurBcu6PPHtHFdGoQs5b2RQsAjYsY4hStp0EO2Mp5L8AyQXp2vcY6zp+8V2sjPRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907348;
	h=DMARC-Filter:DKIM-Signature:Date:Message-Id:X-Mailer:
	 Content-Transfer-Encoding:To:X-Lms-Return-Path:Mime-Version:
	 Content-Type:X-Original-From:From:Subject:Cc;
	bh=AUgH4bbzQqLnnGBMS+0nCjrkl1CNMEsoH5Q5Lq61IIs=;
	b=zQq+rNhEBFwJCI+HgY1EVha9I4wsMkaee0E0ZMODX4a9t505oEH+6jxF+5ZM0IPJdukC
	 P3JFPfUjgbmoAvOXQsgArfhNYPESVwNuvZZq5nTBnnxQrLwhYNKjh1nemfNAKHce4fqmY
	 ABlQ163J8szbb5c40fJVHfr7afzps1FYsbmufSg2TH7083K/PP4A44/Q2qqDoqtbtKc3s
	 z6Vgwly2G5FPZ7uLg8M9msDE4n7L2AQzLpksh01DIyjs2kwGJw2T4Vian0iUgqn89jPDM
	 gyKV8nuFWHZU86jVNMnzaCUA3Ulu2ArbMTJu8EB9OvzKTxZlcbQuAb6TKO4XF1us4Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=DvkGsC6q;
	arc=none smtp.remote-ip=209.127.230.111
Received: from va-1-111.ptr.blmpb.com (va-1-111.ptr.blmpb.com [209.127.230.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 493CA606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 12:55:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 493CA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=DvkGsC6q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796907342; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=AUgH4bbzQqLnnGBMS+0nCjrkl1CNMEsoH5Q5Lq61IIs=;
 b=DvkGsC6q16WhCtjQTFEVpswfCX/I2tkK6xkQFugUlQjMDTdLQgJVnMYaQfzxkI7izeTPSC
 hGfwtAtvqMVY2lpukRX0JftLJRBoAQcfraG5abIp5pgXuU283I/hPVNuEMYqoneOBPLZBq
 ROiR9ne+htaZ9CtjRiMalHIJu0wYgdQ1NCtxv3sqiKPYP2FY6kJFZ4g63KPK8HfxaFfqaz
 LqVrOvwIxKPzXNb+DyiSvGdR5z3wbI1DYEs88LlnZwCwvYYiDIK3ggqWV3n/T60eB0xs3n
 4gSE4kfRpMzsiloBCWtDgelZknKOFJ9YxM/LujWqPGgEzK4ohDM8VIa8njrcPA==
Date: Thu, 10 Dec 2026 20:55:29 +0800
Message-Id: <20261210125529.3102359-1-fengzhimin@bytedance.com>
X-Mailer: git-send-email 2.39.5
Content-Transfer-Encoding: 7bit
To: <sched-ext@lists.linux.dev>
X-Lms-Return-Path: <lba+26b1aa14c+1b93fc+vger.kernel.org+fengzhimin@bytedance.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Original-From: Feng Zhimin <fengzhimin@bytedance.com>
From: "Feng Zhimin" <fengzhimin@bytedance.com>
Subject: [PATCH] sched_ext: Don't kill scheduler on cpuset/affinity race
Cc: "Feng Zhimin" <fengzhimin@bytedance.com>, <stable@vger.kernel.org>, 
	"Tejun Heo" <tj@kernel.org>, "David Vernet" <void@manifault.com>, 
	"Andrea Righi" <arighi@nvidia.com>, "Changwoo Min" <changwoo@igalia.com>

BPF schedulers pick a target CPU for SCX_DSQ_LOCAL[_ON] in ops.enqueue()
while holding p->pi_lock, so no cpuset or affinity change can interpose at
that point.  When the chosen CPU lives on a remote rq, however,
direct_dispatch() defers the enqueue via ddsp_deferred_locals and releases
both src_rq lock and p->pi_lock before schedule_deferred_locked().

deferred_irq_workfn later dispatches the task through
dispatch_to_local_dsq(), which calls release_dispatching_and_lock_task_rq().
Between that helper clearing DISPATCHING and switching src_rq lock,
__set_cpus_allowed_ptr() can race in, update p->cpus_ptr, and remove the
CPU that the BPF scheduler committed to earlier.

task_can_run_on_remote_rq() then consults the fresh p->cpus_ptr and, when
enforce is true, calls scx_error() and kills the scheduler with
exit_kind=1024.  This is overly aggressive: the callers (dispatch_to_
local_dsq() and move_task_between_dsqs()) already carry
SCX_ENQ_GDSQ_FALLBACK paths for exactly this class of races, and the same
helper already degrades to a plain false return for the offline-rq branch
and the migration-disabled race branch (see f3f08c3acfb8).  Treat the
cpuset/affinity change race the same way - let the caller fall back to the
global DSQ instead of aborting.

Fixes: 26176116d931 ("sched_ext: Count SCX_EV_DISPATCH_LOCAL_DSQ_OFFLINE in the right spot")
Cc: <stable@vger.kernel.org>
Cc: Tejun Heo <tj@kernel.org>
Cc: David Vernet <void@manifault.com>
Cc: Andrea Righi <arighi@nvidia.com>
Cc: Changwoo Min <changwoo@igalia.com>
Signed-off-by: Feng Zhimin <fengzhimin@bytedance.com>
---
 kernel/sched/ext/ext.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 2fed78e6928e..f7fbe57a095e 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -2857,13 +2857,14 @@ static bool task_can_run_on_remote_rq(struct scx_sched *sch,
 	/*
 	 * We don't require the BPF scheduler to avoid dispatching to offline
 	 * CPUs mostly for convenience but also because CPUs can go offline
-	 * between scx_bpf_dsq_insert() calls and here. Trigger error iff the
-	 * picked CPU is outside the allowed mask.
+	 * between scx_bpf_dsq_insert() calls and here. Treat the cpuset/
+	 * affinity change race analogously - the cpuset manager can shrink
+	 * p->cpus_ptr between when the BPF scheduler picks @cpu inside
+	 * ops.enqueue() and when deferred_irq_workfn dispatches from
+	 * ddsp_deferred_locals.  Fall through to the caller's GDSQ fallback
+	 * path rather than aborting the scheduler.
 	 */
 	if (!task_allowed_on_cpu(p, cpu)) {
-		if (enforce)
-			scx_error(sch, "SCX_DSQ_LOCAL[_ON] target CPU %d not allowed for %s[%d]",
-				  cpu, p->comm, p->pid);
 		return false;
 	}
 
-- 
2.39.5
