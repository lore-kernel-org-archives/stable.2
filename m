Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340374;
	b=wgrrvNOlC7ZnrT2v1swIpIe5BXdvauWyMEeE5zOEbjhJHdqZoxoV9VpQds+OfGf0tlWK
	 6BE63MV/zQ+nLeyZkXQzr+pLORX6z3Khe14WTkYB6gZDFrxi4OyCdTdDpOngRZsWVFZzm
	 P3Wt6UvVI+AeWsNqP80WiDKVxbJw3+KnJQD6cToWTUxOotWISP7v7GurrM9xXR0ZFOy/4
	 VDizMc6PuzyfVX/giMXE6ZJlSWBUDW4ZYVTcT5RJmlsbHVZYH8eL224+y5zb7WV0gDaCi
	 jek6kkIEVetKOxCOq+BlcyuYxEPLsiPrkMfDqkcbA91I6tN99f7yv+lruKzpK8xLr9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340374;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WsanRF1E6CdacyaphVVVupPKZz7PucLSEGj4U/ke/UU=;
	b=FmSIuoeFddhfBnnK4NpSohcKyKOpdE18o56uXdHuBjL+xSN44vKh794n17vREcLm5xPG
	 UIEdISxZ1xjGwUCn+w+t72akttXj3izK93V95Uks8+vzb+9ILEM20LJtDqxJ/UVFJw0jE
	 ZDz5VG9XHXj3UBe2d4Q5ZDdW8/V54voxGdo1nPKj5MFgy+9GfPjgbNLNgZWcbtAeXvmQB
	 FgJdJztnFL5ukxp4cpBvi+AYvb4IVaHSE5+/aH8/4z4S1RM1IATEsJ88/GBjjy9HwZ0ur
	 1mAn5/mqRf3MhllEtS8QJeyV7+/be/WWi02i4zVzd1SkM0vvQpP9AZPPD5C+0jGi+EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a6Eoe4H1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93BFD606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:12:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a6Eoe4H1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD0A11F00936;
	Tue, 15 Dec 2026 13:12:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340374;
	bh=WsanRF1E6CdacyaphVVVupPKZz7PucLSEGj4U/ke/UU=;
	h=Subject:To:Cc:From:Date;
	b=a6Eoe4H19XYRAshFYDFFY4Hpy4HpjrqUoWSBh9JP+W1I+SK+ZSWesWf3LI9Vc8fkG
	 fTorElV3m1RwSm5IJ5wPpJyCTxpLw7WCbAv2gmRqntD5p9PwPRsokwd4zjAdMQDtjF
	 ZwLVJFcmcsNcFj1GhJ5T+UgCNwWJpWPwNhPNChSs=
Subject: FAILED: patch "[PATCH] sched_ext: Don't enable a task twice when it migrates during" failed to apply to 7.3-stable tree
To: hang.zhengyang1010@gmail.com,tj@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:04:19 +0100
Message-ID: <2026121519-unabashed-victory-1d77@gregkh>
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


The patch below does not apply to the 7.3-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-7.3.y
git checkout FETCH_HEAD
git cherry-pick -x c65f28c86c4b80643df67e5835c2f6fc3e9dbefa
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121519-unabashed-victory-1d77@gregkh' --subject-prefix 'PATCH 7.3.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From c65f28c86c4b80643df67e5835c2f6fc3e9dbefa Mon Sep 17 00:00:00 2001
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Date: Sat, 5 Dec 2026 03:04:27 +0000
Subject: [PATCH] sched_ext: Don't enable a task twice when it migrates during
 fork

A cgroup.procs write can migrate a new task between cgroup_post_fork()
and scx_post_fork(), while it is still in SCX_TASK_INIT. If the new
cgroup belongs to another scheduler, scx_rehome_task() sets the task
READY there and, on the ext class, enables it. scx_post_fork() then does
the same again, so ops.enable() runs twice, or the state check warns
about READY -> READY.

