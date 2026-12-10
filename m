Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921769;
	b=jy88xgRYA6GjDGOhZDs03sAshMRidT8zYyP2Uiu/icLUahbdwPMBlEn7q2c6PujDSdgN
	 O+BpbyfysRQxomY0Z2UaffF6Ck7i8SyFi4h8gQn8orEVo5eBPQ7Eai68e600z1cFz6AzH
	 VQuZaWSTe5fB2LPEiHDLbEE78c8fegVV0O5cCeWVkt65h79QIHC5P4UroLdpq7KCkGJrM
	 PGYU6qH8a0KiJDPeoQdlOs96DvMJUFTvFf6FBiwsBCzXjyrCs46XjmLfFJLwxe9tT59so
	 H3bEhGN5zeHaFQclxRX7cTVmcSgJPBYi7B9kfJaQUlTYJkU9yggZIwITkaeDUUKsxjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921769;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yU4L+TnDfcHLn6/w9ALoCuZgjdFFwq1chooY5P5qZck=;
	b=BkJOz05GUaUV1UFZMxtzCTENvbFk9RFVQAT8ffNpMqfP16FwcK0WQZ7FZh4BFD08psJN
	 Bq53lfP+UhLk4NBhSmrzrWSZhVrMh4+jd/mllheMKcFma0u1La3VcZtBeUAL+Rb6hpbAe
	 LaZDXyf9B2Z7MgCFKAlFB8okEpMyF1me/JxYfGkG82MN6uI0Vpsry1CTe5aYzL6aNwiU+
	 SxP7DQbY7HrmZY2iNXtDTZACHPeB4n7Yx7+Q+7LiYqNVtR3wjf75paymfQhrE+ipFo5TL
	 v7hGGOR9lXN+dpcI/26ChtBuds8B73akXTcAV61dT8HkBgKkeIFVLOHjyMbHD7tdVUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q2tF0WZV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C55C2606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:56:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q2tF0WZV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2416A1F00A06;
	Thu, 10 Dec 2026 16:56:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921769;
	bh=yU4L+TnDfcHLn6/w9ALoCuZgjdFFwq1chooY5P5qZck=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q2tF0WZVl42YnyUfZkcG/0S6TxPAnYt8LsHeGiCCsardq1xuYFUoKnDlxRd4efBKH
	 TnBW74UtE670zm44s66oN9Eb3LEGm6etS+nWzx7acUoSRbZv/gQuVfim21Y1VlZwiV
	 OWIyim7rFdUiKStPCGsu8Qn4YytMBfvx1L0R9oHmAU+QQ1q13xSA0TY/i3H4lUhRhc
	 IdMntS4799LM0vxXtyy6hoDSxDCp1/C19mXVfilgpsbTzCSpaMLWvGdzdfjl61Yx+9
	 lZolvA20ehnhJ74sBF2SJPLaBpAg7aO8BQXi7B3nM3Bne+iv32mGEhyND2yGJfx8sh
	 BVD4Zo3Ud0eQw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Tejun Heo <tj@kernel.org>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 5/5] workqueue: Fix drain_workqueue() missing work items chained across pwqs
Date: Thu, 10 Dec 2026 11:56:05 -0500
Message-ID: <20261210164655.3824750-5-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210164655.3824750-1-sashal@kernel.org>
References: <2026121020-unsnap-chowtime-35cc@gregkh>
 <20261210164655.3824750-1-sashal@kernel.org>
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

From: Tejun Heo <tj@kernel.org>

[ Upstream commit 94ff2d27fafad99c63c02ab4d7e148c37e4eff80 ]

drain_workqueue() flushes the workqueue, then checks each pwq under its
pool's lock and returns once a pass finds every pwq empty. Only chained
queueing is allowed meanwhile, and a chained work item can land on a pwq
other than the one the queueing work item is executing on. The pass misses
it when:

1. The pass finds pwq A empty.
2. A work item executing on pwq B queues a work item on pwq A.
3. The work item on pwq B finishes.
4. The pass finds pwq B empty.

drain_workqueue() returns with the work item on pwq A pending, and
destroy_workqueue() can then trip WARN_ON(pwq_busy()) and leak the
workqueue.

Add pwq->nr_started, which counts the work items a pwq has started
executing, and check the pwqs twice after each flush. The drain is complete
only if both passes find every pwq empty and no work item started in
between. The counter is updated and read under pool->lock, and the queueing
path is not touched.

