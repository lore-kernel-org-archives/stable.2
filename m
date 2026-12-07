Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660614;
	b=o0RDCrQ9coar1Jkga2LTsiaPcQ1czoAhl6DAoYjVCi/x4kNCiIW1ywZmoNd0MFcio7/t
	 WNt5RvOziXlttrt7ovTRl0V4AfW8Dgp9TdtkLCYh0pnK8uei8mZiSkrH8MSTR2rCiYO59
	 9ph3nGiNnO0xdEVw2GMbv4JTuQ5wurm+KD1rs+qlNB+bGLteOTpJSF8xAtzuKKtkwQa84
	 sJzh4MaHQjx2EOT54Xm3pt9T+c4oeIEXEJfGxhilEQ2SCZRP7lSLXgo0hD0Z5VKC4KZf/
	 epUvr+Kp8KFn77w/71a0lTE1YdoPxR5F1O2r/+HoebAuHp3711WJwaxN6QOr3lYCqHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660614;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=039TbK7w7KGLRUK3KrWh1PV/87rLu4fmShU/XWuUhF0=;
	b=iAnPBt2Uh/N/FT3OFeB9X6Ot3tt2wjzVftSQOU/Id1P9POC8acDHLbM0FUTCY1j4S8eO
	 V4eXTdWXGoFt2rLMqZvT4J29WT8OdJeNpiHDnKNKLEdinaWbHFeV570cmcz4hk1qDJLJ2
	 ptKRmjSAKfJWY3n6EGMvglBDDY2rmxvcJzM79r8QtCzxdDCZdAiEHzAhJYLhJ6GszcXxk
	 yitp3tXuS+sCpsTdXVMgKYay0wq+x4iSGwHx6WZ2/cOqLBnRWEz1Suu9DP2zehsJNpZgF
	 su6jxlf4+d6L18lkUYSXK8lUSLPSP8p2DI63GJBEYcOjEI/MxopjP9YkUK9l7ZHxyzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=fKrafqB4;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=3TNF6seK;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0BC960A2615;
	Mon,  7 Dec 2026 16:23:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0BC960A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=fKrafqB4;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=3TNF6seK
Date: Mon, 07 Dec 2026 16:23:30 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796660612;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=039TbK7w7KGLRUK3KrWh1PV/87rLu4fmShU/XWuUhF0=;
	b=fKrafqB4ecKZzsC0p+U6mSbxSyE/s7gPDhhuCJ8HZebA3++uphQeOiBRLFgMkFb3pXih+a
	hVbOhUs14my9Nj2CTk9Exu/9Fl4UUJqu0hLRvrB7leLR2zq/WsJCISCzXMVTDCNM+Pd3He
	L+2cFwFK1Xh9jKdJ+Wzxklpp7JkLhXXy1ipEIRt01xrQp/Z5dTwAxMRtEUIMBlSgHPflqK
	DZyt4xXH8ncN0YzIQtxGcTt7AoX45GtGhglbJMvZ33HAeytibEPUgjgmC3ZiT4eU+OSxsO
	/XbGR5+iK3xkLSsl0Rsr6Ciz6VGWVTPVgaKNZzDyRhalU7Nulvoh2hL+4uwFyA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796660612;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=039TbK7w7KGLRUK3KrWh1PV/87rLu4fmShU/XWuUhF0=;
	b=3TNF6seKiD6H3+xBrnxh4RT7S02iO9aPmLJiIvl2Pt3qTCZ/HLrqU6FR6Z+32/UhNsvo6M
	yoFhrNofoPm2bLBw==
From: "tip-bot2 for Mathieu Desnoyers" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: core/rseq] sched/mmcid: Add the allowed CPUs of each joining
 task to the mm
Cc: Thomas Gleixner <tglx@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Karl Mehltretter <kmehltretter@gmail.com>, stable@vger.kernel.org,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: =?utf-8?q?=3C2028d140af6c087af493dc576315e0c1d5904936=2E1796169?=
 =?utf-8?q?827=2Egit=2Emathieu=2Edesnoyers=40efficios=2Ecom=3E?=
