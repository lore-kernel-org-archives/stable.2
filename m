Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632491;
	b=Dx3rRQ80RyYGZg4q6pmYQh+GfvPmW2mSXPEHRd/saW1Ask35Ss1Q74d+e1vXnwzwVim7
	 VNVYGzRLsheTul3nBJqCcskAH9yWEMaXMT2HGs+6RzE+tqHYXQVCJ8r047jMFDdjClZGO
	 x/ljtJ9TqkR3la5pPRdBcbrkoL93ssjaiEKxjxIoOZ7YdYIg6aT2dioR1xdO6DVmZuBPg
	 GGLive3PadIF/NhNKow+tZ6nAEuZnjvVRGRs745cosZwKN0f9A1BeFURhpVTHHvnEnHcz
	 ZiK5UXCZ0yETfJ61kgOmPo6wISWfTLMtjmogah3BYJGFQQIcA3KA5k+w4nks387ZUfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632491;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2iZ/D5TdswbIXWvippyJ/J4y52FqOpXPABm5wCWykTg=;
	b=ECtyu/rfPl8+JAciHrrTT0m0jEMZUNhPrTlmhwwX4KZlWTQELAtJOy3edY67ydcm8NLX
	 wtJbcW4/8M2diKUB0QKrknP1Xt0AyGg6pb3VQRn17cxlewQoh3cwk1Rn0xEVCYqT8Jrp6
	 uhODBDw3DWOsaWRjW2hrTWAGis7UBC3yt4zDrPgwR2GYr5EYq6rVtirglBU58b6Thc3R8
	 hA7EiYnFz2K5ivfe82/qqx43jYxyXoKxoxBsgi3KZgriUXj5PBNBFsfg3bHihrd14EcWR
	 66Ypmzbx2fBiRWNP1qB/Yz1vwjwOwfQQoNMVLGtzEwrWXi/+vRcgq8YqHYOfsn07L1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KpGAxCQ9;
	arc=none smtp.remote-ip=95.215.58.53
