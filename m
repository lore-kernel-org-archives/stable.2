Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833912;
	b=K2oLeRyPtDpYRW8tIWcVPoodW1zyYvInWvGgegGDZwDq6p7UUwiibpmGPm+V+owODcmG
	 HvPh9cRCMbQgauDBnJe/Ope928PHwIq46a58Kn1G22uM56A1olEt+8EIHzwHiPfXDnwGM
	 hUCmmAtd/Lg4GmyC6X6joXJsG+AyIuVOTj2Zx/MlSl87MGZVpXRXNRu/B+J8090/NuJla
	 kFDkBICFt7JodV0LygJGWdvpIFRpzBmgRFMXImQjkXYAewYk9Wh5yrpwmMUZCaKumXnRj
	 TPvs3aQW8KjTSV5GnFoWgCwosk5KoXj0+LPjOHBevtv+yH1WLFKW+8tLEFPoJquIrNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Mgoo8SglVp9v02GGHYQIw0i3it0qbe2+P6nSJvKDieA=;
	b=DXK/qDOztyspsevocaezNI28DGW2aTJzoy/04qc1TryMp2TsuedrOznwAywCTH3TmRHV
	 Zdrqi5enMY7B1/LT2esvYWuI6aBGMiHOgFo+Pg+S2SPfETocs04/CSg0TAlFs8t8I0iaa
	 z2kUwbIn6t1xpJHzWmncmf1EZJhNb2WOC32nuks+YVfyplud8ghvvjgyBE/UDW3c1NyZZ
	 7+zrS7PttvlqHdlsUCUfZtTSfSIM+cb2kQYOYpJIoIEiz106JgaROcQ3wrFuy9h3RUDSL
	 eL1GDBiUcjr83KQxoIsIClT1+34Ty89RMfkQeoPu23zHlMCvgVK5nlR9DQW0AQm/YTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=C7jlpoKj;
	arc=none smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 416C4606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:05:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 416C4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=C7jlpoKj
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-48e9476e26aso3317170fac.3
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:05:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833911; x=1799438711; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mgoo8SglVp9v02GGHYQIw0i3it0qbe2+P6nSJvKDieA=;
        b=C7jlpoKjBJ/XlBlaxf0z2rVr3U4JVm08VkUd3ZlkfwMBhA6zcm2ie3Fmp+I+xdZlz/
         rWrKJgPF03Q11JKAG5GSkKB3JdcN6QShFJ2XtzKotmYDHD5Lz4m5ff6AeBpRzOeIZxUZ
         5lDBmClnbXbavObEesTOLpOWvpRcdc7Xa1Lp2H5VwaReP5PUdhW0cRIx4P/aNAFyRt7f
         Lr94GNJK9uMNmAL3TkASPqGZl8EB2Gz2doR28ljKmL0KIPZZCh4+W9vxFuKw6ta6XbI0
         RlsrsJpescfkdUOAicD11o0lkkXcPlW9WMAoM7CidZe9rtHXLajeIWazCSE28XpskDuR
         Jsmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833911; x=1799438711;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mgoo8SglVp9v02GGHYQIw0i3it0qbe2+P6nSJvKDieA=;
        b=nMsCBU6z+5hu1GEFgAgO4d1qMX07NmGhSUcMGkgEd14Wl7NPOeoDQrnv9dZnePZwMO
         WPdPurHGO3slPEAgSmHuYcz8saZVDoRMxnVnMJ6LrfDzmek+fA0GFnhDb6XAI4nVXa3/
         dMhJoNGfKEszUmcVRNhcmeQHKVWd5+P0rY93xVYxnswLrDLABvyfmZvwWHnGy9VBoMbl
         4AS3Vty2pFDB2bC5iUgY2gutUyFSIdTdDEy3hxVd+A8sOlrT/mm8UYiF7vDNHaZqoHL/
         uVCRWTDD6YxEzrnZm8aB6QBwU7OJhVyVKBIrCpldO7c/SAoD2+vMf44P1onuVTT9Kh4Z
         9WvQ==
X-Gm-Message-State: AB4q+uGekRB1Vgcr7uka7q/w3uSu1l+VFYMS0BLpcCUGtR1QRNJ4f0B6
	lnHCPc4CC+2nhAoXxQ4hiz4s0xHJzI/J8SeIy68+mp2w+Llhp/KOWgMD+s/yvpj1QpKwkh76z2t
	4RpHoSuw=
