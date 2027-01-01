Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833873;
	b=clmA+yGegcq537JPbFi7AJ6FxlIu2mAK9ZpjMl0lfxmwmKnM83YueH4ory5zy67P2Iqd
	 xORssaCsYfSR5G4PwGcb9YzeMI+q/gwUoKB8W/yLLKs5/AMzFGaePwRBkm2Siv+/ox7qf
	 PMEQZGY5GtRxBQgZwuxiYo7OSN/e8C1egg36gLCn7fxR4VF+Jb32c0e1ggz0lm9xN+CDA
	 7xkCmnOP6zhaDjvqigYJvu2od8Rz/07+TejpFIywG/ARQo8ss+U51SgbF6q3WW81uR0rC
	 Z1b6o8fOk3dmcOXM3AtDByUG+Yq500w7n680LmgPumAP6CLEJTwrmrguFUnzFK2OVnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZQX25PZM+jPY4EZex1CfCbUUVwWwrfv5cGP+azqO6RU=;
	b=TYOYN/XPz21FjOT4MvHo5H2uP9mpVnUK1sf3wkoqtje1VjhyiLrfxIIpFQVSLPqjnjK5
	 RJY1BzzyQoVFZnA85sHvx07ffX2vd8ozPQxszm+N6oqGh1G5mqeqv9gEGUjDtVkGVKRwT
	 869bh5+5rOLMiaxMKFLah/JGCPjEjF0BkyQrrEwnKQVh9TE2eGe+OMrpiga8j6d5Xg00b
	 5RAIwRKIXO6qXv0GuRwEHSi5gmpWLWoDk7R55sKObBAfyDgZqTNKg9DEUKbo+Gs0y6csS
	 T7qC4+sk8CVOqBSX3EYLMizRfGpcP8FXjA8KMvL8GcbKkGta5pvr2HwPE40qj3QjHfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HMpBalpi;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26CFB606A685
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26CFB606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HMpBalpi
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-866c37181a4so2280513a34.2
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833872; x=1799438672; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZQX25PZM+jPY4EZex1CfCbUUVwWwrfv5cGP+azqO6RU=;
        b=HMpBalpiPFJfGNMTj1SaPIwL6nXCVC1g60ss2u37mUW69/skbRjmj5t/sK1c+sZqI2
         7y/Y8i7SzNOQAZaqZ4pDnfMoZDC88tRjE9nZPRgZRLPMxmEn+tpxDpUGMVw/NJO+Msip
         hAUteaTg5oDep7j7DL0Yzh63oJA0eYJ5wvHwOWpTvgLhTgPneFEDRSoQHIf9i0skhDJa
         ybcLZYyYt92VzWAjWi8p10piqbuPHzsB3BBc4dS0j7Try+7lGbgWR8Ngz+cHBlhl/LMt
         tVAZdSHQ0gxCwTr8jdAS4Yh9dfXlpYVbkWfB1UQHypYwUuMLYUHG74UEABphx74qMQY0
         OIWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833872; x=1799438672;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZQX25PZM+jPY4EZex1CfCbUUVwWwrfv5cGP+azqO6RU=;
        b=e/V0VNC4sBRMZVRx/ILTFZC9SfZMmJpEe9DCtLYR1jnsy2O1uCWC7sRXyAGeIEJ5xx
         Iq6otYE4tAw4nmI/M17Pgd49ktLx9zp30JgcW/Tl17Sd1N4DDN7lwq8oglDD0U4tZM5H
         Tabrjsip57DoxBmqHgBEJuyaas0joNcyPGJD3BKAjzJ8Zi/eYhKc/6DyymgROIrj5G9R
         WiPyNGKkq7GAb6iMW2QIJRlBVVAVgIeLVozY1aoptXRiCVUyddj5ELM1DnsClSvPSJNS
         ocpBD6NjIHGXK1aH+5UayvDW/y9x5Rw1dSCXHQ5aSXOpi+MdFvrzErXQ+RDlnKmIxJWw
         nSDA==
X-Gm-Message-State: AB4q+uGFjxjQRCFzcZr0qXJ/JAry31oalPtuXSLKYjypXHBx33XCqBYv
	l/wEy9EudA5UZm9/FrZAegMfixuTsP34wDyulx+2xsf+MfZCsz4UFHLzwxn/MGXhJrcDpiYKsYn
	kwPSn9Jw=
