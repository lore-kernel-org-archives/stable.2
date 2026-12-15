Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353982;
	b=MBC8hV7gC8PR1WTdUVh5j8sQFp25hNz2GBcUtRDJLVl+flnQ+S3xbXxIrjuqjb35Hu8P
	 SzAxIZZaOkDvx6n2TjoM0a/HnMSUqP0gg9/wnZVW8+AVZxqy25WUVXdKZ3Dm+7U8AWzT7
	 sn1TewsbgeZXzfr26x26ZGABDWI7itqcQvE76KicY1hBRfhoO0Mmw4crWZo6Y916u6YZD
	 8zBD6corUGxv4hTh2BCizzxI/Cn9BpXMEFgWfElPrQ2E9WCKKSdKZ0tWzaJEBUFdykl3R
	 UV0KNs3bl+jYXwXPzbxtz0nxRPAObC8IVfMaSQrIUvzUkOiAXeY+nSKE/IFc+feUt4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353982;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=eaEYOwbDWCxdksI06aBPsOJ27rY13/DfAimo+DHOYd4=;
	b=clwdN3iUGdldgU8DCkDH7LH+cDlAEYt0nn+v0ZnTpYCRyLfl6JyxCBTlWeFxMsZBQsZU
	 GdMSfs2JqVkqULwujUTTHZ7qSr4Y/H2Pae++2T0q4slC4Z0D3AMG+uv4rmdGKa7PKQ7lP
	 tyhQ/AiquOhk5wtZ5jYyS9ErIkWnzVYkcKr5FDGaLjt2qx5ldnjVUkSb7N/jRmPvmgbsn
	 n52jhrtC+hYexURRLI/VQA2ScR1/QEykYvn8/IBv8TUt/fL/7PhoG9tz6coWZxB2p0d2q
	 xWcqoIcO20KQ5ErOI2abeLx+C2T6rJMsFGfCPrzTRKsisxHJIEyqO/15qEInPlwjx3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eQX5rROR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A62A0606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eQX5rROR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DC8F1F00936;
	Tue, 15 Dec 2026 16:59:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797353982;
	bh=eaEYOwbDWCxdksI06aBPsOJ27rY13/DfAimo+DHOYd4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eQX5rRORRuSHaM10uI2vCDd4pE6k1rRaTA7bN2xqunIlLxTMapjEyyNuZ6ArlEQXl
	 b5ljMRi4FzfqOZDfDAuN11Mi8pyleJmdEDSlSjPHqapHjSVtMtm2IAj8xBCPO8wAkz
	 YvtBrSQgaYxs34UxBodjJeTWubv4HkpWOQJohm6/VWZAkudWjQAk71ygSXY3CUf30m
	 E3MRKWOXbEwfAkdidOPntEH6kgzDDSHbRty6L2cPYzrQd6KWKIKHtxoElTkruXiZMs
	 Vugt3jbWL5UI3An1Tf/8ZUoQf9Df8k3ar1Mxugo8/Po3LWpa6I62rG/mm0raB7gr9+
	 YtptGtQl//EaA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Kuba Piecuch <jpiecuch@google.com>,
	Andrea Righi <arighi@nvidia.com>,
	Tao Cui <cuitao@kylinos.cn>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] sched_ext: Don't route tasks to SCX before __scx_enabled is fully patched
Date: Tue, 15 Dec 2026 11:59:40 -0500
Message-ID: <20261215161939.189160-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121531-rare-obsessive-7cd6@gregkh>
References: <2026121531-rare-obsessive-7cd6@gregkh>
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

From: Kuba Piecuch <jpiecuch@google.com>

[ Upstream commit 8e156b9218f9f1f8b866d8e253145afdb01cf289 ]

scx_root_enable_workfn() sets scx_switching_all and calls
static_branch_enable(&__scx_enabled) before switching tasks, and
task_should_scx() gates only on scx_enabled(). static_branch_enable()
patches jump-label sites in address order rather than atomically:
task_should_scx() may be patched before __schedule().

