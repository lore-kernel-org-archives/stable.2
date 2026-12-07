Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660612;
	b=UtnlcovVaI7PkD4IfP5vZcEcB7uSliG3bx8BjduDrJ0PSM/CY3BLRidk8ypJWtVnAY/d
	 WVB3LczDjYDKcrziL4rgjBGbviR227JUEyOVnusUc1r0SWDdXFkM6w9UssVN/qX1cBDo4
	 LjWXgSNVKFYhPOuxP27qB24K3N3qbISuYMiFJLfHHtK1FmrHbdyZW3vAB0KZq1MdxkkZc
	 boFL+2cqZiz1xd4M1WqsMQ+SS2IaKhsxaW0dUbx5QHKc1tQAYgep6ICNUxrzSPbtG0ZZE
	 TLO9rVbHTBsGdQXfOsZHpQXrgGdCFCH+Pw633TH1CCLPxEVI4ysqvctNoVQcovShv1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660612;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=DpTBur7orEUzKBUWXpjVaUTPtFpyBzgty880gIXlbbI=;
	b=AaAB2AKOs4GUMnXUT5kHzogmQMEWRsZQ3XBVI9XsEI5BuHQYVql50orV1pwfiIIyS8Bg
	 dQimJbBpU7y2YWXpj+xRSag0tWD5NRsbbthqtwEfGMcy6mLXGKp1ajsNHboow2+ItnkwS
	 DHkB/1Y4bOidWcra13TGbeJJ/9Fdc//enHPOYoRLNMRZqLh25Z823zRyAnSHQv5lAK9kC
	 C6aw6DYOVQ6FV8FBKA5n8RtnwSvWPvZOTkPnIFFxVd40r7cOVBkNdc0XVjeZe7jFZraEj
	 nE7quTSaAFZZ8zimBN81reTqQnAn01CsQKVKXOhR7nQcxzvhWnsrF4WWK8R+w9E0cYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ZjKVKbxQ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=VaDyK4ZQ;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BDFB60A262E;
	Mon,  7 Dec 2026 16:23:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BDFB60A262E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ZjKVKbxQ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=VaDyK4ZQ
Date: Mon, 07 Dec 2026 16:23:29 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796660611;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DpTBur7orEUzKBUWXpjVaUTPtFpyBzgty880gIXlbbI=;
	b=ZjKVKbxQuyqaK0bB1aAJh3q88dG7swvWyodqS2R9zk0GtJkq/yyXaFanNzlmOPXDNzp2re
	jiVoM7kXBwOvsegZuPtLvd2J7s5tcK2L9cklpc5YvwwqRCFsdCEudl7lL+GwOZrIQ+8y5/
	EJFAyyu4mPw6Tm5GYaOlqudBcqdJBGAS8W2cVODlxkBPC2JGAwM+PX9BpmEvo2NwORgxDt
	wkgAVCNdoUpLVGdL53GEkW4hvis9OXEYDXYPR/K2csCuiQOHCjrJ4cE3akDRW/4grh1h0/
	I4G9wAOYVuCl8VHDWLR8B8cROSF2m7gFwRffwRyQFVZU7MMiTWN3iWGkk+PN8g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796660611;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DpTBur7orEUzKBUWXpjVaUTPtFpyBzgty880gIXlbbI=;
	b=VaDyK4ZQgGStfdMJ/Rv8bGG67PHHvXDxD/hrvWEGmdvF/En/6HzgTFfxIf1U+qsU/6XaEF
	LY4rJDMICyLsO/Aw==
From: "tip-bot2 for Mathieu Desnoyers" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: core/rseq] sched/mmcid: Serialize joins and exits with affinity
 changes by pi_lock
Cc: Weiming Shi <bestswngs@gmail.com>,  <co+cab19e2ebe4d535a@bugs.sh>,
 Thomas Gleixner <tglx@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Karl Mehltretter <kmehltretter@gmail.com>, stable@vger.kernel.org,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: =?utf-8?q?=3C863f228c8f0ed0dec6e8aaf0e67c0daa014ed1c9=2E1796169?=
 =?utf-8?q?827=2Egit=2Emathieu=2Edesnoyers=40efficios=2Ecom=3E?=
