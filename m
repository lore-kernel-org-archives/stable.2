Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926984;
	b=NEPDW/0WIqsm6O3deqXmAmm9PlVOGZ2NMSMk+NQAQ1YxTFaMfOilEniM8Annd/YLluMO
	 2NqgSdpAk4qK3WkkL3SAe5ATzhbDWaDD/MbDfomP1pzLr2mhbNuSHcj9SKmW3+ac2K6F8
	 8J/9qwDRmN3TySRTYcfEWRa+mPBMKcTrsjpaIUpzC6DJWk+YdkudeEspV9LaA1qBtFfF+
	 xlS28WdZQuO/fIZKXZBBrTAZeUexudRlooNk3uVlhbbkgNHHiH2J52l0Wk+cjBIm/cfxA
	 DyTWN6CX349b8SDNNpj0QfpEIVgr6qBxmZ2JL+4cqA9WhoR+6mq0BJs3Kbyodhf/S4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926984;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vSzW9k7co2if0wZ3uduqJxaL+SONjiC8BkUFu8Wm/AA=;
	b=Qsf7Qm90LLlP/38r0/feFA+J1J6L+/SoKSMRPDVrWgEHAxlMHeS/i07UihU8ei5/It5F
	 utOpJJ/4owYGtixF8KfYmMCfe/QHUkNTwCdMYxYKdG6SL67kziR1of9oW2Qwn/r5eTjUk
	 C+WFrQF2YIPKi45Gj0atCeepnxb5QuwAaTXyrf+qGRZupIE8gbGoZqJHFi9vDdzV1NqZz
	 /A8/2Mwsz+rz4Q5vnlbzd+P7/zA3Xt+sy0oeCf35K/eIgP38c2+PCQd/lWEupRwuySN/y
	 wTsS2flbkZeuT9Z2Gf4Uo+pA227Jdv31Tzd4WQtC36L6nrgSVw9XggAF5++rWKxByUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRftzn7w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 645B5606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRftzn7w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D28AC1F0092B;
	Thu, 10 Dec 2026 18:23:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796926984;
	bh=vSzW9k7co2if0wZ3uduqJxaL+SONjiC8BkUFu8Wm/AA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HRftzn7wYlqdysFJJKK7dsjIsk/KNG0ooKpXpz0H4qGilwXOYeS6arpEwM9CAst4H
	 vDgMPeKAp/5B1wqBeRGqd0Z07pfaBMVEAyOREiXToVoaXoQJ5rdkPGcaj0+2/8iQd9
	 QZhugCtI5bOZCQu2lEt/8w5orl3lEo6SFSKl3v8J2vzowHI/z/vUIGOWSyo+LKoYYM
	 ajJoICIyTA7J7YUxn7Pav2w+o2apXlMvTle3Gl2m+L8ahBMLhQLUA44I9OUUTnhh5V
	 uKVxN0x1kN8hm1FnjavS/Oe2VUpkbekhIKVXLF9dJaoaS2fhxg4w4LFVodC1LSiNoM
	 7xT3gZw/LHy8w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 4/6] workqueue: Maintain pwq->total_in_flight
Date: Thu, 10 Dec 2026 13:22:58 -0500
Message-ID: <20261210181250.3919120-4-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210181250.3919120-1-sashal@kernel.org>
References: <2026121020-starved-umbilical-8cac@gregkh>
 <20261210181250.3919120-1-sashal@kernel.org>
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
index 6cd5d896653f3..eb3e6be17e8f3 100644
--- a/kernel/workqueue.c
+++ b/kernel/workqueue.c
@@ -261,6 +261,7 @@ struct pool_workqueue {
 	int			work_color;	/* L: current color */
 	int			flush_color;	/* L: flushing color */
 	int			refcnt;		/* L: reference count */
+	int			total_in_flight; /* L: sum of nr_in_flight[] */
 	int			nr_in_flight[WORK_NR_COLORS];
 						/* L: nr of in_flight works */
 	struct list_head	flush_node;	/* FN: node on wq_flush_pnode->pwqs */
@@ -2028,6 +2029,22 @@ static void pwq_dec_nr_active(struct pool_workqueue *pwq)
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
@@ -2052,6 +2069,7 @@ static void pwq_dec_nr_in_flight(struct pool_workqueue *pwq, unsigned long work_
 		pwq_dec_nr_active(pwq);
 
 	pwq->nr_in_flight[color]--;
+	pwq->total_in_flight--;
 
 	/* is flush in progress and are we at the flushing tip? */
 	if (likely(pwq->flush_color != color))
@@ -2391,7 +2409,7 @@ static void __queue_work(int cpu, struct workqueue_struct *wq,
 	if (WARN_ON(!list_empty(&work->entry)))
 		goto out;
 
-	pwq->nr_in_flight[pwq->work_color]++;
+	pwq_inc_nr_in_flight(pwq, pwq->work_color);
 	work_flags = work_color_to_flags(pwq->work_color);
 
 	/*
@@ -3885,7 +3903,7 @@ static void insert_wq_barrier(struct pool_workqueue *pwq,
 		__set_bit(WORK_STRUCT_LINKED_BIT, bits);
 	}
 
-	pwq->nr_in_flight[work_color]++;
+	pwq_inc_nr_in_flight(pwq, work_color);
 	work_flags |= work_color_to_flags(work_color);
 
 	insert_work(pwq, &barr->work, head, work_flags);
@@ -5906,11 +5924,8 @@ EXPORT_SYMBOL_GPL(alloc_workqueue_lockdep_map);
 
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