Leave such a task at INIT in scx_rehome_task() and let scx_post_fork()
finish it under the rq lock, as the previous patch made it do.

Fixes: bf9dee58ab56 ("sched_ext: Re-home tasks on cgroup migration")
Cc: stable@vger.kernel.org # v7.3+
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Signed-off-by: Tejun Heo <tj@kernel.org>

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 4750b73c2e59..2fed78e6928e 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -4970,10 +4970,10 @@ void scx_post_fork(struct task_struct *p)
 		 * Enable @p now if it is on the ext class. Otherwise,
 		 * switching_to_scx() enables it if it ever switches over.
 		 *
-		 * A class switch before this point leaves enabling @p to us.
-		 * Set %READY and test the class under the rq lock it holds, so
-		 * that it can't run between the two and enable @p twice or not
-		 * at all.
+		 * Only we move @p from %INIT to %READY. Until then, a class
+		 * switch or a re-home leaves enabling @p to us. Set %READY and
+		 * test the class under the rq lock they hold, so that neither
+		 * can run between the two and enable @p twice or not at all.
 		 */
 		rq = task_rq_lock(p, &rf);
 		scx_set_task_state(p, SCX_TASK_READY);
diff --git a/kernel/sched/ext/sub.c b/kernel/sched/ext/sub.c
index 7c069a289766..ac4743e5f610 100644
--- a/kernel/sched/ext/sub.c
+++ b/kernel/sched/ext/sub.c
@@ -1638,16 +1638,27 @@ void drain_descendants(struct scx_sched *sch)
  * @to: sched taking over @p, @p's init on it already complete
  * @p: task to re-home
  *
- * Exit @p from its current sched and switch it over to @to, overriding the
- * state to %SCX_TASK_READY to account for the already completed init. A task
- * on a non-ext class, possible under an %SCX_OPS_SWITCH_PARTIAL root, stays
- * %READY and is enabled by switching_to_scx() if it switches over.
+ * Exit @p from its current sched and switch it over to @to, normally overriding
+ * the state to %SCX_TASK_READY to account for the already completed init. A
+ * task on a non-ext class, possible under an %SCX_OPS_SWITCH_PARTIAL root,
+ * stays %READY and is enabled by switching_to_scx() if it switches over.
+ *
+ * The exception is a task still being forked, which a cgroup migration can
+ * reach between cgroup_post_fork() and scx_post_fork(), at %SCX_TASK_INIT.
+ * scx_post_fork() makes @p %READY on @to and enables it if it is on the ext
+ * class, so leave @p at %INIT. Making @p %READY here too would enable it twice
+ * or trigger a READY -> READY validation failure.
  */
 static void scx_rehome_task(struct scx_sched *to, struct task_struct *p)
 {
+	u32 state;
+
 	lockdep_assert_held(&p->pi_lock);
 	lockdep_assert_rq_held(task_rq(p));
 
+	/* the exit and re-init below overwrite it, read it first */
+	state = scx_get_task_state(p);
+
 	scx_prepare_task_sched_change(p);
 	scoped_guard (sched_change, p,
 		      DEQUEUE_SAVE | DEQUEUE_MOVE | DEQUEUE_NOCLOCK) {
@@ -1655,9 +1666,11 @@ static void scx_rehome_task(struct scx_sched *to, struct task_struct *p)
 		scx_set_task_state(p, SCX_TASK_INIT_BEGIN);
 		scx_set_task_state(p, SCX_TASK_INIT);
 		scx_set_task_sched(p, to);
-		scx_set_task_state(p, SCX_TASK_READY);
-		if (p->sched_class == &ext_sched_class)
-			scx_enable_task(to, p);
+		if (state != SCX_TASK_INIT) {
+			scx_set_task_state(p, SCX_TASK_READY);
+			if (p->sched_class == &ext_sched_class)
+				scx_enable_task(to, p);
+		}
 	}
 }
 

