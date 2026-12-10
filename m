Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927539;
	b=fl9BewwMAtKx6xSkBnrX19HnUGPbxHDqVoR5V/JhB4+7PBWjrb/ygEPInxy2vybaYt+S
	 b421XM/uloBj3pcMwkRK2zXX2VxqvIF9bWtzWgKks0KUR3C18riJEmxLRUcJxc6YL8n24
	 KM8CpqV6EOXGLl6GscB8su76mfVeR03uAClQoP2zg4/EXkSSc1pREyffE2JORUeJ/dpUP
	 +rjrxm1mot0KvGCbv/89Xmq7uXeiKD9u0Pmyeeh+otnxGlaNV5se4okMs2qGNQ143Hd/P
	 7USFSZ3+3SFwWuEj6yU2Ii/b6kEiuhWciBA83VX4bH4xHvGREdWinTZO7oc80L4wP2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927539;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2wIiJLF+5N0Jtc9/kNuT7I3NenhHCUqMheP5rB+k/bQ=;
	b=ccRixKigGvJJD7lLUJ3zJIlaaBe1mZGPK2Q5x1lBV834JFr9jD1D5RQgqJhlmzkXro8z
	 X1BjSOYT3Ejni4vOiCEjXuVZuStPZ/cA6RkXpUJaE/2hARWEINd+YHhRVl7/6+gU7Ivy9
	 hr1ONkxeZJi7+NTfaR0xG+TVq7ufNMzfU4DhczzAHwxkim4Cg8jscRFhY/V7hITzGnVts
	 l6XahiY4vAd7w8AVAgPlPsT1xxS3HAz1B2sVIDKIeMXFnN2HP/JtgkrZz4kpm/bviZYAO
	 iE4cCmOCG82+mMN1AgQm8op9x8rXDzsGqPKBmzsQf+LFXoHK+TAu7dzLwTRD3/kdUtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RunBKfrx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD51606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:32:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RunBKfrx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6C671F0092B;
	Thu, 10 Dec 2026 18:32:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927539;
	bh=2wIiJLF+5N0Jtc9/kNuT7I3NenhHCUqMheP5rB+k/bQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RunBKfrx7i7JsS1xc5MnDv24WrPXzUMAkG9In1hwEheXwXa0YDtEkmVwr/86N1/3h
	 N9Efna8Cb5B1kdWe45cbSYpiHL8B4wkbwcWRFApowgnmSm0HbnsvmaWHNKOB+dJRi0
	 JMdCZ1sPWHXsWsNj1EM8OYnZoyvZOnpcY7TVY94qT1XHeEok1ElcxQTmUyjArd8uEu
	 Xrk5z3pv5HIBcgrAet/VvOMUuA8Uq1gUbb6YyOlwEu8TvYGspMt8wggPjbYWusN1X4
	 IiQlIniOiZ+Nz8dhfQO2i1gUOukKAvNKQvFJieRkwhhsbcCJffna11O7ZBvzg0nA9U
	 vCMCkij75wd0g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Tejun Heo <tj@kernel.org>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] workqueue: Fix drain_workqueue() missing work items chained across pwqs
Date: Thu, 10 Dec 2026 13:32:17 -0500
Message-ID: <20261210183201.4053238-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121021-postage-retorted-d4fe@gregkh>
References: <2026121021-postage-retorted-d4fe@gregkh>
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
[ sashal: Inlined both scans in drain_workqueue() using the existing emptiness check in place of pwq_is_empty(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/workqueue.c | 50 ++++++++++++++++++++++++++++++++--------------
 1 file changed, 35 insertions(+), 15 deletions(-)

diff --git a/kernel/workqueue.c b/kernel/workqueue.c
index e467eb2488e76..8286c30acbe92 100644
--- a/kernel/workqueue.c
+++ b/kernel/workqueue.c
@@ -234,6 +234,7 @@ struct pool_workqueue {
 	int			refcnt;		/* L: reference count */
 	int			nr_in_flight[WORK_NR_COLORS];
 						/* L: nr of in_flight works */
+	unsigned long		nr_started;	/* L: see drain_workqueue() */
 
 	/*
 	 * nr_active management and WORK_STRUCT_INACTIVE:
@@ -2625,6 +2626,7 @@ __acquires(&pool->lock)
 	 */
 	set_work_pool_and_clear_pending(work, pool->id);
 
+	pwq->nr_started++;
 	pwq->stats[PWQ_STAT_STARTED]++;
 	raw_spin_unlock_irq(&pool->lock);
 
@@ -3362,8 +3364,10 @@ EXPORT_SYMBOL(__flush_workqueue);
  */
 void drain_workqueue(struct workqueue_struct *wq)
 {
+	unsigned long started[2];
 	unsigned int flush_cnt = 0;
 	struct pool_workqueue *pwq;
+	int pass;
 
 	/*
 	 * __queue_work() needs to test whether there are drainers, is much
@@ -3379,28 +3383,44 @@ void drain_workqueue(struct workqueue_struct *wq)
 
 	mutex_lock(&wq->mutex);
 
-	for_each_pwq(pwq, wq) {
-		bool drained;
-
-		raw_spin_lock_irq(&pwq->pool->lock);
-		drained = !pwq->nr_active && list_empty(&pwq->inactive_works);
-		raw_spin_unlock_irq(&pwq->pool->lock);
-
-		if (drained)
-			continue;
+	/*
+	 * A pass isn't atomic across pwqs, so a chained work item can land on
+	 * a pwq it already found empty. Anything slipping past the second pass
+	 * needs a work item that was in flight at its pwq's first check, or
+	 * that started between its pwq's two checks. The first makes the first
+	 * pass fail, the second changes nr_started. wq->mutex keeps the set of
+	 * pwqs stable across both passes.
+	 */
+	for (pass = 0; pass < 2; pass++) {
+		started[pass] = 0;
+		for_each_pwq(pwq, wq) {
+			bool drained;
 
-		if (++flush_cnt == 10 ||
-		    (flush_cnt % 100 == 0 && flush_cnt <= 1000))
-			pr_warn("workqueue %s: %s() isn't complete after %u tries\n",
-				wq->name, __func__, flush_cnt);
+			raw_spin_lock_irq(&pwq->pool->lock);
+			drained = !pwq->nr_active && list_empty(&pwq->inactive_works);
+			started[pass] += pwq->nr_started;
+			raw_spin_unlock_irq(&pwq->pool->lock);
 
-		mutex_unlock(&wq->mutex);
-		goto reflush;
+			if (!drained)
+				goto busy;
+		}
 	}
 
+	if (started[0] != started[1])
+		goto busy;
+
 	if (!--wq->nr_drainers)
 		wq->flags &= ~__WQ_DRAINING;
 	mutex_unlock(&wq->mutex);
+	return;
+
+busy:
+	if (++flush_cnt == 10 || (flush_cnt % 100 == 0 && flush_cnt <= 1000))
+		pr_warn("workqueue %s: %s() isn't complete after %u tries\n",
+			wq->name, __func__, flush_cnt);
+
+	mutex_unlock(&wq->mutex);
+	goto reflush;
 }
 EXPORT_SYMBOL_GPL(drain_workqueue);
 
-- 
2.53.0

