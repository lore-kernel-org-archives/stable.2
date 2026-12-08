Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738874;
	b=b6QwiKxE9Hn8iJLyRfNwUrRMvZQI+gn+KY272S3RT2kEuQIoknVpyQPWCLrHIP429yWz
	 CxpGoTtfbFsQtcWlYRb15p7yKBck+6Q5x5wxo3/cRSxuHW2QCaGLVemL0L+0GOH/FV287
	 CY7grovXEZQQJUlMbrmhq3khgE+OuSnrr692t97J/K/ryD8eCeORHPrZP6loKQSTmToNH
	 a2zc+BoBkxutzD1xE2QBq0mLkQ3z1ucOwC+SOGh1I+B48mPJuVfuo0/QZxWmlk/iQfIRU
	 Cr2CnKJS9AuR43nVBtT7DWFOaHTQ3QZqhLVc9FKJnfu5TkrqlDgL4chikDCwtSG++pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738874;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=5H/j3kbrpxMkctWEyR+MqQrQTBW+/m1IiwzVDouOSD4=;
	b=dv6uAwteoFLS6J78EoCf2DLtUmJFfXfNRy4babEX2dQOK3EWJ2yETTMLMGcN+5G+zNQ5
	 3H4e0JmJkFh6pQV/zJ4pz5mG5VvyM21S+/evB0E5AVjZ0ZtAxeGWt+aEwSc2w9OpquLWD
	 uu70wxGf2lYUesbgdDfCvXHsYHNqdwVRK0W/76ysafj3nhEp01raeXrqq3oLiWRR4Tsm4
	 WDlAGE179VyM478cOOtU0+Kx8p7UEfcf2wXgbNAUBoebzfxBGQLtJtBsCFL1vElnEA4+2
	 L3YKjwYdXq2ZFT8YEL1e46z3aQhbsYRO1XdD1s3Khs2QWkvdObhFqEMTb1jZhYsoBJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=F26kyPUP;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Lk3s9Kuh;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05366606A688;
	Tue,  8 Dec 2026 14:07:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05366606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=F26kyPUP;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Lk3s9Kuh
Date: Tue, 08 Dec 2026 14:07:40 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796738862;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5H/j3kbrpxMkctWEyR+MqQrQTBW+/m1IiwzVDouOSD4=;
	b=F26kyPUPXknBnNLwv3RijzmabRdkHwLkh7yUozgyf1Wu667zk/5ZTu61nf/FZfQFe+zcI6
	kAMqfBLGA46h41YigfuOuqGkrXHCT0FtdSghtHZ0VvFLJ7jlm7nKOvtYALy+bVNw5uCdTY
	k8Q/Mrr02n7uUigYfu9PBJ7yz6fDoiBhlU4priJ8r0rY6DT4sHl+dMg1fx/XLoXSN/had1
	H7yBRkOI98ZT/B70EYa7Z3C0aMGRzfTxgMfbLZ53h4NjrYAIhMkyd0VgAlr+IgSGYdP8gW
	LQBSt3g+CVYzUCrnLbbXMOpV9/PrpW27fdKJUCJMA/3EMwXcEjo3QaTIAiP1KQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796738862;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5H/j3kbrpxMkctWEyR+MqQrQTBW+/m1IiwzVDouOSD4=;
	b=Lk3s9KuhpcR/OkuW4CwuG59ioE1JrApISQYdvTs0BpCZY68BD2WGAhloMLjJKd/uxw3v9G
	lLSOYvi0HOuzcyBQ==
From: "tip-bot2 for Mathieu Desnoyers" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: sched/core] sched/deadline: Take cpuset_mutex for a deadline
 policy change only with PI
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Ingo Molnar <mingo@kernel.org>, Juri Lelli <juri.lelli@redhat.com>,
 stable@vger.kernel.org, x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: =?utf-8?q?=3C9194486f15bb0cb36b51e4525f471d1150c0d58b=2E1795115?=
 =?utf-8?q?075=2Egit=2Emathieu=2Edesnoyers=40efficios=2Ecom=3E?=
References: =?utf-8?q?=3C9194486f15bb0cb36b51e4525f471d1150c0d58b=2E17951150?=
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
Message-ID: <179673886088.2286038.2205093548560267372.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     7248945f11e4547db104136ad9030efdb54623ac
Gitweb:        https://git.kernel.org/tip/7248945f11e4547db104136ad9030efdb54=
623ac
Author:        Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
AuthorDate:    Thu, 19 Nov 2026 14:07:03 -05:00
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Tue, 08 Dec 2026 15:00:04 +01:00