X-Gm-Gg: AZFdTZf18svxZFrlowmd2Em5Njs5/FFGOeBc95UeuNc83u6DQTtBNMBt7PxvaEy/8Qi
	wGCAZLeHXAUyZAOOjgDfZzp2NkutpB0fpsm2d+H8TcTBTpwB/rovBYOlkwvexzOLyONrZtnjpCP
	kBZE3OX9C0p+DTDUTXUPhQk1Z+9lHGByEj2cn4DmE9awiLQeVzt43UH5H73W8uNFm0oMwxcew9s
	ODzDFVe777JI3+Cdrt6D7DfyhHZGciVkqOcvEiYSCtvQgo2vHi5hxQhB3d0gup5aevfjdP65lLS
	pAntBf+RItmVGXAD1Ex4o7P8ITNmFu3j13L0CGribrroTrZPZofBlE//KuFCBOxcrhWL21i3gf4
	4PniFkbye2q0HTHRSKr3wyxBHnsk1ts8UFKmkZvMGlP1gUjQwNmBggVaOtRiBhSolCi3zgNio2M
	0bWUlguzAFHUDlegJ67VbZi4O2vh7xsfqQohhIQ7jmf7vHvlqv1jFfaxtXXdXOBtWFD9HILTxkn
	zvSibbZ3zs6aXjKpqB8yH2SijuxDitgTc2aH1MRiP/Ucf6eGuv/2sWynsSAkrtEU+F4PFyFchU9
	v2vTflu1FEGsAp9EmlvKzmLKakXsbypA3bWmlSgTlvpSTuBXaWQkVXty6BA161AXlAAeuhsxNre
	5PPVcibjQxCU3gTWO8LqFPf+nvmJsJ9clAG9ZY4G6kRVNlgw4ppb1M3lH7tYPFymJqLGeyXiWoN
	FtZ2A=
X-Received: by 2002:a05:6808:4f23:b0:576:4595:983f with SMTP id 5614622812f47-5899d8b1676mr28430948b6e.14.1798833911237;
        Fri, 01 Jan 2027 12:05:11 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.05.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:05:10 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 13/21] io_uring/timeout: split non-sequence timeouts into separate list
Date: Fri,  1 Jan 2027 20:04:38 +0000
Message-ID: <20270101200446.2885154-14-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200446.2885154-1-axboe@kernel.dk>
References: <20270101200446.2885154-1-axboe@kernel.dk>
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
---
 include/linux/io_uring_types.h |  5 +-
 io_uring/io_uring.c            |  1 +
 io_uring/timeout.c             | 83 ++++++++++++++++++++++------------
 3 files changed, 59 insertions(+), 30 deletions(-)

