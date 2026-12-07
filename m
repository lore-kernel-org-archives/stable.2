Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660617;
	b=eChc8osWl6mYBpfeDMBTYQxt934vdbtZEVNUm1l8NELtt+XoZyZVz90Xm9YToxCIWm9m
	 0exRY0zfOjbLe1SzYLy3H8eQsbGm9WZDQs+YPaty3uFA/UsFasas3OLgrnqA7SziZG+JG
	 l7P2HBepC7UDmJP/31LtTmli5kgqKf7fIvcX7omS6MVOIfYNqH7oMkZuqVYnh8dMH0uJc
	 4lc1WCpzgJXpc2vQDrMpe2AC2ISkR9Ym8r5Bd0V/2mAysE0BnYqtdUsgt/nZbFsIA4r+3
	 c7+tdcHc+EzbEcWSfUZIGju1sHKLzpw2g02mEMmNUpn68WGT3s8lv2FkKOkxKHLuSJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660617;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=1uomkfLFbpNruGExiWP0efQs5uJd4oUmK4eDYqUOGPE=;
	b=sKMoHF/O47ZdWDy4kyC1kIzO/C7DaVh0ojvKTa4pbNKW6uLdZgyXOEehg7JJs/EOsEsN
	 cYBhxu9OelTFq5iz1Q8aMTwJwcx6dOIzOMNP32USb4JCZuNqb9sH+W4mqSCIvVGuHUWHn
	 9y0NX5lJAipuAZnudLeaUp3e27HWMkuggXejKKwOz/o1X3Un4MJ0PpA+HtwgZUJG4XlYg
	 Jp3cLegoKQFIo01ScSSwhygHr9XpbKZJmxcTspVJEU3OeuYI4dNtyp3NofmkdlcapkBg5
	 oBuzgTxSpelQ1sL+8tkJxp3bWA7JMbxNd3YMtE948YfU00ODgsknuZSqOy9Vr1m9Plw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=xW16t4go;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=K8yEWRaj;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B63A606A33E;
	Mon,  7 Dec 2026 16:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B63A606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=xW16t4go;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=K8yEWRaj
Date: Mon, 07 Dec 2026 16:23:32 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796660614;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1uomkfLFbpNruGExiWP0efQs5uJd4oUmK4eDYqUOGPE=;
	b=xW16t4goe618WJVK07jACb1CeEX5WyuLUGKxgy+YbiMkyYj/DLsSIhCLYv/R1cS5KZLTu2
	g0NV1SXv09/BAK6gZZV2v2xNMKv2kwFxwvCHL6pKB8TdK/mU/Cl6UbAQ+8ogMsfvEaXy6J
	svuIlyYUcxRy90sP8Yb6o06VvxsJCtNsblvzg3ML4/ATgyk6ybtLQQ6XzeznlSc+mBxiNy
	hYpHfoku8+HcAogyGknjr0Vyb1VzDIrViyiYbEVOqjJYMi7G22qirriTO7yVULGi7ePq0M
	x9xYk5g/9RgBNF89lr9MgcZlknZv4i6rzR/6VwYVtvKk6XM3DhOvfTzkL8cpng==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796660614;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1uomkfLFbpNruGExiWP0efQs5uJd4oUmK4eDYqUOGPE=;
	b=K8yEWRaj+JgomKK/+zL0bMn4OTZo3wr7ZSEXVwGnlCvkwH5rArMi1vHKcPTG6QIB9ypLwW
	giXO3iVxeMBelHAw==
From: "tip-bot2 for Mathieu Desnoyers" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: core/rseq] sched/mmcid: Move the execve() hooks into exec_mmap()
Cc: Thomas Gleixner <tglx@kernel.org>,
 Karl Mehltretter <kmehltretter@gmail.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, stable@vger.kernel.org,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: =?utf-8?q?=3Cbe70a178db85ef74c1c8366e235ed43ecfeac546=2E1796169?=
 =?utf-8?q?827=2Egit=2Emathieu=2Edesnoyers=40efficios=2Ecom=3E?=
References: =?utf-8?q?=3Cbe70a178db85ef74c1c8366e235ed43ecfeac546=2E17961698?=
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
Message-ID: <179666061245.2286038.5786531398908109322.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the core/rseq branch of tip:

