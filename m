Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920395;
	b=tO+hxq9tcsIQ+CuHzVurUd1QTML1Vc/yp7s/5oRzEOOzUYrFhhKnSggh3LK95i7+elc3
	 hidzohrvejgZflrNX4GNYT1kuzFZVMKFGu2/7eIwMdmvI93jEvNkEJcPzmxo2IeRt/Alv
	 acTTnwNziV9F45Rdg/cY/kcopGUQ4MAIvrC3XLBUh/jXdIonTUWI3M7nYAIxQeKr6LYe6
	 AaWMGAaGft8K8VnOOHIVNWeHDeb6c8j+TayXndQOHlzp6RrrPOjThP7q+jsySK8hwakMo
	 TVDHNXX62Dm5c2pHhcAaWjGhX4KiGNmYw3l1q3Tq0YvU2MlGgsfzgTcBmQ4Ks6lc91Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920395;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bqp+xKfpCwA/NQzA4noXHPedG+P308fC73Ffxi0TRIo=;
	b=tx4dH3R0z9Nl/kTF49lbxHZupujvka++APNWeRcrqseNurllBFq/Y96rjbGGydKFxzAZ
	 plt23kZ3AP3oXGlRJxYbPGdRdjfND6/PGtJn2B+kNKPGSNQofy0GbmaCQhrN4IP7uGkIp
	 GZFHHgntL5KKitvIerT46VtJJ51FbnzxsaAhJRYUyFlsR2L750ScKyUasoU4ZikZVchRm
	 rK26OYdB7mgDMXq76SKmJNAMQ0KJhNeeM2wo/APOefsF1SIgQ+cs7p3cROAwZ4CcoiC32
	 yr1ggjLV2rVCJNw+7bTrs9HJWZljZVvV+FOra/l0P+Yzw+QH2rDdRYbU+1+0F6JYN8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CfNd0SRX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9939B606A329
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CfNd0SRX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDAEB1F00A07;
	Thu, 10 Dec 2026 16:33:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920395;
	bh=bqp+xKfpCwA/NQzA4noXHPedG+P308fC73Ffxi0TRIo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CfNd0SRXLdFMyCcM2N58g2jZxQKnNCa+dl2qAPSQuWdF1X2w+4Qg4wAhvM5T2jwqY
	 zvSlwl6z9kcF4e3ItaAndY5fZMyQOh6w3fbf2yNLIU5G844MAnOgi2YFISQdJ85EZg
	 XYWp5oPq0hFfWdbU1kaaxWmMDH9yY7eHFX4Mr8xa4Ym5d2itVrBzvUuLUF4wHQYSww
	 nEMZr0+7n4jjTMtopkxXyXZjl0PsP+k2WpCgaU7ObXrrmbAv+RACbZh0hIZdLC5SjS
	 A5Zwxu6/bINpbBtnH5EN8plCfj7JbbseoJF3HNOlA3Jn4xvMB1olXzxIbXIbCTx0Lk
	 k/Po8RJUs/8yg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 2/4] workqueue: Maintain pwq->total_in_flight
Date: Thu, 10 Dec 2026 11:33:11 -0500
Message-ID: <20261210162259.3575791-2-sashal@kernel.org>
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

[ Upstream commit 31e33de1f4e159c7c6c44001fbd3398d53b0311d ]

pwq_busy() scans all of pwq->nr_in_flight[] to tell whether anything is in
flight. Maintain the sum in pwq->total_in_flight, which fits in existing
padding, and test that instead.

Signed-off-by: Tejun Heo <tj@kernel.org>
Stable-dep-of: 94ff2d27fafa ("workqueue: Fix drain_workqueue() missing work items chained across pwqs")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/workqueue.c | 29 ++++++++++++++++++++++-------
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/kernel/workqueue.c b/kernel/workqueue.c
index 7ee71fa2de5a0..9b8834431dc1f 100644
--- a/kernel/workqueue.c
+++ b/kernel/workqueue.c
@@ -274,6 +274,7 @@ struct pool_workqueue {
 	int			work_color;	/* L: current color */
 	int			flush_color;	/* L: flushing color */
 	int			refcnt;		/* L: reference count */
+	int			total_in_flight; /* L: sum of nr_in_flight[] */
 	int			nr_in_flight[WORK_NR_COLORS];
 						/* L: nr of in_flight works */
 	bool			plugged;	/* L: execution suspended */
@@ -2079,6 +2080,22 @@ static void pwq_dec_nr_active(struct pool_workqueue *pwq)
 		node_activate_pending_pwq(nna, pool);
 }
 
+/**
+ * pwq_inc_nr_in_flight - increment pwq's nr_in_flight
+ * @pwq: pwq of interest
+ * @work_color: color of the work item being queued
+ *
+ * A work item or a barrier with @work_color is being queued to @pwq.
+ *
+ * CONTEXT:
+ * raw_spin_lock_irq(pool->lock).
+ */
+static void pwq_inc_nr_in_flight(struct pool_workqueue *pwq, int work_color)
+{
+	pwq->nr_in_flight[work_color]++;
+	pwq->total_in_flight++;
+}
+
 /**
  * pwq_dec_nr_in_flight - decrement pwq's nr_in_flight
  * @pwq: pwq of interest
@@ -2103,6 +2120,7 @@ static void pwq_dec_nr_in_flight(struct pool_workqueue *pwq, unsigned long work_
 		pwq_dec_nr_active(pwq);
 
 	pwq->nr_in_flight[color]--;
+	pwq->total_in_flight--;
 
 	/* is flush in progress and are we at the flushing tip? */
 	if (likely(pwq->flush_color != color))
@@ -2462,7 +2480,7 @@ static void __queue_work(int cpu, struct workqueue_struct *wq,
 	if (WARN_ON(!list_empty(&work->entry)))
 		goto out;
 
-	pwq->nr_in_flight[pwq->work_color]++;
+	pwq_inc_nr_in_flight(pwq, pwq->work_color);
 	work_flags = work_color_to_flags(pwq->work_color);
 
 	/*
@@ -4038,7 +4056,7 @@ static void insert_wq_barrier(struct pool_workqueue *pwq,
 		__set_bit(WORK_STRUCT_LINKED_BIT, bits);
 	}
 
-	pwq->nr_in_flight[work_color]++;
+	pwq_inc_nr_in_flight(pwq, work_color);
 	work_flags |= work_color_to_flags(work_color);
 
 	insert_work(pwq, &barr->work, head, work_flags);
@@ -6125,11 +6143,8 @@ EXPORT_SYMBOL_GPL(alloc_workqueue_lockdep_map);
 
 static bool pwq_busy(struct pool_workqueue *pwq)
 {
-	int i;
-
-	for (i = 0; i < WORK_NR_COLORS; i++)
-		if (pwq->nr_in_flight[i])
-			return true;
+	if (pwq->total_in_flight)
+		return true;
 
 	if ((pwq != rcu_access_pointer(pwq->wq->dfl_pwq)) && (pwq->refcnt > 1))
 		return true;
-- 
2.53.0

