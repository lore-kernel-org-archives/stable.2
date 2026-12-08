Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738872;
	b=hnKq5+NdwDg3vmp2k836zd+7iZbMi0vw6JVNbFYsl95g5oiV2QPgrCutGNLpqof8UiZs
	 J1plr7qUuR4EDb3hsOBnL3Xzc5dn2Q9uoN/sXrW9WOvk6t0AgDe97G8w7hduUIxmidKWB
	 N5W10ioI14riFa5JFQZ3XqP/VtkIZGGUAf4WjDWAisKcB/mSN1uGW3jpy6cwcebFJvKEC
	 luZtlmcbxpUSVpPYril8bz1puswIhbSpIoZVaN7hYo3etKzFJKc30URqxRy0OpHcVuVw0
	 OJ9RCBNWhlDCZiYp5f0Rh4a/TRQfQDCOyi7ZR5f9VNNPRC5S096WLS0MEGbGdnsWkSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738872;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=lYZAHnvQ5ZLV4BIZbKQpeXPJ1qqNgB1vqT1I63RKwwU=;
	b=GgxI/u3f9iVHGvfx/eBA3cBWg5Hj/SaVAKKRkjJ42cr2DDskq7jSmU+RctJxrSwUj5RS
	 xdMVNMkroctUYXbpjXTCH8OM5AXE+fJubtnk2XSi9UlRAMsA4lbBMmepq2nKIvjFJvjg9
	 ZlkKwd1z3gZKTmihMFgc4X5jL9SDBGmInimfftT1JF5vR+NWh7Y98hCR0GTYQMWuXdajk
	 g6NINRVos7Plen+ncK31XWbe0eAWQ4d1AQGDchtiPEOHVJrN2aKMVSFS34+bxEhpLd/0f
	 /HkJta3RitorKDfjIozQ2H/rMv2dJU9I1QkfrYZzFsoPpfqqHY2s7vz658gDWmlBU9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=S+KOV7HJ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=t1+oZ6p3;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5911960A2602;
	Tue,  8 Dec 2026 14:07:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5911960A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=S+KOV7HJ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=t1+oZ6p3
Date: Tue, 08 Dec 2026 14:07:39 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796738861;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lYZAHnvQ5ZLV4BIZbKQpeXPJ1qqNgB1vqT1I63RKwwU=;
	b=S+KOV7HJtPr66Ot8UyVPwQiIGqe4Af/hx8MhAHVdWwdi6wgDgRA1QnMYwEzgCPgcd8X9+B
	jh90NQ0DLscNkQfcpPa0VGylWPdFSnQuf/X5pYpHPqrlf3hWeNne8GDHs3n/Uj+EkUKr5r
	GcYAHxbmhNWjT/Hr4QKUF4gLoJl8at5cdfsKPeRlA5+yAB2ml3zwZEkiVhOamVUmSUF9h0
	NCeQCntN9vez5rhoghRBL0TCxCT47HcBqpRDi97bi5U10mmNzeD57HWlX+E4NkzJli2lR0
	wtiAuswcL+cbOnLMLrifXs/VLjZJFQ3S5IjG1Es1LRwJ7WewHc4kSIGNB/8DvA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796738861;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lYZAHnvQ5ZLV4BIZbKQpeXPJ1qqNgB1vqT1I63RKwwU=;
	b=t1+oZ6p3li0e/pX3GOoQEDeDtHlt+mH+zYvdClO6aPabnE7E48voFrPWn/u7qCNIZE9dvM
	6hZVzSlGJFKvPUBg==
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
Message-ID: <179673885927.2286038.17541546616959384397.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     78bb39f82062c8fa7ae8fabc57e7c071549c071e
Gitweb:        https://git.kernel.org/tip/78bb39f82062c8fa7ae8fabc57e7c071549=
c071e
Author:        Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
AuthorDate:    Thu, 19 Nov 2026 14:07:04 -05:00
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Tue, 08 Dec 2026 15:00:04 +01:00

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
