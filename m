Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640130;
	b=I2vzCMmZpQuyADeapWjSAKTfs+1pvdIRBb/MJOK/6tszgstMMiUd/DKmxjtxu+1y4exQ
	 k/ckAFfFcz7/Ljo4quSbzXY8q/eQva0zS15YtkDoljP2MjeACuw/bUcsX9GXAbABiPv03
	 a4cu0VAa+wHi/0E2kh90rA06bjSO2MHx940BfZi+FDSqGFIiVYdFwAG7KVTTsfAp2QD9R
	 Jj3viRHEXqDVcMzBKhgKjUPRs8r+hrBieLHQPctUIkLdiuiPe00XE0/f56NnyWbbzgB5M
	 QCBDLpStwHofxT5IFtu512xU5nysCkhhVnmpTlzYuakgNn+/upGyt4YsTxTGlhz/YHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640130;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=kcx4YJhaxYMEeh87ggaexhuOwtqC8NDLO4ihquXbkjo=;
	b=BqfbbhuYMdqqgkvsaO8bTbycvLJyo7ZxN7sl7el4DqvaqZqIUlkO/Mn3nI9mReaFvR4G
	 ykGfTDNd9WFr7R5fJO02DZiLEZ3i/man/f7am+cVqPOGUjHxdyAZOS0L/To45o+BlcmXI
	 pmeSBCDJi7sEODIb0Boa+O6bLNUASWQlSKOE6MzK1uNsFI5Lvv1s+Ng22oJiAMSLowVYg
	 1cuTEeWpD9PJseEOpnCCi6E+Ycrinxop471ZPS7irRcHPuzC0TUFHHreKe6Q7EazdYIiH
	 i0ktYt6EKV5KZR6VipzwnhryN8KG7XOQjiL7vODsPa7FEM42GAc/MXH/YUaP3g/XkYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=bWawCPsz;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=wOWexVGo;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E31F606A324;
	Mon,  7 Dec 2026 10:42:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E31F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=bWawCPsz;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=wOWexVGo
Date: Mon, 07 Dec 2026 10:42:06 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796640128;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kcx4YJhaxYMEeh87ggaexhuOwtqC8NDLO4ihquXbkjo=;
	b=bWawCPszl3CzhkiLBGt/E0aEkGNeWrFlSbx5ltdquit8TqAd8bAQ3uCo1tiPXBFF8MTXVl
	aVSNAajjKbWSwgLB3FzG1J9Erv4wIzbLu+7d3BvBo6wBckEa/aODMMEhu4E5D5oGYnIKfW
	qiVOHPHaqnSulNAEi9o1+orEsMhJXKZW7FqrSDBcIrQ4qByTWKMqWn11NNjMxwbRNeM0SC
	UIcH5nbDQvKL6o961HW3NSBvSGeZlNUN35fBLFlTHnlgMi7NOBHixQawGPvF76mqDC/9X2
	FYByckRPouyjRwWiD0VYAt66NRtTxv4+V39jxwWPjoljcVUF5dXiEP5apECSLw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796640128;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kcx4YJhaxYMEeh87ggaexhuOwtqC8NDLO4ihquXbkjo=;
	b=wOWexVGop9Wff8VPLLwrvVa7EwO+0Y+41+c8GeJeic3ddJMPXzOfDO4Iv117xIQszz2Stz
	ID5awPiFzk6KzeCQ==
From: "tip-bot2 for Mathieu Desnoyers" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: sched/core] sched/deadline: Reset the deadline and the runtime
 with the parameters
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Ingo Molnar <mingo@kernel.org>, Juri Lelli <juri.lelli@redhat.com>,
 stable@vger.kernel.org, x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: =?utf-8?q?=3C07a810645c5ab919a52ffe2cc4b63074a84751fb=2E1795115?=
 =?utf-8?q?075=2Egit=2Emathieu=2Edesnoyers=40efficios=2Ecom=3E?=
