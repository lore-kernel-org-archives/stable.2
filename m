Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640142;
	b=pSLAIbylR7pu2rc6z/0x/JPhXZ/Lyer209JZmA+kwGa1V0zfj2jwNHuzDSca6xTFRX8I
	 RL0e/viXMXlmmxzGsat+C2+RjTb4mh29ptEM2q0yDC/6kHyMHTkT4B7PQqhSzS2KTd0mB
	 EWqyeI4ntBVooKXbLF09cmxk8R3NxlsAgDW5HaQgoOvzCKs2QL+DyK9kIAI8tVR7VqRDq
	 Y6B/AHnk4bOVArDdCI+DNk3XlaYjsQ/CCvk+KoEXAmJ14PMALrr+fRTrUcgDbsIH5NTsP
	 CA8RQ3+U97YTrPQnYBwJ2vuS8jzzpd1J4JScyaPMEK3ZauwTFxvHQaaV3XDW+M4tNeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640142;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=KdK+z/Uf+v554AwqQ64LMnSpkW/4ZaFoXtyWfH1Ncmo=;
	b=s70gBgZbhk9RF+jjwGkjagVCeIKNlNF2CYQaJ0VtzvkQVtvemwH8lhhNoRtRrEhE0aL4
	 0NEyozcR5HinFLgRGCHUnsEWUBe820r+lp6Qnq3NPLBuQDQ+VpU7Ga9OQyhKWyFcLFVBB
	 BIWQ4Lv+o2FHhbhizsKGKYRCHfeyYlxcIPK0D83N5KFyhblfkRswLKEF9tiGWbvl0dGMU
	 qzmrf1zzM+bM7XpfP//pMmGqgNALhY6xvjktQoY28QY7gKWjYZ+f7R00sAeW/TGeD1IVR
	 aKuWpP/v2qE8cEVv/Zqer92lY697V5ZRQolUJQDtYcLs2+/yBwPMe63VvDI7EGXXPtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=AoG1gSWj;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=wnvOjt0w;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E666606A6A8;
	Mon,  7 Dec 2026 10:42:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E666606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=AoG1gSWj;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=wnvOjt0w
Date: Mon, 07 Dec 2026 10:42:18 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796640140;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KdK+z/Uf+v554AwqQ64LMnSpkW/4ZaFoXtyWfH1Ncmo=;
	b=AoG1gSWjKbJr6ycH5sjpMX7Iu010A7uhVmzFkA36s5m3DrkXIyH41WXNrBP6RwMUkqefea
	0nFUp1E7DeQk96lGTES5wNl5Ukvyke02kRNbZyJVZe82v5kD1Y6XTSm2MYlhtRAX7vhgpE
	fu4199hipHpngbRZTO0PTw/nZgCyTlBTSuEqzkBEUF+cYsHMKZgL82sHYS7vXECaDkzhLp
	1kCp+6AFpQ/BcCm+g/1S4phSeStp78/GKVP8cEDGiY8AecNfFlvjmX/WS27IFoVQt2a1nD
	r7hb8LrYOlupz1atjuJDXw397PGLxpftHRSQ9lKQvf9vLZCcoiBytMT6V+atbg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796640140;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KdK+z/Uf+v554AwqQ64LMnSpkW/4ZaFoXtyWfH1Ncmo=;
	b=wnvOjt0w3IrQzvXNP2rEUArJU1ScHZOw0hH5xP3o05grpmQHF2S+Q1Y7aMUQpI6HGq1EoJ
	BATHgeq3R2nNFPCA==
From: "tip-bot2 for Mathieu Desnoyers" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: sched/core] sched/core: Refuse SCHED_FLAG_KEEP_PARAMS that
 would change the policy or the class
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Ingo Molnar <mingo@kernel.org>, Juri Lelli <juri.lelli@redhat.com>,
 stable@vger.kernel.org, x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: =?utf-8?q?=3Cba41e54ddc52f13b1889c204220882fb79e9099d=2E1795115?=
 =?utf-8?q?075=2Egit=2Emathieu=2Edesnoyers=40efficios=2Ecom=3E?=
References: =?utf-8?q?=3Cba41e54ddc52f13b1889c204220882fb79e9099d=2E17951150?=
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
Message-ID: <179664013869.2286038.11981705249920676457.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     9789c255d376bf34791761fda392710dc9530b83
Gitweb:        https://git.kernel.org/tip/9789c255d376bf34791761fda392710dc95=
30b83
Author:        Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
AuthorDate:    Thu, 19 Nov 2026 14:06:58 -05:00
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Mon, 07 Dec 2026 11:31:14 +01:00

sched/core: Refuse SCHED_FLAG_KEEP_PARAMS that would change the policy or the=
 class

