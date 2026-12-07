Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642465;
	b=RYHJyAsu5Iy727X4fdGLshbht/glEfN2jRV8bUIJnkBAWHJNT+675f6fa/8Dad/bj03I
	 p1c44fipOUrXjGgmgmSLHDKXo9VlnHTGlZ6egW09lih1G1G+Yf8MBlDA7TVQRbhTrYQG2
	 GjTcywUQT+Z5GbzhYMznEW36grhl3CVzG4SL1bH4A7CHRdCOTofVGutmTkLv3VJjJi1v+
	 THGBt40NCXNf4rEAtL0ioohDz3qLcw6vzTj6xysN/ymuOBEnvuhC/S/nboMmBwvpjZ87N
	 QFRKmAMlbCQ3ITREBv1hdM8y9u0cYqROK+Ds44OEW/eVmR5cCRv+Bv9UurkILwQ/Rrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642465;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=mIuq/Obh5appR1/EM7RRoFo3YznMK4waqy6Lo/FeCQU=;
	b=TEPEo3O/dGJIPuKqtCITGtydd4+ua3fjM9UA8JVb4SHtqSlOVRyg2Kkp25Hg7W5JBE5/
	 hRzQ+UwwA2et1b6+pZvwkQ/N96vV9el1+Zvp7E3mfKFfDWTlHHdouY5DUjzpMpFnY2U1q
	 Pdq0ECA9s/s/D4aS8ZBuVgyWm7olSy8fFrJ0I63aJ/J7PaFT7vTpWbkWV6DXHf5uYuRai
	 y8PEfX4vGJD85jTY61dUcvxc2utk15g/gPb+Iu/IkS8E+cRC0RN9Lp+4zysZwRtr+gShH
	 r/WptNLaC+nDTfzTtfAfCQUCo7VFnuNnM8iOVgDBiNlznwpyvWrIEEsNR3Zzoia33FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=CM935Ovd;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=LghZR2SK;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44950606A31D;
	Mon,  7 Dec 2026 11:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44950606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=CM935Ovd;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=LghZR2SK
Date: Mon, 07 Dec 2026 11:21:01 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796642463;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mIuq/Obh5appR1/EM7RRoFo3YznMK4waqy6Lo/FeCQU=;
	b=CM935OvdRmsIpQPD6MxbDNILPjFHFiyHck07xAZSz8fEEe+hxGmvK00X6yTAo4KzZNqdFb
	xDglcmQLBx3O7f1A403+EkyX/kBXHNlC2E/srlNgcIzco96eglnl31/b0CrFM7gWCKPz4O
	5yVqB5WHoJpMrHp7ow0FXPXnuyGUte1tYVHWDyw+tagDaEslGWPi1Izfc6/eRWOeE9HVLp
	XYV2fBPEyyiqVqEVzBErUeF2A/J1JIbZNSxFihLZNWZr963SFe3pHNIGqw8O3ub5h+NMu4
	vqRdLBEekuabYGRW76lD3f/zqjJJXea5AkRP3ijM0+Qwtllh/TyhjgXjC2sHWQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796642463;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mIuq/Obh5appR1/EM7RRoFo3YznMK4waqy6Lo/FeCQU=;
	b=LghZR2SKVqip+dUrBM5Djrl1R/UkKanehvwu6++l/JVMcALGOjR0jOXd6UxzDA500ARS6i
	Hv8J8uyoX/i1/0AA==
From: "tip-bot2 for Thomas Gleixner" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: locking/futex] futex/pi: Don't attach to tasks without MM
Cc: Daniel Wade <danjwade95@gmail.com>, Thomas Gleixner <tglx@kernel.org>,
 stable@vger.kernel.org, x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <87mrqongak.ffs@fw13>
References: <87mrqongak.ffs@fw13>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179664246157.2286038.4204837241475667295.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the locking/futex branch of tip:

