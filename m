Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738854;
	b=002XuR8oyoGw4jtQrkWKEZ1msDUf6ErJzCX2A9Q1bvPbin20uvrFD4aw1lVtGeN/PNZe
	 +hBhgvduQjqxpzgvCOzGRiI5RKD7iLlzUnzS93DzHW7u2GmQDcfiSTveFWKOKc4FxRDzA
	 puOjaLlW3t18WAe/NKqGzbOKZiX+9A7XQrwdm+j0ESaj6yC3zzfe2co9FzlkYWJNrT1hG
	 dA307vne5feWcnpLt4Qgm1XsjvTPDMMKD7+1n0pHewFF40nYy3e6Ow/kEeJ9bF98ldDMl
	 CrggQfUfySTwmYofQ0IO3N+ietDE4v8MxxXUtKnvZvOLlHvoLYQEEsuo2u9f5SOD+KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738854;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=gJY3B6YOqTabpljcYgzupHYupEfuDBXiTPCBtGKjwSA=;
	b=B3qwcj9Ojq9dunHAtPVVcOk7HO+C1+1v9LVQKVKJIq8RkLatYaQMaQDOLEJhk0/msecF
	 00yAY28wZuA2ev5svFcKW/EidXkH5uA59FnJeBFeKLxBnW3KhIXUsRjt4GBMKeOiRASm6
	 eBxLpwsalYYQ3uboqtxRY0eCqQMOafYD9+QLnSJR/aio5Lk2j1pRrFZDqrVG07gTRV0pL
	 lXwsJSTDuEiw/nbBUb6l4RYf071Z2fRILLqbqxFhVzOJtcmcM+dV95uWH+KXdmlTu4OOh
	 EVffwDCqwwBNJ4aVea8RGOuaAMCG8Qt2XyvBUaEleCwhLs6WjYZV9hPbDxPIE2VpZZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=bsw9rTtg;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=y4dqBmFC;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F93606A68E;
	Tue,  8 Dec 2026 14:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74F93606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=bsw9rTtg;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=y4dqBmFC
Date: Tue, 08 Dec 2026 14:07:27 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796738849;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gJY3B6YOqTabpljcYgzupHYupEfuDBXiTPCBtGKjwSA=;
	b=bsw9rTtglB7TUzEqHr/8n++0sfRL4Fbf8d8VoGwYMRX9nvqssbwL9xS8XkMim1q/9Otagz
	Vp+nxkqJ8QlqmH4sm3hCKOJMdsrKGSXhzIhUt/zF1myMUQjvsd0gIOGf3CAPcwnAcf+JEf
	9eql6PJi83MpT89Jp04Ebwqp/79Zbf6sr144royBcJkXjV5ghMYJcNk+F69ZVZMkRDH+3E
	2z5snsMyD7KwstyH7wI8obl0pN1tbJghpO9HiHenz3w2nxocx4PiGX0xpxMM219fP5Kg+Q
	duLMr1Yr6rAaenhD/loUWCfz6A63UDhM7NE+XkyImsW26d09ciZ/WrD97mu2UQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796738849;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gJY3B6YOqTabpljcYgzupHYupEfuDBXiTPCBtGKjwSA=;
	b=y4dqBmFCGlxwCvg4w3oDN0Q+QZzRTTfdNoCMzt2vj5Vf5NDn9/1qZiv3ZhkTyuGpQSfABI
	KSFK8Oas4JUhv+Ag==
From: "tip-bot2 for Andrea Parri" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: sched/core] sched/deadline: Check SCHED_DEADLINE affinity under
 the rq lock
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Andrea Parri <parri.andrea@gmail.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Ingo Molnar <mingo@kernel.org>, stable@vger.kernel.org, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: =?utf-8?q?=3C75fb6786e1ccc9ce5326ba8d0089f34ee77bd86b=2E1795115?=
 =?utf-8?q?075=2Egit=2Emathieu=2Edesnoyers=40efficios=2Ecom=3E?=
References: =?utf-8?q?=3C75fb6786e1ccc9ce5326ba8d0089f34ee77bd86b=2E17951150?=
 =?utf-8?q?75=2Egit=2Emathieu=2Edesnoyers=40efficios=2Ecom=3E?=
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179673884738.2286038.9522151864515285416.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     f7a9d675482109b463c44037c03ee65454933525
Gitweb:        https://git.kernel.org/tip/f7a9d675482109b463c44037c03ee654549=
33525
Author:        Andrea Parri <parri.andrea@gmail.com>
AuthorDate:    Thu, 19 Nov 2026 14:07:11 -05:00
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Tue, 08 Dec 2026 15:00:05 +01:00

sched/deadline: Check SCHED_DEADLINE affinity under the rq lock

A task can end up SCHED_DEADLINE with an affinity narrower than its root
domain when sched_setaffinity() and sched_setattr() race on it. Both
calls succeed, although each fails when made after the other:
sched_setattr() with -EPERM, sched_setaffinity() with -EBUSY.

