Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620637;
	b=J1C7L1XNpsGWiPODX3tcUtV7uQ3Bxc0nxGQ8rXpXaXrAGWyTwtJeBPPNAqRHjXvkDqLX
	 D9AG90LEIM4gvvLs2NE9P0JzEMVa9iHfNuOEMW6Kk42TRbRl/ANZkougZpkPLAMVSs1SW
	 1z2jV23crYuFLGR1/1Jjljk3UzrffsIwsdIggWEUXl+kfn59gn5SYa8L+vbGflFnAf06O
	 Lcai9hjdBQ/QYWWQ8cnImJHVBQitS1s55tnv/7/rJFcUBWP6/CXBOKgLHGmNdGUjrL+UF
	 Q+Nnm/r9m24UBNeYZy5Mz47NugYxmvbR1ngKgNEfgOZr5f8K8WsuSf3EMqOj9ihZB/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620637;
	h=DMARC-Filter:DKIM-Signature:Content-Type:From:
	 Content-Transfer-Encoding:X-Original-From:Subject:Message-Id:X-Mailer:
	 Cc:Mime-Version:X-Lms-Return-Path:To:Date;
	bh=Q/5bsfWTKQNSM7+1CKxFmQngwmJ6DUlX6BwY0WVDkgs=;
	b=U0nl8Dl3XtSBV11fOrBwCnYBC1Y01kpbZM1P1bEv14F+cYK9fHGSbb3SnJGQ14f+LDQg
	 c7LW+PnXD8Pbl0CvU5g46zrWOO5c1wqD2L3qDsdHk8n5I2jwFwojJOwb+UZGNZ5TzZbnT
	 P+INIPPSbJCEfOOFXRaQLdzc/vTL9vgfdHttfhA1UcuoU7zFTyIptLKC5KMq5NFrDL+zm
	 rhrbd6IucAQ6sTPncZb/Hb66YLKFU1y2f9aTMrAggp1V4Om11msv5B4A8d8GkH+BYwou/
	 +cO7HG2bkHanA+nf+XtumJ5u46NZt6bRb616dO4bbJJuQW4w2HM/Amqrh7CzgHQ5wdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=CSeTscTa;
	arc=none smtp.remote-ip=209.127.230.114
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C828606A31F
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 05:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C828606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=CSeTscTa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796620631; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=Q/5bsfWTKQNSM7+1CKxFmQngwmJ6DUlX6BwY0WVDkgs=;
 b=CSeTscTaVHVXK1y/xaKPn2Xl/pCgwWUqpo7lmRLfwYdLWVGs5tLu5UUHIDJLMN8sUiWTIQ
 fgpiB4tY9COqzTlH9Dku29oQtPKoN6RVXYMWX6pujWCqTLs0mw2RusxGmp7u33sPlHaI/P
 hj1vCz4KhWFVpY1wzoeZ5u//dZdOdJRzn68MFG1YTkueleBFtQpHvngOVABVaZGaFPEDCM
 fGFN1QVR5uqTgMNFyLEbR45dWbfqNDZTzm0dF+ifcLdx0AGP1l/DK7lEEPlKsmQ1JgrvCA
 CWc09LzRuFsrWw/qRBw9ZBytwYKoWzY/jPPnuCtTDh5KKIUVrCHO48276/8IFQ==
Content-Type: text/plain; charset=UTF-8
From: "Jia Zhu" <zhujia.zj@bytedance.com>
Content-Transfer-Encoding: 7bit
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
Subject: [PATCH] hung_task: avoid losing hung blocker stack on budget exhaustion
Message-Id: <20261207051706.25100-1-zhujia.zj@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Cc: "Masami Hiramatsu" <mhiramat@kernel.org>, 
	"Petr Mladek" <pmladek@suse.com>, 
	"Sergey Senozhatsky" <senozhatsky@chromium.org>, 
	"Aaron Tomlin" <atomlin@atomlin.com>, <linux-kernel@vger.kernel.org>, 
	"Jia Zhu" <zhujia.zj@bytedance.com>, <stable@vger.kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b164155+c61e2d+vger.kernel.org+zhujia.zj@bytedance.com>
To: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Lance Yang" <lance.yang@linux.dev>
Date: Mon,  7 Dec 2026 13:17:06 +0800

Commit 1440648c0fee ("hung_task: dump blocker task if it is not hung")
skips dumping the lock owner's stack in debug_show_blocker() when
task_is_hung() is true, assuming the outer scan will dump it later. If
the hung_task_warnings budget runs out before the outer scan reaches the
owner, its call trace is never printed (and remains suppressed while the
stall persists). This happens both when remaining budget is 1 and under
the default budget of 10, since copy_process() appends new tasks to the
tail of init_task.tasks, placing long-lived waiters ahead of a newly
spawned owner (e.g. holding cgroup_mutex, s_umount, or i_rwsem).

Fix this by tracking tasks already dumped during the current scan in a
fixed-size array of task_struct pointers (pinned with get_task_struct()
across rcu_lock_break() and released after rcu_read_unlock()). Keep
logging every waiter-to-owner line and dump the owner on first sight
instead of calling task_is_hung(), while keeping formal hung-task
reports (including a hung owner's own report and next-hop blocker if
budget remains) and warning budget accounting unchanged, falling back to
duplicate blocker dumps if the array fills.

