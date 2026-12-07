Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640127;
	b=d4EMDmONEg72HfTYPixDjbAC3p6p8ku3ILANTlvtEnQh/dkmok+IAs77EBr4N1eBQTCc
	 OLugGIZat++d++VMLBzvj9gDMbP1kxyiE2/IViPqb6jdG3ZsXgwy4eGpidRNh31l9UXE8
	 1VTArIxw+ml1MmeszRz7jheB2KEvrD0B/KYgjuJFzytNfFw774vDR3PdoStXwxqxj88Z2
	 /TSpvF2xb6Q0/YXF3aaRcxeMfELT31xsW2hdYpdmGXd1wBt0JTUt71DDaXQTm7carOkZV
	 z02b0lyE5J2P6hUr/tn1woDeg8WGzWiLfEEbBwqtOIeDPX1Y1nRcW1X5FqYSm/5pOQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640127;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=LR2gsxI7tV1S/S1z8nRAiy5mPMxpGu9cP17nGmcI75Y=;
	b=nFAWWGH2HSdnihBguUvRTEQ1blGRx1WdBuFxbGChlIAfBFfyn0UaAnqvWOjY+/klw6ap
	 v1iPUlUTlc/vrWUXHc3uFIiD8/4ObfNwGrk91boNcOhPWXsZiRl8cP+aNYzYnIqjyQY7c
	 Qas09ZgnuvH7i4E1ZaKqolawMm4vWUR4mwepEnuIIEoUDBnlttqgjnTbGIc1vXCZsV3bi
	 AZIlCUPPAPSZdwhlIVTBTXQ9uswPPCQn/09/6bmbsKSPv3eAAH4k65AiOHmKR90Pv1nNv
	 WeprDUx5W2p0Z9hVE71ZWBjunSsSDhV4dkC6406LX57dSFXFswXXZRRmRlSopdEfG9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=BO1DauVS;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ioCgz+YV;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0219606A324;
	Mon,  7 Dec 2026 10:42:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0219606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=BO1DauVS;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ioCgz+YV
Date: Mon, 07 Dec 2026 10:42:03 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796640125;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LR2gsxI7tV1S/S1z8nRAiy5mPMxpGu9cP17nGmcI75Y=;
	b=BO1DauVS0xTD8jII/Ok+s2JDW2ton6T8Wl0UL83YHp/EOrA7ho7uGyFei+H7PnJRk45kRK
	DMsddTnjxpWvZr2bKg0jlGD9vLO6pM4Sf0BR4S3sTmRRl4uuFowilWONPjO7YErDpnNVFK
	2J1lfb7s9gqZRIruNUth6AJG7CKi7SZhq4zSBg1p6x1osiRmA5RzTQUtQJdClCc9GFDBqJ
	MJ+zYmMvto0ECunEfXqBZOjYX5veTp+jGceOWDeZ1LXDkZiXfMFVeThuLqkSPqdGPTGR0H
	DQnl2g11hlMuQ2JTCcXexZ10ELtFs35UOQsQ/JurMzs8oKRylw1BNVtMCcAXzA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796640125;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LR2gsxI7tV1S/S1z8nRAiy5mPMxpGu9cP17nGmcI75Y=;
	b=ioCgz+YVIa7TZuGVtnLI9i8p4wq7ubiFiO11wB9itKyVkV0AuJUryk1YAEN/UvobQaN09m
	zgq8DbTvSpZvreDA==
From: "tip-bot2 for Mathieu Desnoyers" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: sched/core] sched/deadline: Release the bandwidth of a task
 that leaves the class asleep
Cc: Tejun Heo <tj@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Ingo Molnar <mingo@kernel.org>, Juri Lelli <juri.lelli@redhat.com>,
 stable@vger.kernel.org, x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: =?utf-8?q?=3C7ae6a18e84b5d03196cbfa4c2158e8ab72cffaf9=2E1795115?=
 =?utf-8?q?075=2Egit=2Emathieu=2Edesnoyers=40efficios=2Ecom=3E?=
References: =?utf-8?q?=3C7ae6a18e84b5d03196cbfa4c2158e8ab72cffaf9=2E17951150?=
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
Message-ID: <179664012338.2286038.69528903584077540.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     e2a0c3f25bd932a70bf8d93c608860e746eadd95
Gitweb:        https://git.kernel.org/tip/e2a0c3f25bd932a70bf8d93c608860e746e=
add95
Author:        Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
AuthorDate:    Thu, 19 Nov 2026 14:07:08 -05:00
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Mon, 07 Dec 2026 11:33:04 +01:00