__sched_setaffinity() calls dl_task_check_affinity() before
__set_cpus_allowed_ptr() takes task_rq_lock(), whereas
__sched_setscheduler() runs its admission test and switches the policy
under a single task_rq_lock(). So both calls can pass their checks:

  CPU 1: sched_setaffinity(p, cpu0)    CPU 2: sched_setattr(p, DEADLINE)

  dl_task_check_affinity()
    !task_has_dl_policy(p): return 0
                                       task_rq_lock()
                                       admission test passes
                                       p->policy =3D SCHED_DEADLINE
                                       task_rq_unlock()
  __set_cpus_allowed_ptr()
    task_rq_lock()
    p->cpus_mask =3D cpu0

The window includes CPU 1 spinning on task_rq_lock() while CPU 2 holds
it. With one thread narrowing a sleeping task to CPU 0 while another
makes it SCHED_DEADLINE, 923514, 959547 and 983997 of 1000000 rounds
ended with both calls succeeding on three boots of a 4-CPU guest.

Move the check into __set_cpus_allowed_ptr_locked(), next to the
PF_NO_SETAFFINITY re-check, under the same lock as the admission test.
Whichever call takes task_rq_lock() second then sees the other's
result: sched_setaffinity() fails with -EBUSY if p is already
SCHED_DEADLINE, and sched_setattr() fails with -EPERM if p's affinity
is already cpu0.

A new SCA_DL_CHECK flag selects the check, and only
__sched_setaffinity() sets it, so sched_setaffinity() and
relax_compatible_cpus_allowed_ptr() keep the check and other callers
stay unchecked. restrict_cpus_allowed_ptr() already does its deadline
check this way.

__sched_setaffinity() clears SCA_DL_CHECK before the second
__set_cpus_allowed_ptr() call it makes after racing with a cpuset
update, so the cpuset mask still wins there, as it does when
cpuset_update_tasks_cpumask() narrows a deadline task. SCA_CHECK stays
set for the PF_NO_SETAFFINITY re-check.

With this applied, the same test ends with both calls succeeding in 0
of 1000000 rounds on each of three boots, and sched_setaffinity()
fails with -EBUSY whenever it loses.

The race was reported by Sebastian. The fix was written with the help
of an LLM.

Fixes: 332ac17ef5bf ("sched/deadline: Add bandwidth management for SCHED_DEAD=
LINE tasks")
Closes: https://lore.kernel.org/20261103081149.DuyWNhVe@linutronix.de
Reported-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Signed-off-by: Andrea Parri <parri.andrea@gmail.com>
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/75fb6786e1ccc9ce5326ba8d0089f34ee77bd86b.17951=
15075.git.mathieu.desnoyers@efficios.com
---
 kernel/sched/core.c     | 11 +++++++++++
 kernel/sched/sched.h    |  1 +
 kernel/sched/syscalls.c | 12 +++++++-----
 3 files changed, 19 insertions(+), 5 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 12baf88..4d63530 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -3208,6 +3208,17 @@ static int __set_cpus_allowed_ptr_locked(struct task_s=
truct *p,
 		goto out;
 	}
=20
+	/*
+	 * Check under the same lock that __sched_setscheduler() holds for
+	 * its admission test, so that p cannot become SCHED_DEADLINE
+	 * between this check and the mask update below.
+	 */
+	if (ctx->flags & SCA_DL_CHECK) {
+		ret =3D dl_task_check_affinity(p, ctx->new_mask);
+		if (ret)
+			goto out;
+	}
+
 	if (!(ctx->flags & SCA_MIGRATE_ENABLE)) {
 		if (cpumask_equal(&p->cpus_mask, ctx->new_mask)) {
 			if (ctx->flags & SCA_USER)
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index 32f7655..c633741 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -3010,6 +3010,7 @@ extern struct task_struct *pick_task_idle(struct rq *rq=
, struct rq_flags *rf);
 #define SCA_MIGRATE_DISABLE	0x02
 #define SCA_MIGRATE_ENABLE	0x04
 #define SCA_USER		0x08
+#define SCA_DL_CHECK		0x10
=20
 extern void update_group_capacity(struct sched_domain *sd, int cpu);
=20
diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
index 92cc2da..ebf21f8 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -1243,11 +1243,7 @@ int __sched_setaffinity(struct task_struct *p, struct =
affinity_context *ctx)
 	cpumask_and(new_mask, ctx->new_mask, cpus_allowed);
=20
 	ctx->new_mask =3D new_mask;
-	ctx->flags |=3D SCA_CHECK;
-
-	retval =3D dl_task_check_affinity(p, new_mask);
-	if (retval)
-		goto out_free_new_mask;
+	ctx->flags |=3D SCA_CHECK | SCA_DL_CHECK;
=20
 	retval =3D __set_cpus_allowed_ptr(p, ctx);
 	if (retval)
@@ -1276,6 +1272,12 @@ int __sched_setaffinity(struct task_struct *p, struct =
affinity_context *ctx)
 			if (empty)
 				cpumask_copy(new_mask, cpus_allowed);
 		}
+
+		/*
+		 * The cpuset mask must win here, as it does when
+		 * cpuset_update_tasks_cpumask() sets it on a deadline task.
+		 */
+		ctx->flags &=3D ~SCA_DL_CHECK;
 		__set_cpus_allowed_ptr(p, ctx);
 		retval =3D -EINVAL;
 	}