A sched_setattr() request with SCHED_FLAG_KEEP_PARAMS can ask for
another policy. __sched_setscheduler() then applies only half of the
change, and returns 0:

- SCHED_OTHER to SCHED_BATCH leaves the policy as it was.
- SCHED_DEADLINE to SCHED_OTHER sets DEQUEUE_CLASS. switched_from_dl()
  then runs on a task that stays in the class. It would release
  bandwidth the task still uses.
- SCHED_DEADLINE on a task of another policy reserves bandwidth in
  sched_dl_overflow(). The task keeps its policy and a dl_bw of 0, so
  nothing releases that bandwidth. For a task boosted into the deadline
  class, it is not even a class change.

SCHED_FLAG_KEEP_PARAMS came with utilization clamping. With
SCHED_FLAG_KEEP_POLICY, it lets sched_setattr() change only the clamps
of a task. So __sched_setscheduler() skips __setscheduler_params(),
which sets p->policy, and the sched_class assignment. Nothing checks
that the request keeps the policy.

In testing on v7.4-rc2, a deadline waiter boosted a SCHED_OTHER mutex
owner with a 40ms slice. One such call on the owner left 0.4 CPU in
total_bw, until the next rebuild of the root domains.

Fix this by refusing a request for another policy or class with
EINVAL. Move sched_dl_overflow() after it, as the last check. Nothing
gives back the bandwidth it reserves. A refused request also leaves
sched_reset_on_fork alone.

With this patch, that call is refused and total_bw does not change. The
params_keep_boosted case of deadline_bw_test, added later in this
series, tests it.

Juri Lelli found the class change, from a report by Tejun Heo. The
Sashiko AI review of this series found the policy change and the boosted
case.

Fixes: a509a7cd7974 ("sched/uclamp: Extend sched_setattr() to support utiliza=
tion clamping")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Reviewed-by: Juri Lelli <juri.lelli@redhat.com>
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/2b5fb3f22bca6aa383be8f4781923392@kernel.org/
Link: https://lore.kernel.org/all/20261103-b4-sched-dl-bw-fixes-v1-3-dd761fe0=
05b4@redhat.com/
Link: https://patch.msgid.link/ba41e54ddc52f13b1889c204220882fb79e9099d.17951=
15075.git.mathieu.desnoyers@efficios.com
---
 kernel/sched/syscalls.c | 40 +++++++++++++++++++++++++++++-----------
 1 file changed, 29 insertions(+), 11 deletions(-)

diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
index d12d3ef..8c7960c 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -665,17 +665,6 @@ change:
 		goto recheck;
 	}
=20
-	/*
-	 * If setscheduling to SCHED_DEADLINE (or changing the parameters
-	 * of a SCHED_DEADLINE task) we need to check if enough bandwidth
-	 * is available.
-	 */
-	if ((dl_policy(policy) || dl_task(p)) && sched_dl_overflow(p, policy, attr)=
) {
-		retval =3D -EBUSY;
-		goto unlock;
-	}
-
-	p->sched_reset_on_fork =3D reset_on_fork;
 	oldprio =3D p->prio;
=20
 	newprio =3D __normal_prio(policy, attr->sched_priority, attr->sched_nice);
@@ -695,9 +684,38 @@ change:
 	prev_class =3D p->sched_class;
 	next_class =3D __setscheduler_class(policy, newprio);
=20
+	/*
+	 * With SCHED_FLAG_KEEP_PARAMS, the change below skips
+	 * __setscheduler_params() and the sched_class assignment. The
+	 * policy and the class stay as they are. Refuse a request for
+	 * another policy or class, rather than carry out half of it.
+	 *
+	 * The class depends on the priority, which priority inheritance
+	 * can raise. It also depends on whether a BPF scheduler is in
+	 * charge. So test the class too, not only the policy.
+	 */
+	if ((attr->sched_flags & SCHED_FLAG_KEEP_PARAMS) &&
+	    (policy !=3D p->policy || prev_class !=3D next_class)) {
+		retval =3D -EINVAL;
+		goto unlock;
+	}
+
 	if (prev_class !=3D next_class)
 		queue_flags |=3D DEQUEUE_CLASS;
=20
+	/*
+	 * If setscheduling to SCHED_DEADLINE (or changing the parameters
+	 * of a SCHED_DEADLINE task) we need to check if enough bandwidth
+	 * is available. Keep this check last. If a later check failed,
+	 * nothing would give back the bandwidth it reserves.
+	 */
+	if ((dl_policy(policy) || dl_task(p)) && sched_dl_overflow(p, policy, attr)=
) {
+		retval =3D -EBUSY;
+		goto unlock;
+	}
+
+	p->sched_reset_on_fork =3D reset_on_fork;
+
 	scx_prepare_setscheduler(p, policy);
=20
 	scoped_guard (sched_change, p, queue_flags) {
