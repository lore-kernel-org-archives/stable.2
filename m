Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920397;
	b=roW4Hyjm6EXi4Mzi0RwLXiTgFUUfe6sU/Rl0OQaS+EaFjE4KRs33Ptr/wW4Z9ofFtPZP
	 WVCIRZBn2qmfsaGfcDzUc/7Y0PizgPp47zppO7qYKTbCuuMDZ3Pbx47PDglXQC0LGIGDD
	 M21QJRSeGCQKg/jn1xGunH8icS39BiDzVSwq2qWUXgMnYxys8kiCdtFOEAULDnG+Qt0Co
	 JwCvBNSCuqMkrBLK++Y1775vI+cdlscm3iciH86gvdve+nA71NSCjU9kEX82t5VtbIAHG
	 0YKH5B900UMoxRl+nXclyTc9eig2iz9uRaRg+bWD4wRQZnr1Zt3DGX3XjDR0JUB1aEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920397;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fJLEC0l+ReOQN2QByhozd/hSH0s9h7aRDh/KjwOkkO0=;
	b=L7lEgpKsVQCDuGEWo2jLtkX8qlMVh0xcNI8jpzdN3VoQt0zM8f8df/5l+6Wv80I2xXoQ
	 lZJzsJUFoEPdYK0dd5Vz3BpTAFYxugSC4pxv6AwPt2NRmsF7vRNL5qDehvOiRBNXGFFDi
	 HWohfA5KagQXxzZ6Yw6/riaIDukZGCBz/jJaALGZFXvsWQoZe73V5XhmRMwvu0eWw5IqT
	 bH5eF89uwVBHARc0g79fORcA3KwdD97UVhKSh7RGeX1++rqF/KPVxnbIjyW+r9ACAvdDc
	 fsw52/Z7a/tNKmvPeve9+mGj+Tj/3BNS7mGA6rCSRdwZ0WvAHQlp2bhVOl5LjmG7h+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C7ziZt9n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5841A606A33E
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:33:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C7ziZt9n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 656941F0092B;
	Thu, 10 Dec 2026 16:33:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920396;
	bh=fJLEC0l+ReOQN2QByhozd/hSH0s9h7aRDh/KjwOkkO0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C7ziZt9nFkRbkqHeLr66aRmfrkPQ1gFo3vZFK/cfIerXx2dSVrG5V4RFybUK5+pIy
	 0cBAaJAUJ6O2fFDmq9uIMYLh6noiF0VENmUyjLcfr4uyE+C914zlpEeYky1ZI/WpI0
	 57npmENnXyj7tSzeoAxNJ9FZJe5JwLmK6LMVdLvUUH+yMZHiySNYQCKNvbMK8diTcd
	 douMD9g9OmAC7BppbFJJBuVoyE6cLCl3ViBRDCy5WMJFfjk+iODV49J9T+tZGLOSj6
	 8MLhkWkduaedrSJGCqcVlzxGB6sgVfJ4OgmiRr5jc2RP+MpcNMTWHbUQwpdHBrzdSf
	 RRGjByu1tDOHQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Tejun Heo <tj@kernel.org>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 4/4] workqueue: Fix drain_workqueue() missing work items chained across pwqs
Date: Thu, 10 Dec 2026 11:33:13 -0500
Message-ID: <20261210162259.3575791-4-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210162259.3575791-1-sashal@kernel.org>
References: <2026121019-riverside-patience-6d38@gregkh>
 <20261210162259.3575791-1-sashal@kernel.org>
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
index ef00352fff608..c94926a403b7e 100644
--- a/kernel/workqueue.c
+++ b/kernel/workqueue.c
@@ -280,6 +280,7 @@ struct pool_workqueue {
 	int			total_in_flight; /* L: sum of nr_in_flight[] */
 	int			nr_in_flight[WORK_NR_COLORS];
 						/* L: nr of in_flight works */
+	unsigned long		nr_started;	/* L: see drain_workqueue() */
 	struct list_head	flush_node;	/* FN: node on wq_flush_pnode->pwqs */
 	bool			plugged;	/* L: execution suspended */
 
@@ -3454,6 +3455,7 @@ __acquires(&pool->lock)
 	 */
 	set_work_pool_and_clear_pending(work, pool->id, pool_offq_flags(pool));
 
+	pwq->nr_started++;
 	pwq->stats[PWQ_STAT_STARTED]++;
 
 	rcu_read_lock();
@@ -4425,6 +4427,33 @@ void __flush_workqueue(struct workqueue_struct *wq)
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
@@ -4438,8 +4467,8 @@ EXPORT_SYMBOL(__flush_workqueue);
  */
 void drain_workqueue(struct workqueue_struct *wq)
 {
+	unsigned long started;
 	unsigned int flush_cnt = 0;
-	struct pool_workqueue *pwq;
 
 	/*
 	 * __queue_work() needs to test whether there are drainers, is much
@@ -4455,16 +4484,16 @@ void drain_workqueue(struct workqueue_struct *wq)
 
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