Commit-ID:     0d47f7f041cc4de53e4342d15db2840e919cd95d
Gitweb:        https://git.kernel.org/tip/0d47f7f041cc4de53e4342d15db2840e919=
cd95d
Author:        Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
AuthorDate:    Tue, 01 Dec 2026 19:27:49 -05:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 07 Dec 2026 17:18:37 +01:00

sched/mmcid: Move the execve() hooks into exec_mmap()

bprm_execve() makes the task leave the CID management of its mm at the
start of execve(). The task joins again at the end: the new mm on
success, the old one on failure.

sched_mm_cid_fork() handles the join. It is written for a fork() child,
which does not run yet. In per CPU mode the child gets no CID there. It
takes the CID of its CPU when it is scheduled in. When the join
switches the mode, the forking task runs the fixups. These are
mm_cid_fixup_tasks_to_cpus() and mm_cid_fixup_cpus_to_tasks(). A
successful execve() fits this design. The task is the first user of a
new mm, and the first user gets its CID at once.

A failed execve() does not fit. The task rejoins its old mm while it
runs. A failure before de_thread() leaves the other threads alive. The
CPUs can also still own CIDs of the old mm. This has three effects:

1. In per CPU mode, the task returns to user space with no CID. It
   reads an mm_cid of 0x80000000 until its next context switch. A
   program that indexes per-CID data with it would read out of bounds.
   mm_cid_execve_test of this series found it.

2. Per CPU mode can last down to one user. This happens with two or
   three possible CPUs, or when the mm counts one allowed CPU. The mm
   can count one allowed CPU while its task runs on other CPUs.
   mm_update_cpus_allowed() ignores an affinity change while the mm has
   no user, as inside a failed execve(). When that last user leaves,
   sched_mm_cid_exit() frees only the CID of its own CPU. Other CPUs
   keep theirs. The rejoin then takes a new CID, and a CID leaks. Case 2
   of mm_cid_execve_test of this series shows it: a single thread reads
   mm_cid 1. The comment above run_child_widened() in that test has the
   sequence as a diagram. On an earlier tip, a guest with two CPUs
   locked up after such a leak. This was not reproduced on tip
   sched/urgent.

3. The rejoin can switch the mm to per CPU mode. If the other users
   hold every CID, only the fixups can free one. The task runs them
   itself, and it can be preempted before them. A and B are two threads
   on CPUs 0 and 1 of a machine with two possible CPUs. The mm is in
   per task mode. C is the vfork() child of B:

   CPU 0                                CPU 1
   A: execve()
      sched_mm_cid_before_execve(A)
      users 2 -> 1, frees the CID of A
                                        B: vfork()
                                           sched_mm_cid_fork(C)
                                           users 1 -> 2, C takes a CID
                                           B and C hold both CIDs
   A: execve() fails
      sched_mm_cid_after_execve(A)
      sched_mm_cid_fork(A)
      users 2 -> 3, switch to per CPU mode
   A: is preempted before
      mm_cid_fixup_tasks_to_cpus()
   A: is scheduled in again
      mm_cid_schedin(A)
      no CID on A or on CPU 0
      mm_get_cid() loops

   A model in the Spin model checker found this. A reproducer makes a
   SCHED_FIFO task wake every 50us to preempt A. On tip sched/urgent,
   it hung each of four guests with two CPUs. On a fifth guest, the
   QEMU monitor showed a CPU in mm_get_cid() under __schedule().

Fix this by moving both hooks into exec_mmap(). The task leaves the old
mm after mm_exit_exec_release(). By then, de_thread() has killed the
other threads. Another process may still share the old mm: a vfork()
parent, or a task created with CLONE_VM and without CLONE_THREAD. The
leave is then an ordinary exit of one user. The task joins the new mm
once it is installed.

In between, only down_write_killable() and mmap_read_lock_killable()
can fail, and only with a pending SIGKILL. The task then dies. A tracer
cannot cancel a SIGKILL. It could cancel the SIGSEGV which
bprm_execve() forces on other failures past the point of no return. So
a task never rejoins its old mm. The last user no longer needs to free
the CID of its CPU in sched_mm_cid_exit().

Karl Mehltretter found that earlier versions of this change broke under
ptrace and with vfork(). He proposed the placement in exec_mmap().