References: =?utf-8?q?=3C2028d140af6c087af493dc576315e0c1d5904936=2E17961698?=
 =?utf-8?q?27=2Egit=2Emathieu=2Edesnoyers=40efficios=2Ecom=3E?=
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179666061080.2286038.12941486039899682953.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the core/rseq branch of tip:

Commit-ID:     3fad671745e3a2d549ce24a840f704be49e7eedb
Gitweb:        https://git.kernel.org/tip/3fad671745e3a2d549ce24a840f704be49e=
7eedb
Author:        Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
AuthorDate:    Tue, 01 Dec 2026 19:27:50 -05:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 07 Dec 2026 17:18:37 +01:00

sched/mmcid: Add the allowed CPUs of each joining task to the mm

max_cids, the CID range of an mm, depends on the number of CPUs its
tasks may run on. The mm keeps the union of the allowed CPUs of its
tasks. This set only grows. mm_init_cid() copies the allowed CPUs of
one task into a new mm. A task becomes a user of the mm when it joins
it in sched_mm_cid_fork(). Later affinity changes reach the mm through
mm_update_cpus_allowed(). Since
commit b0c3d51b54f8 ("sched/mmcid: Provide precomputed maximal value"),
it does nothing for an mm with no user.

So a change made between the copy and the join is lost. In this
sequence, task C runs on CPU 0 only and calls execve(). Its parent P
widens the affinity of C to CPUs 0-63:

  P (parent)                             C (in execve())
                                         exec_mmap()
                                           tsk->mm =3D new mm
                                           mm_init_cid(new mm, C)
                                             allowed CPUs of mm =3D 0
                                             nr_cpus_allowed =3D 1
  sched_setaffinity(C, CPUs 0-63)
    set_cpus_allowed_common()
      C->cpus_mask =3D CPUs 0-63
      mm_update_cpus_allowed(new mm)
        mm_cid.users =3D=3D 0: return
                                         sched_mm_cid_after_execve()
                                           sched_mm_cid_fork()
                                             mm_cid.users =3D 1
                                             nr_cpus_allowed stays 1

max_cids and pcpu_thrs of the new mm then derive from one allowed CPU.
So the mm switches to per CPU mode as soon as it has two threads. It
switches back only below pcpu_thrs users, which is 1, so it stays in
per CPU mode. There, each CPU keeps the CID it took. The CIDs stay
below the number of possible CPUs, but they are no longer compact.
Per-CID data in user space then spreads over more memory. In testing on
a 64-CPU guest, C ran one thread per CPU, then stopped all but two.
They read mm_cid 1 and 63, instead of values below 2.

A fork() child has the same window, between dup_mm() and
sched_mm_cid_fork(). clone3() with CLONE_INTO_CGROUP into a cpuset with
more CPUs hits it: cpuset_fork() changes the affinity of the child
there. In testing on tip sched/urgent, a process in a cpuset of two
CPUs created a child this way, into a cpuset of all CPUs. The child ran
one thread per CPU, then stopped all but two. In 43 of 80 attempts on
guests with 4 to 64 CPUs, one of the two read an mm_cid of 2 or more.
A child created by a parent already in the cpuset of all CPUs never
did.

Fix this by starting a new mm with no allowed CPUs. Each task adds its
own in sched_mm_cid_add_user() when it joins. The new mm of execve()
comes from mm_alloc(), which already calls mm_init_cid(). So
exec_mmap() no longer calls it.

When the join widens the mm in per CPU mode, it also recomputes
pcpu_thrs, as mm_update_cpus_allowed() does. Otherwise a race leaves a
stale threshold. An affinity change can store the new CPUs of a task
just before the task joins. The join adds them to the mm. The update
then finds nothing to add, and returns before its own recompute. The
mm would stay in per CPU mode too long. A Spin model of the CID
management found this race.

With this change, mm_cid_exec_affinity_test of this series passes on
guests with 4 to 64 CPUs. In the clone3() test above, no attempt read
an mm_cid of 2 or more, with this patch alone on tip sched/urgent.

"sched/mmcid: Serialize joins and exits with affinity changes by
pi_lock" relies on this change. It no longer updates the mm of a task
that has not joined yet, so the join must add the CPUs of the task.

