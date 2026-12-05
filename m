Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512369;
	b=Cdd0nebgXc8ubVjAqpBiSpxADCWuLiv9ZDmkDAhqNjKfXXi8gEmv/qgvKIsRReY/CZFA
	 KWsZydOVAItAX9WVzrI5lvFLz3UaGjI1pbhItaStu6u0XqtzAqkV4YeaujmHdqK/ggfZi
	 qNjiV4jLJnYIAUVyC1uGJiaUTpPPmjk029+hvHkznLIvmI6dw6vjMdHh9xKx+eWa12sfg
	 zG9dwVASkcPejWtbMeUe05E6eRVWU9rru5QlyKSqBJ2SDD5Fj9X+82Vp4ImYDyieaGV0S
	 cAAFRV+Dh4OSSFUMwK3QTFwtoCnSbqTnLPC2/YUXfdkJntS1w7orpt93jB0ltZiysnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G0SgX08i77YpIMAP4taD0Wnvuu6pvFzL/ZOM8r3sV7c=;
	b=v0VTQetAw9Hcn62FkuLTQ9H/qOvReAKobAjB9PkxNYRCDbYVv0FiwSBjuyrj46RtJ0j0
	 m5y3KH+OfULOXMavD3/vx/KxguofNqca59kev6qvtJtIx20gNsytO+Aboy+Hzb+xV5ERR
	 qz+aaqnCYTY7UJWdCFNIHnvsyepDBrsepXeloPspGMgQQ1LbzDmrhMi85lKLj4Uq0nWbT
	 gkJz7/VbDyxZMnya3RKzFdIOYGGXqjHfnYtNBanRf4c1UEsTGwG3k73PaTw/xMNtoQZl0
	 lOHGP0JRLj1Vn67Z8/2X2gMRh9fsdWxtWIp9j28zP3ssugMbunjUqliOAG2bWeMSHXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=BR83Oe1Q;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C47606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 23:12:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8C47606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=BR83Oe1Q
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-8629ef8613aso844205a34.3
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 15:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512368; x=1797117168; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G0SgX08i77YpIMAP4taD0Wnvuu6pvFzL/ZOM8r3sV7c=;
        b=BR83Oe1QEqHDLqWMz3yH1y5TYwntctHOx/HzE3qNn09chuT1TWmns2RF9N5KhgTvmN
         RYXFOo6Frt1j7TbHZelGN7PFjtf8ozeweLG6D0Mk6Fnb2juWLBr1GlfKiIwJukhGRFA/
         uyIHm/QQaXM9KfR99B99+krp2MmPSImjfmMAlbfGb2+EckL5Ae2YCsEuVS6escj3ThQo
         5PSGNS1uRsQOUxDnk3rJJ37egeYGWl+vdZQwve0lQH0awNrVxfzdKSajD38mZDPzbhao
         nBSpKNuoE2y2HCwJ1ToNPMhTjugL8BY6R9d2TUBxwf4hLYj/hogM5mcWruEnQQreiH6v
         yQ6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512368; x=1797117168;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G0SgX08i77YpIMAP4taD0Wnvuu6pvFzL/ZOM8r3sV7c=;
        b=1kVHDiTyVS0bPsc/vvcNcqAa5xfKv4mYi+SVtmobQlrRRJW57q3bh6wus7AsX2k8UN
         ixI+ztuJoqJ6WqKdkWEiqnSCsJyEINIq9vUf6/Z7cF8UJLhNbFDfCs9dFI96Aoyw7WAQ
         duEhj4Ks07WTNenvWHkidJq/3mfAgt28w9/EwB4wEOVGJB8Yb+hG0Q+mAiL7yTiZHXQV
         SkKnm/xjiDhvDNBSFDSUdeoQOcT0JmdXdpZAfRfTtMrIx28JXuAsoYMYr1iObmuymRBz
         EIuQ4fJ0Sww5JwFH8VJ6MDNCoxAwhpL/YvyMPMVnJ3SL25HqIWKlVgQkvlmRU0hfGny+
         Vj8Q==
X-Gm-Message-State: APuU4Z+eX+PnCO/Q3JPMPJJ2AxOOr+rOhpKn28UmdojdO5SPI1spDsBX
	c8MQEpFhT4EQz59gTcr3QyM0L8y6BpoL8n/rNGIYi7zaMolap+vbmpb8811v2K7yvpg/QG3meuk
	yiDris3A=