With this change, mm_cid_execve_test, mm_cid_transition_test and
mm_cid_window_test no longer read 0x80000000 on guests with 2 to 64
CPUs. Case 2 of mm_cid_execve_test no longer leaks a CID. The
SCHED_FIFO reproducer completed 20000 attempts on each of four guests
with two CPUs.

Fixes: 653fda7ae73d ("sched/mmcid: Switch over to the new mechanism")
Suggested-by: Thomas Gleixner <tglx@kernel.org>
Suggested-by: Karl Mehltretter <kmehltretter@gmail.com>
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Tested-by: Karl Mehltretter <kmehltretter@gmail.com>
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/awyrCYBrJS-CuBE8@gmail.com/
Link: https://patch.msgid.link/be70a178db85ef74c1c8366e235ed43ecfeac546.17961=
69827.git.mathieu.desnoyers@efficios.com
---
 fs/exec.c           | 13 ++++++++++---
 kernel/sched/core.c | 12 ++++++------
 2 files changed, 16 insertions(+), 9 deletions(-)

diff --git a/fs/exec.c b/fs/exec.c
index 8d2b14e..d188f01 100644
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -858,6 +858,15 @@ static int exec_mmap(struct linux_binprm *bprm)
 	/* Clean up futexes and release the mm */
 	mm_exit_exec_release(tsk, old_mm);
=20
+	/*
+	 * The below lock acquisitions can only fail due to a SIGKILL. In
+	 * that case the task will die and even PTRACE won't be able to
+	 * resurrect it. So this is the safest place to leave MM CID
+	 * management as there is no way that this will go back to user
+	 * space.
+	 */
+	sched_mm_cid_before_execve(current);
+
 	ret =3D down_write_killable(&tsk->signal->exec_update_lock);
 	if (ret)
 		return ret;
@@ -908,6 +917,7 @@ static int exec_mmap(struct linux_binprm *bprm)
 	} else {
 		mmdrop_lazy_tlb(active_mm);
 	}
+	sched_mm_cid_after_execve(current);
 	futex_exec_done(tsk);
 	return 0;
 }
@@ -1853,7 +1863,6 @@ static int bprm_execve(struct linux_binprm *bprm)
 	 */
 	check_unsafe_exec(bprm);
 	current->in_execve =3D 1;
-	sched_mm_cid_before_execve(current);
=20
 	sched_exec();
=20
@@ -1866,7 +1875,6 @@ static int bprm_execve(struct linux_binprm *bprm)
 	if (retval < 0)
 		goto out;
=20
-	sched_mm_cid_after_execve(current);
 	rseq_execve(current);
 	/* execve succeeded */
 	current->in_execve =3D 0;
@@ -1885,7 +1893,6 @@ out:
 	if (bprm->point_of_no_return && !fatal_signal_pending(current))
 		force_fatal_sig(SIGSEGV);
=20
-	sched_mm_cid_after_execve(current);
 	rseq_force_update();
 	current->in_execve =3D 0;
=20
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 04b62c1..080bbda 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -10997,7 +10997,7 @@ static void sched_mm_cid_fork(struct task_struct *t)
 		if (!mm->mm_cid.users) {
 			sched_mm_cid_add_user(t, mm);
 			t->mm_cid.cid =3D mm_get_cid(mm);
-			/* Required for execve() */
+			/* Required for execve() as the task is running */
 			pcp->cid =3D t->mm_cid.cid;
 			return;
 		}
@@ -11095,10 +11095,10 @@ void sched_mm_cid_exit(struct task_struct *t)
 		}
 		/* Last user */
 		scoped_guard(raw_spinlock_irq, &mm->mm_cid.lock) {
-			/* Required across execve() */
-			if (t =3D=3D current)
-				mm_cid_transit_to_task(t, this_cpu_ptr(mm->mm_cid.pcpu));
-			/* Ignore mode change. There is nothing to do. */
+			/*
+			 * Ignore mode change. There is nothing to do as the MM
+			 * is going away in the common case.
+			 */
 			sched_mm_cid_remove_user(t);
 		}
 	}
@@ -11115,7 +11115,7 @@ void sched_mm_cid_exit(struct task_struct *t)
 	cancel_work_sync(&mm->mm_cid.work);
 }
=20
-/* Deactivate MM CID allocation across execve() */
+/* Deactivate MM CID allocation across execve() switching the MM */
 void sched_mm_cid_before_execve(struct task_struct *t)
 {
 	sched_mm_cid_exit(t);
