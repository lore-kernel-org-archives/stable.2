Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738863;
	b=0YJ+xZ2gxHXMlLXqfSja8DKWINJMOpa9DYBS3Nh96w8IRu+F2NBmSckJ7GiZ4f1yQd54
	 ELB4eIFvZ3jsFhyZy+yv5nzN++u35JRHgsbwEwvJILzpdKnxFsCg3nnFq3MBGK4PRmnU4
	 qTOBXa4dKuVJUcKzWsGum8OJA+wQlM9V6+5jckJrusoHpm4zt68KEJ4lB9EAp3iU7nGqp
	 mAcAWFJUZJzSnwCfG8HExb7ffkYsE7ScFrnRyD8VdJqTCLphYNix3NcnZbMhAHSGjCtED
	 wuzt30MnWhUtX/Zf2aIvqLmRq7SiWljD5pqEH70aURxrfI+A5uE2z207dn1tzmXhVBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738863;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=zx7R+1egYNI6swkzhNX2kNEHGWFEjarJQbVfWt4dfXk=;
	b=uUW4WkbAMKmc3XXX1rph0sVS+vukap8alaBqQedRt8/8/30nrgisKGifFR+jFdtApPYV
	 4XNhOcPw/mumVvRaNe+67PuTVU9V7SLRPmuW703mAsPOk5OH6U4YnCpKbhORHp1jMNqzx
	 BDnZJe6Snz4mPOA9YYM3TBd2tjDhU3VR9QnYF0L2H3tXPuhbt2ox+L/v7LfTBG5QsyN3n
	 0cxAkjT4X5mz6r1oh66UbRh3X9R7A0GJKZfVF6G/SdR0IkTiA2IJdafIgBw+gBqvWelFi
	 l++sCXsLJqSTV4VbDsoj3yz/JIDle/c2jbvmK3uEWULsRggxV1sKhlUZs5tWBATOqQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=FDv7goBU;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="GMLfF/2c";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B335F60A263B;
	Tue,  8 Dec 2026 14:07:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B335F60A263B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=FDv7goBU;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=GMLfF/2c
Date: Tue, 08 Dec 2026 14:07:37 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796738859;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zx7R+1egYNI6swkzhNX2kNEHGWFEjarJQbVfWt4dfXk=;
	b=FDv7goBULC9zy6C0kYlro9epOKL2FXhYR3/yj6dkyRYH9ISXrf5veQMZu3B/8iuZNbcxVJ
	fACwDD4M3J82FVKDS34g8KtCXoScGYH7v1rNL+1YACebkEPJNGkbKNVWf7Hrl0sVeEk9YP
	JtWs5CbWudkMty0Xrjpy+WKhAP9QNImVTSKxlRT3u9zQpbTmOfqR7ohgf/V6TpHjKOjjQk
	CKq05pxwmXoBH0nf+IpLmhIuBj43kftW1B7bchtLK45X72Y9vL4SP0xZznqC9YUpbsk3X4
	bjCceGRtuLsylg/65Uu/7+kjoMnRHIahJuVcT295zyceeBfKG7LvcLBGi1kJwQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796738859;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zx7R+1egYNI6swkzhNX2kNEHGWFEjarJQbVfWt4dfXk=;
	b=GMLfF/2cKfg+xO8qHSwbHAbqOOAwUgiOOHLx5KQJx0Y4/eFxmwcIey3tUcbB9fJtFG3NeW
	I8iy4vlWdYfaGQAA==
From: "tip-bot2 for Mathieu Desnoyers" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: sched/core] sched/deadline: Do not replenish a boost from
 cleared parameters
Cc: Juri Lelli <juri.lelli@redhat.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Ingo Molnar <mingo@kernel.org>, stable@vger.kernel.org, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: =?utf-8?q?=3Cae7a53ee206a422a9debf0cbbeb241c8b233d160=2E1795115?=
 =?utf-8?q?075=2Egit=2Emathieu=2Edesnoyers=40efficios=2Ecom=3E?=
