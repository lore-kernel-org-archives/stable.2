Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340384;
	b=49c1xYaUPJFBF3Tod8G8ItSTxpKAeSoFl23kvaRTWj4BHQBzxTw+r+ddtYMmnBz+vXGH
	 hPc0tcmhFJ4sDnqOqNNEjNiqwjP/+PbjMzcOt+1K9y6AZUNUBC7luOyecyeDhnaiE1YNN
	 GB/Xq+tgWiJS46SB6K7f4H3w6DP0lrYTnQOO4rBp8q55W0UXgrg75Ru/NtENF5p/2GTrL
	 cj8SopB6PZ+r7dlh2wrsR3rANbOLKhAs60kk50al5wJB8sqOl8sB4KiACF7RxodI2Gvp/
	 wEm0tNvxB4sb4U/m5hsS1Cn3VM7Tye7ejaRY47P+hraWcIi1c0yJlvbSdpkc0dogW2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340384;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=C0B2BNL29I8OkyZFYbaMAaziFjC3bLG0KYZP58ETRTE=;
	b=Eu6Pcj6RnXkyefo/W8qyZaHPzixMHjoOfLsSOVhRCoEanSIjAnYhP7wSJjcCDe3VSwlu
	 /mTDc71oV0NOvNkrVkx6CNoOExJUO0FnXqnMZbp4xg10SUgKn5gWjbfdknpECaRq6xRb9
	 5/EHNrzNG3szpaxlb7PWy3cG9krvnqHAcQzKHPFrovJQE1TipPIjmP3jC3gpd/qyTBbp1
	 0SGSJ5gW8x3J0kNWy+PeZbyyAmdkrERG8rSSv2Pm8A1QI/fSRufMH5RR1cHJL3iZSsH/L
	 aEyGPoAKYPa6W2M5z1oTchQtQioV4oy4WwaozwXkWGh7p9rzhy4ntNXtyGKFjHiI97Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=buyvDQeF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AFB7606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:13:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=buyvDQeF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4C671F00936;
	Tue, 15 Dec 2026 13:13:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340384;
	bh=C0B2BNL29I8OkyZFYbaMAaziFjC3bLG0KYZP58ETRTE=;
	h=Subject:To:Cc:From:Date;
	b=buyvDQeFDidSvAr+kStKLn/H+gb5qhvqmDuYL4VOe9TTSCR2L+xbyglxvmEnVQ0j8
	 l+dJ0fPS6DwGrWWqryVF7lAcU5y1fB7RUbRC3RFb6jFTsuLQaGeoK+dyAh+Omh0v3V
	 ppi3JfwNO0Lb6x8g/WDoItaf22uEYaedIPiiukJg=
Subject: FAILED: patch "[PATCH] sched_ext: Don't enable or disable a task being forked on" failed to apply to 6.18-stable tree
To: hang.zhengyang1010@gmail.com,tj@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:04:24 +0100
Message-ID: <2026121524-spoiler-amplifier-c2a3@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 8c8dc4ec717f2ec7cb883b691f67c715e7d2b02a
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121524-spoiler-amplifier-c2a3@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 8c8dc4ec717f2ec7cb883b691f67c715e7d2b02a Mon Sep 17 00:00:00 2001
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Date: Sat, 5 Dec 2026 03:04:26 +0000
Subject: [PATCH] sched_ext: Don't enable or disable a task being forked on
 class changes

A new task is visible by PID before scx_post_fork() runs and stays in
SCX_TASK_INIT until then. If another task moves it to or off the ext
class with sched_setscheduler() in that window, switching_to_scx()
enables it or switched_from_scx() disables it, and scx_post_fork() then
makes its own transition. ops.enable() runs twice, or ops.disable() runs
for a task that was never enabled, and the state check warns:

  [    8.241338] sched_ext: Invalid task state transition 0x4000000 -> 0x8000000 for scxfk[266]

Leave such a task to scx_post_fork() in both callbacks, and make
scx_post_fork() set READY and check the class under the rq lock that
the callbacks hold.