Commit-ID:     7e7e9aa97c2347afa08a5e92eecb8a9a77bca2de
Gitweb:        https://git.kernel.org/tip/7e7e9aa97c2347afa08a5e92eecb8a9a77b=
ca2de
Author:        Thomas Gleixner <tglx@kernel.org>
AuthorDate:    Wed, 02 Dec 2026 11:11:15 +01:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 07 Dec 2026 12:18:11 +01:00

futex/pi: Don't attach to tasks without MM

Daniel debugged and reported the following issue with user mode helper
threads and PI futexes:

attach_to_pi_owner() uses the TID stored in the futex word to find and
attach to the owner task. It only rejects attaching to tasks which have
PF_KTHREAD set.

But a usermode helper thread runs with PF_KTHREAD cleared and has
initially no MM. The task's TID is already visible in user space before
it can acquire a MM in exec_mmap(), so user space can set the TID as
owner of a shared futex in a file mapping, invoke futex(LOCK_PI) and
attach a pi_state() to the task.

That's initially harmless, but if the user mode helper exits before
acquiring a MM or reaches mm_exit_exec_release() in begin_new_exec() the
futex cleanup observes the pi_state and invokes exit_pi_state_list().

exit_pi_state_list() invokes guard(private_hash, current->mm), which tries
to take a reference on the MM's private futex hash resulting in a NULL
pointer dereference.

Daniel proposed to check for tsk::mm in attach_to_pi_owner() after the
futex state checks to distinguish it from a exiting task which cleared the
MM pointer. That works, but that would require a WRITE_ONCE/READ_ONCE()
annotation for storing tsk::mm to keep KCSAN silent and it works around the
underlying problem:

copy_process() initializes tsk::futex.state unconditionally to
FUTEX_STATE_OK. That's inconsistent for tasks which do not have a MM when
started.

Fix this by:

   - Adding a new state FUTEX_STATE_NOMM
   - Making make the state initialization conditional on tsk::mm
   - Rejecting the attachment on a task with state FUTEX_STATE_NOMM.

Additionally provide sanity checks in futex_exit_exec_release() to catch
cases which end up there with inconsistent state.

