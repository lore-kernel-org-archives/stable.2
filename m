Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618657;
	b=t2vmIbQMV1qNUCcDgmEiPrYqO5PhA10WZ9YOpGrfNUl/Q5lLB2HH3wqsgpSn2ZFnTK8X
	 NNBEeOb/9pOnlvAElGlWojvnU6Iq5muNNzMJz5hXnkiKnziXFWLW92cUgJF70rMnKhvDs
	 P0KAjbEAxeRpdkdEBB4NGYNWRly5soxqvq/cvFXJ9jNPeqV1PlQ+rqb4YTqSAH58iVA/D
	 v7NsV7uL+KM+DOsXIlc6u2FxupKTBqOEUr+24IfBz9sbnZEX8wnN5l3ExDYdeyat5kuce
	 L+R/CE9ynQOCSRJlaz/JNBa9cAfspPmJk/DJH2FjZnx38y72nnd9yMyVE8Ya4kmWjoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618657;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version;
	bh=AtQNxg7eBkx4JWWgN07Y0/JOM/krZqBylONhC8NEHYo=;
	b=gnyHlgG3dX94v30iUIbYAybvFempUjkDDPMkKQvswaupIbSgwyw2Uaif9nkh30NflFnN
	 VtVlQnlxSvvsUBnrmkk9Gp0AEwk9HOVE+GmhHtpXxCmKZo+p78aCzl/28PzN3P7hOOSiw
	 aKMmVS6IBXGnZgQ0n32TknEoKB4hjbRYidTCifPKDZZ0I10YNwr2z5h14S3G0tx+yeNOm
	 EKjc1GXFW2pbd/jBZB67F+kLg+XICwrEO/rvtxbQKHDolhxGVAhz+kQLIYAY7ohrCBk59
	 7hAWtP9+bQWrDPEnbXa7mZbcEfy+BxWrL4u/Wnzhy/jdCnpYdobQ9bMRtfkSgu1I5Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=jmjMKKul;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B57BA606A31F;
	Wed, 30 Dec 2026 08:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B57BA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=jmjMKKul
Received: from CPC-chunc-XHYUH.localdomain (unknown [52.163.71.154])
	by linux.microsoft.com (Postfix) with ESMTPSA id 7C75D20B7167;
	Wed, 30 Dec 2026 00:17:27 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 7C75D20B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798618651;
	bh=AtQNxg7eBkx4JWWgN07Y0/JOM/krZqBylONhC8NEHYo=;
	h=From:To:Cc:Subject:Date:From;
	b=jmjMKKullhJ1ZbGiQZX4j8jgPII6BUEVcGByjGdNSw6npMqD7t1qz9XthRetAAGr2
	 TOHL++WfgSd9NYPBiy8eBvS5s7KmbI12Ozedv51bkfHROsF6NzHp3vS6g+K4n/8v3r
	 Z/onzL6vfOxaNI0HL4q7kdtfVT7Vuo+KrVwvcz9Y=
From: Jimmy Chen <chunchichen@linux.microsoft.com>
To: davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org
Cc: jhs@mojatatu.com,
	jiri@resnulli.us,
	horms@kernel.org,
	willemb@google.com,
	bigeasy@linutronix.de,
	stable@vger.kernel.org
Subject: [PATCH net v2] net: sched: fix lost TX wakeup race for locked qdiscs
Date: Wed, 30 Dec 2026 16:17:28 +0800
Message-Id: <20261230081728.2667235-1-chunchichen@linux.microsoft.com>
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
Content-Transfer-Encoding: 7bit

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

Before commit 97604c65bcda ("net: sched: remove one pair of atomic
operations"), qdisc_run_begin() used test_and_set_bit() on q->state
for locked qdiscs, which supplied the needed full barrier after the
SCHED clear. The running flag is now a plain store.

Every dequeue path that finds the queue stopped calls
qdisc_maybe_clear_missed(), which already has a full barrier followed by
a re-check of the queue state. (sch_direct_xmit() requeues and
reschedules, so the next run takes the same path.) That re-check only
helps lockless qdiscs today, because it sets __QDISC_STATE_MISSED, which
locked qdiscs do not use. For a locked qdisc that sees the queue woken
on the re-check, call __netif_schedule() instead. This pays for the
barrier only after the queue was seen stopped, rather than on every
net_tx_action() run.

This was found on an ARM64 SoC running MCTP over I3C with fq_codel,
as rare ~5 s stalls.

Fixes: 97604c65bcda ("net: sched: remove one pair of atomic operations")
Cc: stable@vger.kernel.org
Suggested-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Jimmy Chen <chunchichen@linux.microsoft.com>
---
v2:
  - Rework per Jakub's suggestion: instead of a barrier in
    net_tx_action(), reschedule locked qdiscs from
    qdisc_maybe_clear_missed() once the queue is seen woken.
  - Tested on arm64 with an MCTP-over-I3C stress test: 0 stalls in
    1405 runs (3 stalls in 1098 runs without the fix).
v1: https://lore.kernel.org/all/20261218060752.360161-1-chunchichen@linux.microsoft.com/

 net/sched/sch_generic.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/net/sched/sch_generic.c b/net/sched/sch_generic.c
index b9442dff0185..9d09b505b824 100644
--- a/net/sched/sch_generic.c
+++ b/net/sched/sch_generic.c
@@ -76,11 +76,20 @@ static void qdisc_maybe_clear_missed(struct Qdisc *q,
 	 * make sure STATE_MISSED is set if the STATE_MISSED
 	 * set by netif_tx_wake_queue()'s rescheduling of
 	 * net_tx_action() is cleared by the above clear_bit().
+	 *
+	 * A locked qdisc does not use STATE_MISSED. If the queue was
+	 * woken after it was seen stopped, netif_tx_wake_queue() may
+	 * have found __QDISC_STATE_SCHED still set and skipped the
+	 * reschedule, so reschedule here instead. The barrier above
+	 * also orders net_tx_action()'s clear of STATE_SCHED before
+	 * this check.
 	 */
-	if (!netif_xmit_frozen_or_stopped(txq))
+	if (netif_xmit_frozen_or_stopped(txq))
+		set_bit(__QDISC_STATE_DRAINING, &q->state);
+	else if (q->flags & TCQ_F_NOLOCK)
 		set_bit(__QDISC_STATE_MISSED, &q->state);
 	else
-		set_bit(__QDISC_STATE_DRAINING, &q->state);
+		__netif_schedule(q);
 }
 
 /* Main transmission queue. */
-- 
2.34.1