sched/deadline: Release the bandwidth of a task that leaves the class asleep

A task that leaves SCHED_DEADLINE while it is not queued can keep its
bandwidth in total_bw until the next rebuild of the root domains.
Repeated, this fills total_bw up to the admission limit. Then
sched_setattr(SCHED_DEADLINE) and CPU offlining fail with EBUSY.

A task that leaves the class keeps its bandwidth until its 0-lag time.
Releasing it earlier would allow temporary overloads. For a queued task,
switched_from_dl() calls task_non_contending(). It releases the
bandwidth if the 0-lag time is past. Otherwise it arms the inactive
timer, which releases it then. For a task that is not queued,
switched_from_dl() relies on the timer armed when the task blocked.

But the timer is not always pending when the task leaves the class:
- The task blocked after its 0-lag time. The timer was not armed.
- The timer fired while the task was still in the class. It only
  removed running_bw.
- The task was woken up on another CPU and is not enqueued there yet.
  The wakeup cancelled the timer.
- The task came back to the class asleep. switched_to_dl() cancelled
  the timer.

Then nothing releases total_bw.

Fix this in switched_from_dl(). For a task that is not queued and has
no timer pending, call task_non_contending(), as for a queued task. It
arms the timer if the 0-lag time is ahead. Otherwise it releases the
bandwidth now and clears the parameters, as inactive_task_timer() does.

Clearing the parameters keeps later paths from releasing the bandwidth
again:
- A timer handler that already started finds a dl_bw of 0.
- The deboost of a later priority inheritance boost finds no
  parameters.

An owner that the task boosts as a waiter can find the parameters
cleared too. "sched/deadline: Do not replenish a boost from cleared
parameters" handles this, so a backport needs it first. Without it, the
owner's CPU can lock up as soon as the waiter leaves the class.

Before this patch, a task that left the class asleep kept its
parameters. That hid a bug of the rtmutex chain walk. The walk can stop
before the end of a chain. An owner then keeps as its donor a deadline
waiter that left the class. With this patch, the parameters of that
donor are cleared. Until the owner unlocks, each refill gives it no
runtime and a deadline of about now. This is the bail-out of
"sched/deadline: Do not replenish a boost from cleared parameters".
Other deadline tasks keep their bandwidth, but run late. Real-time and
fair tasks on that CPU could starve. The pi_chain_top_moves case of a
later series has the steps. With this patch, the case fails in every
run. It passes on v7.4-rc2. Two rtmutex fixes of that series make it
pass with this patch.

Juri Lelli's first fix, since dropped from tip, released the bandwidth
here without clearing dl_bw. The bandwidth of a boosted task was then
released twice.

Juri Lelli suggested the call to task_non_contending() in review.

The Sashiko AI review of this series found the two cases with the 0-lag
time ahead. deadline_switch_test, added later in this series, tests
the release in asleep_round_trip.

Fixes: 209a0cbda7a0 ("sched/deadline: Improve the tracking of active utilizat=
ion")
Closes: https://lore.kernel.org/all/2b5fb3f22bca6aa383be8f4781923392@kernel.o=
rg/
Reported-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Reviewed-by: Juri Lelli <juri.lelli@redhat.com>
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/20261103-b4-sched-dl-bw-fixes-v1-2-dd761fe0=
05b4@redhat.com/
Link: https://patch.msgid.link/7ae6a18e84b5d03196cbfa4c2158e8ab72cffaf9.17951=
15075.git.mathieu.desnoyers@efficios.com
---
 kernel/sched/deadline.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 8bdd7e4..bb63a1b 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -3659,6 +3659,14 @@ static void switched_from_dl(struct rq *rq, struct tas=
k_struct *p)
 		if (p->dl.dl_non_contending)
 			sub_running_bw(&p->dl, &rq->dl);
 		sub_rq_bw(&p->dl, &rq->dl);
+		/*
+		 * Without an armed timer, nothing releases total_bw. Do as for
+		 * a queued task: arm the timer if the 0-lag time is ahead, or
+		 * release the bandwidth and clear the parameters now. Call
+		 * task_non_contending() after sub_rq_bw(), which needs dl_bw.
+		 */
+		if (!p->dl.dl_non_contending)
+			task_non_contending(&p->dl, false);
 	}
=20
 	/*