Verified with reproducers of both shapes: self-requeueing work items on an
unbound workqueue and chained queue_work_on() of another work item on a
per-cpu workqueue.

Fixes: c8efcc258946 ("workqueue: allow chained queueing during destruction")
Cc: stable@vger.kernel.org # v2.6.38+
Link: https://lore.kernel.org/all/CAHk-=wjm3vbiNYsR+aHxmM3KCEgsSWb379ZQbCuZEsN1dhvbKg@mail.gmail.com/
Originally-by: Linus Torvalds <torvalds@linux-foundation.org>
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/workqueue.c | 51 ++++++++++++++++++++++++++++++++++++----------
 1 file changed, 40 insertions(+), 11 deletions(-)

diff --git a/kernel/workqueue.c b/kernel/workqueue.c
index a71ab066bbd3c..35ce26cec9be5 100644
--- a/kernel/workqueue.c
+++ b/kernel/workqueue.c
@@ -270,6 +270,7 @@ struct pool_workqueue {
 	int			total_in_flight; /* L: sum of nr_in_flight[] */
 	int			nr_in_flight[WORK_NR_COLORS];
 						/* L: nr of in_flight works */
+	unsigned long		nr_started;	/* L: see drain_workqueue() */
 	struct list_head	flush_node;	/* FN: node on wq_flush_pnode->pwqs */
 	bool			plugged;	/* L: execution suspended */
 
@@ -3370,6 +3371,7 @@ __acquires(&pool->lock)
 	 */
 	set_work_pool_and_clear_pending(work, pool->id, pool_offq_flags(pool));
 
+	pwq->nr_started++;
 	pwq->stats[PWQ_STAT_STARTED]++;
 	raw_spin_unlock_irq(&pool->lock);
 
@@ -4316,6 +4318,33 @@ void __flush_workqueue(struct workqueue_struct *wq)
 }
 EXPORT_SYMBOL(__flush_workqueue);
 
+/*
+ * Return 0 if any pwq of @wq is busy. Otherwise, return the sum of nr_started
+ * of all pwqs encoded as 2 * sum + 1, which is always odd, so that 0 can only
+ * mean busy.
+ */
+static unsigned long pwqs_nr_started(struct workqueue_struct *wq)
+{
+	struct pool_workqueue *pwq;
+	unsigned long sum = 0;
+
+	lockdep_assert_held(&wq->mutex);
+
+	for_each_pwq(pwq, wq) {
+		bool empty;
+
+		raw_spin_lock_irq(&pwq->pool->lock);
+		empty = pwq_is_empty(pwq);
+		sum += pwq->nr_started;
+		raw_spin_unlock_irq(&pwq->pool->lock);
+
+		if (!empty)
+			return 0;
+	}
+
+	return 2 * sum + 1;
+}
+
 /**
  * drain_workqueue - drain a workqueue
  * @wq: workqueue to drain
@@ -4329,8 +4358,8 @@ EXPORT_SYMBOL(__flush_workqueue);
  */
 void drain_workqueue(struct workqueue_struct *wq)
 {
+	unsigned long started;
 	unsigned int flush_cnt = 0;
-	struct pool_workqueue *pwq;
 
 	/*
 	 * __queue_work() needs to test whether there are drainers, is much
@@ -4346,16 +4375,16 @@ void drain_workqueue(struct workqueue_struct *wq)
 
 	mutex_lock(&wq->mutex);
 
-	for_each_pwq(pwq, wq) {
-		bool drained;
-
-		raw_spin_lock_irq(&pwq->pool->lock);
-		drained = pwq_is_empty(pwq);
-		raw_spin_unlock_irq(&pwq->pool->lock);
-
-		if (drained)
-			continue;
-
+	/*
+	 * A pass isn't atomic across pwqs, so a chained work item can land on
+	 * a pwq it already found empty. Anything slipping past the second pass
+	 * needs a work item that was in flight at its pwq's first check, or
+	 * that started between its pwq's two checks. The first makes the first
+	 * pass fail, the second changes nr_started. wq->mutex keeps the set of
+	 * pwqs stable across both passes.
+	 */
+	started = pwqs_nr_started(wq);
+	if (!started || pwqs_nr_started(wq) != started) {
 		if (++flush_cnt == 10 ||
 		    (flush_cnt % 100 == 0 && flush_cnt <= 1000))
 			pr_warn("workqueue %s: %s() isn't complete after %u tries\n",
-- 
2.53.0

