Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354219;
	b=qcAHhe3YtIYIC5RYoEkDaKpLcjboi28GvogtyTMeLIR0K1mvSDgRAVFjs8napBuPoWta
	 JrFvuaIP7BgpuPyGEcHjshZlUZg+R8R6zSZeq7+w9zamQ79aG/KfK1fsPLUudaoTUclKX
	 yrRpXK/xd3BFor3pzA0zPMH3ypyUwV9B6gvjvuK+gRnRBLxOR1uBm+cEi04MwYsUQxuOT
	 dN3aeyACBmbWM3UkIU+giIPGxYUI6kOIre3rwTH6uYm1hFzLoa1Nsv824ya1fs1oofcBw
	 ehO7NaKZ0iXJ9SQ1PeNJfG2B5lrDqQ1WopbINjtMqFSo0rJMe4tAO7bz12RjmxVlVFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354219;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZS2598iuBcJrSPnu8GAGRr9IXQ/mR3cj4qyexsdE/7I=;
	b=QkjZRBirBL2LF2EU1RB3bFdQv2WaPnU7zcC5NJVYhNliVapani0+MCKQ21YSaFEMi6MM
	 7jtFaIV/Ql+OmjIRYvMULjLDqVUBFHDdLFHthGkdH8herQcER5hgzJP9g1VNsjh+F+/bZ
	 iKgngYhceSzE6AaQTAp08+gkmV4VaVh5Djo1CyEbp4plhNUcoDKkymFBDwkeszP88I5f8
	 QLtqviw6wLnEGcuJE6xpvXAmq7rjG4rdUlYIGt3On2PBXy0nofBs5LpzMagXxvNpv61tg
	 uEXnqYB4qKpT7srOeFBTIaALaojg3DRePBfW6ShvDWHmnl2AfFjC1QYs6ayWqHCZv2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L2Li06tT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F197606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:03:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L2Li06tT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A526A1F00936;
	Tue, 15 Dec 2026 17:03:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797354219;
	bh=ZS2598iuBcJrSPnu8GAGRr9IXQ/mR3cj4qyexsdE/7I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L2Li06tTVF1PQqQ9nTczBfzd3ZkwkR3lHVLzJe+kQifVu/sAJjcYbHar1uDyDHlhe
	 wUmI0KQYCMAJEbWTheKNX4EB0a0h7S1LxrqKbpbthBY5DJG0f7J5OrrsyP8ylvc06K
	 KPHVPDtdZtH+alNwLyZgbQZeB9s/knSFQCnuOF0+i107xd/5l6gtrXmMMuhfQDBeft
	 dwptYT4GEmegOiqDN8jFMS/JmickuZNwWzUVf3cTlmB1RvwLD8erRdczihDdXuE2N6
	 QQCh1KTxNZ6Eqrd9Af5Jr5awABGnkM/i+hlp1S8Fjjug6lWtbXnozLT4x+3IFy9Ark
	 EubtObqRZBtOw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Hang Zhengyang <hang.zhengyang1010@gmail.com>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y] sched_ext: Don't enable or disable a task being forked on class changes
Date: Tue, 15 Dec 2026 12:03:37 -0500
Message-ID: <20261215170311.771733-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121523-passport-coauthor-db60@gregkh>
References: <2026121523-passport-coauthor-db60@gregkh>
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

From: Hang Zhengyang <hang.zhengyang1010@gmail.com>

[ Upstream commit 8c8dc4ec717f2ec7cb883b691f67c715e7d2b02a ]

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
[ sashal: Omitted the separate scx_reset_task_fields() call because scx_disable_task() already calls it. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/sched/ext/ext.c | 50 ++++++++++++++++++++++++++++--------------
 1 file changed, 33 insertions(+), 17 deletions(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 6e448f25b1ced..dba65cc3f45b7 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -4383,21 +4383,23 @@ int scx_fork(struct task_struct *p, struct kernel_clone_args *kargs)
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
@@ -4534,7 +4536,15 @@ static void switching_to_scx(struct rq *rq, struct task_struct *p)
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
@@ -4547,6 +4557,8 @@ static void switching_to_scx(struct rq *rq, struct task_struct *p)
 
 static void switched_from_scx(struct rq *rq, struct task_struct *p)
 {
+	u32 state;
+
 	/*
 	 * A class change of the running task: sched_change_begin() put @p with
 	 * no successor, which leaves rq->scx.sched set.
@@ -4563,11 +4575,15 @@ static void switched_from_scx(struct rq *rq, struct task_struct *p)
 	 * parent's own teardown). There is nothing to disable; calling
 	 * scx_disable_task() would WARN on the non-%ENABLED state and trigger a
 	 * NONE -> READY validation failure.
-	 */
-	if (scx_get_task_state(p) == SCX_TASK_NONE)
-		return;
-
-	scx_disable_task(scx_task_sched(p), p);
+	 *
+	 * %INIT means @p is being forked and hasn't been enabled.
+	 * scx_disable_task() would WARN and call ops.disable() without a
+	 * matching ops.enable(). scx_post_fork() will find @p off the ext class
+	 * and leave it %READY.
+	 */
+	state = scx_get_task_state(p);
+	if (state != SCX_TASK_NONE && state != SCX_TASK_INIT)
+		scx_disable_task(scx_task_sched(p), p);
 }
 
 static void switched_to_scx(struct rq *rq, struct task_struct *p) {}
-- 
2.53.0