References: =?utf-8?q?=3C07a810645c5ab919a52ffe2cc4b63074a84751fb=2E17951150?=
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
Message-ID: <179664012653.2286038.10337197797977301214.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     79f8c6a1ea474f6af7805da9bddfae6cb16483a0
Gitweb:        https://git.kernel.org/tip/79f8c6a1ea474f6af7805da9bddfae6cb16=
483a0
Author:        Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
AuthorDate:    Thu, 19 Nov 2026 14:07:06 -05:00
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Mon, 07 Dec 2026 11:33:04 +01:00

sched/deadline: Reset the deadline and the runtime with the parameters

A task that leaves SCHED_DEADLINE keeps its parameters until its 0-lag
time, so that leaving and coming back gains nothing. Commit 209a0cbda7a0
("sched/deadline: Improve the tracking of active utilization") moved
their reset to that time. Before it, the replenishment timer did the
reset at the deadline. So a task back after the reset found its
deadline passed, and started a new period. But __dl_clear_params()
resets neither the deadline nor the runtime.

Now a task back after its 0-lag time can be enqueued on its old
deadline and runtime. With runtime left, its 0-lag time comes before
its deadline. Back before that deadline, it would first spend the runtime
of the reservation it gave back. Back after it, a constrained task
would be throttled until its old period ends. "sched/deadline: Do not
lose a throttled task switched out and back" moves the deadline of a
throttled task on. This widens the window before the deadline to about
a period.

A task with no parameters of its own, boosted by a deadline waiter,
keeps the donor's deadline and runtime after its deboost. If it then
enters SCHED_DEADLINE before that deadline, it runs on the donor's
runtime. On v7.4-rc2, a task of 10ms per 100ms ran 40ms of its first
period.

Fix this by resetting the deadline and the runtime in
__dl_clear_params(), and in switched_from_dl() at the deboost of a task
with no parameters. The next enqueue then starts a new period.

The Sashiko AI review of this series found the first case and the
deboost. The deboost_resets_period case of deadline_bw_test, added later
in this series, tests the deboost.

Fixes: 209a0cbda7a0 ("sched/deadline: Improve the tracking of active utilizat=
ion")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Acked-by: Juri Lelli <juri.lelli@redhat.com>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/07a810645c5ab919a52ffe2cc4b63074a84751fb.17951=
15075.git.mathieu.desnoyers@efficios.com
---
 kernel/sched/deadline.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index c808b32..d0ce972 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -3572,6 +3572,16 @@ static void switched_from_dl(struct rq *rq, struct tas=
k_struct *p)
 		task_non_contending(&p->dl, false);
=20
 	/*
+	 * A task with no parameters of its own was boosted into the class.
+	 * Its deadline and runtime are the donor's. Reset them, so that its
+	 * next entry into the class starts a new period.
+	 */
+	if (!p->dl.dl_runtime) {
+		p->dl.deadline =3D 0;
+		p->dl.runtime =3D 0;
+	}
+
+	/*
 	 * In case a task is setscheduled out from SCHED_DEADLINE we need to
 	 * keep track of that on its cpuset (for correct bandwidth tracking).
 	 */
@@ -3986,7 +3996,8 @@ bool __checkparam_dl(const struct sched_attr *attr)
 }
=20
 /*
- * This function clears the sched_dl_entity static params.
+ * Clear the static parameters of @dl_se. Also reset its deadline and its
+ * runtime, so that its next enqueue starts a new period.
  */
 static void __dl_clear_params(struct sched_dl_entity *dl_se)
 {
@@ -3997,6 +4008,9 @@ static void __dl_clear_params(struct sched_dl_entity *d=
l_se)
 	dl_se->dl_bw			=3D 0;
 	dl_se->dl_density		=3D 0;
=20
+	dl_se->deadline			=3D 0;
+	dl_se->runtime			=3D 0;
+
 	dl_se->dl_throttled		=3D 0;
 	dl_se->dl_yielded		=3D 0;
 	dl_se->dl_non_contending	=3D 0;
