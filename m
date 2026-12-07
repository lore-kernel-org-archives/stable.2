Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640133;
	b=kfqLPkJgbdqs/9E8SZYJku3WLPVQhllH6ExuS8ABRnfa8R5LPxWAzPNR5jULgwVOGAtg
	 QjVvWr0zq+80P3wecDTiB9t07DcrHhAXRckJ5wLdKObVTJ6oGIpqHJpPcOyw0UPr9EzL9
	 I98NTiVZkYpHY03CJtsLHMZrYBECbr/dYNpMIU5rlXjolDP2TY+JnclZkNLe6E8fqY4A8
	 aAoS3Ns6OfksHntkkh/q9G4d/wR2w3hECWYAEamiDEWpDtW5xvEDk/b62GVJSR6KXFGL6
	 lBVa63ycIhlpj7ANCDNVLye7c6C63xAxe1NIL5r14KQJzSN5Jy17oT7Sk7I25zOuO6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640133;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=lDHMgg044zxw+03VLr10d8f4pPO2utSAML1Y5fTP4jo=;
	b=C52vpKNIAIbzA8kdaX4XI4q+3uNBuXiNLrWTAcZoBFFrslIZAkLZ2/3d3Kb95g6x+K7x
	 RGhy1ma/Dlbdgf01fYrSeiZaRjOaFdAL2nEqm0rnKFOa8O2Q0vw00g5Oe0esnixt28Rvl
	 umwcSYEbSNgoDdq7aRYWtS5bjo6qvx2jQ2pTuyZX+y5DVD0jEf2NC2XYbgxjuGXno1YWe
	 NiT4O8wEB79gYF8j0xojK5nQ3+EskzLv2W5thkSQG1gn0m5ylPU1HEtSxxhmLOkm26UEj
	 os95+iEwERiyW5Eh0FiEIHp8y1MATTM7gXwmGLwfV+0TzEG+GnMWpjS0LOrgjcK+Arw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=gtrIo7Uw;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="I605L8L/";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D255606A334;
	Mon,  7 Dec 2026 10:42:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D255606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=gtrIo7Uw;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=I605L8L/
Date: Mon, 07 Dec 2026 10:42:09 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796640131;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lDHMgg044zxw+03VLr10d8f4pPO2utSAML1Y5fTP4jo=;
	b=gtrIo7Uw8h9cWpT1mmGdFRW/LbdXERQrzH1Es6oUaX4CdVCJFcXjtYZ8Wg9+/FwE09zl9M
	rJUn7Qu3/JFzpCI3EvDkaqsB/n64WTbC4KrfX6KFZNMsuv6iqGbV6hxEaqWgQVWtd0KPTt
	Z8596XiBl/C/6mLA/qfbSprMKTWYfyx1qaTNuZ1zHTUcFL2KrIZZt/2FGMEH6NLIh0oyEo
	GoxP9q6iNCvli+yRDbUS9gFrWT42xPcesxnfi+cHMEe2QRikg+SFqLlFhhU/nlZahIhIHZ
	mjh6DTuXggZrVu22yQDeWAYejE96x2bfFFg4o/IbcFRIFnReX759JDWR7ZmuMw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796640131;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lDHMgg044zxw+03VLr10d8f4pPO2utSAML1Y5fTP4jo=;
	b=I605L8L/UOx8xn56LpnUGNIRuzUYPEpiue+TlxAOVhZpEzx6ATge/4YCRJ8EMbTHnDWgAR
	ntefqO3c2DuMpcDQ==
From: "tip-bot2 for Mathieu Desnoyers" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: sched/core] sched/deadline: Do not lose a throttled task
 switched out and back
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Ingo Molnar <mingo@kernel.org>, Juri Lelli <juri.lelli@redhat.com>,
 stable@vger.kernel.org, x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: =?utf-8?q?=3Ce58738e763010632a024a6874a97f1d980b90ce3=2E1795115?=
 =?utf-8?q?075=2Egit=2Emathieu=2Edesnoyers=40efficios=2Ecom=3E?=
References: =?utf-8?q?=3Ce58738e763010632a024a6874a97f1d980b90ce3=2E17951150?=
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
Message-ID: <179664012942.2286038.1495307349115569719.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     7a000e058f4af39764822c6aa9f0655ebf9af7e7
Gitweb:        https://git.kernel.org/tip/7a000e058f4af39764822c6aa9f0655ebf9=
af7e7
Author:        Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
AuthorDate:    Thu, 19 Nov 2026 14:07:04 -05:00
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Mon, 07 Dec 2026 11:33:04 +01:00

sched/deadline: Do not lose a throttled task switched out and back

A SCHED_DEADLINE task can be throttled, switched to another policy, and
switched back before its 0-lag time. It may then never run again, not
even to die of a fatal signal.

A task that leaves SCHED_DEADLINE keeps its parameters until its 0-lag
time, so that leaving and coming back gains nothing. Commit 209a0cbda7a0
("sched/deadline: Improve the tracking of active utilization") moved
their reset from the replenishment timer to the inactive timer, which
switched_to_dl() cancels.

This misses a task that was throttled when it left. An overrun can put
its 0-lag time after its replenishment timer. That timer fires while
the task is out of the class, and does nothing. On the return of the
task, enqueue_dl_entity() leaves it to that timer, which has fired. The
task is then on no dl_rq, with no timer pending, until it leaves
SCHED_DEADLINE again.

Fix this by replenishing the task when the timer finds it out of the
class, as for a throttled task that is not queued. Its return then
enqueues it.

Clearing dl_throttled alone would not do. It would forgive the overrun.
A yield left set, or the old deadline of a constrained task, would
throttle the task again. The Sashiko AI review of this series found this
in the first version of this patch.

A cgroup selftest under development hung on this bug about once in
1350 runs. The throttled_round_trip case of deadline_switch_test, added
later in this series, fails 8 times out of 8 on v7.3 and v7.4-rc2. It
passes with this patch.

Fixes: 209a0cbda7a0 ("sched/deadline: Improve the tracking of active utilizat=
ion")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Acked-by: Juri Lelli <juri.lelli@redhat.com>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/e58738e763010632a024a6874a97f1d980b90ce3.17951=
15075.git.mathieu.desnoyers@efficios.com
---
 kernel/sched/deadline.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index c06b201..36baa2d 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -1232,9 +1232,18 @@ static enum hrtimer_restart dl_task_timer(struct hrtim=
er *timer)
 	/*
 	 * The task might have changed its scheduling policy to something
 	 * different than SCHED_DEADLINE (through switched_from_dl()).
+	 * It keeps its parameters until its 0-lag time. If it comes back
+	 * before then, nothing else would lift its throttle. So replenish
+	 * it now, as the !queued case below does. Its return enqueues it.
 	 */
-	if (!dl_task(p))
+	if (!dl_task(p)) {
+		if (dl_se->dl_throttled && !is_dl_boosted(dl_se)) {
+			sched_clock_tick();
+			update_rq_clock(rq);
+			replenish_dl_entity(dl_se);
+		}
 		goto unlock;
+	}
=20
 	/*
 	 * The task might have been boosted by someone else and might be in the
