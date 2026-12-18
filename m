Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574076;
	b=3nzukhWCEL1EqJO2/nNuCkDVdFpaXisZAqPNgvbMyAhSbSomzcqHjwGaiLmOmzDKhrFb
	 UE1W17lIJy/+mSN+TlQGHx78bwfp0eqOrFJ/UWCKFcmbT3NmC6H5MWkoy6r5WBM9d6zfF
	 25HVB6meOHLtaapbIRqJnwxAixM9j9mmcNQKTv3Gy68xcJwhLHmfxTJ+oz3oCIhO1Cr70
	 9cGIVxnp4HWZG60lGkrFHTg6EqccBfPBvPw7gCxSIAhQGVDf7H7CZUB3EJH7+S7Y8Vo6h
	 C+h1GwdCKlUNBemZslbC08T6BMw9XZjycXavXVwI0mCTIeC8Yu1Zdf62J5v4tWjZQzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574076;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version;
	bh=rdqpLtF+06qzCi5wMjjki4VPlSbHGxQkQ/3jShthrj0=;
	b=zKzdOdATRBn0jce6MeeqoUM48b1I+S9z4RXKQWPqfJ7YJ74Hy9EGhmO7TOMkVH+w1R1v
	 whUgv4XaA7OoBWEM+h5pBMW0MfAdTofVKv68qdbrxu2sLQQDXbZOXP77GTQb0lTwsNTNE
	 NAqmfQj76N0rH92uFpysCq5gq+vEV3QYciiTmhXH/CA3qE2d9Q1KH60oc+Or6jB7vPcpR
	 4u2DapjC1Bh+WRLvHULuEJVzIT0pAPB9VECOnVkcOxGXLUguQpJci6iyZ/V6+BIRXqznD
	 7LRscX7c7DlvzjIQzM0zpvGSsdmi4bPwiKWpqskrmY1xFTLd/Mq5wZ3h8kaCC8GsDyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=ijDvy21U;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3F926606A31D;
	Fri, 18 Dec 2026 06:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F926606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=ijDvy21U
Received: from CPC-chunc-XHYUH.localdomain (unknown [23.102.82.14])
	by linux.microsoft.com (Postfix) with ESMTPSA id DF43C20B716D;
	Thu, 17 Dec 2026 22:07:53 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com DF43C20B716D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797574075;
	bh=rdqpLtF+06qzCi5wMjjki4VPlSbHGxQkQ/3jShthrj0=;
	h=From:To:Cc:Subject:Date:From;
	b=ijDvy21UYWUAZzDOyaqkIcGuvPFePAHDqVzkF2WGXf+y7Ep4Z0hcjjtr/E24yRNlZ
	 HeTd75agLnUTMNCaVb5yzmNguc391XoxU2cARwDUzXnyLFU9J9U1KKPyLepHNovrG2
	 E/XrQtUh2mpkZbCiMHtb0sLY9HiOFNzAP+8VTFFo=
From: Jimmy Chen <chunchichen@linux.microsoft.com>
To: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S . Miller" <davem@davemloft.net>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Meagan Lloyd <meaganlloyd@linux.microsoft.com>,
	Thara Gopinath <tgopinath@linux.microsoft.com>,
	stable@vger.kernel.org
Subject: [PATCH net] net: sched: fix lost TX wakeup race in net_tx_action()
Date: Fri, 18 Dec 2026 14:07:52 +0800
Message-Id: <20261218060752.360161-1-chunchichen@linux.microsoft.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

net_tx_action() clears __QDISC_STATE_SCHED with clear_bit() and then
runs the qdisc. For a locked qdisc, the dequeue path then checks
whether the TX queue is stopped. clear_bit() does not imply a memory
barrier, so that later load of the queue state can be satisfied
before the SCHED clear becomes visible to other CPUs.

netif_tx_wake_queue() is the mirror image: it clears
__QUEUE_STATE_DRV_XOFF and then calls __netif_schedule(), which tests
SCHED with test_and_set_bit(). Both of those are fully ordered.