X-Gm-Gg: AZFdTZdPmHF8Ng7f2m8ZoFFRGbZQmF58N99+BYayPK1Rqc0jmWqgs95syiMjC60bwZF
	7Z5wV+goDPti5A04Wx/ScI6Tl5KpNouWFSHlg1mU1faAou5zEuRqNTNL+36NkCeoeeqtVXQHYZs
	oWN1AYuAoyvmkG2l50Z0Fz9PpFnUCVaDv0/ry4KwvPuX7r5rY/B2BpL3ytxkPQSXDDN37dL12rj
	FFlaoa3C8ZDfnVF/JDKdK93CLDTGlBIJGQmPJtg+J9EdFiKElY9oQMbo6QIr9Z0GQ7lEWVI6AMr
	5eOV+qe3onoyoibMuzaDYJ2tJpFTgjA706apU5D02xFcDARmAi+O9zUHxqQwMWn6W18pRHBf+qI
	BszqX67HqTk34sSBKsIxnEW/FR7ItmJqYP2k2iMSgtAivuZadleDMuBecOtgwGugD3eOYcFWbOx
	EtBV66UExTjCexZSdaK8bJM19IbcTmJ+KmHtuDsFf8aP4ZJMnTd0IKBKJC9xUnh7lcoyvV7wYwN
	JBjosUiL98PwmlDWH5bUJ6SwiqGzJr4w0zpEYw5SKZsIK/b7XsnqZc2bmJKhgYtQrPqlJ28cwPD
	BkXtDReWaZPQV31fyg4FV/PlRfHK3o0Pa8mWpgAdRNLnH36UVJlsSgef+CF+4VOCzSshbwiUo6n
	bNmYqQAJ572UJOvqdmM4h+pUt1mFq+wtqq4FSU6EhjT550eEY1JNdak8sdA==
X-Received: by 2002:a05:6830:6782:b0:866:c784:27f7 with SMTP id 46e09a7af769-866c78486b3mr19106752a34.7.1798833872105;
        Fri, 01 Jan 2027 12:04:32 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm35251263a34.18.2027.01.01.12.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:30 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 11/18] io_uring/timeout: split non-sequence timeouts into separate list
Date: Fri,  1 Jan 2027 20:04:03 +0000
Message-ID: <20270101200410.2880912-12-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200410.2880912-1-axboe@kernel.dk>
References: <20270101200410.2880912-1-axboe@kernel.dk>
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

From: Cao Kai <ck@hitmux.com>

Commit 3d1884c726f361ddadc4cbd475b8e1e7b4d2c343 upstream.

Sequence-based timeouts and non-sequence (pure timer and multishot)
timeouts currently share ctx->timeout_list, with sequence timeouts kept
sorted by target_seq at the head and non-sequence timeouts appended at
the tail.

When many pure or multishot timeouts are armed, inserting a sequence
timeout in io_timeout() walks backwards from the tail of
ctx->timeout_list and must skip every non-sequence entry under the
IRQ-disabled ctx->timeout_lock. Likewise, io_flush_timeouts() and the
empty-sequence check in io_timeout() have to check
io_is_timeout_noseq().

Add a dedicated ctx->timeout_noseq_list for non-sequence and multishot
timeouts, packing cq_last_tm_flush next to timeout_lock so the live
fields remain 56 bytes within a single 64-byte cacheline on non-debug
SMP x86_64 builds (verified with pahole: timeout block occupies offsets
640..695 in cacheline 10 with 8 bytes tail padding, and total
sizeof(struct io_ring_ctx) stays unchanged at 1536 bytes / 24
cachelines while removing one 4-byte internal hole). Keep
ctx->timeout_list strictly for sequence timeouts so insertion and
flushing never inspect non-sequence entries, and factor
__io_timeout_find(), __io_timeouts_armed(), and __io_kill_timeouts() to
walk both lists.

Verified with dedicated multishot, sequence-to-noseq update, process
exit, and ring teardown tests as well as liburing timeout regression
tests (all IORING_OP_TIMEOUT tests passing; only min-timeout-wait.t
hit host scheduling jitter on its tight wall-clock bound in KVM,
matching baseline). In a 4-vCPU KVM VM pinned to CPU 0 (warmup + 11
runs, submitting and flushing a sequence timeout alongside N armed
non-sequence/multishot timers, measured on top of patch 1):

  N=256:   3.50 us -> 1.51 us (-56.9%; baseline 2.96 us)
  N=1024:  9.07 us -> 1.24 us (-86.3%; baseline 8.24 us)
  N=4096: 80.41 us -> 1.45 us (-98.2%; baseline 86.67 us)

Signed-off-by: Cao Kai <ck@hitmux.com>
Link: https://patch.msgid.link/20261226130103.486775-3-ck@hitmux.com
Fixes: 93bd25bb69f4 ("io_uring: make timeout sequence == 0 mean no sequence")
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 7.3 has no io_timeouts_armed(), so there's nothing to convert
there and no __io_timeouts_armed() helper]
---
 include/linux/io_uring_types.h |  5 ++-
 io_uring/io_uring.c            |  1 +
 io_uring/timeout.c             | 63 +++++++++++++++++++++-------------
 3 files changed, 44 insertions(+), 25 deletions(-)