X-Gm-Gg: AZFdTZdaxisZM1n+x7b5JyeEYtAOKMb4WYRdngcvB6cbNXzjkUaVzWLSF6wSIxNfAVO
	A/XFJmFkjvf8j/mt+Myd8RetT2F0V9R+3diOlYwDorRCHx9kivcDGuYT3ArtXwg/vCUaoAGt2iF
	zoo74FWnAzAXkDR3oycwozl29BJ/172m6bIH111Tv1J3qgPPd6sGPYxcV4F8zoZNXLctA4TvHQD
	/PdJ9iUblTf8N9yCdoFh8wSH2K12MA0DQG8XO4OIOjf43v6+FnbYLHPLvwFKjx86GcI/5eiR58S
	wrDBt6yFwc7lnNFTK+oi0SODXc1NhpBcx2vqT+beoX8uRvRaY0EuqgW/hmNoLdo0Lkd/AcqFDkH
	K1oUQW/lHszEdSGNpiRVfVaV9d18fz3OUeUwIIdATkn3KQXg98azPKV/5TJPkU0EJU2EWCFFreD
	Q7/hGszhxSKTIdkbpvgPGQOWmjvZuO6coi/2bw9yVSc9rP2L4Jj+gJFk1A8kAOaAP4Fzp5h+BMA
	RfOs3lHutQ+8/08rUU4rAfCz5yoZzn7FGgl7Iahn2+mIfrm2jW/azz8Ywiob23VDnCx11n44sdW
	rBmOPEpSGqLc8sMgXXyLEEbMt2yks5+/ileB7hvR/MDt5GtSBt26dKmqUEKI2wsnbsOf7L9NfkP
	QhyRQMYS82Uk/csUH+TpGBCan7dc8nwgQMtOP
X-Received: by 2002:a05:6830:6412:b0:861:5c3d:4a97 with SMTP id 46e09a7af769-863f89c36c9mr6433513a34.19.1796512367836;
        Sat, 05 Dec 2026 15:12:47 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f7dd42a8sm6279788a34.0.2026.12.05.15.12.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:12:46 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 07/13] io_uring: make ctx->timeout_lock a raw spinlock
Date: Sat,  5 Dec 2026 23:12:27 +0000
Message-ID: <20261205231233.4140988-8-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231233.4140988-1-axboe@kernel.dk>
References: <20261205231233.4140988-1-axboe@kernel.dk>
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

Commit 020b40f3562495f3c703a283ece145ffec19e82d upstream.

Chase reports that their tester complaints about a locking context
mismatch:

=============================
[ BUG: Invalid wait context ]
6.13.0-rc1-gf137f14b7ccb-dirty #9 Not tainted
-----------------------------
syz.1.25198/182604 is trying to lock:
ffff88805e66a358 (&ctx->timeout_lock){-.-.}-{3:3}, at: spin_lock_irq
include/linux/spinlock.h:376 [inline]
ffff88805e66a358 (&ctx->timeout_lock){-.-.}-{3:3}, at:
io_match_task_safe io_uring/io_uring.c:218 [inline]
ffff88805e66a358 (&ctx->timeout_lock){-.-.}-{3:3}, at:
io_match_task_safe+0x187/0x250 io_uring/io_uring.c:204
other info that might help us debug this:
context-{5:5}
1 lock held by syz.1.25198/182604:
 #0: ffff88802b7d48c0 (&acct->lock){+.+.}-{2:2}, at:
io_acct_cancel_pending_work+0x2d/0x6b0 io_uring/io-wq.c:1049
stack backtrace:
CPU: 0 UID: 0 PID: 182604 Comm: syz.1.25198 Not tainted
6.13.0-rc1-gf137f14b7ccb-dirty #9
Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
Call Trace:
 <TASK>
 __dump_stack lib/dump_stack.c:94 [inline]
 dump_stack_lvl+0x82/0xd0 lib/dump_stack.c:120
 print_lock_invalid_wait_context kernel/locking/lockdep.c:4826 [inline]
 check_wait_context kernel/locking/lockdep.c:4898 [inline]
 __lock_acquire+0x883/0x3c80 kernel/locking/lockdep.c:5176
 lock_acquire.part.0+0x11b/0x370 kernel/locking/lockdep.c:5849
 __raw_spin_lock_irq include/linux/spinlock_api_smp.h:119 [inline]
 _raw_spin_lock_irq+0x36/0x50 kernel/locking/spinlock.c:170
 spin_lock_irq include/linux/spinlock.h:376 [inline]
 io_match_task_safe io_uring/io_uring.c:218 [inline]
 io_match_task_safe+0x187/0x250 io_uring/io_uring.c:204
 io_acct_cancel_pending_work+0xb8/0x6b0 io_uring/io-wq.c:1052
 io_wq_cancel_pending_work io_uring/io-wq.c:1074 [inline]
 io_wq_cancel_cb+0xb0/0x390 io_uring/io-wq.c:1112
 io_uring_try_cancel_requests+0x15e/0xd70 io_uring/io_uring.c:3062
 io_uring_cancel_generic+0x6ec/0x8c0 io_uring/io_uring.c:3140
 io_uring_files_cancel include/linux/io_uring.h:20 [inline]
 do_exit+0x494/0x27a0 kernel/exit.c:894
 do_group_exit+0xb3/0x250 kernel/exit.c:1087
 get_signal+0x1d77/0x1ef0 kernel/signal.c:3017
 arch_do_signal_or_restart+0x79/0x5b0 arch/x86/kernel/signal.c:337
 exit_to_user_mode_loop kernel/entry/common.c:111 [inline]
 exit_to_user_mode_prepare include/linux/entry-common.h:329 [inline]
 __syscall_exit_to_user_mode_work kernel/entry/common.c:207 [inline]
 syscall_exit_to_user_mode+0x150/0x2a0 kernel/entry/common.c:218
 do_syscall_64+0xd8/0x250 arch/x86/entry/common.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

which is because io_uring has ctx->timeout_lock nesting inside the
io-wq acct lock, the latter of which is used from inside the scheduler
and hence is a raw spinlock, while the former is a "normal" spinlock
and can hence be sleeping on PREEMPT_RT.

Change ctx->timeout_lock to be a raw spinlock to solve this nesting
dependency on PREEMPT_RT=y.

Reported-by: chase xd <sl1589472800@gmail.com>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.6 has two more timeout_lock sections from later fixes, the
cq_timeouts update in io_timeout_cancel() and the __io_wq_cancel_seen()
check in io_timeout(). Convert those as well]
---
 include/linux/io_uring_types.h |  2 +-
 io_uring/io_uring.c            | 10 ++++----
 io_uring/timeout.c             | 42 +++++++++++++++++-----------------
 3 files changed, 27 insertions(+), 27 deletions(-)