Fixes: f0e1a0643a59 ("sched_ext: Implement BPF extensible scheduler class")
Cc: stable@vger.kernel.org # v6.12+
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Signed-off-by: Tejun Heo <tj@kernel.org>

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 3bfeb35b002b..4750b73c2e59 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -4963,21 +4963,23 @@ int scx_fork(struct task_struct *p, struct kernel_clone_args *kargs)
 void scx_post_fork(struct task_struct *p)
 {
 	if (scx_init_task_enabled) {
-		scx_set_task_state(p, SCX_TASK_READY);
+		struct rq_flags rf;
+		struct rq *rq;
 
 		/*
-		 * Enable the task immediately if it's running on sched_ext.
-		 * Otherwise, it'll be enabled in switching_to_scx() if and
-		 * when it's ever configured to run with a SCHED_EXT policy.
+		 * Enable @p now if it is on the ext class. Otherwise,
+		 * switching_to_scx() enables it if it ever switches over.
+		 *
+		 * A class switch before this point leaves enabling @p to us.
+		 * Set %READY and test the class under the rq lock it holds, so
+		 * that it can't run between the two and enable @p twice or not
+		 * at all.
 		 */
-		if (p->sched_class == &ext_sched_class) {
-			struct rq_flags rf;
-			struct rq *rq;
-
-			rq = task_rq_lock(p, &rf);
+		rq = task_rq_lock(p, &rf);
+		scx_set_task_state(p, SCX_TASK_READY);
+		if (p->sched_class == &ext_sched_class)
 			scx_enable_task(scx_task_sched(p), p);
-			task_rq_unlock(rq, p, &rf);
-		}
+		task_rq_unlock(rq, p, &rf);
 	}
 
 	scoped_guard(raw_spinlock_irq, &scx_tasks_lock) {
@@ -5114,7 +5116,15 @@ static void switching_to_scx(struct rq *rq, struct task_struct *p)
 	if (task_dead_and_done(p))
 		return;
 
-	scx_enable_task(sch, p);
+	/*
+	 * A task being forked is %INIT until scx_post_fork(), which enables it
+	 * if it is on the ext class by then. Enabling it here as well would
+	 * call ops.enable() twice. Root enable and re-homing take other tasks
+	 * through %INIT without dropping the rq lock, so no other task can be
+	 * %INIT here.
+	 */
+	if (scx_get_task_state(p) != SCX_TASK_INIT)
+		scx_enable_task(sch, p);
 
 	/*
 	 * set_cpus_allowed_scx() is not called while @p is associated with a
@@ -5127,6 +5137,8 @@ static void switching_to_scx(struct rq *rq, struct task_struct *p)
 
 static void switched_from_scx(struct rq *rq, struct task_struct *p)
 {
+	u32 state;
+
 	/*
 	 * A class change of the running task: sched_change_begin() put @p with
 	 * no successor, which leaves rq->scx.sched set.
@@ -5144,10 +5156,16 @@ static void switched_from_scx(struct rq *rq, struct task_struct *p)
 	 * scx_disable_task() would WARN on the non-%ENABLED state and trigger a
 	 * NONE -> READY validation failure.
 	 *
-	 * Either way, reset @p after ops.disable() has seen the final values. A
-	 * %NONE @p can still be a rescuee under the parent.
+	 * %INIT means @p is being forked and hasn't been enabled.
+	 * scx_disable_task() would WARN and call ops.disable() without a
+	 * matching ops.enable(). scx_post_fork() will find @p off the ext class
+	 * and leave it %READY.
+	 *
+	 * In all cases, reset @p after ops.disable() has seen the final values.
+	 * A %NONE @p can still be a rescuee under the parent.
 	 */
-	if (scx_get_task_state(p) != SCX_TASK_NONE)
+	state = scx_get_task_state(p);
+	if (state != SCX_TASK_NONE && state != SCX_TASK_INIT)
 		scx_disable_task(scx_task_sched(p), p);
 	scx_reset_task_fields(rq, p);
 }