This also avoids repeatedly dumping the same non-hung owner (such as an
owner sleeping interruptibly or killably in FUSE/NFS requests, woken
periodically in writeback waits, or CFS-throttled) and avoids updating
last_switch_count and last_switch_time outside the outer scan.

Fixes: 1440648c0fee ("hung_task: dump blocker task if it is not hung")
Cc: stable@vger.kernel.org
Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
---
 kernel/hung_task.c | 73 +++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 65 insertions(+), 8 deletions(-)

diff --git a/kernel/hung_task.c b/kernel/hung_task.c
index b8554aedc589b..d55523c985f04 100644
--- a/kernel/hung_task.c
+++ b/kernel/hung_task.c
@@ -146,7 +146,48 @@ static bool task_is_hung(struct task_struct *t, unsigned long timeout)
 }
 
 #ifdef CONFIG_DETECT_HUNG_TASK_BLOCKER
-static void debug_show_blocker(struct task_struct *task, unsigned long timeout)
+/*
+ * Per-scan cache of tasks whose stack trace has already been dumped.
+ * Default hung_task_warnings is 10 (each dumping the hung task and at
+ * most one direct blocker), so 32 slots cover typical configurations
+ * without dynamic allocation. Accessed only by khungtaskd.
+ */
+#define HUNG_TASK_DUMPED_MAX 32
+
+static struct task_struct *dumped_tasks[HUNG_TASK_DUMPED_MAX];
+static unsigned int nr_dumped_tasks;
+
+static bool hung_task_already_dumped(const struct task_struct *t)
+{
+	unsigned int i;
+
+	for (i = 0; i < nr_dumped_tasks; i++) {
+		if (dumped_tasks[i] == t)
+			return true;
+	}
+	return false;
+}
+
+static void hung_task_record_dumped(struct task_struct *t)
+{
+	if (hung_task_already_dumped(t) ||
+	    nr_dumped_tasks >= HUNG_TASK_DUMPED_MAX)
+		return;
+
+	get_task_struct(t);
+	dumped_tasks[nr_dumped_tasks++] = t;
+}
+
+static void hung_task_clear_dumped(void)
+{
+	while (nr_dumped_tasks > 0) {
+		nr_dumped_tasks--;
+		put_task_struct(dumped_tasks[nr_dumped_tasks]);
+		dumped_tasks[nr_dumped_tasks] = NULL;
+	}
+}
+
+static void debug_show_blocker(struct task_struct *task)
 {
 	struct task_struct *g, *t;
 	unsigned long owner, blocker, blocker_type;
@@ -223,14 +264,29 @@ static void debug_show_blocker(struct task_struct *task, unsigned long timeout)
 			       t->pid, rwsem_blocked_by);
 			break;
 		}
-		/* Avoid duplicated task dump, skip if the task is also hung. */
-		if (!task_is_hung(t, timeout))
+		/*
+		 * Dump the blocker's stack once per scan so that a hung
+		 * blocker is still captured if the warning budget runs out
+		 * before the outer scan reaches it, while avoiding repeated
+		 * dumps when multiple waiters share the same blocker.
+		 */
+		if (!hung_task_already_dumped(t)) {
 			sched_show_task(t);
+			hung_task_record_dumped(t);
+		}
 		return;
 	}
 }
 #else
-static inline void debug_show_blocker(struct task_struct *task, unsigned long timeout)
+static inline void debug_show_blocker(struct task_struct *task)
+{
+}
+
+static inline void hung_task_record_dumped(struct task_struct *t)
+{
+}
+
+static inline void hung_task_clear_dumped(void)
 {
 }
 #endif
@@ -238,13 +294,12 @@ static inline void debug_show_blocker(struct task_struct *task, unsigned long ti
 /**
  * hung_task_info - Print diagnostic details for a hung task
  * @t: Pointer to the detected hung task.
- * @timeout: Timeout threshold for detecting hung tasks
  * @this_round_count: Count of hung tasks detected in the current iteration
  *
  * Print structured information about the specified hung task, if warnings
  * are enabled or if the panic batch threshold is exceeded.
  */
-static void hung_task_info(struct task_struct *t, unsigned long timeout,
+static void hung_task_info(struct task_struct *t,
 			   unsigned long this_round_count)
 {
 	trace_sched_process_hang(t);
@@ -274,7 +329,8 @@ static void hung_task_info(struct task_struct *t, unsigned long timeout,
 		pr_err("\"echo 0 > /proc/sys/kernel/hung_task_timeout_secs\""
 			" disables this message.\n");
 		sched_show_task(t);
-		debug_show_blocker(t, timeout);
+		hung_task_record_dumped(t);
+		debug_show_blocker(t);
 
 		if (!hung_task_warnings_budget && !hung_task_call_panic)
 			pr_info("hung_task: further per-task details suppressed until warning budget is reset (see sysctl kernel.hung_task_warnings)\n");
@@ -351,11 +407,12 @@ static void check_hung_uninterruptible_tasks(unsigned long timeout)
 			 */
 			atomic_long_inc(&sysctl_hung_task_detect_count);
 			this_round_count++;
-			hung_task_info(t, timeout, this_round_count);
+			hung_task_info(t, this_round_count);
 		}
 	}
  unlock:
 	rcu_read_unlock();
+	hung_task_clear_dumped();
 
 	if (!this_round_count) {
 		hung_task_warnings_budget =
-- 
2.39.5 (Apple Git-154)