If a concurrent fork or sched_setscheduler() runs in that window,
task_should_scx() observes scx_enabled() and moves the running task
from fair_sched_class to ext_sched_class, setting need_resched on the
class degradation. The following __schedule() can still observe
!scx_enabled() in next_active_class(), skip ext_sched_class, and pick
rq->idle while the runnable SCX task is still rq->donor:

  WARNING: kernel/sched/ext/ext.c:3840 at put_prev_task_scx+0x405/0x7a0
  Sched_ext: enq_select_cpu (enabling+all), task: runnable_at=+0ms
  Call Trace:
   __schedule+0x5cc/0x1100
   preempt_schedule_common+0x12/0x40
   preempt_schedule_thunk+0x16/0x40
   __sched_setscheduler+0x8d8/0x920

Gate task_should_scx() on a scx_task_switch_enabled flag that is set with
release semantics only after static_branch_enable(&__scx_enabled) has
finished patching all call sites and scx_switching_all is updated, and
cleared on disable alongside scx_switching_all.

This bug was found and the patch was written with the help of an AI
coding assistant.

Fixes: f0e1a0643a59 ("sched_ext: Implement BPF extensible scheduler class")
Cc: stable@vger.kernel.org # v6.12+
Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
Reviewed-by: Andrea Righi <arighi@nvidia.com>
Tested-by: Tao Cui <cuitao@kylinos.cn>
Reviewed-by: Tao Cui <cuitao@kylinos.cn>
Signed-off-by: Tejun Heo <tj@kernel.org>
[ sashal: Adapted scheduler identifiers to the older scx_ops naming convention. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/sched/ext.c | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/kernel/sched/ext.c b/kernel/sched/ext.c
index b460a15796d89..08391b788e3b7 100644
--- a/kernel/sched/ext.c
+++ b/kernel/sched/ext.c
@@ -871,6 +871,7 @@ static atomic_t scx_ops_enable_state_var = ATOMIC_INIT(SCX_OPS_DISABLED);
 static int scx_ops_bypass_depth;
 static DEFINE_RAW_SPINLOCK(__scx_ops_bypass_lock);
 static bool scx_ops_init_task_enabled;
+static bool scx_task_switch_enabled;
 static bool scx_switching_all;
 DEFINE_STATIC_KEY_FALSE(__scx_switched_all);
 
@@ -4568,6 +4569,16 @@ bool task_should_scx(int policy)
 	if (!scx_enabled() ||
 	    unlikely(scx_ops_enable_state() == SCX_OPS_DISABLING))
 		return false;
+
+	/*
+	 * static_branch_enable(&__scx_ops_enabled) patches call sites one by one.
+	 * Wait until all sites are patched before routing tasks to SCX, so
+	 * __schedule() never sees !scx_enabled() when a task is on SCX. Pairs
+	 * with smp_store_release() in scx_ops_enable_workfn().
+	 */
+	if (unlikely(!smp_load_acquire(&scx_task_switch_enabled)))
+		return false;
+
 	if (READ_ONCE(scx_switching_all))
 		return true;
 	return policy == SCHED_EXT;
@@ -4780,6 +4791,7 @@ static void scx_ops_disable_workfn(struct kthread_work *work)
 
 	static_branch_disable(&__scx_switched_all);
 	WRITE_ONCE(scx_switching_all, false);
+	WRITE_ONCE(scx_task_switch_enabled, false);
 
 	/*
 	 * Shut down cgroup support before tasks so that the cgroup attach path
@@ -5524,11 +5536,14 @@ static void scx_ops_enable_workfn(struct kthread_work *work)
 	percpu_up_write(&scx_fork_rwsem);
 
 	/*
-	 * All tasks are READY. It's safe to turn on scx_enabled() and switch
-	 * all eligible tasks.
+	 * All tasks are READY. Finish patching all scx_enabled() sites before
+	 * opening task_should_scx() and switching eligible tasks.
 	 */
-	WRITE_ONCE(scx_switching_all, !(ops->flags & SCX_OPS_SWITCH_PARTIAL));
+	WARN_ON_ONCE(scx_task_switch_enabled);
 	static_branch_enable(&__scx_ops_enabled);
+	WRITE_ONCE(scx_switching_all, !(ops->flags & SCX_OPS_SWITCH_PARTIAL));
+	/* pairs with smp_load_acquire() in task_should_scx() */
+	smp_store_release(&scx_task_switch_enabled, true);
 
 	/*
 	 * We're fully committed and can't fail. The task READY -> ENABLED
-- 
2.53.0