diff --git a/include/linux/io_uring_types.h b/include/linux/io_uring_types.h
index 9bbe9becaa23..f86138882439 100644
--- a/include/linux/io_uring_types.h
+++ b/include/linux/io_uring_types.h
@@ -462,9 +462,12 @@ struct io_ring_ctx {
 	/* timeouts */
 	struct {
 		raw_spinlock_t		timeout_lock;
+		unsigned int		cq_last_tm_flush;
+		/* sequence timeouts, sorted by target_seq */
 		struct list_head	timeout_list;
+		/* non-sequence and multishot timeouts */
+		struct list_head	timeout_noseq_list;
 		struct list_head	ltimeout_list;
-		unsigned		cq_last_tm_flush;
 	} ____cacheline_aligned_in_smp;
 
 	spinlock_t		completion_lock;
diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index c8b01eb2e338..b712c1fdbbb5 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -280,6 +280,7 @@ static __cold struct io_ring_ctx *io_ring_ctx_alloc(struct io_uring_params *p)
 	INIT_LIST_HEAD(&ctx->iopoll_list);
 	INIT_LIST_HEAD(&ctx->defer_list);
 	INIT_LIST_HEAD(&ctx->timeout_list);
+	INIT_LIST_HEAD(&ctx->timeout_noseq_list);
 	INIT_LIST_HEAD(&ctx->ltimeout_list);
 	mpscq_init(&ctx->work_list, &ctx->work_head);
 	INIT_LIST_HEAD(&ctx->tctx_list);
diff --git a/io_uring/timeout.c b/io_uring/timeout.c
index 9bf1d0af23a4..704242033fd5 100644
--- a/io_uring/timeout.c
+++ b/io_uring/timeout.c
@@ -119,7 +119,7 @@ static void io_timeout_complete(struct io_tw_req tw_req, io_tw_token_t tw)
 		    io_req_post_cqe(req, -ETIME, IORING_CQE_F_MORE)) {
 			/* re-arm timer */
 			raw_spin_lock_irq(&ctx->timeout_lock);
-			list_add(&timeout->list, ctx->timeout_list.prev);
+			list_add_tail(&timeout->list, &ctx->timeout_noseq_list);
 			hrtimer_start(&data->timer, data->time, data->mode);
 			raw_spin_unlock_irq(&ctx->timeout_lock);
 			return;
@@ -184,9 +184,6 @@ __cold void io_flush_timeouts(struct io_ring_ctx *ctx)
 		struct io_kiocb *req = cmd_to_io_kiocb(timeout);
 		u32 events_needed, events_got;
 
-		if (io_is_timeout_noseq(req))
-			break;
-
 		/*
 		 * Since seq can easily wrap around over time, subtract
 		 * the last seq at which timeouts were flushed before comparing.
@@ -330,13 +327,12 @@ static enum hrtimer_restart io_timeout_fn(struct hrtimer *timer)
 	return HRTIMER_NORESTART;
 }
 
-static struct io_kiocb *io_timeout_find(struct io_ring_ctx *ctx,
-					struct io_cancel_data *cd)
-	__must_hold(&ctx->timeout_lock)
+static struct io_kiocb *__io_timeout_find(struct list_head *list,
+					  struct io_cancel_data *cd)
 {
 	struct io_timeout *timeout;
 
-	list_for_each_entry(timeout, &ctx->timeout_list, list) {
+	list_for_each_entry(timeout, list, list) {
 		struct io_kiocb *req = cmd_to_io_kiocb(timeout);
 
 		if (io_cancel_req_match(req, cd))
@@ -345,6 +341,18 @@ static struct io_kiocb *io_timeout_find(struct io_ring_ctx *ctx,
 	return NULL;
 }
 
+static struct io_kiocb *io_timeout_find(struct io_ring_ctx *ctx,
+					struct io_cancel_data *cd)
+	__must_hold(&ctx->timeout_lock)
+{
+	struct io_kiocb *req;
+
+	req = __io_timeout_find(&ctx->timeout_list, cd);
+	if (!req)
+		req = __io_timeout_find(&ctx->timeout_noseq_list, cd);
+	return req;
+}
+
 static struct io_kiocb *io_timeout_extract(struct io_ring_ctx *ctx,
 					   struct io_cancel_data *cd)
 	__must_hold(&ctx->timeout_lock)
@@ -518,7 +526,7 @@ static int io_timeout_update(struct io_ring_ctx *ctx, __u64 user_data,
 		time = timens_ktime_to_host(io_timeout_get_clock(data), time);
 	data->time = time;
 
-	list_move_tail(&timeout->list, &ctx->timeout_list);
+	list_move_tail(&timeout->list, &ctx->timeout_noseq_list);
 	hrtimer_setup(&data->timer, io_timeout_fn, io_timeout_get_clock(data), mode);
 	hrtimer_start(&data->timer, data->time, mode);
 	return 0;
@@ -689,7 +697,6 @@ int io_timeout(struct io_kiocb *req, unsigned int issue_flags)
 	struct io_timeout *timeout = io_kiocb_to_cmd(req, struct io_timeout);
 	struct io_ring_ctx *ctx = req->ctx;
 	struct io_timeout_data *data = req->async_data;
-	struct io_timeout *first;
 	struct list_head *entry;
 	u32 tail, base, off = timeout->off;
 
@@ -708,7 +715,7 @@ int io_timeout(struct io_kiocb *req, unsigned int issue_flags)
 	 * a pure timeout request, sequence isn't used.
 	 */
 	if (io_is_timeout_noseq(req)) {
-		entry = ctx->timeout_list.prev;
+		entry = ctx->timeout_noseq_list.prev;
 		goto add;
 	}
 
@@ -720,9 +727,7 @@ int io_timeout(struct io_kiocb *req, unsigned int issue_flags)
 	 * timeouts waiting for one. CQEs may have been posted since the last
 	 * flush, and a target that has been reached must not fall behind it.
 	 */
-	first = list_first_entry_or_null(&ctx->timeout_list, struct io_timeout,
-					 list);
-	if (!first || io_is_timeout_noseq(cmd_to_io_kiocb(first)))
+	if (list_empty(&ctx->timeout_list))
 		ctx->cq_last_tm_flush = tail;
 	base = ctx->cq_last_tm_flush;
 
@@ -741,10 +746,7 @@ int io_timeout(struct io_kiocb *req, unsigned int issue_flags)
 	 */
 	list_for_each_prev(entry, &ctx->timeout_list) {
 		struct io_timeout *nextt = list_entry(entry, struct io_timeout, list);
-		struct io_kiocb *nxt = cmd_to_io_kiocb(nextt);
 
-		if (io_is_timeout_noseq(nxt))
-			continue;
 		/* no target is behind the last flush, see io_flush_timeouts() */
 		if (timeout->target_seq - base >= nextt->target_seq - base)
 			break;
@@ -795,11 +797,27 @@ static bool io_match_task(struct io_kiocb *head, struct io_uring_task *tctx,
 	return false;
 }
 
+static __cold void __io_kill_timeouts(struct io_ring_ctx *ctx,
+				      struct list_head *timeout_list,
+				      struct io_uring_task *tctx,
+				      bool cancel_all, struct list_head *list)
+	__must_hold(&ctx->timeout_lock)
+{
+	struct io_timeout *timeout, *tmp;
+
+	lockdep_assert_held(&ctx->timeout_lock);
+	list_for_each_entry_safe(timeout, tmp, timeout_list, list) {
+		struct io_kiocb *req = cmd_to_io_kiocb(timeout);
+
+		if (io_match_task(req, tctx, cancel_all))
+			io_kill_timeout(req, list);
+	}
+}
+
 /* Returns true if we found and killed one or more timeouts */
 __cold bool io_kill_timeouts(struct io_ring_ctx *ctx, struct io_uring_task *tctx,
 			     bool cancel_all)
 {
-	struct io_timeout *timeout, *tmp;
 	LIST_HEAD(list);
 
 	/*
@@ -808,12 +826,9 @@ __cold bool io_kill_timeouts(struct io_ring_ctx *ctx, struct io_uring_task *tctx
 	 */
 	spin_lock(&ctx->completion_lock);
 	raw_spin_lock_irq(&ctx->timeout_lock);
-	list_for_each_entry_safe(timeout, tmp, &ctx->timeout_list, list) {
-		struct io_kiocb *req = cmd_to_io_kiocb(timeout);
-
-		if (io_match_task(req, tctx, cancel_all))
-			io_kill_timeout(req, &list);
-	}
+	__io_kill_timeouts(ctx, &ctx->timeout_list, tctx, cancel_all, &list);
+	__io_kill_timeouts(ctx, &ctx->timeout_noseq_list, tctx, cancel_all,
+			   &list);
 	raw_spin_unlock_irq(&ctx->timeout_lock);
 	spin_unlock(&ctx->completion_lock);
 
-- 
2.55.0

