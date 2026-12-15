Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340348;
	b=hZ2S8PIwOd57PB4gnSlfcfpYTi0i74bfh0SbDpyYMRAefXHImQXnKMEnnLy78NgJT/SY
	 Ja/ISVGZSAz/+FJay7auwD4czirLHfJFtNJhD1qBJXIdVotxwFHGhTjUaoZinevKHTDnb
	 k+uenVcV7u0yoCXe8dGHkAxMdgZnRDd+hQVzeBNvRxil2Ba4KxYRO66XsjpHYoyFKo08O
	 MIkbBcwsiZwAp97QILHObYmMf22iEuV26RTGlUBvucnGwfcmU9SE7WvxY6+k2Sbil7ecf
	 5+2DhGj0KhR+fu5tq262IMLn4Q9QUV2nW+aD5/9t5bX7WBsi+uhOfQsyKwujTT/61nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340348;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bIuAI1nMMJ9kt2zLK2WEDGECAieojFMLmzj4ysZVU2o=;
	b=RjGbT1X1oh6E37GoR8qXFflMMl3DgrVrkYgsoUC6LhcUc8RRGKNQwKS+S/TA9ptI4N70
	 5ZauTlbmUfmjDYvqUKttXvIql+jm63tIQmvCfI1nTwuWdLkKJV5DPtyKFwN+O+ZymCy6h
	 t75RO5zC+ZNZDpgVDXReCMW/XRepVb5HvArJq8KP1EoXdaNnOBwEGr5SS6UjfIp8XOUV/
	 8mVGoIWK1lNn4gkQpe4jnjDkSnbLeP/KOSQcTSnBCAAaS0xXyY8ytzS7yLDeBsEZIo9wT
	 2rVAJRRTWZXEHzfarWqSrfH/lIBoxfeZtRTBI2NYCDFCZ9+3wlDgyiXPsEUGfNZEmyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gdXUXDBT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A013606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:12:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gdXUXDBT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 391BA1F00936;
	Tue, 15 Dec 2026 13:12:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340347;
	bh=bIuAI1nMMJ9kt2zLK2WEDGECAieojFMLmzj4ysZVU2o=;
	h=Subject:To:Cc:From:Date;
	b=gdXUXDBTKe/kVvUqtSL7VWC02saIvtC9V5OENC5q0wyNU9hr+/gtGPdBcdiPy9MWo
	 +7KE1kAda0qqTCgHeQ4QWjzHjVPw5JwivwDoNOjptqPmQ+zUTjKIiN2TAjCuIEpQIE
	 jf8APjhY2m9CSS2t+W0b8LicvbFefcQX+ez/4euI=
Subject: FAILED: patch "[PATCH] sched_ext: Don't route tasks to SCX before __scx_enabled is" failed to apply to 6.12-stable tree
To: jpiecuch@google.com,arighi@nvidia.com,cuitao@kylinos.cn,tj@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:02:31 +0100
Message-ID: <2026121531-rare-obsessive-7cd6@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x 8e156b9218f9f1f8b866d8e253145afdb01cf289
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121531-rare-obsessive-7cd6@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 8e156b9218f9f1f8b866d8e253145afdb01cf289 Mon Sep 17 00:00:00 2001
From: Kuba Piecuch <jpiecuch@google.com>
Date: Wed, 18 Nov 2026 10:24:52 +0000
Subject: [PATCH] sched_ext: Don't route tasks to SCX before __scx_enabled is
 fully patched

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

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 10de6bd865e8..e8c30a21e03e 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -134,6 +134,7 @@ DEFINE_PERCPU_RWSEM(scx_fork_rwsem);
 static atomic_t scx_enable_state_var = ATOMIC_INIT(SCX_DISABLED);
 static DEFINE_RAW_SPINLOCK(scx_bypass_lock);
 static bool scx_init_task_enabled;
+static bool scx_task_switch_enabled;
 static bool scx_switching_all;
 DEFINE_STATIC_KEY_FALSE(__scx_switched_all);
 static DEFINE_STATIC_KEY_FALSE(__scx_tid_to_task_enabled);
@@ -6493,6 +6494,15 @@ bool task_should_scx(int policy)
 	if (!scx_enabled())
 		return false;
 
+	/*
+	 * static_branch_enable(&__scx_enabled) patches call sites one by one.
+	 * Wait until all sites are patched before routing tasks to SCX, so
+	 * __schedule() never sees !scx_enabled() when a task is on SCX. Pairs
+	 * with smp_store_release() in scx_root_enable_workfn().
+	 */
+	if (unlikely(!smp_load_acquire(&scx_task_switch_enabled)))
+		return false;
+
 	/* scx is taking over all SCHED_OTHER and SCHED_EXT tasks */
 	if (READ_ONCE(scx_switching_all))
 		return true;
@@ -7568,6 +7578,7 @@ static void scx_root_disable(struct scx_sched *sch)
 
 	static_branch_disable(&__scx_switched_all);
 	WRITE_ONCE(scx_switching_all, false);
+	WRITE_ONCE(scx_task_switch_enabled, false);
 
 	/*
 	 * Shut down cgroup support before tasks so that the cgroup attach and
@@ -8965,11 +8976,14 @@ static void scx_root_enable_workfn(struct kthread_work *work)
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