References: =?utf-8?q?=3C863f228c8f0ed0dec6e8aaf0e67c0daa014ed1c9=2E17961698?=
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
Message-ID: <179666060925.2286038.6040388585470761103.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the core/rseq branch of tip:

Commit-ID:     4c08ec641272716f0f0f0a14a6753eea0b6c2c32
Gitweb:        https://git.kernel.org/tip/4c08ec641272716f0f0f0a14a6753eea0b6=
c2c32
Author:        Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
AuthorDate:    Tue, 01 Dec 2026 19:27:51 -05:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 07 Dec 2026 17:18:37 +01:00

sched/mmcid: Serialize joins and exits with affinity changes by pi_lock

An mm keeps the union of the allowed CPUs of its tasks, to bound its
CIDs. set_cpus_allowed_common() adds the new CPUs of a task to p->mm
with mm_update_cpus_allowed(). Commit 7e019dcc470f ("sched: Improve
cache locality of RSEQ concurrency IDs for intermittent workloads") put
this update under p->pi_lock and the runqueue lock. These locks do not
keep p->mm alive.

In this example, task T runs execve() on CPU 0. Its old mm has no other
user. Task A calls sched_setaffinity() on T from CPU 1. The kernel has
CONFIG_FUTEX=3Dn.

  CPU 0 (T)                                CPU 1 (A)
                                           sched_setaffinity(T)
                                             task_rq_lock(T)
                                             set_cpus_allowed_common()
                                               mm =3D T->mm (the old mm)
  exec_mmap()
    sched_mm_cid_before_execve()
      T leaves the old mm
    T->mm =3D the new mm
    sched_mm_cid_after_execve()
      T joins the new mm
    futex_exec_done(): empty
  setup_new_exec()
    mmput(the old mm): the old mm is freed
                                               mm_update_cpus_allowed(mm)
                                                 reads mm->mm_cid.users:
                                                 use after free

Weiming Shi reported this with KASAN. Any process which may change the
affinity of T can trigger it. Without KASAN, the update would write to
freed memory.

Since commit c5f0bc9fd1ce ("futex/pi: Plug private futex exec() race"),
this needs CONFIG_FUTEX=3Dn. Otherwise futex_exec_done() takes
T->pi_lock, and CPU 0 waits there for CPU 1.

Two more windows of this kind exist. Neither was reproduced on a
kernel:
- A kthread can switch to another mm with kthread_unuse_mm() and
  kthread_use_mm(). It then drops its lazy reference on the old mm in
  mmdrop_lazy_tlb(). No rq lock is held there. So the old mm can be
  freed under the same update, on any architecture. A review of the code
  found this.
- The Spin model reaches the same window in exit_mm(), with
  CONFIG_MMU_LAZY_TLB_SHOOTDOWN (powerpc). Elsewhere, the lazy TLB
  reference of the task keeps the mm alive until a context switch.

A Spin model of the CID management reaches a second race after
"sched/mmcid: Add the allowed CPUs of each joining task to the mm". It
was not reproduced on a kernel. Here task T on CPU 0 is the first
task to join mm M. It joins in execve() or as a fork() child. Task A
widens the CPUs of T from CPU 1.

  CPU 0 (T)                                CPU 1 (A)
  sched_mm_cid_fork(T)
    takes M->mm_cid.lock
    sched_mm_cid_add_user()
      __mm_update_cpus_allowed(M, &T->cpus_mask)
        M gets the old CPUs of T
                                           sched_setaffinity(T)
                                             task_rq_lock(T)
                                             set_cpus_allowed_common()
                                               T->cpus_mask =3D the new CPUs
                                               mm_update_cpus_allowed(M)
                                                 M->mm_cid.users =3D=3D 0: re=
turn
      M->mm_cid.users =3D 1
    releases M->mm_cid.lock

M misses the new CPUs. Its IDs are then no longer compact, as described
in that patch.

Fix both by taking p->pi_lock around mm_cid.lock in sched_mm_cid_fork()
and sched_mm_cid_exit(). p->mm_cid.active then changes only under
pi_lock. mm_update_cpus_allowed() takes the task instead of the mm. It
does nothing when the task is not active. A task leaves the CID
management of its mm before it switches or drops the mm. It joins the
new mm after the switch. A kthread never joins. So while pi_lock is
held, the mm of an active task cannot change. This also closes the two
windows above: neither a kthread nor an exited task is active. A join
reads the allowed CPUs under pi_lock, so it sees every earlier affinity
change. A later change finds the task active and updates the mm.

An affinity change to a task which is not active yet no longer reaches
the mm. Examples are sched_setaffinity() on a new task, and clone3()
with CLONE_INTO_CGROUP into another cpuset. The join widens the mm
instead, and recomputes pcpu_thrs in per CPU mode.

The same model reaches the use after free without this change, and not
with it. No test of this series reproduces the use after free.

Fixes: 7e019dcc470f ("sched: Improve cache locality of RSEQ concurrency IDs f=
or intermittent workloads")
Reported-by: Weiming Shi <bestswngs@gmail.com>
Reported-by: <co+cab19e2ebe4d535a@bugs.sh>
Suggested-by: Thomas Gleixner <tglx@kernel.org>
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Tested-by: Karl Mehltretter <kmehltretter@gmail.com>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/863f228c8f0ed0dec6e8aaf0e67c0daa014ed1c9.17961=
69827.git.mathieu.desnoyers@efficios.com
Closes: https://lore.kernel.org/all/20261110183809.3308868-1-bestswngs@gmail.=
com/
---
 kernel/sched/core.c | 51 ++++++++++++++++++++++++++++++++------------
 1 file changed, 38 insertions(+), 13 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 6a86ccc..fea9aec 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -2811,7 +2811,7 @@ out_unlock:
 	return 0;
 }
=20
-static inline void mm_update_cpus_allowed(struct mm_struct *mm, const cpumas=
k_t *affmask);
+static inline void mm_update_cpus_allowed(struct task_struct *p, const struc=
t cpumask *affmsk);
=20
 /*
  * sched_class::set_cpus_allowed must do the below, but is not required to
@@ -2826,7 +2826,7 @@ void set_cpus_allowed_common(struct task_struct *p, str=
uct affinity_context *ctx
=20
 	cpumask_copy(&p->cpus_mask, ctx->new_mask);
 	p->nr_cpus_allowed =3D cpumask_weight(ctx->new_mask);
-	mm_update_cpus_allowed(p->mm, ctx->new_mask);
+	mm_update_cpus_allowed(p, ctx->new_mask);
=20
 	/*
 	 * Swap in a new user_cpus_ptr if SCA_USER flag set
@@ -10649,6 +10649,11 @@ void call_trace_sched_update_nr_running(struct rq *r=
q, int count)
  *			mm_update_cpus_allowed(). Nests in mm_cid::mutex
  *			and runqueue lock.
  *
+ * task::pi_lock:	Serializes the updates of task::mm_cid::active
+ *			with mm_update_cpus_allowed(). task::mm_cid::active
+ *			is written with task::pi_lock and mm::mm_cid::lock
+ *			held. task::pi_lock is taken first.
+ *
  * The mm_cidmask bitmap is not protected by any of the mm::mm_cid locks
  * and can only be modified with atomic operations.
  *
@@ -10828,8 +10833,9 @@ static bool mm_update_max_cids(struct mm_struct *mm)
=20
 /*
  * Add @affmsk to the allowed CPUs of @mm. Return true if the set grew.
- * Called from mm_update_cpus_allowed() on an affinity change, and from
- * sched_mm_cid_add_user() when a task joins the MM CID management.
+ * Called from mm_update_cpus_allowed() on an affinity change of an active
+ * task, and from sched_mm_cid_add_user() when a task joins the MM CID
+ * management.
  */
 static inline bool __mm_update_cpus_allowed(struct mm_struct *mm, const stru=
ct cpumask *affmsk)
 {
@@ -10851,18 +10857,28 @@ static inline bool __mm_update_cpus_allowed(struct =
mm_struct *mm, const struct c
 	return true;
 }
=20
-static inline void mm_update_cpus_allowed(struct mm_struct *mm, const struct=
 cpumask *affmsk)
+static inline void mm_update_cpus_allowed(struct task_struct *p, const struc=
t cpumask *affmsk)
 {
-	struct mm_mm_cid *mc;
+	lockdep_assert_held(&p->pi_lock);
=20
-	if (!mm || !READ_ONCE(mm->mm_cid.users))
+	/*
+	 * p::mm_cid::active is updated with pi_lock and mm_cid::lock held. So
+	 * pi_lock is sufficient to check the active bit. If the active bit is
+	 * not set then the task is either not involved or exiting.
+	 *
+	 * An active task leaves the MM CID management before it drops or
+	 * replaces p->mm. So while pi_lock is held, p->mm of an active task
+	 * stays valid.
+	 */
+	if (!p->mm_cid.active)
 		return;
=20
-	mc =3D &mm->mm_cid;
+	struct mm_mm_cid *mc =3D &p->mm->mm_cid;
+
 	guard(raw_spinlock)(&mc->lock);
=20
 	/* Apply the update and check whether deferred work if required */
-	if (!__mm_update_cpus_allowed(mm, affmsk))
+	if (!__mm_update_cpus_allowed(p->mm, affmsk))
 		return;
=20
 	__mm_update_max_cids(mc);
@@ -10990,6 +11006,7 @@ static void mm_cid_fixup_tasks_to_cpus(void)
=20
 static bool sched_mm_cid_add_user(struct task_struct *t, struct mm_struct *m=
m)
 {
+	lockdep_assert_held(&t->pi_lock);
 	lockdep_assert_held(&mm->mm_cid.lock);
 	/*
 	 * Update allowed CPUs to take any affinity change, which happened
@@ -11017,9 +11034,12 @@ static void sched_mm_cid_fork(struct task_struct *t)
 	WARN_ON_ONCE(t->mm_cid.cid !=3D MM_CID_UNSET);
=20
 	guard(mutex)(&mm->mm_cid.mutex);
-	scoped_guard(raw_spinlock_irq, &mm->mm_cid.lock) {
+	/* Protect against concurrent affinity changes */
+	scoped_guard(raw_spinlock_irq, &t->pi_lock) {
 		struct mm_cid_pcpu *pcp =3D this_cpu_ptr(mm->mm_cid.pcpu);
=20
+		guard(raw_spinlock)(&mm->mm_cid.lock);
+
 		/* First user ? */
 		if (!mm->mm_cid.users) {
 			sched_mm_cid_add_user(t, mm);
@@ -11053,6 +11073,7 @@ static void sched_mm_cid_fork(struct task_struct *t)
=20
 static bool sched_mm_cid_remove_user(struct task_struct *t)
 {
+	lockdep_assert_held(&t->pi_lock);
 	lockdep_assert_held(&t->mm->mm_cid.lock);
=20
 	t->mm_cid.active =3D 0;
@@ -11106,7 +11127,9 @@ void sched_mm_cid_exit(struct task_struct *t)
 	scoped_guard(mutex, &mm->mm_cid.mutex) {
 		/* mm_cid::mutex is sufficient to protect mm_cid::users */
 		if (likely(mm->mm_cid.users > 1)) {
-			scoped_guard(raw_spinlock_irq, &mm->mm_cid.lock) {
+			/* Protect against concurrent affinity changes */
+			scoped_guard(raw_spinlock_irq, &t->pi_lock) {
+				guard(raw_spinlock)(&mm->mm_cid.lock);
 				if (!__sched_mm_cid_exit(t))
 					return;
 				/*
@@ -11120,8 +11143,10 @@ void sched_mm_cid_exit(struct task_struct *t)
 			mm_cid_fixup_cpus_to_tasks(mm);
 			return;
 		}
+
 		/* Last user */
-		scoped_guard(raw_spinlock_irq, &mm->mm_cid.lock) {
+		scoped_guard(raw_spinlock_irq, &t->pi_lock) {
+			guard(raw_spinlock)(&mm->mm_cid.lock);
 			/*
 			 * Ignore mode change. There is nothing to do as the MM
 			 * is going away in the common case.
@@ -11207,7 +11232,7 @@ void mm_init_cid(struct mm_struct *mm)
 	bitmap_zero(mm_cidmask(mm), num_possible_cpus());
 }
 #else /* CONFIG_SCHED_MM_CID */
-static inline void mm_update_cpus_allowed(struct mm_struct *mm, const struct=
 cpumask *affmsk) { }
+static inline void mm_update_cpus_allowed(struct task_struct *p, const struc=
t cpumask *affmsk) { }
 static inline void sched_mm_cid_fork(struct task_struct *t) { }
 #endif /* !CONFIG_SCHED_MM_CID */
=20