diff --git a/include/linux/io_uring_types.h b/include/linux/io_uring_types.h
index 07a06484dfa5..28e1cd4bf4d6 100644
--- a/include/linux/io_uring_types.h
+++ b/include/linux/io_uring_types.h
@@ -463,9 +463,12 @@ struct io_ring_ctx {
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
index 4d343a207b67..baf46db4247e 100644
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
index 0a2e334541ad..45b1f922bfe4 100644
--- a/io_uring/timeout.c
+++ b/io_uring/timeout.c
@@ -125,7 +125,7 @@ static void io_timeout_complete(struct io_tw_req tw_req, io_tw_token_t tw)
 		    io_req_post_cqe(req, -ETIME, IORING_CQE_F_MORE)) {
 			/* re-arm timer */
 			raw_spin_lock_irq(&ctx->timeout_lock);
-			list_add(&timeout->list, ctx->timeout_list.prev);
+			list_add_tail(&timeout->list, &ctx->timeout_noseq_list);
 			hrtimer_start(&data->timer, data->time, data->mode);
 			raw_spin_unlock_irq(&ctx->timeout_lock);
 			return;
@@ -190,9 +190,6 @@ __cold void io_flush_timeouts(struct io_ring_ctx *ctx)
 		struct io_kiocb *req = cmd_to_io_kiocb(timeout);
 		u32 events_needed, events_got;
 
-		if (io_is_timeout_noseq(req))
-			break;
-
 		/*
 		 * Since seq can easily wrap around over time, subtract
 		 * the last seq at which timeouts were flushed before comparing.
@@ -336,13 +333,12 @@ static enum hrtimer_restart io_timeout_fn(struct hrtimer *timer)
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
@@ -351,6 +347,18 @@ static struct io_kiocb *io_timeout_find(struct io_ring_ctx *ctx,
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
@@ -524,7 +532,7 @@ static int io_timeout_update(struct io_ring_ctx *ctx, __u64 user_data,
 		time = timens_ktime_to_host(io_timeout_get_clock(data), time);
 	data->time = time;
 
-	list_move_tail(&timeout->list, &ctx->timeout_list);
+	list_move_tail(&timeout->list, &ctx->timeout_noseq_list);
 	hrtimer_setup(&data->timer, io_timeout_fn, io_timeout_get_clock(data), mode);
 	hrtimer_start(&data->timer, data->time, mode);
 	return 0;
@@ -695,7 +703,6 @@ int io_timeout(struct io_kiocb *req, unsigned int issue_flags)
 	struct io_timeout *timeout = io_kiocb_to_cmd(req, struct io_timeout);
 	struct io_ring_ctx *ctx = req->ctx;
 	struct io_timeout_data *data = req->async_data;
-	struct io_timeout *first;
 	struct list_head *entry;
 	u32 tail, base, off = timeout->off;
 
@@ -714,7 +721,7 @@ int io_timeout(struct io_kiocb *req, unsigned int issue_flags)
 	 * a pure timeout request, sequence isn't used.
 	 */
 	if (io_is_timeout_noseq(req)) {
-		entry = ctx->timeout_list.prev;
+		entry = ctx->timeout_noseq_list.prev;
 		goto add;
 	}
 
@@ -726,9 +733,7 @@ int io_timeout(struct io_kiocb *req, unsigned int issue_flags)
 	 * timeouts waiting for one. CQEs may have been posted since the last
 	 * flush, and a target that has been reached must not fall behind it.
 	 */
-	first = list_first_entry_or_null(&ctx->timeout_list, struct io_timeout,
-					 list);
-	if (!first || io_is_timeout_noseq(cmd_to_io_kiocb(first)))
+	if (list_empty(&ctx->timeout_list))
 		ctx->cq_last_tm_flush = tail;
 	base = ctx->cq_last_tm_flush;
 
@@ -747,10 +752,7 @@ int io_timeout(struct io_kiocb *req, unsigned int issue_flags)
 	 */
 	list_for_each_prev(entry, &ctx->timeout_list) {
 		struct io_timeout *nextt = list_entry(entry, struct io_timeout, list);
-		struct io_kiocb *nxt = cmd_to_io_kiocb(nextt);
 
-		if (io_is_timeout_noseq(nxt))
-			continue;
 		/* no target is behind the last flush, see io_flush_timeouts() */
 		if (timeout->target_seq - base >= nextt->target_seq - base)
 			break;
@@ -801,29 +803,55 @@ static bool io_match_task(struct io_kiocb *head, struct io_uring_task *tctx,
 	return false;
 }
 
-__cold unsigned int io_timeouts_armed(struct io_ring_ctx *ctx,
-				      struct io_uring_task *tctx)
+static __cold unsigned int __io_timeouts_armed(struct list_head *list,
+					       struct io_uring_task *tctx)
 {
 	struct io_timeout *timeout;
 	unsigned int nr = 0;
 
-	guard(mutex)(&ctx->uring_lock);
-	raw_spin_lock_irq(&ctx->timeout_lock);
-	list_for_each_entry(timeout, &ctx->timeout_list, list) {
+	list_for_each_entry(timeout, list, list) {
 		struct io_kiocb *req = cmd_to_io_kiocb(timeout);
 
 		if (req->tctx == tctx)
 			nr += io_linked_nr(req);
 	}
+	return nr;
+}
+
+__cold unsigned int io_timeouts_armed(struct io_ring_ctx *ctx,
+				      struct io_uring_task *tctx)
+{
+	unsigned int nr;
+
+	guard(mutex)(&ctx->uring_lock);
+	raw_spin_lock_irq(&ctx->timeout_lock);
+	nr = __io_timeouts_armed(&ctx->timeout_list, tctx);
+	nr += __io_timeouts_armed(&ctx->timeout_noseq_list, tctx);
 	raw_spin_unlock_irq(&ctx->timeout_lock);
 	return nr;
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
@@ -832,12 +860,9 @@ __cold bool io_kill_timeouts(struct io_ring_ctx *ctx, struct io_uring_task *tctx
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