[ tglx: Remove the now pointless @p argument from mm_alloc_cid() ]

Fixes: b0c3d51b54f8 ("sched/mmcid: Provide precomputed maximal value")
Suggested-by: Thomas Gleixner <tglx@kernel.org>
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Tested-by: Karl Mehltretter <kmehltretter@gmail.com>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/2028d140af6c087af493dc576315e0c1d5904936.17961=
69827.git.mathieu.desnoyers@efficios.com
---
 fs/exec.c                |  1 +-
 include/linux/mm_types.h |  9 +++----
 kernel/fork.c            |  2 +-
 kernel/sched/core.c      | 51 +++++++++++++++++++++++++++++----------
 4 files changed, 44 insertions(+), 19 deletions(-)

diff --git a/fs/exec.c b/fs/exec.c
index d188f01..20dea15 100644
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -892,7 +892,6 @@ static int exec_mmap(struct linux_binprm *bprm)
 	tsk->active_mm =3D mm;
 	tsk->mm =3D mm;
 	sched_cache_exec_mmap(tsk, mm);
-	mm_init_cid(mm, tsk);
 	exec_state =3D task_exec_state_replace(tsk, exec_state);
 	/*
 	 * This prevents preemption while active_mm is being loaded and
diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
index 1ed35d2..d8652f1 100644
--- a/include/linux/mm_types.h
+++ b/include/linux/mm_types.h
@@ -1624,14 +1624,14 @@ static inline unsigned long *mm_cidmask(struct mm_str=
uct *mm)
 	return (unsigned long *)cid_bitmap;
 }
=20
-void mm_init_cid(struct mm_struct *mm, struct task_struct *p);
+void mm_init_cid(struct mm_struct *mm);
=20
-static inline int mm_alloc_cid_noprof(struct mm_struct *mm, struct task_stru=
ct *p)
+static inline int mm_alloc_cid_noprof(struct mm_struct *mm)
 {
 	mm->mm_cid.pcpu =3D alloc_percpu_noprof(struct mm_cid_pcpu);
 	if (!mm->mm_cid.pcpu)
 		return -ENOMEM;
-	mm_init_cid(mm, p);
+	mm_init_cid(mm);
 	return 0;
 }
 # define mm_alloc_cid(...)	alloc_hooks(mm_alloc_cid_noprof(__VA_ARGS__))
@@ -1651,8 +1651,7 @@ static inline unsigned int mm_cid_size(void)
 /* Use 2 * NR_CPUS as worse case for static allocation. */
 # define MM_CID_STATIC_SIZE	(2 * sizeof(cpumask_t))
 #else /* CONFIG_SCHED_MM_CID */
-static inline void mm_init_cid(struct mm_struct *mm, struct task_struct *p) =
{ }
-static inline int mm_alloc_cid(struct mm_struct *mm, struct task_struct *p) =
{ return 0; }
+static inline int mm_alloc_cid(struct mm_struct *mm) { return 0; }
 static inline void mm_destroy_cid(struct mm_struct *mm) { }
 static inline unsigned int mm_cid_size(void)
 {
diff --git a/kernel/fork.c b/kernel/fork.c
index 8b108ed..7fb51cf 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -1137,7 +1137,7 @@ static struct mm_struct *mm_init(struct mm_struct *mm, =
struct task_struct *p)
 	if (init_new_context(p, mm))
 		goto fail_nocontext;
=20
-	if (mm_alloc_cid(mm, p))
+	if (mm_alloc_cid(mm))
 		goto fail_cid;
=20
 	if (mm_alloc_sched(mm))
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 080bbda..6a86ccc 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -10826,26 +10826,45 @@ static bool mm_update_max_cids(struct mm_struct *mm)
 	return true;
 }
=20
-static inline void mm_update_cpus_allowed(struct mm_struct *mm, const struct=
 cpumask *affmsk)
