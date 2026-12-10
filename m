Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928073;
	b=H4tgok/vkT/9C0m96NGcZm/+mhaohEQ9C2Ze38bTszvysGdBpQuqxPhx33dRYiaRvk8C
	 RwS7vwt5K5VlE/AUeX/IqdO1I4MTANpKv63MVsQS2f+5sS7ll3Oms2xgyfchZFJj6a/Oz
	 BVyzldw3stJ44sKJ/Hdl4g2NYI507b5+mxlwMamZ8rgjrLh+5i+cfI8eP3PukWrNO20Z4
	 e1otTkPThjsTBH/L4vptoFhkh93yi9eBfk4irKm5ogQ5jVugjCKsTRv7iNXYahPxCpIwg
	 WEnI6y2Z/gKA7Wt0YAXGz/oPU1CSbgtoiFlez8F+CrcRANomah9eUKbp0dr1gNwS/VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928073;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=J7bCwCh0CmEy9Xp88dN5JybLs+a6BMNXNR8OEsnasr4=;
	b=T5asDT1CWgPiPv7QalfGDy+qbJ7KfczqmBtRR0zCmbHZVrs/MpPiTdAmgKClw37xvFnp
	 uyZo7ow2lbJ0wKTal6xCYmzDzoefjkhvQpjfX5+kcgQigEgRjkgFPoEKQsChpW1T3UdDo
	 2I/IfCJtpGyvabdOyCwPNeH/b7F0vnZhd+0KzDbthrYz+enDaYdRSQMiI3Qcf3oIdvo5P
	 NpgzjMUWhVoDHHvOy0Fqj72StxqXpRQLYQ7B1DWhAu45fDDXfLsqJvJoCB3yGFVwOcb74
	 Wjrw0h8D78wK3b+JuZP0cckuK9D7nyA5DuqCTWTo7zHsSfFgMu9SXPjM/krxZpPEqXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M1Fz3G7v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B58FE606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:41:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M1Fz3G7v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAC821F0092B;
	Thu, 10 Dec 2026 18:41:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928073;
	bh=J7bCwCh0CmEy9Xp88dN5JybLs+a6BMNXNR8OEsnasr4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M1Fz3G7vPUvrdIH3/ji8Urjn3Hk1rXsaYArhYUdOLg9nuSz6s0f0tBcUPWV80urJj
	 frR1FqrsKpdaRrc5N9raNxj8R+ILHFrAuE/yGjwvol2aDQkkijGJgx5SbiJ6EXz6jv
	 pIwlfAFwtGjRR2wRpZmZiTTMoNuxOpQk3rLDTnIUIm5r31Y03Ko6JauR+vjuJjQiEL
	 +dQILXmlKvHqxctNSlPltsvH+OrfTI1TNmcWmvnBDMiqJ38W9+YhqLAUX8GKjqsJjM
	 Ekd1E62wpEeDbA/H6g+gq4KYRoAuzZPwtGxuZVWnw1i5OKZvxKOa1hz+2j/n1oMse0
	 DWvtvWJtrZysw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Tejun Heo <tj@kernel.org>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] workqueue: Fix drain_workqueue() missing work items chained across pwqs
Date: Thu, 10 Dec 2026 13:41:11 -0500
Message-ID: <20261210184049.4082595-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121022-crudeness-mummify-66fb@gregkh>
References: <2026121022-crudeness-mummify-66fb@gregkh>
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
[ sashal: Adapted both scans in drain_workqueue() to use the existing inline pool emptiness check. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/workqueue.c | 34 ++++++++++++++++++++++++++--------
 1 file changed, 26 insertions(+), 8 deletions(-)

diff --git a/kernel/workqueue.c b/kernel/workqueue.c
index 70d6e7779c2e6..3723b34c4ec29 100644
--- a/kernel/workqueue.c
+++ b/kernel/workqueue.c
@@ -206,6 +206,7 @@ struct pool_workqueue {
 	int			refcnt;		/* L: reference count */
 	int			nr_in_flight[WORK_NR_COLORS];
 						/* L: nr of in_flight works */
+	unsigned long		nr_started;	/* L: see drain_workqueue() */
 
 	/*
 	 * nr_active management and WORK_STRUCT_INACTIVE:
@@ -2262,6 +2263,7 @@ __acquires(&pool->lock)
 	 */
 	set_work_pool_and_clear_pending(work, pool->id);
 
+	pwq->nr_started++;
 	raw_spin_unlock_irq(&pool->lock);
 
 	lock_map_acquire(&pwq->wq->lockdep_map);
@@ -2965,8 +2967,11 @@ EXPORT_SYMBOL(__flush_workqueue);
  */
 void drain_workqueue(struct workqueue_struct *wq)
 {
+	unsigned long started[2];
 	unsigned int flush_cnt = 0;
 	struct pool_workqueue *pwq;
+	unsigned int pass;
+	bool drained;
 
 	/*
 	 * __queue_work() needs to test whether there are drainers, is much
@@ -2982,16 +2987,29 @@ void drain_workqueue(struct workqueue_struct *wq)
 
 	mutex_lock(&wq->mutex);
 
-	for_each_pwq(pwq, wq) {
-		bool drained;
-
-		raw_spin_lock_irq(&pwq->pool->lock);
-		drained = !pwq->nr_active && list_empty(&pwq->inactive_works);
-		raw_spin_unlock_irq(&pwq->pool->lock);
+	/*
+	 * A pass isn't atomic across pwqs, so a chained work item can land on
+	 * a pwq it already found empty. Anything slipping past the second pass
+	 * needs a work item that was in flight at its pwq's first check, or
+	 * that started between its pwq's two checks. The first makes the first
+	 * pass fail, the second changes nr_started. wq->mutex keeps the set of
+	 * pwqs stable across both passes.
+	 */
+	drained = true;
+	for (pass = 0; pass < ARRAY_SIZE(started) && drained; pass++) {
+		started[pass] = 0;
+		for_each_pwq(pwq, wq) {
+			raw_spin_lock_irq(&pwq->pool->lock);
+			drained = !pwq->nr_active && list_empty(&pwq->inactive_works);
+			started[pass] += pwq->nr_started;
+			raw_spin_unlock_irq(&pwq->pool->lock);
 
-		if (drained)
-			continue;
+			if (!drained)
+				break;
+		}
+	}
 
+	if (!drained || started[0] != started[1]) {
 		if (++flush_cnt == 10 ||
 		    (flush_cnt % 100 == 0 && flush_cnt <= 1000))
 			pr_warn("workqueue %s: %s() isn't complete after %u tries\n",
-- 
2.53.0