Received: from mta1.migadu.com (out-53.mta1.migadu.com [95.215.58.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C3DC606A321
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 08:34:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C3DC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KpGAxCQ9
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4sIRQRl/YyN63OwbWthuKJGQVaraWAxJeGIXjg3D0iY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796632488; v=1; x=1797237288;
 b=KpGAxCQ9xNP6+h3Bf+UT5h6sQju8vFHajd3X0L6//C4QHU/cw1h2GWNXOUYtxNz7VpwBZTSk
 2gRihq1Im35QkA4pFJntxVZdpuoDn078CgMJCpT6zWrN9YcxmsuvRh58Xo3Erw/zn9+g+SAGoem
 ZDxsmu+KoqSEnR2rFSfpjY1s=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id dfc9ab1ac37bb9a1;
	Mon, 07 Dec 2026 08:34:48 +0000
X-Mizu-Trace-ID: dfc9ab1ac37bb9a1
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: zhujia.zj@bytedance.com
Cc: akpm@linux-foundation.org,
	lance.yang@linux.dev,
	mhiramat@kernel.org,
	pmladek@suse.com,
	senozhatsky@chromium.org,
	atomlin@atomlin.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] hung_task: avoid losing hung blocker stack on budget exhaustion
Date: Mon,  7 Dec 2026 16:34:38 +0800
Message-ID: <20261207083438.84769-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261207051706.25100-1-zhujia.zj@bytedance.com>
References: <20261207051706.25100-1-zhujia.zj@bytedance.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On Mon, Dec 07, 2026 at 01:17:06PM +0800, Jia Zhu wrote:
>Commit 1440648c0fee ("hung_task: dump blocker task if it is not hung")
>skips dumping the lock owner's stack in debug_show_blocker() when
>task_is_hung() is true, assuming the outer scan will dump it later. If
>the hung_task_warnings budget runs out before the outer scan reaches the
>owner, its call trace is never printed (and remains suppressed while the
>stall persists). This happens both when remaining budget is 1 and under
>the default budget of 10, since copy_process() appends new tasks to the
>tail of init_task.tasks, placing long-lived waiters ahead of a newly
>spawned owner (e.g. holding cgroup_mutex, s_umount, or i_rwsem).
>
>Fix this by tracking tasks already dumped during the current scan in a
>fixed-size array of task_struct pointers (pinned with get_task_struct()
>across rcu_lock_break() and released after rcu_read_unlock()). Keep
>logging every waiter-to-owner line and dump the owner on first sight
>instead of calling task_is_hung(), while keeping formal hung-task
>reports (including a hung owner's own report and next-hop blocker if
>budget remains) and warning budget accounting unchanged, falling back to
>duplicate blocker dumps if the array fills.
>
>This also avoids repeatedly dumping the same non-hung owner (such as an
>owner sleeping interruptibly or killably in FUSE/NFS requests, woken
>periodically in writeback waits, or CFS-throttled) and avoids updating
>last_switch_count and last_switch_time outside the outer scan.

Thanks!

I'd expect such cases to be fairly rare ... A blocker has to be hung as
well, and we have to run out of budget before reaching it.

If you're worried about missing those stacks, why not just set
hung_task_warnings to -1 or a sufficiently large value?

I wouldn't expect to see hung tasks all that often anyway. When khungtaskd
fires, something is already wrong and needs looking into, regardless of
budget.

As for blocker dedup, I haven't seen a simple way to do it. Adding a
cache, extra task references and per-scan cleanup feels like too much
code for what it buys us ...

Cheers, Lance

>Fixes: 1440648c0fee ("hung_task: dump blocker task if it is not hung")
>Cc: stable@vger.kernel.org
>Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
>---
> kernel/hung_task.c | 73 +++++++++++++++++++++++++++++++++++++++++-----
> 1 file changed, 65 insertions(+), 8 deletions(-)
>
>diff --git a/kernel/hung_task.c b/kernel/hung_task.c
>index b8554aedc589b..d55523c985f04 100644
>--- a/kernel/hung_task.c
>+++ b/kernel/hung_task.c
>@@ -146,7 +146,48 @@ static bool task_is_hung(struct task_struct *t, unsigned long timeout)
> }
> 
> #ifdef CONFIG_DETECT_HUNG_TASK_BLOCKER
>-static void debug_show_blocker(struct task_struct *task, unsigned long timeout)
>+/*
>+ * Per-scan cache of tasks whose stack trace has already been dumped.
>+ * Default hung_task_warnings is 10 (each dumping the hung task and at
>+ * most one direct blocker), so 32 slots cover typical configurations
>+ * without dynamic allocation. Accessed only by khungtaskd.
>+ */
>+#define HUNG_TASK_DUMPED_MAX 32
>+
>+static struct task_struct *dumped_tasks[HUNG_TASK_DUMPED_MAX];
>+static unsigned int nr_dumped_tasks;
>+
>+static bool hung_task_already_dumped(const struct task_struct *t)
>+{
>+	unsigned int i;
>+
>+	for (i = 0; i < nr_dumped_tasks; i++) {
>+		if (dumped_tasks[i] == t)
>+			return true;
>+	}
>+	return false;
>+}
>+
>+static void hung_task_record_dumped(struct task_struct *t)
>+{
>+	if (hung_task_already_dumped(t) ||
>+	    nr_dumped_tasks >= HUNG_TASK_DUMPED_MAX)
>+		return;
>+
>+	get_task_struct(t);
>+	dumped_tasks[nr_dumped_tasks++] = t;
>+}
>+
>+static void hung_task_clear_dumped(void)
>+{
>+	while (nr_dumped_tasks > 0) {
>+		nr_dumped_tasks--;
>+		put_task_struct(dumped_tasks[nr_dumped_tasks]);
>+		dumped_tasks[nr_dumped_tasks] = NULL;
>+	}
>+}
>+
>+static void debug_show_blocker(struct task_struct *task)
> {
> 	struct task_struct *g, *t;
> 	unsigned long owner, blocker, blocker_type;
>@@ -223,14 +264,29 @@ static void debug_show_blocker(struct task_struct *task, unsigned long timeout)
> 			       t->pid, rwsem_blocked_by);
> 			break;
> 		}
>-		/* Avoid duplicated task dump, skip if the task is also hung. */
>-		if (!task_is_hung(t, timeout))
>+		/*
>+		 * Dump the blocker's stack once per scan so that a hung
>+		 * blocker is still captured if the warning budget runs out
>+		 * before the outer scan reaches it, while avoiding repeated
>+		 * dumps when multiple waiters share the same blocker.
>+		 */
>+		if (!hung_task_already_dumped(t)) {
> 			sched_show_task(t);
>+			hung_task_record_dumped(t);
>+		}
> 		return;
> 	}
> }
> #else
>-static inline void debug_show_blocker(struct task_struct *task, unsigned long timeout)
>+static inline void debug_show_blocker(struct task_struct *task)
>+{
>+}
>+
>+static inline void hung_task_record_dumped(struct task_struct *t)
>+{
>+}
>+
>+static inline void hung_task_clear_dumped(void)
> {
> }
> #endif
>@@ -238,13 +294,12 @@ static inline void debug_show_blocker(struct task_struct *task, unsigned long ti
> /**
>  * hung_task_info - Print diagnostic details for a hung task
>  * @t: Pointer to the detected hung task.
>- * @timeout: Timeout threshold for detecting hung tasks
>  * @this_round_count: Count of hung tasks detected in the current iteration
>  *
>  * Print structured information about the specified hung task, if warnings
>  * are enabled or if the panic batch threshold is exceeded.
>  */
>-static void hung_task_info(struct task_struct *t, unsigned long timeout,
>+static void hung_task_info(struct task_struct *t,
> 			   unsigned long this_round_count)
> {
> 	trace_sched_process_hang(t);
>@@ -274,7 +329,8 @@ static void hung_task_info(struct task_struct *t, unsigned long timeout,
> 		pr_err("\"echo 0 > /proc/sys/kernel/hung_task_timeout_secs\""
> 			" disables this message.\n");
> 		sched_show_task(t);
>-		debug_show_blocker(t, timeout);
>+		hung_task_record_dumped(t);
>+		debug_show_blocker(t);
> 
> 		if (!hung_task_warnings_budget && !hung_task_call_panic)
> 			pr_info("hung_task: further per-task details suppressed until warning budget is reset (see sysctl kernel.hung_task_warnings)\n");
>@@ -351,11 +407,12 @@ static void check_hung_uninterruptible_tasks(unsigned long timeout)
> 			 */
> 			atomic_long_inc(&sysctl_hung_task_detect_count);
> 			this_round_count++;
>-			hung_task_info(t, timeout, this_round_count);
>+			hung_task_info(t, this_round_count);
> 		}
> 	}
>  unlock:
> 	rcu_read_unlock();
>+	hung_task_clear_dumped();
> 
> 	if (!this_round_count) {
> 		hung_task_warnings_budget =
>-- 
>2.39.5 (Apple Git-154)
>