diff --git a/include/linux/io_uring_types.h b/include/linux/io_uring_types.h
index 5ba3737c4725..ead64742b34b 100644
--- a/include/linux/io_uring_types.h
+++ b/include/linux/io_uring_types.h
@@ -297,7 +297,7 @@ struct io_ring_ctx {
 
 	/* timeouts */
 	struct {
-		spinlock_t		timeout_lock;
+		raw_spinlock_t		timeout_lock;
 		struct list_head	timeout_list;
 		struct list_head	ltimeout_list;
 		unsigned		cq_last_tm_flush;
diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 78b336e75061..1dd7bfcfc80a 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -221,9 +221,9 @@ bool io_match_task_safe(struct io_kiocb *head, struct task_struct *task,
 		struct io_ring_ctx *ctx = head->ctx;
 
 		/* protect against races with linked timeouts */
-		spin_lock_irq(&ctx->timeout_lock);
+		raw_spin_lock_irq(&ctx->timeout_lock);
 		matched = io_match_linked(head);
-		spin_unlock_irq(&ctx->timeout_lock);
+		raw_spin_unlock_irq(&ctx->timeout_lock);
 	} else {
 		matched = io_match_linked(head);
 	}
@@ -325,7 +325,7 @@ static __cold struct io_ring_ctx *io_ring_ctx_alloc(struct io_uring_params *p)
 	init_waitqueue_head(&ctx->poll_wq);
 	init_waitqueue_head(&ctx->rsrc_quiesce_wq);
 	spin_lock_init(&ctx->completion_lock);
-	spin_lock_init(&ctx->timeout_lock);
+	raw_spin_lock_init(&ctx->timeout_lock);
 	INIT_WQ_LIST(&ctx->iopoll_list);
 	INIT_LIST_HEAD(&ctx->io_buffers_pages);
 	INIT_LIST_HEAD(&ctx->io_buffers_comp);
@@ -463,10 +463,10 @@ static void io_prep_async_link(struct io_kiocb *req)
 	if (req->flags & REQ_F_LINK_TIMEOUT) {
 		struct io_ring_ctx *ctx = req->ctx;
 
-		spin_lock_irq(&ctx->timeout_lock);
+		raw_spin_lock_irq(&ctx->timeout_lock);
 		io_for_each_link(cur, req)
 			io_prep_async_work(cur);
-		spin_unlock_irq(&ctx->timeout_lock);
+		raw_spin_unlock_irq(&ctx->timeout_lock);
 	} else {
 		io_for_each_link(cur, req)
 			io_prep_async_work(cur);
diff --git a/io_uring/timeout.c b/io_uring/timeout.c
index 4eec4445fafb..9c536c797a4c 100644
--- a/io_uring/timeout.c
+++ b/io_uring/timeout.c
@@ -79,11 +79,11 @@ static void io_timeout_complete(struct io_kiocb *req, struct io_tw_state *ts)
 						     IORING_CQE_F_MORE);
 		if (filled) {
 			/* re-arm timer */
-			spin_lock_irq(&ctx->timeout_lock);
+			raw_spin_lock_irq(&ctx->timeout_lock);
 			list_add(&timeout->list, ctx->timeout_list.prev);
 			data->timer.function = io_timeout_fn;
 			hrtimer_start(&data->timer, timespec64_to_ktime(data->ts), data->mode);
-			spin_unlock_irq(&ctx->timeout_lock);
+			raw_spin_unlock_irq(&ctx->timeout_lock);
 			return;
 		}
 	}
@@ -115,7 +115,7 @@ __cold void io_flush_timeouts(struct io_ring_ctx *ctx)
 	u32 seq;
 	struct io_timeout *timeout, *tmp;
 
-	spin_lock_irq(&ctx->timeout_lock);
+	raw_spin_lock_irq(&ctx->timeout_lock);
 	seq = ctx->cached_cq_tail - atomic_read(&ctx->cq_timeouts);
 
 	/*
@@ -148,7 +148,7 @@ __cold void io_flush_timeouts(struct io_ring_ctx *ctx)
 		io_kill_timeout(req, 0);
 	}
 	ctx->cq_last_tm_flush = seq;
-	spin_unlock_irq(&ctx->timeout_lock);
+	raw_spin_unlock_irq(&ctx->timeout_lock);
 }
 
 static void io_req_tw_fail_links(struct io_kiocb *link, struct io_tw_state *ts)
@@ -214,9 +214,9 @@ void io_disarm_next(struct io_kiocb *req)
 	} else if (req->flags & REQ_F_LINK_TIMEOUT) {
 		struct io_ring_ctx *ctx = req->ctx;
 
-		spin_lock_irq(&ctx->timeout_lock);
+		raw_spin_lock_irq(&ctx->timeout_lock);
 		link = io_disarm_linked_timeout(req);
-		spin_unlock_irq(&ctx->timeout_lock);
+		raw_spin_unlock_irq(&ctx->timeout_lock);
 		if (link)
 			io_req_queue_tw_complete(link, -ECANCELED);
 	}
@@ -252,11 +252,11 @@ static enum hrtimer_restart io_timeout_fn(struct hrtimer *timer)
 	struct io_ring_ctx *ctx = req->ctx;
 	unsigned long flags;
 
-	spin_lock_irqsave(&ctx->timeout_lock, flags);
+	raw_spin_lock_irqsave(&ctx->timeout_lock, flags);
 	list_del_init(&timeout->list);
 	atomic_set(&req->ctx->cq_timeouts,
 		atomic_read(&req->ctx->cq_timeouts) + 1);
-	spin_unlock_irqrestore(&ctx->timeout_lock, flags);
+	raw_spin_unlock_irqrestore(&ctx->timeout_lock, flags);
 
 	if (!(data->flags & IORING_TIMEOUT_ETIME_SUCCESS))
 		req_set_fail(req);
@@ -306,12 +306,12 @@ int io_timeout_cancel(struct io_ring_ctx *ctx, struct io_cancel_data *cd)
 {
 	struct io_kiocb *req;
 
-	spin_lock_irq(&ctx->timeout_lock);
+	raw_spin_lock_irq(&ctx->timeout_lock);
 	req = io_timeout_extract(ctx, cd);
 	if (!IS_ERR(req))
 		atomic_set(&ctx->cq_timeouts,
 			   atomic_read(&ctx->cq_timeouts) + 1);
-	spin_unlock_irq(&ctx->timeout_lock);
+	raw_spin_unlock_irq(&ctx->timeout_lock);
 
 	if (IS_ERR(req))
 		return PTR_ERR(req);
@@ -353,7 +353,7 @@ static enum hrtimer_restart io_link_timeout_fn(struct hrtimer *timer)
 	struct io_ring_ctx *ctx = req->ctx;
 	unsigned long flags;
 
-	spin_lock_irqsave(&ctx->timeout_lock, flags);
+	raw_spin_lock_irqsave(&ctx->timeout_lock, flags);
 	prev = timeout->head;
 	timeout->head = NULL;
 
@@ -368,7 +368,7 @@ static enum hrtimer_restart io_link_timeout_fn(struct hrtimer *timer)
 	}
 	list_del(&timeout->list);
 	timeout->prev = prev;
-	spin_unlock_irqrestore(&ctx->timeout_lock, flags);
+	raw_spin_unlock_irqrestore(&ctx->timeout_lock, flags);
 
 	req->io_task_work.func = io_req_task_link_timeout;
 	io_req_task_work_add(req);
@@ -508,12 +508,12 @@ int io_timeout_remove(struct io_kiocb *req, unsigned int issue_flags)
 	} else {
 		enum hrtimer_mode mode = io_translate_timeout_mode(tr->flags);
 
-		spin_lock_irq(&ctx->timeout_lock);
+		raw_spin_lock_irq(&ctx->timeout_lock);
 		if (tr->ltimeout)
 			ret = io_linked_timeout_update(ctx, tr->addr, &tr->ts, mode);
 		else
 			ret = io_timeout_update(ctx, tr->addr, &tr->ts, mode);
-		spin_unlock_irq(&ctx->timeout_lock);
+		raw_spin_unlock_irq(&ctx->timeout_lock);
 	}
 
 	if (ret < 0)
@@ -612,11 +612,11 @@ int io_timeout(struct io_kiocb *req, unsigned int issue_flags)
 	struct list_head *entry;
 	u32 tail, base, off = timeout->off;
 
-	spin_lock_irq(&ctx->timeout_lock);
+	raw_spin_lock_irq(&ctx->timeout_lock);
 
 	/* the list is searched under ->timeout_lock, see io_wq_cancel_seen() */
 	if (__io_wq_cancel_seen(req, issue_flags)) {
-		spin_unlock_irq(&ctx->timeout_lock);
+		raw_spin_unlock_irq(&ctx->timeout_lock);
 		io_req_task_queue_fail(req, -ECANCELED);
 		return IOU_ISSUE_SKIP_COMPLETE;
 	}
@@ -672,7 +672,7 @@ int io_timeout(struct io_kiocb *req, unsigned int issue_flags)
 	list_add(&timeout->list, entry);
 	data->timer.function = io_timeout_fn;
 	hrtimer_start(&data->timer, timespec64_to_ktime(data->ts), data->mode);
-	spin_unlock_irq(&ctx->timeout_lock);
+	raw_spin_unlock_irq(&ctx->timeout_lock);
 	return IOU_ISSUE_SKIP_COMPLETE;
 }
 
