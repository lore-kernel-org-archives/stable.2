Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796418155;
	b=mPZIoNSu2sQzy+pN1LKM7zoz8HZyyPody8gz9r0w7rPvGS3ij7C11W+1WQDtAl31Xb0c
	 0tqQ1s8CjBiO6ZkVg8PyKogiJuCB5SmacEDzCT0L0fRIpwUKXDMepu7ZDtNE17G1h2Tcu
	 LY07VvmDec1mFLAh/fAgKfUpAMeX09OIhGauXQjrmWER8TpRZlFR+2RmkvPxMeAWNiOu8
	 V1fIgFPtfKEhCzubipk6eYhUQMHEub2C0s6MM1bvoMsT8En85cxnHnDhAzZqv9rwLWozZ
	 ECx9iqWoMddKnvAgsgwP7T/ODTYY1B6Gup4gXUcLTjD2DIGURDKdcsm3fq6NNGbTlZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418155;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=Ly+cKkb3TyhazIktmYVLFOGCXS5CC3fwdG/7Flaweoc=;
	b=BTyJbSbIn/OQSqKj9KTbkOLLsuPlJ7y32jF/h9BPq7qBLJ6wlkEdhlyPRLCH2hjNb+fp
	 zJxX63BB3Bwp5BehmB3M7wUvkxB/RF74mSlNriPYlR5lE4XltgzKuTJdX1RoJpe6yOkVf
	 v04mmveMNJ59ocYEGnVeZ+5SJtR/Fic+Fuv22M+cPOvdQHQdaqpSCf3NtDhPU8jX2Oa21
	 7SXw4ZurSsBd9Bc5PeFLZ9L42WYZLyL0Ns/BuOV3EuNEUQ3SY5bPdVUNZlBcs0/FCzjty
	 UKVi+3jbWrEFBAuR1YqNXe7fmCEAF+njOVKrYAgEfmO7AkdgXY/ksrS9ZG6DCrRK96w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=eidpQF+8;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=s6fDZd3J;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7F83606A338;
	Fri,  4 Dec 2026 21:02:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7F83606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=eidpQF+8;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=s6fDZd3J
Date: Fri, 04 Dec 2026 21:02:29 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796418152;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ly+cKkb3TyhazIktmYVLFOGCXS5CC3fwdG/7Flaweoc=;
	b=eidpQF+8RBP4Jj0+RgQxQQu5M8iL1qz/lrIVK0bZSgfYsTL3AW6+SsVjxuZ/IDXKREMGHr
	vagYHbCLyCzjvSY2cUZh39ap+Mgi3wXlzHSdS5FRPdstNjnMqqlDfG2Tn0WuvAmrYCtacH
	LGL66TF2r8pJ54C4q76kGTTHhmgJGpdqmQ/yXz4aZW1S95NpJSmHGFrjwecW6OKYVZq1c8
	RKGG8zrLwEM6nuJ0Q+hD5vO+b2u8oGqsXKq2k2Mgv318Zov/F0NYLAa6BsNpzJQDwDjx4t
	c5jnhu7p9AVurVsw1RlhOekL1tsgvIEyDvL0NNWvi+ZqSvvWCoKRIIqYN2xMgw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796418152;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ly+cKkb3TyhazIktmYVLFOGCXS5CC3fwdG/7Flaweoc=;
	b=s6fDZd3JnkbR1JDYZU5p8MyRaKq0XoRy0E7MKQ6q73CUlqCtoj9/EEnRW96b1CpwZyAYvG
	Yo2unM8OUzG/Y6Ag==
From: "tip-bot2 for Andrea Parri" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: irq/core] irq_work: Fix use-after-free of hard irq_work on PREEMPT_RT
Cc: Andrea Parri <parri.andrea@gmail.com>, Thomas Gleixner <tglx@kernel.org>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, stable@vger.kernel.org,
 x86@kernel.org, linux-kernel@vger.kernel.org, maz@kernel.org
In-Reply-To: <20261130093516.5653-1-parri.andrea@gmail.com>
References: <20261130093516.5653-1-parri.andrea@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179641814990.2082270.3926510512623732428.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/core branch of tip:

Commit-ID:     f173884be701588ad63bc0fadef13fe9b1da1574
Gitweb:        https://git.kernel.org/tip/f173884be701588ad63bc0fadef13fe9b1d=
a1574
Author:        Andrea Parri <parri.andrea@gmail.com>
AuthorDate:    Mon, 30 Nov 2026 10:35:15 +01:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Fri, 04 Dec 2026 21:56:06 +01:00

irq_work: Fix use-after-free of hard irq_work on PREEMPT_RT

On PREEMPT_RT, when the architecture has an irq_work interrupt,
irq_work_sync() on an IRQ_WORK_HARD_IRQ item spins until IRQ_WORK_BUSY
clears and returns without waiting for an RCU grace period, so the
caller can free the item right away.  irq_domain_remove_sim(), for
example, frees the structure holding its hard item just after
irq_work_sync().

irq_work_single() reads work->node.a_flags again after clearing
IRQ_WORK_BUSY, in irq_work_is_hard(), to decide whether to call
rcuwait_wake_up().  For a hard item that read can hit freed memory, and
if the freed memory has IRQ_WORK_HARD_IRQ clear, rcuwait_wake_up() then
dereferences work->irqwait as well:

  CPU 0 (hardirq)                     CPU 1
  irq_work_single(work)
    work->func(work)
    atomic_cmpxchg()  // clear BUSY
                                      irq_work_sync(work)
                                        // spins until !BUSY
                                      free work
    irq_work_is_hard(work)  // use-after-free

Test IRQ_WORK_HARD_IRQ in the flags that irq_work_single() read on
entry instead.  The bit is set when the item is initialized and never
changes afterwards, so the result is the same.  With an irq_work
interrupt, irq_work_single() then no longer touches a hard item after
clearing IRQ_WORK_BUSY.  The rcuwait_wake_up() path, which relies on
the synchronize_rcu() in irq_work_sync(), is unchanged.

The bug was found with the help of an LLM, which was also used to write
the fix, the changelog and the test.

Fixes: 09089db79859 ("irq_work: Also rcuwait for !IRQ_WORK_HARD_IRQ on PREEMP=
T_RT")
Signed-off-by: Andrea Parri <parri.andrea@gmail.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261130093516.5653-1-parri.andrea@gmail.com
---
 kernel/irq_work.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/irq_work.c b/kernel/irq_work.c
index 73eabcb..0969f62 100644
--- a/kernel/irq_work.c
+++ b/kernel/irq_work.c
@@ -227,7 +227,7 @@ void irq_work_single(void *arg)
 	 */
 	(void)atomic_cmpxchg(&work->node.a_flags, flags, flags & ~IRQ_WORK_BUSY);
=20
-	if ((IS_ENABLED(CONFIG_PREEMPT_RT) && !irq_work_is_hard(work)) ||
+	if ((IS_ENABLED(CONFIG_PREEMPT_RT) && !(flags & IRQ_WORK_HARD_IRQ)) ||
 	    !arch_irq_work_has_interrupt())
 		rcuwait_wake_up(&work->irqwait);
 }
