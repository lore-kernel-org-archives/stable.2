Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640139;
	b=wPNJQxzPVPpa3iEefBajSk/nEuzLbyZc/25XbvfoRk7LdxLTxJzt6cuQDY0JPuFMmTWw
	 vFdlAAsdjDxtE0wH6gG7W0EWOHT9f6PlwqqMYWBHQ1yqSKJkSIWolq5yX+xRS252DBCkL
	 aBMSCTuP9D2SNXXpkix5D22EHHF9PqfP3bbKjJPDxyZc8xxYRW3atQqhDZvCMsautoQWQ
	 HBzm4W++hay01UWEGlp1VPBro7YV5wSlvCkQdv0Q3gDjz59Sqf6YLqOxoRYrOM+3p8SFE
	 0sI6iypSYt5Qhc6xBv4lNqDOCbGuTBN4rWz7tIIXexaGw4gO5a196L7tZ+mh+nz6aLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640139;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=RBbCBVIntbbuZX3Viy1JxW2aWaRlXAKq4pAyZcp5YXo=;
	b=Klns64Ny1KM0E6cvyIJNFZ1FSkdtaDcrkL6cCZ7puw18I/aZ8qn+sIjWzqK/mcllI2KD
	 lk4Ak01BbeQdYRqMN4PZ2rtbZ79DuDKIsBNhePBeR9XDAuEGhhGKAruM3PWwPCYP2YQzs
	 WRjnBwT8IFgZGtoCNWTEoyoblZ9yCTsz1G7hHhpAEoj+O/AUpEIvBkWzEXFz1ALLOBXR3
	 27C3Fe1nFMho94m/dtuheWm7nyQDvug7aNFaYfgjznGxEwgaUyqTceaUPSfbfaOBdzBws
	 MKznlaeYDnlX/G4uNYNk4qkB5+WkHuCEi0xMEIQFa/xv4/WVIkOYnHkVlidaEEjLFwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=SITvdB3s;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=mpDruhrh;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67966606A31D;
	Mon,  7 Dec 2026 10:42:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67966606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=SITvdB3s;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=mpDruhrh
Date: Mon, 07 Dec 2026 10:42:15 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796640137;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RBbCBVIntbbuZX3Viy1JxW2aWaRlXAKq4pAyZcp5YXo=;
	b=SITvdB3sCVrcRTsV/gKlX47h1843P2rJvMULl7z2eTQg/As99arLWi5qzCLr+2tRTAvR4N
	GvA6sMMe2ed5t/q1Vu32IBzrepSBM1eyPa8wYD46AWxtfJzqi7sRSdq19W0C4mRfOx4L5p
	DnpkapzrdrYr7Ztm8rTnA9wbB3QJbCiED1iiyrGUzkQw9SDeHqQ63joiIsKZBIG6Aiyr02
	hD325Fav5LemZPCxDk5Zz13y+HTkAGLNsFdZDKzwEU7R/mJR8rRAUqYlaPjH8OXBk/VjD9
	KwsaHBCv64YbGbGJbLUyI6f0QmpeAzEBZvOTI+P5NF5MxzOgI3y3BCwYKv7mRg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796640137;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RBbCBVIntbbuZX3Viy1JxW2aWaRlXAKq4pAyZcp5YXo=;
	b=mpDruhrhAeWVhT6gxurTRAFdJL5o1aszOeYg8Rdvt7nkXDVKb0TbP0HvsfN7DYqWWJMz2l
	Kof19LPYw5s8pdAw==
From: "tip-bot2 for Mathieu Desnoyers" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: sched/core] sched/deadline: Let a task boosted by a deadline
 waiter change its policy
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Ingo Molnar <mingo@kernel.org>, Juri Lelli <juri.lelli@redhat.com>,
 stable@vger.kernel.org, x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: =?utf-8?q?=3C32e83abf79c6cebb23193478bdfea27e3525b025=2E1795115?=
 =?utf-8?q?075=2Egit=2Emathieu=2Edesnoyers=40efficios=2Ecom=3E?=
