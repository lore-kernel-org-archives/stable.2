Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921768;
	b=ZSFeo3Dmiw5NAPBlUjp6GAjWhVjq8eJyz0dLuS5U7BrvSwzgzau6xGMBWKF5R8Wdh3nG
	 YJComevN9IYZWYllBtMiFTItWFBqABvycjSfB+qxySoeIc425a4EcrS6krRw4UpKcQp1p
	 kYa4WDzuVmsdbBHvybWG3rtbMaM97NeuPs8BHSKLul3SvSfwpW72+W+K0wbuGjuNwRHcN
	 9GmetdVYQFblbTxLWlp/l7wZ6QLEjuiKl8XFbRa/cBPc6F9OSnmVgWSZbqlW92OLDSVkF
	 ioSOsX42lJV0Wf3NS0vfGEZetg/iP4Ue4HM1XUSRTh72t7fQMNXV6l19Tekk+a/P/UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921768;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=E5+RoQA7Pe7I88z1t4p/WT+jqQZ65+hxxIR4qak5Bqo=;
	b=bAYAC87IpYphuZF8/v4sSri+C0MUApa1cXTUS1ZwACvpt6cLfd6/4oFHUOhzk4RQlAHT
	 XwYz9lNXlTL2QPdoOwhgpepaMvOVR7C0sALpj4UZsdXCEn1MVPRxfjYHoW+ZFpPJiI6OG
	 U6Hfp2v8w6RSfDlOt7tBaZPljxyd+d54C2daE0XWNk2bO6GOhBuUN4ct1/tTbyr+sYIZF
	 kOBO8DW4WLVxUsbwQshWVhBWBSZsLd16sHP/S5yGBGAejwoBEB+4vzRmF1hG5cM3yfioQ
	 4lbV4nrRnZMp/E6umeXjlhjkpp/iiqzOt/jrqy3C+aaWOfZYLsdFgekbmHzry2Dch3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XjbRFNBI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D282606A327
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:56:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XjbRFNBI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B55EB1F0092B;
	Thu, 10 Dec 2026 16:56:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921768;
	bh=E5+RoQA7Pe7I88z1t4p/WT+jqQZ65+hxxIR4qak5Bqo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XjbRFNBIbkKVSAL2Ofc298o2PVzNQq6OHKMlqs1CDy5QbweyZdN2A4+0LPzHhy7s9
	 kVMS8xKB7zR7GLMHW6Pupe36sFxcFyPUoGE650KnUpah0xpwfoKQN5lAvBk+uKhm9I
	 QyN+jCoB0iJj4xtvarGxMLnZFd/cLv7g5/v2bA28MuWLW61MO6N3870cXxAS6GIp3I
	 jldNgPl2hPTZGwVMxmYEBdoCaDaKRHQzz/8My9JltWZNbGz2Vmatxr/pNJTvv4KShk
	 kC/qIDHLwAwMV/xddL+njZaihPPckROOxYlsNWCj6Q+gzitPokz/2SnD61SnGsXZ9O
	 zPlXPJkAkX6lA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 3/5] workqueue: Maintain pwq->total_in_flight
Date: Thu, 10 Dec 2026 11:56:03 -0500
Message-ID: <20261210164655.3824750-3-sashal@kernel.org>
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
index b8277561f15f0..bd1f3fae4da0c 100644
--- a/kernel/workqueue.c
+++ b/kernel/workqueue.c
@@ -264,6 +264,7 @@ struct pool_workqueue {
 	int			work_color;	/* L: current color */
 	int			flush_color;	/* L: flushing color */
 	int			refcnt;		/* L: reference count */
+	int			total_in_flight; /* L: sum of nr_in_flight[] */
 	int			nr_in_flight[WORK_NR_COLORS];
 						/* L: nr of in_flight works */
 	bool			plugged;	/* L: execution suspended */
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
@@ -2390,7 +2408,7 @@ static void __queue_work(int cpu, struct workqueue_struct *wq,
 	if (WARN_ON(!list_empty(&work->entry)))
 		goto out;
 
-	pwq->nr_in_flight[pwq->work_color]++;
+	pwq_inc_nr_in_flight(pwq, pwq->work_color);
 	work_flags = work_color_to_flags(pwq->work_color);
 
 	/*
@@ -3929,7 +3947,7 @@ static void insert_wq_barrier(struct pool_workqueue *pwq,
 		__set_bit(WORK_STRUCT_LINKED_BIT, bits);
 	}
 
-	pwq->nr_in_flight[work_color]++;
+	pwq_inc_nr_in_flight(pwq, work_color);
 	work_flags |= work_color_to_flags(work_color);
 
 	insert_work(pwq, &barr->work, head, work_flags);
@@ -5990,11 +6008,8 @@ EXPORT_SYMBOL_GPL(alloc_workqueue_lockdep_map);
 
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