References: =?utf-8?q?=3Cae7a53ee206a422a9debf0cbbeb241c8b233d160=2E17951150?=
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
Message-ID: <179673885756.2286038.17851242221288916215.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     630bfd48a4a8214c6c77cc3027eaa878a1960930
Gitweb:        https://git.kernel.org/tip/630bfd48a4a8214c6c77cc3027eaa878a19=
60930
Author:        Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
AuthorDate:    Thu, 19 Nov 2026 14:07:05 -05:00
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Tue, 08 Dec 2026 15:00:04 +01:00

sched/deadline: Do not replenish a boost from cleared parameters

When a SCHED_DEADLINE waiter boosts the owner of an rt_mutex, the owner
runs on the waiter's parameters, through dl.pi_se. Commit 2d3d891d3344
("sched/deadline: Add SCHED_DEADLINE inheritance logic") calls this a
temporary solution. The owner is never throttled. When its runtime runs
out, replenish_dl_entity() refills it at once from the waiter's
dl_runtime.

The waiter can leave SCHED_DEADLINE before the chain walk deboosts the
owner. Its parameters can be cleared in between, at its 0-lag time.
replenish_dl_entity() then loops forever on a dl_runtime of 0. It
holds the rq lock with interrupts off, so the owner's CPU locks up.

O is a SCHED_OTHER task that holds the rt_mutex L. W is a SCHED_DEADLINE
task. T is any other task:

  CPU 0 (O)                         CPU 1 (W)                     CPU 2 (T)

  locks L
                                    blocks on L
                                      rt_mutex_setprio(O, W)
                                        O->dl.pi_se =3D &W->dl
                                    sleeps
                                      task_non_contending()
                                        arms W's inactive timer
                                                                  sched_setsc=
heduler(W)
                                                                    W leaves =
SCHED_DEADLINE
                                                                    task_rq_u=
nlock(W)
                                    <W's inactive timer>
                                    inactive_task_timer()
                                      __dl_clear_params()
                                        W->dl.dl_runtime =3D 0
  <tick>
  update_curr_dl_se()
    enqueue_task_dl()
      replenish_dl_entity()
        runtime +=3D W->dl.dl_runtime
        loops forever
                                                                    rt_mutex_=
adjust_pi(W)
                                                                      rt_mute=
x_setprio(O, W)
                                                                        spins=
 on O's rq lock

Fix this by not refilling from cleared parameters. The donor's
parameters are cleared under the donor's rq lock, not the owner's, so
replenish_dl_entity() can see them change under it. Read dl_runtime,
dl_deadline and dl_period once, and bail out if any of them is 0.

On bailing out, the owner gets no new runtime, but stays runnable and
unthrottled. It runs until the chain walk deboosts it, or until it
releases the lock. Keeping it runnable also covers sysrq-n:
normalize_rt_tasks() changes the waiter without a chain walk, so a
throttled owner might never get to release the lock.

The bandwidth the owner consumed while boosted belongs to the donor, so
a negative runtime is reset to 0 rather than charged to the owner's own
reservation. An owner with no parameters of its own gets a deadline of
now. Its deadline must not stay 0: the dl_rq uses an earliest deadline
of 0 to mean that no deadline entity is queued (see inc_dl_deadline()).

Until the deboost (which should happen "soon enough"), such an owner
sorts first on its CPU's dl_rq and runs ahead of the other deadline
tasks there.

The warning is kept for an entity that is not boosted.

The reset bounds the overrun. But a runtime of 0 still counts as
exceeded. So until the deboost, update_curr_dl_se() still requeues the
owner at each update. An owner with SCHED_FLAG_DL_OVERRUN still gets
SIGXCPU.

With a 300ms debug delay before rt_mutex_adjust_pi(), v7.4-rc2 locks
up in 8-CPU VMs. A kernel with this patch does not.

The Sashiko AI review of this series found the lockup.

