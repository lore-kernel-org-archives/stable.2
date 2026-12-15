Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350668;
	b=nCzHdH3UuhjPgd8/SPnR1Om710aVoYGNrU4+bP9rsJ+InNNmuXtasJgGPyCqqy3X8i3N
	 QWvcNmsr8Wg/sXEGpQn8fZVN+ULzmpXEU8hSVmu00QjttZlERMtfqLBP4ZQhvYc1CW31U
	 FGUwCAyoaB98Rl6yPS4RJmbrbDDrJDkpz3u9TmMmYYKOPfCRup7LkiXIoaYivstqYKWRL
	 HVG4Dbg9RT72+oqaRmUr/075mBLt5Fv47fPFnfLoqUYnYNu6CNvtskmGXNinQ4fhu9LAg
	 NOpbfn9XyXSyijp9IB0HiBdjEQtfxxSjGBGRN4cYEsxRjOsyh/vTySooqS1shuCEIuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350668;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kHZru5Gq0AqR3l40CoI1o1sAp6D/ejh60d4Z29Ado8I=;
	b=0trySAKgnt7/eBOO8SmT9qTu+mFOwhtIwxsnzu43FmqAhgE/Dzd/aa1iCd3H9xo/KDn5
	 zG8lYQ2eiUxU51HF8bZ7AEs7KQkQ6L1PgYmxnJ/bB3+D4nGRW9WdlZJdL28GcBMotjBWS
	 tEyqda/FBhr2fXAdR04/ovXiHqYv9VXqtcD3GH9qjqjV8yTSm3nZiNoVjrCi4MFdaWfY2
	 l5FsZZkZNj7BaUxracWwCQh3oj4173TC7ZcBZ9fKf7u4cS6ifApro+QXZorIfLRVprvyB
	 kvTTB1//d8ZR34xyqpQaUBIrRaJBA3xAPKdlbWJdjXTh0u3IkPfVrIXAW05a/wkt/lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZtGsENfo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D540D606A326
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:04:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZtGsENfo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCA051F01569;
	Tue, 15 Dec 2026 16:04:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797350668;
	bh=kHZru5Gq0AqR3l40CoI1o1sAp6D/ejh60d4Z29Ado8I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZtGsENfo88i/c6z2uaAJZvsJsuEGe6sZeTfCRrgMfR3GiGOerqodLC+zq3kQB9V90
	 nseR8tNnivbiN95nvSl3gJiB08M4iYnQqzcIjFmvGRBFS8PawMEp+WTNEhSEeEmaTx
	 RyjbPl//XFdrPLy4viCLBbISKQJlSJ2FrhmZ7v1WvJeKXBmiSi4cz5Cblx1dpi6Q1y
	 ZfamxLATojU9nUmOkmGltvdXcpGCjr4hlm6fvkuxP0hL2bUyZhVr+Uoi59k3BTDh06
	 s7FKWbkxKZAYzizb2Jajb68mlt9mruVuRGAXKL6L0lBV+hRGD+pzoHtN56Ujm8Sfgk
	 yjyVPngMbMpXQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Kuba Piecuch <jpiecuch@google.com>,
	Andrea Righi <arighi@nvidia.com>,
	Tao Cui <cuitao@kylinos.cn>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] sched_ext: Don't route tasks to SCX before __scx_enabled is fully patched
Date: Tue, 15 Dec 2026 11:04:26 -0500
Message-ID: <20261215160326.46600-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121530-promptly-valley-53e1@gregkh>
References: <2026121530-promptly-valley-53e1@gregkh>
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
[ sashal: adjusted context for the combined enabled and disabling checks in task_should_scx() ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/sched/ext.c | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/kernel/sched/ext.c b/kernel/sched/ext.c
index ed1a4465b32f1..27b519edbe4ee 100644
--- a/kernel/sched/ext.c
+++ b/kernel/sched/ext.c
@@ -36,6 +36,7 @@ static atomic_t scx_enable_state_var = ATOMIC_INIT(SCX_DISABLED);
 static int scx_bypass_depth;
 static bool scx_aborting;
 static bool scx_init_task_enabled;
+static bool scx_task_switch_enabled;
 static bool scx_switching_all;
 DEFINE_STATIC_KEY_FALSE(__scx_switched_all);
 
@@ -3803,6 +3804,16 @@ bool task_should_scx(int policy)
 {
 	if (!scx_enabled() || unlikely(scx_enable_state() == SCX_DISABLING))
 		return false;
+
+	/*
+	 * static_branch_enable(&__scx_enabled) patches call sites one by one.
+	 * Wait until all sites are patched before routing tasks to SCX, so
+	 * __schedule() never sees !scx_enabled() when a task is on SCX. Pairs
+	 * with smp_store_release() in scx_root_enable_workfn().
+	 */
+	if (unlikely(!smp_load_acquire(&scx_task_switch_enabled)))
+		return false;
+
 	if (READ_ONCE(scx_switching_all))
 		return true;
 	return policy == SCHED_EXT;
@@ -4121,6 +4132,7 @@ static void scx_root_disable(struct scx_sched *sch)
 
 	static_branch_disable(&__scx_switched_all);
 	WRITE_ONCE(scx_switching_all, false);
+	WRITE_ONCE(scx_task_switch_enabled, false);
 
 	/*
 	 * Shut down cgroup support before tasks so that the cgroup attach path
@@ -4982,11 +4994,14 @@ static void scx_root_enable_workfn(struct kthread_work *work)
 	percpu_up_write(&scx_fork_rwsem);
 
 	/*
-	 * All tasks are READY. It's safe to turn on scx_enabled() and switch
-	 * all eligible tasks.
+	 * All tasks are READY. Finish patching all scx_enabled() sites before
+	 * opening task_should_scx() and switching eligible tasks.
 	 */
-	WRITE_ONCE(scx_switching_all, !(ops->flags & SCX_OPS_SWITCH_PARTIAL));
+	WARN_ON_ONCE(scx_task_switch_enabled);
 	static_branch_enable(&__scx_enabled);
+	WRITE_ONCE(scx_switching_all, !(ops->flags & SCX_OPS_SWITCH_PARTIAL));
+	/* pairs with smp_load_acquire() in task_should_scx() */
+	smp_store_release(&scx_task_switch_enabled, true);
 
 	/*
 	 * We're fully committed and can't fail. The task READY -> ENABLED
-- 
2.53.0