sched/deadline: Take cpuset_mutex for a deadline policy change only with PI

__sched_setscheduler() takes cpuset_mutex for a change that involves
SCHED_DEADLINE. On success, it releases it only when pi is set.
normalize_rt_tasks(), for sysrq-n, is the one caller with pi unset. It
runs under read_lock(&tasklist_lock). So sysrq-n takes the mutex in
atomic context for a deadline task, and never releases it. Every later
change that involves SCHED_DEADLINE then blocks forever.

Commit 710da3c8ea7d ("sched/core: Prevent race condition between cpuset
and __sched_setscheduler()") took the cpuset lock only when pi is set.
normalize_rt_tasks() cannot take it under tasklist_lock. Its changelog
accepts this: after sysrq-n, the deadline guarantees are gone anyway.
Commit 111cd11bbc54 ("sched/cpuset: Bring back cpuset_mutex") then took
the mutex only for deadline tasks. It replaced the pi test by a policy
test, and left the release under pi.

Fix this by taking the mutex for a deadline change only when pi is
set.

The policy test reads p->policy before the runqueue lock. It is checked
again under the lock only when the caller gave no policy. Otherwise,
the task can enter SCHED_DEADLINE in between. The call then takes it
out of the class without the mutex. A rebuild of the root domain
accounting could run at the same time. So check again under the
runqueue lock, and retry with the mutex.

sysrq-n on v7.4-rc2, with a deadline task and lockdep on:

  sysrq: Nice All RT Tasks
  BUG: sleeping function called from invalid context at kernel/locking/mutex.=
c:623
  in_atomic(): 1, irqs_disabled(): 0, non_block: 0, pid: 4356, name: deadline=
_switch
  locks held by deadline_switch/4356: 4, on CPU#3:
   ...
   #3: ffffffff83006098 (tasklist_lock){.+.+}-{3:3}, at: normalize_rt_tasks+0=
x34/0x150

A sched_setattr(SCHED_DEADLINE) after it never returned, in 8 VMs of 8.
The sysrq_normalize case of deadline_switch_test, added later in this
series, tests this with DEADLINE_TEST_SYSRQ=3D1. It passes with this
series.

Fixes: 111cd11bbc54 ("sched/cpuset: Bring back cpuset_mutex")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Reviewed-by: Juri Lelli <juri.lelli@redhat.com>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/9194486f15bb0cb36b51e4525f471d1150c0d58b.17951=
15075.git.mathieu.desnoyers@efficios.com
---
 kernel/sched/syscalls.c | 26 +++++++++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
index e9e7275..7c9edca 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -581,9 +581,11 @@ recheck:
=20
 	/*
 	 * SCHED_DEADLINE bandwidth accounting relies on stable cpusets
-	 * information.
+	 * information. Do not take cpuset_mutex when pi is unset: the
+	 * caller is normalize_rt_tasks(), which holds tasklist_lock and
+	 * cannot sleep.
 	 */
-	if (dl_policy(policy) || dl_policy(p->policy)) {
+	if (pi && (dl_policy(policy) || dl_policy(p->policy))) {
 		cpuset_locked =3D true;
 		cpuset_lock();
 	}
@@ -661,7 +663,13 @@ change:
 		}
 	}
=20
-	/* Re-check policy now with rq lock held: */
+	/*
+	 * The caller gave no policy (SETPARAM_POLICY): the request was
+	 * derived from an unlocked read of p->policy above. If the task
+	 * changed policy since, re-derive the request from scratch, and
+	 * release cpuset_mutex: the re-derived request re-decides whether
+	 * it is needed.
+	 */
 	if (unlikely(oldpolicy !=3D -1 && oldpolicy !=3D p->policy)) {
 		policy =3D oldpolicy =3D -1;
 		task_rq_unlock(rq, p, &rf);
@@ -672,6 +680,18 @@ change:
 		goto recheck;
 	}
=20
+	/*
+	 * The caller gave an explicit policy, so the request needs no
+	 * re-derivation (oldpolicy is -1 above). But the decision to
+	 * take cpuset_mutex used the same unlocked read: the task
+	 * entered SCHED_DEADLINE since, and the change below would take
+	 * it out of the class. Retry to take the mutex.
+	 */
+	if (unlikely(pi && !cpuset_locked && task_has_dl_policy(p))) {
+		task_rq_unlock(rq, p, &rf);
+		goto recheck;
+	}
+
 	oldprio =3D p->prio;
=20
 	newprio =3D __normal_prio(policy, attr->sched_priority, attr->sched_nice);