+/*
+ * Add @affmsk to the allowed CPUs of @mm. Return true if the set grew.
+ * Called from mm_update_cpus_allowed() on an affinity change, and from
+ * sched_mm_cid_add_user() when a task joins the MM CID management.
+ */
+static inline bool __mm_update_cpus_allowed(struct mm_struct *mm, const stru=
ct cpumask *affmsk)
 {
-	struct cpumask *mm_allowed;
-	struct mm_mm_cid *mc;
+	struct cpumask *mm_allowed =3D mm_cpus_allowed(mm);
+	struct mm_mm_cid *mc =3D &mm->mm_cid;
 	unsigned int weight;
=20
-	if (!mm || !READ_ONCE(mm->mm_cid.users))
-		return;
+	lockdep_assert_held(&mc->lock);
+
 	/*
 	 * mm::mm_cid::mm_cpus_allowed is the superset of each threads
 	 * allowed CPUs mask which means it can only grow.
 	 */
-	mc =3D &mm->mm_cid;
-	guard(raw_spinlock)(&mc->lock);
-	mm_allowed =3D mm_cpus_allowed(mm);
 	weight =3D cpumask_weighted_or(mm_allowed, mm_allowed, affmsk);
 	if (weight =3D=3D mc->nr_cpus_allowed)
-		return;
+		return false;
=20
 	WRITE_ONCE(mc->nr_cpus_allowed, weight);
+	return true;
+}
+
+static inline void mm_update_cpus_allowed(struct mm_struct *mm, const struct=
 cpumask *affmsk)
+{
+	struct mm_mm_cid *mc;
+
+	if (!mm || !READ_ONCE(mm->mm_cid.users))
+		return;
+
+	mc =3D &mm->mm_cid;
+	guard(raw_spinlock)(&mc->lock);
+
+	/* Apply the update and check whether deferred work if required */
+	if (!__mm_update_cpus_allowed(mm, affmsk))
+		return;
+
 	__mm_update_max_cids(mc);
 	if (!cid_on_cpu(mc->mode))
 		return;
@@ -10972,6 +10991,14 @@ static void mm_cid_fixup_tasks_to_cpus(void)
 static bool sched_mm_cid_add_user(struct task_struct *t, struct mm_struct *m=
m)
 {
 	lockdep_assert_held(&mm->mm_cid.lock);
+	/*
+	 * Update allowed CPUs to take any affinity change, which happened
+	 * before sched_mm_cid_fork() acquired the locks, into account.
+	 * In per CPU mode, also recompute pcpu_thrs for the wider set, as
+	 * mm_update_cpus_allowed() does.
+	 */
+	if (__mm_update_cpus_allowed(mm, &t->cpus_mask) && cid_on_cpu(mm->mm_cid.mo=
de))
+		mm->mm_cid.pcpu_thrs =3D mm_cid_calc_pcpu_thrs(&mm->mm_cid);
=20
 	t->mm_cid.active =3D 1;
 	hlist_add_head(&t->mm_cid.node, &mm->mm_cid.user_list);
@@ -11163,11 +11190,11 @@ static void mm_cid_irq_work(struct irq_work *work)
 	schedule_work(&mm->mm_cid.work);
 }
=20
-void mm_init_cid(struct mm_struct *mm, struct task_struct *p)
+void mm_init_cid(struct mm_struct *mm)
 {
 	mm->mm_cid.max_cids =3D 0;
 	mm->mm_cid.mode =3D 0;
-	mm->mm_cid.nr_cpus_allowed =3D p->nr_cpus_allowed;
+	mm->mm_cid.nr_cpus_allowed =3D 0;
 	mm->mm_cid.users =3D 0;
 	mm->mm_cid.pcpu_thrs =3D 0;
 	mm->mm_cid.update_deferred =3D 0;
@@ -11176,7 +11203,7 @@ void mm_init_cid(struct mm_struct *mm, struct task_st=
ruct *p)
 	mm->mm_cid.irq_work =3D IRQ_WORK_INIT_HARD(mm_cid_irq_work);
 	INIT_WORK(&mm->mm_cid.work, mm_cid_work_fn);
 	INIT_HLIST_HEAD(&mm->mm_cid.user_list);
-	cpumask_copy(mm_cpus_allowed(mm), &p->cpus_mask);
+	cpumask_clear(mm_cpus_allowed(mm));
 	bitmap_zero(mm_cidmask(mm), num_possible_cpus());
 }
 #else /* CONFIG_SCHED_MM_CID */