@@ -681,7 +681,7 @@ void io_queue_linked_timeout(struct io_kiocb *req)
 	struct io_timeout *timeout = io_kiocb_to_cmd(req, struct io_timeout);
 	struct io_ring_ctx *ctx = req->ctx;
 
-	spin_lock_irq(&ctx->timeout_lock);
+	raw_spin_lock_irq(&ctx->timeout_lock);
 	/*
 	 * If the back reference is NULL, then our linked request finished
 	 * before we got a chance to setup the timer
@@ -694,7 +694,7 @@ void io_queue_linked_timeout(struct io_kiocb *req)
 				data->mode);
 		list_add_tail(&timeout->list, &ctx->ltimeout_list);
 	}
-	spin_unlock_irq(&ctx->timeout_lock);
+	raw_spin_unlock_irq(&ctx->timeout_lock);
 	/* drop submission reference */
 	io_put_req(req);
 }
@@ -729,7 +729,7 @@ __cold bool io_kill_timeouts(struct io_ring_ctx *ctx, struct task_struct *tsk,
 	 * timeout_lockfirst to keep locking ordering.
 	 */
 	spin_lock(&ctx->completion_lock);
-	spin_lock_irq(&ctx->timeout_lock);
+	raw_spin_lock_irq(&ctx->timeout_lock);
 	list_for_each_entry_safe(timeout, tmp, &ctx->timeout_list, list) {
 		struct io_kiocb *req = cmd_to_io_kiocb(timeout);
 
@@ -737,7 +737,7 @@ __cold bool io_kill_timeouts(struct io_ring_ctx *ctx, struct task_struct *tsk,
 		    io_kill_timeout(req, -ECANCELED))
 			canceled++;
 	}
-	spin_unlock_irq(&ctx->timeout_lock);
+	raw_spin_unlock_irq(&ctx->timeout_lock);
 	spin_unlock(&ctx->completion_lock);
 	return canceled != 0;
 }
-- 
2.55.0