With only one side ordered, the following store-buffering outcome is
allowed:

  CPU0 (net_tx_action)              CPU1 (TX completion)
  clear_bit(SCHED)                  test_and_clear_bit(DRV_XOFF) == 1
  qdisc_run()                       __netif_schedule()
    queue stopped (DRV_XOFF == 1)     test_and_set_bit(SCHED) == 1
    -> nothing dequeued               -> no reschedule

Each CPU sees the other's old value. SCHED and DRV_XOFF both end up
clear with a packet still queued, and nothing runs the qdisc until
the next enqueue. On a low-rate request/response link this is a stall
until the upper layer times out.

The smp_mb__before_atomic() before the clear orders the earlier
next_sched access against it, not the clear against later loads.
Before commit 97604c65bcda ("net: sched: remove one pair of atomic
operations"), qdisc_run_begin() used test_and_set_bit() on q->state
for locked qdiscs, which supplied the needed full barrier after the
SCHED clear. The running flag is now a plain store, so nothing orders
the clear against the stopped check.

Add smp_mb__after_atomic() after clearing SCHED on the locked path.
TCQ_F_NOLOCK qdiscs are left unchanged.

This was found on an ARM64 SoC running MCTP over I3C with fq_codel on
a v6.6-based kernel, as rare ~5 s stalls (3 in 1098 test runs). With
this change applied there were no failures in 3235 runs across 28
boots. A control build that put a compiler-only barrier() in the same
place stalled again after 301 passing runs. It has not been reproduced
on mainline hardware; mainline has the same code on this path.

Fixes: 97604c65bcda ("net: sched: remove one pair of atomic operations")
Cc: stable@vger.kernel.org
Signed-off-by: Jimmy Chen <chunchichen@linux.microsoft.com>
---
Cost: the barrier is only taken once per qdisc reschedule from
net_tx_action(), not per packet. On x86 smp_mb__after_atomic() is a
compiler barrier only (clear_bit() is already a locked instruction);
on arm64 it is a single dmb ish.

LKMM litmus test for the race (tools/memory-model, herd7 7.58):
without the barrier "Sometimes 1 3"; with smp_mb__after_atomic()
added after atomic_andnot() in P1, "Never 0 3".

C net_tx_action-lost-wakeup

(*
 * x: __QUEUE_STATE_DRV_XOFF, s: __QDISC_STATE_SCHED. Both start set,
 * with a packet queued. P0 is netif_tx_wake_queue() -> __netif_schedule().
 * P1 is net_tx_action() on a locked qdisc, followed by the stopped
 * check in the dequeue path.
 *)

{
	atomic_t x = ATOMIC_INIT(1);
	atomic_t s = ATOMIC_INIT(1);
}

P0(atomic_t *x, atomic_t *s)
{
	int r0;
	int r1;

	r1 = -1;
	r0 = atomic_fetch_andnot(1, x);
	if (r0 == 1)
		r1 = atomic_fetch_or(1, s);
}

P1(atomic_t *x, atomic_t *s, spinlock_t *l)
{
	int r2;

	smp_mb__before_atomic();
	spin_lock(l);
	atomic_andnot(1, s);

	r2 = atomic_read(x);
	spin_unlock(l);
}

exists (0:r0=1 /\ 0:r1=1 /\ 1:r2=1)

 net/core/dev.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/net/core/dev.c b/net/core/dev.c
index c39a588d9..6bd3751ed 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -6089,6 +6089,15 @@ static __latent_entropy void net_tx_action(void)
 			}
 
 			clear_bit(__QDISC_STATE_SCHED, &q->state);
+			if (root_lock) {
+				/* Pairs with test_and_set_bit() in
+				 * __netif_schedule(): order the SCHED clear
+				 * before the stopped-queue check in dequeue,
+				 * or a concurrent netif_tx_wake_queue() can
+				 * be lost.
+				 */
+				smp_mb__after_atomic();
+			}
 			to_free = qdisc_run(q);
 			if (root_lock)
 				spin_unlock(root_lock);
-- 
2.34.1