Fixes: 80367ad01d93 ("futex: Add basic infrastructure for local task local ha=
sh")
Reported-by: Daniel Wade <danjwade95@gmail.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/87mrqongak.ffs@fw13
Closes: https://patch.msgid.link/20261116132622.34793-1-danjwade95@gmail.com
---
 include/linux/futex.h |  3 ++-
 kernel/futex/core.c   | 37 +++++++++++++++++++++++++++++++++----
 kernel/futex/pi.c     | 11 ++++++++++-
 3 files changed, 45 insertions(+), 6 deletions(-)

diff --git a/include/linux/futex.h b/include/linux/futex.h
index a895d8c..5cee821 100644
--- a/include/linux/futex.h
+++ b/include/linux/futex.h
@@ -61,6 +61,7 @@ union futex_key {
=20
 #ifdef CONFIG_FUTEX
 enum {
+	FUTEX_STATE_NOMM,
 	FUTEX_STATE_OK,
 	FUTEX_STATE_EXITING,
 	FUTEX_STATE_DEAD,
@@ -70,7 +71,7 @@ static inline void futex_init_task(struct task_struct *tsk)
 {
 	memset(&tsk->futex, 0, sizeof(tsk->futex));
 	INIT_LIST_HEAD(&tsk->futex.pi_state_list);
-	tsk->futex.state =3D FUTEX_STATE_OK;
+	tsk->futex.state =3D tsk->mm ? FUTEX_STATE_OK : FUTEX_STATE_NOMM;
 	mutex_init(&tsk->futex.exit_mutex);
 }
=20
diff --git a/kernel/futex/core.c b/kernel/futex/core.c
index a240638..adf512a 100644
--- a/kernel/futex/core.c
+++ b/kernel/futex/core.c
@@ -1549,6 +1549,25 @@ static void futex_cleanup_end(struct task_struct *tsk)
 	mutex_unlock(&tsk->futex.exit_mutex);
 }
=20
+/* This is safe lockless because all accessed state is thread local */
+static bool futex_exit_required(struct task_struct *tsk)
+{
+	switch (tsk->futex.state) {
+	case FUTEX_STATE_NOMM:
+		WARN_ON_ONCE(!list_empty(&tsk->futex.pi_state_list));
+		return false;
+	case FUTEX_STATE_OK:
+		return !WARN_ON_ONCE(!tsk->mm);
+	case FUTEX_STATE_EXITING:
+	case FUTEX_STATE_DEAD:
+		WARN_ON_ONCE(1);
+		return false;
+	default:
+		WARN_ON_ONCE(1);
+		return false;
+	}
+}
+
 /*
  * Invoked from mm_exit_exec_release() to cleanup the robust lists and pi st=
ate
  * of the outgoing task.
@@ -1564,9 +1583,17 @@ static void futex_cleanup_end(struct task_struct *tsk)
  *
  * After the task has switched to the new mm it sets it to
  * FUTEX_STATE_OK again in futex_exec_done().
+ *
+ * This also covers the case of a user mode helper, which starts with no MM =
and
+ * acquires a MM in exec(). The task's TID is visible to user space before t=
hat
+ * point, so user space could attach a PI futex to the task. That's prevente=
d in
+ * attach_to_pi_owner() due to their initial tsk::futex::state =3D=3D FUTEX_=
STATE_NOMM.
  */
 void futex_exit_exec_release(struct task_struct *tsk)
 {
+	if (!futex_exit_required(tsk))
+		return;
+
 	futex_cleanup_begin(tsk);
 	futex_cleanup(tsk);
 	futex_cleanup_end(tsk);
@@ -1581,11 +1608,13 @@ void futex_exec_done(struct task_struct *tsk)
 	 * This store does not have to take tsk::futex::exit_mutex because the
 	 * phase where waiters block on it during state FUTEX_STATE_EXITING has
 	 * been finished when futex_cleanup_end() set the state to
-	 * FUTEX_STATE_DEAD.
+	 * FUTEX_STATE_DEAD. The same applies to (user mode helper) tasks which
+	 * started with FUTEX_STATE_NOMM.
 	 *
-	 * This transitions back from FUTEX_STATE_DEAD to FUTEX_STATE_OK. The
-	 * ordering guarantee required here is that the previous store to
-	 * tsk::mm in the calling code cannot be reordered against this store.
+	 * This transitions from FUTEX_STATE_DEAD or FUTEX_STATE_NOMM to
+	 * FUTEX_STATE_OK. The ordering guarantee required here is that the
+	 * previous store to tsk::mm in the calling code cannot be reordered
+	 * against this store.
 	 */
 	guard(raw_spinlock_irq)(&tsk->pi_lock);
 	tsk->futex.state =3D FUTEX_STATE_OK;
diff --git a/kernel/futex/pi.c b/kernel/futex/pi.c
index 98f1b96..ae44d5e 100644
--- a/kernel/futex/pi.c
+++ b/kernel/futex/pi.c
@@ -508,7 +508,16 @@ static int attach_to_pi_owner(u32 __user *uaddr, u32 uva=
l, union futex_key *key,
 			return -EBUSY;
 		}
=20
-		int ret =3D handle_exit_race(uaddr, uval);
+		int ret;
+		/*
+		 * futex::state is FUTEX_STATE_NOMM when a task starts without a
+		 * MM. Only user mode helpers should reach this point because
+		 * they do not have PF_KTHREAD set.
+		 */
+		if (p->futex.state =3D=3D FUTEX_STATE_NOMM)
+			ret =3D -EPERM;
+		else
+			ret =3D handle_exit_race(uaddr, uval);
=20
 		raw_spin_unlock_irq(&p->pi_lock);
 		put_task_struct(p);