References: =?utf-8?q?=3C32e83abf79c6cebb23193478bdfea27e3525b025=2E17951150?=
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
Message-ID: <179664013541.2286038.15346420001452815298.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     3b97ebf090d8b34e35b302af02126ee0692da807
Gitweb:        https://git.kernel.org/tip/3b97ebf090d8b34e35b302af02126ee0692=
da807
Author:        Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
AuthorDate:    Thu, 19 Nov 2026 14:07:00 -05:00
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Mon, 07 Dec 2026 11:31:30 +01:00

sched/deadline: Let a task boosted by a deadline waiter change its policy

A SCHED_OTHER or SCHED_FIFO task that holds an rt_mutex can be boosted
into the deadline class by a deadline waiter. Then a sched_setattr() or
sched_setscheduler() call on it fails with EBUSY, unless it asks for
SCHED_DEADLINE. sysrq-n would not reset it either.

The admission test runs "if setscheduling to SCHED_DEADLINE (or
changing the parameters of a SCHED_DEADLINE task)", as its comment
says. sched_dl_overflow() then handles three cases, by the task's
policy: the task enters, leaves or stays in SCHED_DEADLINE. But the
call site tests dl_task(p). That tests the priority, so a boosted task
passes it. For such a task and another policy, sched_dl_overflow()
matches no case and returns -1.

Fix this by testing the policy, with task_has_dl_policy(). A boosted
task has no bandwidth of its own to admit or release.

Now sysrq-n can take a boosted task out of the class.
normalize_rt_tasks() calls __sched_setscheduler() without pi, so the
task gets its normal priority. Nothing then drops the boost. At the
unlock, rt_mutex_setprio() sees no change of priority. The pi_se of the
task would keep pointing to the waiter, which can exit. So also drop the
boost in __setscheduler_dl_pi() when the task leaves the class, as
rt_mutex_setprio() does.

The boosted_owner_policy case of deadline_bw_test, added later in this
series, fails with EBUSY on v7.4-rc2. It passes with this series. The
sysrq_boosted_owner case of deadline_switch_test tests the sysrq-n path.

Fixes: 332ac17ef5bf ("sched/deadline: Add bandwidth management for SCHED_DEAD=
LINE tasks")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Reviewed-by: Juri Lelli <juri.lelli@redhat.com>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/32e83abf79c6cebb23193478bdfea27e3525b025.17951=
15075.git.mathieu.desnoyers@efficios.com
---
 kernel/sched/syscalls.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
index 02218b8..e9e7275 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -292,6 +292,13 @@ static inline void __setscheduler_dl_pi(int newprio, int=
 policy,
 			scope->flags |=3D ENQUEUE_REPLENISH;
 		}
 	}
+
+	/*
+	 * Without pi, as from normalize_rt_tasks(), a boosted task can leave
+	 * the class. Drop its boost then, as rt_mutex_setprio() does.
+	 */
+	if (!dl_prio(newprio))
+		p->dl.pi_se =3D &p->dl;
 }
 #else /* !CONFIG_RT_MUTEXES */
 static inline void __setscheduler_dl_pi(int newprio, int policy,
@@ -709,6 +716,10 @@ change:
 	 * is available. Keep this check last. If a later check failed,
 	 * nothing would give back the bandwidth it reserves.
 	 *
+	 * Test the policy, not the priority. A task boosted into the class
+	 * by priority inheritance has no bandwidth of its own to admit or
+	 * release.
+	 *
 	 * With SCHED_FLAG_KEEP_PARAMS, the task keeps its parameters, so
 	 * there is nothing to admit. Such a call changes other attributes,
 	 * such as the utilization clamps. A deadline task does not use its
@@ -717,7 +728,8 @@ change:
 	 * them from the task without a lock.
 	 */
 	if (!(attr->sched_flags & SCHED_FLAG_KEEP_PARAMS) &&
-	    (dl_policy(policy) || dl_task(p)) && sched_dl_overflow(p, policy, attr)=
) {
+	    (dl_policy(policy) || task_has_dl_policy(p)) &&
+	    sched_dl_overflow(p, policy, attr)) {
 		retval =3D -EBUSY;
 		goto unlock;
 	}