Fixes: a5e7be3b28a2 ("sched/deadline: Clear dl_entity params when setscheduli=
ng to different class")
Suggested-by: Juri Lelli <juri.lelli@redhat.com>
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Reviewed-by: Juri Lelli <juri.lelli@redhat.com>
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/avL8oOtjKqVNR7-l@jlelli-thinkpadt14gen4.rem=
ote.csb/
Link: https://patch.msgid.link/ae7a53ee206a422a9debf0cbbeb241c8b233d160.17951=
15075.git.mathieu.desnoyers@efficios.com
---
 kernel/sched/deadline.c | 40 +++++++++++++++++++++++++++++++++++-----
 1 file changed, 35 insertions(+), 5 deletions(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 36baa2d..c808b32 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -806,8 +806,38 @@ static void replenish_dl_entity(struct sched_dl_entity *=
dl_se)
 {
 	struct dl_rq *dl_rq =3D dl_rq_of_se(dl_se);
 	struct rq *rq =3D rq_of_dl_rq(dl_rq);
+	struct sched_dl_entity *pi_se =3D pi_of(dl_se);
+	u64 runtime =3D READ_ONCE(pi_se->dl_runtime);
+	u64 deadline =3D READ_ONCE(pi_se->dl_deadline);
+	u64 period =3D READ_ONCE(pi_se->dl_period);
=20
-	WARN_ON_ONCE(pi_of(dl_se)->dl_runtime <=3D 0);
+	/*
+	 * A boosted entity runs on the parameters of its donor, the top
+	 * waiter of an rt_mutex. The donor can leave the class and have them
+	 * cleared before the chain walk deboosts this entity. They are
+	 * cleared under the donor's rq lock, which can be another one. So
+	 * read each of them once, and check all three. Refilling from a
+	 * runtime of 0 would loop forever. Leave the entity runnable
+	 * instead: the walk deboosts it, or its task releases the lock.
+	 *
+	 * Add no runtime. Do not keep a negative one: the overrun comes
+	 * from the boost, and the entity's own reservation does not pay for
+	 * it. A task with no parameters of its own gets a deadline of now,
+	 * as a donor's relative deadline of 0 would give. A deadline of 0
+	 * means an empty dl_rq to inc_dl_deadline().
+	 */
+	if (unlikely(!runtime || !deadline || !period)) {
+		WARN_ON_ONCE(!is_dl_boosted(dl_se));
+		if (!dl_se->dl_deadline) {
+			dl_se->deadline =3D rq_clock(rq);
+			dl_se->runtime =3D 0;
+		}
+		if (dl_se->runtime < 0 || dl_se->dl_yielded)
+			dl_se->runtime =3D 0;
+		dl_se->dl_yielded =3D 0;
+		dl_se->dl_throttled =3D 0;
+		return;
+	}
=20
 	/*
 	 * This could be the case for a !-dl task that is boosted.
@@ -821,8 +851,8 @@ static void replenish_dl_entity(struct sched_dl_entity *d=
l_se)
 	 */
 	if (dl_se->dl_deadline =3D=3D 0 ||
 	    (dl_se->dl_defer_armed && dl_entity_overflow(dl_se, rq_clock(rq)))) {
-		dl_se->deadline =3D rq_clock(rq) + pi_of(dl_se)->dl_deadline;
-		dl_se->runtime =3D pi_of(dl_se)->dl_runtime;
+		dl_se->deadline =3D rq_clock(rq) + deadline;
+		dl_se->runtime =3D runtime;
 	}
=20
 	if (dl_se->dl_yielded && dl_se->runtime > 0)
@@ -835,8 +865,8 @@ static void replenish_dl_entity(struct sched_dl_entity *d=
l_se)
 	 * arbitrary large.
 	 */
 	while (dl_se->runtime <=3D 0) {
-		dl_se->deadline +=3D pi_of(dl_se)->dl_period;
-		dl_se->runtime +=3D pi_of(dl_se)->dl_runtime;
+		dl_se->deadline +=3D period;
+		dl_se->runtime +=3D runtime;
 	}
=20
 	/*
