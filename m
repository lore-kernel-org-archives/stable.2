Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731995;
	b=EnEp++5u/U3MBz0Q8Ya/a7OIlkZ3DWSG2aiipAcZDpXMmIQKKvp8tZIUY2vpnO7BYAd5
	 ZxSMK8tXNK0z+OHLtN1vhK5fWsKC2wY7A7AQPHYk7I143d4LkixceIWSccP5y6w3mzCSE
	 +clVvG8/zV2jW/nSCipTgALqdlvDzqiJbhikwIXxmxEhhMgH/GWMYhQqDTQ2EBYIQAeCR
	 m6WqsGFl1LiT0Nr09ylcQp14nXdGReIoZYWmZ93maLfAK3IU4k4l4FVNDkPv/VFROvGTA
	 uuT5TaKDPvdc6YzhDrbJ6ZelLiCnx1lKC8Xnst+HBsO+3DW2if/uxNedU7QRw1mxxRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=jWXNrXaVc4d/G+QisuZLvnc66uKaE9peu/JpuSycX6Y=;
	b=bUbETF2iWLaFnLXgq3DutWONaUq7UYedB/PKPlouZ5pPFGzx+dTvy300P/8VpcO617vr
	 4mZeVQu7BX9rtir2t46BNYt1HphwJQ+PrZUJa4JQcdpzZaE8JgRFnN3V/fB2F2GqFdbbt
	 p+1cYj9CbLNMO4IbNra5tFjWmatmcVifa2e2DSgsgIVfzXVj90Q6awq4APj7mUDR+vmRN
	 F1cn7sBObv/0SKvDGZJBTk6gpiTeBUqoyO14vb9uhhkvBOopkuX3wgxK00gircMbuCVUA
	 +IKhrQY0icJRMvNpTtLY4E7VsPAgPD2BxYA3yw8oZDfBZNb6NyiBISDFD3BbR2e4Trw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f7GuJlrh;
	arc=none smtp.remote-ip=209.85.221.71
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com [209.85.221.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E700E606A696
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 12:13:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E700E606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f7GuJlrh
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-499ca65ae87so626965f8f.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 04:13:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796731993; x=1797336793; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jWXNrXaVc4d/G+QisuZLvnc66uKaE9peu/JpuSycX6Y=;
        b=f7GuJlrh0tmNpsOtFpUPSDJPLuRuCCSOiLRgOdNg2+o/JuFv1f1fY0kpcGydIimCMz
         efLSPELTHuLYtKM2kf7AV4VaTh5ZvbMARy0LwFP4ZoMRAOweblBVxzONNZob+K29ly5y
         5UVpbSfiaixrG4i8aePFIYWsU9chmX5sgxmySw63hkWd/WP66tDjVgeLPTOfA93Y5Etc
         CC14lUxd3m8HHRMh3Zq+gKwmjkmncqc6WyQYADDmc/cqPHFTWCjHp8L01XXdixPWV8yA
         oayLeAwORp5OAAJHAG6KjcSLssXnJPexMDcI+aJnbZowLYSGgx2Q1CJ6CgYBDqR3DIZY
         vjuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796731993; x=1797336793;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jWXNrXaVc4d/G+QisuZLvnc66uKaE9peu/JpuSycX6Y=;
        b=FILVHjRFkUyNGX1sDu9vrtR/JLp526hLrrLm8XPgNlTktmulU0wZd2jGuv9kMDlTQT
         u5UNWpKUIQiPmUQnh2N9l7oFsGQzGNvBvMNd/zHprqdc4etQrcTOWjDcfVEBwuh2NnSp
         3e7gTqp78Z0+L9LL3snT338vHj6hSLGPOG9EbsM4fw3s8buESqzqWyksxDMewa1P08/g
         QyLMuvjuHdvba74GfYkS4eOOnAdQ1pJu4SVL/5ql2n4mI1RiYEH2kyGNJW6tmmF4u0i3
         FtAfR3gy6ZTAsT+LHLVUs8+FMXKcmCSp4PMBeYbwBU7BLeWUdlHv6rBR1PiZL72B7kEa
         YCdA==
X-Gm-Message-State: AB4q+uFIQtFYPt2jTQzHhntZjih3uxyHHYOvq2mShk34C6ZZM23R+0iM
	gjS6XxkLKFwVDbCX6lcnZR5AenjhID7bZeGNZUN+JTr799EeT1koMUF0olyBnwoOpJ5UEVpkxxm
	SsLatWhBMbsn1Hy/89mvpDfBKn2U1D3/WdWalzv7RUDSm3w8bNq9OP3nsyswvIFJ9eYRdCV1dEM
	wz78n4P0lJD0Bu3yTaQjSa+9RdYZII7rzexV7tZwh7F38UFZ4=
X-Received: from wrpg13.prod.google.com ([2002:adf:f3cd:0:b0:48f:c51a:3a5f])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:4a08:b0:499:527f:ce55 with SMTP id ffacd0b85a97d-4dd83ddb9bamr5588261f8f.27.1796731993036;
 Tue, 08 Dec 2026 04:13:13 -0800 (PST)
Date: Tue,  8 Dec 2026 12:13:09 +0000
In-Reply-To: <20261208120928.224840-1-jpiecuch@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208120928.224840-1-jpiecuch@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208120928.224840-4-jpiecuch@google.com>
Subject: [PATCH 6.18.y v2 3/3] sched_ext: Fix this_rq() assumptions in
 dispatch kfuncs
From: Kuba Piecuch <jpiecuch@google.com>
To: stable@vger.kernel.org
Cc: Tejun Heo <tj@kernel.org>, Andrea Righi <arighi@nvidia.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>, 
	sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Kuba Piecuch <jpiecuch@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Tejun Heo <tj@kernel.org>

[ Upstream commit 3dd52416e44a70bc993adb96d2e0d71b9ea21359 ]

Under core scheduling, dispatch runs from within the core-wide pick and can
target a sibling rq, so ops.dispatch() may execute on a CPU different from
the dispatched rq's. Several kfunc paths assumed the two always coincide:

- scx_dsq_move() decided whether an rq lock is held by testing this_rq()'s
  rq flags and lock-danced accordingly. A dispatch for a sibling took the
  unlocked-context branch and acquired the source rq lock on top of the
  already held dispatched rq lock which could deadlock.

- scx_bpf_sub_dispatch() dispatched this_rq() with its stashed
  sub_dispatch_prev, which is NULL when dispatching for a sibling.

- finish_dispatch(), scx_bpf_dsq_reenq() and scx_bpf_dsq_nr_queued()
  resolved SCX_DSQ_LOCAL to this CPU's local DSQ rather than the dispatched
  rq's. The latter two are callable from other rq-locked operations too,
  where SCX_DSQ_LOCAL now likewise resolves to the op's rq. This changes
  behavior also without core scheduling, e.g. for ops.enqueue() running a
  remote wakeup on the waking CPU, and is intended: which CPU happens to
  execute an operation is incidental, the op's rq is what it is operating
  on, and the resolution now matches the insert side where SCX_DSQ_LOCAL
  dispatches land on the task's rq.

Use the rq tracked by scx_locked_rq(), which is set to the dispatched rq
around ops invocations and NULL in unlocked contexts.

Fixes: 4c95380701f5 ("sched/ext: Fold balance_scx() into pick_task_scx()")
Cc: stable@vger.kernel.org # v6.19+
Signed-off-by: Tejun Heo <tj@kernel.org>
[ jpiecuch: The bug affects 6.18.y because balance_scx() runs
  balance_one() for SMT sibling rqs under core scheduling since commit
  7b0888b7cc19 ("sched_ext: Implement core-sched support"). Adapted path
  to kernel/sched/ext.c, kept scx_breather(), and dropped the
  scx_bpf_sub_dispatch() and scx_bpf_dsq_reenq() hunks which do not exist
  in 6.18.y. ]

Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
 kernel/sched/ext.c | 45 ++++++++++++++++++++++++++-------------------
 1 file changed, 26 insertions(+), 19 deletions(-)

diff --git a/kernel/sched/ext.c b/kernel/sched/ext.c
index e22b8326a966..bd1d84f8179b 100644
--- a/kernel/sched/ext.c
+++ b/kernel/sched/ext.c
@@ -2082,7 +2082,7 @@ static void finish_dispatch(struct scx_sched *sch, struct rq *rq,
 
 	BUG_ON(!(p->scx.flags & SCX_TASK_QUEUED));
 
-	dsq = find_dsq_for_dispatch(sch, this_rq(), dsq_id, p);
+	dsq = find_dsq_for_dispatch(sch, rq, dsq_id, p);
 
 	if (dsq->id == SCX_DSQ_LOCAL)
 		dispatch_to_local_dsq(sch, rq, dsq, p, enq_flags);
@@ -5818,9 +5818,8 @@ static bool scx_dsq_move(struct bpf_iter_scx_dsq_kern *kit,
 {
 	struct scx_sched *sch = scx_root;
 	struct scx_dispatch_q *src_dsq = kit->dsq, *dst_dsq;
-	struct rq *this_rq, *src_rq, *locked_rq;
+	struct rq *p_rq, *src_rq, *locked_rq;
 	bool dispatched = false;
-	bool in_balance;
 	unsigned long flags;
 
 	/*
@@ -5836,19 +5835,23 @@ static bool scx_dsq_move(struct bpf_iter_scx_dsq_kern *kit,
 		return false;
 
 	/*
-	 * Can be called from either ops.dispatch() locking this_rq() or any
-	 * context where no rq lock is held. If latter, lock @p's task_rq which
-	 * we'll likely need anyway.
+	 * Can be called from either ops.dispatch() holding the dispatched rq's
+	 * lock or any context where no rq lock is held. If latter, lock @p's
+	 * task_rq which we'll likely need anyway.
 	 */
 	src_rq = task_rq(p);
 
 	local_irq_save(flags);
-	this_rq = this_rq();
-	in_balance = this_rq->scx.flags & SCX_RQ_IN_BALANCE;
 
-	if (in_balance) {
-		if (this_rq != src_rq)
-			switch_rq_lock(this_rq, src_rq);
+	/*
+	 * Under core scheduling, dispatch can run for a sibling rq, so the
+	 * locked rq is not necessarily this CPU's.
+	 */
+	locked_rq = scx_locked_rq();
+
+	if (locked_rq) {
+		if (locked_rq != src_rq)
+			switch_rq_lock(locked_rq, src_rq);
 	} else {
 		raw_spin_rq_lock(src_rq);
 	}
@@ -5860,7 +5863,7 @@ static bool scx_dsq_move(struct bpf_iter_scx_dsq_kern *kit,
 	 */
 	scx_breather(src_rq);
 
-	locked_rq = src_rq;
+	p_rq = src_rq;
 	raw_spin_lock(&src_dsq->lock);
 
 	/*
@@ -5876,7 +5879,7 @@ static bool scx_dsq_move(struct bpf_iter_scx_dsq_kern *kit,
 	}
 
 	/* @p is still on $src_dsq and stable, determine the destination */
-	dst_dsq = find_dsq_for_dispatch(sch, this_rq, dsq_id, p);
+	dst_dsq = find_dsq_for_dispatch(sch, locked_rq ?: this_rq(), dsq_id, p);
 
 	/*
 	 * Apply vtime and slice updates before moving so that the new time is
@@ -5889,14 +5892,14 @@ static bool scx_dsq_move(struct bpf_iter_scx_dsq_kern *kit,
 		p->scx.slice = kit->slice;
 
 	/* execute move */
-	locked_rq = move_task_between_dsqs(sch, p, enq_flags, src_dsq, dst_dsq);
+	p_rq = move_task_between_dsqs(sch, p, enq_flags, src_dsq, dst_dsq);
 	dispatched = true;
 out:
-	if (in_balance) {
-		if (this_rq != locked_rq)
-			switch_rq_lock(locked_rq, this_rq);
+	if (locked_rq) {
+		if (locked_rq != p_rq)
+			switch_rq_lock(p_rq, locked_rq);
 	} else {
-		raw_spin_rq_unlock_irqrestore(locked_rq, flags);
+		raw_spin_rq_unlock_irqrestore(p_rq, flags);
 	}
 
 	kit->cursor.flags &= ~(__SCX_DSQ_ITER_HAS_SLICE |
@@ -6328,6 +6331,10 @@ __bpf_kfunc void scx_bpf_kick_cpu(s32 cpu, u64 flags)
  *
  * Return the number of tasks in the DSQ matching @dsq_id. If not found,
  * -%ENOENT is returned.
+ *
+ * %SCX_DSQ_LOCAL resolves to the local DSQ of the rq the current scheduler
+ * operation is locked to - e.g. the rq being dispatched for in ops.dispatch() -
+ * or the calling CPU's when no rq is locked.
  */
 __bpf_kfunc s32 scx_bpf_dsq_nr_queued(u64 dsq_id)
 {
@@ -6344,7 +6351,7 @@ __bpf_kfunc s32 scx_bpf_dsq_nr_queued(u64 dsq_id)
 	}
 
 	if (dsq_id == SCX_DSQ_LOCAL) {
-		ret = READ_ONCE(this_rq()->scx.local_dsq.nr);
+		ret = READ_ONCE((scx_locked_rq() ?: this_rq())->scx.local_dsq.nr);
 		goto out;
 	} else if ((dsq_id & SCX_DSQ_LOCAL_ON) == SCX_DSQ_LOCAL_ON) {
 		s32 cpu = dsq_id & SCX_DSQ_LOCAL_CPU_MASK;
-- 
2.56.1.987.g2ec0ab4260-goog

