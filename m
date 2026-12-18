Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613106;
	b=qgGsqC6z3wdSBTPuyv8UKeK0WepXlbJbpzcCVEgPXJozeGv7AmBpDUx4mGFSnSO6vKiJ
	 YqlTtG3diPXtHe2WyF502ODCrZ7UysY3zmF2ll/Eb/5X1Qvke+b4w4K4H8lC9KfGiWaK8
	 g+umm/gY0bSOzTipqz2/pm05IapGIeZH9ddCH3kBugLavdL8tS9h/tULmOpxXhHC+4nXZ
	 gDovazNuzlI0xPYv93Qi3Oe95u9WlEM7P2IZ2EwhZPl5nj73ANlQqW7y1bEh62vkn9mVI
	 tQI198lN1DpZWkRAgSMgcmyLXjQMKWziNnzACGmoN1H0eox0SeOqYqdWCmk6gKxVfnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wzUNVUk0JC4b6o+TdD7iKxt0XzJPftzCuZXz8WE5LZk=;
	b=2v/o/H7MpPYxFjM7JXmC8Zy8ee8p6kZ9e5U/5U3ufBi8OSnnH1iL3fPPUgqiE/jw+7g4
	 rtFJZLbMD5Og3Ev/cRONcwf/DdmiN86SvGZiPuOG9ozm36GhKW5nY4OS6ykhAMqAsiGk9
	 wM4O4D0/JqwsbC9gCZ8VLMRnARdsb2Rx8+9gTDeB2aHmvR+3r2TYFQ/EKSvVDymY/PLcB
	 o1R8QL2CWViG0s2dqJ2PDhKl4hmzFg0PMdVu6KJe4h9Puwg2qa+mMuaqDyuo2DCVXGqJY
	 bicWmtH0hS3tUryGXevUWmJMjO3vAUom0jgue9W3GC7BFmgLVz+4glvyKfPnWADIRmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=nayOF+nD;
	arc=none smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93678606A686
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 16:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93678606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=nayOF+nD
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-4b190cdc9feso1420604b6e.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 08:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797613105; x=1798217905; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wzUNVUk0JC4b6o+TdD7iKxt0XzJPftzCuZXz8WE5LZk=;
        b=nayOF+nD1S1XSMeEVZ/udeZmDiikHsUrX3GUIaQoOY4pCozZmFTiP08pWqFOr9fuKg
         V0kCJM//E1EiKWKG4/NxjZKafbU0hYt10HbSnk8E0YZFXdvwBeW1yh479P0cWk1w90HF
         lYe73XxN4Qq4LzjjlKEdAIpGWvx+h04yMeE88109Ko+g3AH894qW+U5fUyB/yaeHv0l7
         gvGBIBB429WWmFIRFRG4IEMgwOH5Zym2Js3fApK07pAf5AC4N75uNi538zo5q624klz3
         26AHt8Ee+KLeOftASeYh1Ia70Tb1sKJg2HVr0fHnH3+mq8zNJbHEc3nyJd7T+PsmgqIt
         vMCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613105; x=1798217905;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wzUNVUk0JC4b6o+TdD7iKxt0XzJPftzCuZXz8WE5LZk=;
        b=OXAXl31ANCfpbPyneZAsGJmCx2PGHEp1RonosCBpK8zq6Sqr3UrbGSfDI/zhYr95i7
         oA0Wnn0igCRhYKteTctrVhTgqLQb3dhCt8zH8QK8Q+sXNiD1dG5mXinsX4jwcpPrGbVd
         2m1oBCV1YiHVVIyGGK+j+5pXXiTKbbsOsbvYCj2gDskcX3OBEDBAloBH7xp832byO6dF
         I7Jcj4pDhFZ7QiQc7rABiu2zOQv911h7BgQVTEv8ugfqy6CuDdi5vqXBE7WGJT6tK/aa
         aemRMjlj6hsmY5uB7BgQ1GlU5pXnRuqHatzaNrvvRSekBqcnu2t6u2Kpch2JaWU+8x/n
         Xxyw==
X-Gm-Message-State: AB4q+uERttiWL8iF+c0WTUAHoDxlD7jewsWf2m+m2p8GQTRh9B4jnvQ9
	7/GW7BhIMzJO9MXuy0XSkFz1t8vv2KTV5NuRBBMCHQLoRNwTKTRxZ9zu1EV5Hlgb0l802bd4jXK
	T2kM7IBI=
X-Gm-Gg: AZFdTZfoa/Hj4AheQqM2XgWdd4Mcjg51MJupeKqC6SJhmGz0gN6XRaW523UsYepyr0J
	Bm96qPh1xa7rdv1FaXlAkuZxM6e6hKg0lDKyLrcP2t044s9iGPBrFPDIIbi7sab6gJWZjBiP9K6
	kHLhQKXVxm037+Lg5b9232D1Hqhsp6OU+fpVjnOO0gjfq70T6/7eJsSkwqsDsZA7euVkQQRrNUZ
	qmsqklmUINtGMx+t9uJS6MlF7YXaVXj/nSSBaoVPBO79NVCSbrrzUKzjv9hJ/K66SXnSLozDi5B
	KiKT+e2rzct4BPPbISxdqTtJrXGRPUFlcm9cIbWGB4DtaGPhaV3XHtOpRkFtiojjF+tTd37CAd8
	p/UKPxi0fnEp9WD94u2jFWGkg0GcJTapT57NqrEDBLmbtbuaoq/kTsCJwKKF0EmakqgxqOq7wNi
	MLBD7ffzhM1T4sM+2Eb/Zz3efIPW+62II/PDYPofkZNnnI7uZ6msfn7gQNzU7/LMwXI/W0lEIFf
	RA7rhINg8tkM/JRjkDVXXKYX3R0gY8p/Urb/1dtvVSilrlSxYUNR/JBinQJ9AWRLJ1jJxqBSVJ7
	+ApcLpz8gMFTeO/bTqS+ZgRN5wDpmchgbqlTN5ccngZUAqytrX3aItQWG4MGREa8kKI8P4a42CX
	TOBOvj+7SlOEaDkZ0B59N5zMtqVkR7WqpPKvHqcdAFq6UmOAkRua2ka2G5w==
X-Received: by 2002:a05:6808:3c47:b0:571:c073:74a1 with SMTP id 5614622812f47-5826ec94056mr4469936b6e.6.1797613105625;
        Fri, 18 Dec 2026 08:58:25 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm5889443b6e.13.2026.12.18.08.58.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:58:24 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 1/7] io_uring: validate user-controlled cq.head in io_cqe_cache_refill()
Date: Fri, 18 Dec 2026 16:58:15 +0000
Message-ID: <20261218165821.1683067-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218165821.1683067-1-axboe@kernel.dk>
References: <20261218165821.1683067-1-axboe@kernel.dk>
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

From: Zizhi Wo <wozizhi@huawei.com>

Commit f44d38a31f1802b7222adaea9ee69f9d280f698a upstream.

A fuzzing run reproduced an unkillable io_uring task stuck at ~100% CPU:

[root@fedora io_uring_stress]# ps -ef | grep io_uring
root  1240  1  99 13:36 ?  00:01:35 [io_uring_stress] <defunct>

The task loops inside io_cqring_wait() and never returns to userspace,
and SIGKILL has no effect.

This is caused by the CQ ring exposing rings->cq.head to userspace as
writable, while the authoritative tail lives in kernel-private
ctx->cached_cq_tail. io_cqe_cache_refill() computes free space as an
unsigned subtraction:

    free = ctx->cq_entries - min(tail - head, ctx->cq_entries);

If userspace keeps head within [0, tail], the subtraction is well
defined and min() just acts as a defensive clamp. But if userspace
advances head past tail, (tail - head) wraps to a huge value, free
becomes 0, and io_cqe_cache_refill() fails. The CQE is pushed onto the
overflow list and IO_CHECK_CQ_OVERFLOW_BIT is set.

The wait loop in io_cqring_wait() relies on an invariant: refill() only
fails when the CQ is *physically* full, in which case rings->cq.tail has
been advanced to iowq->cq_tail and io_should_wake() returns true. The
tampered head breaks this: refill() fails while the ring is not full, no
OCQE is copied in, rings->cq.tail never catches up, io_should_wake()
stays false, and io_cqring_wait_schedule() keeps returning early because
IO_CHECK_CQ_OVERFLOW_BIT is still set. The result is a tight retry loop
that never returns to userspace.

Introduce io_cqring_queued() as the single point that converts the
(tail, head) pair into a trustworthy queued count. Since the real
head/tail distance is bounded by cq_entries (far below 2^31), a signed
comparison reliably detects userspace moving head past tail; in that
case treat the queue as empty so callers see the full cache as free and
forward progress is preserved.

Suggested-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Zizhi Wo <wozizhi@huawei.com>
Link: https://patch.msgid.link/20260514021847.4062782-1-wozizhi@huaweicloud.com
[axboe: fixup commit message, kill 'queued' var, and keep it all in
io_uring.c]
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/io_uring.c | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 2a8fb7a43c80..da1e0a241052 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -809,13 +809,27 @@ static struct io_overflow_cqe *io_alloc_ocqe(struct io_ring_ctx *ctx,
 	return ocqe;
 }
 
+/*
+ * Compute queued CQEs for free-space calculation, clamped to cq_entries.
+ */
+static unsigned int io_cqring_queued(struct io_ring_ctx *ctx)
+{
+	struct io_rings *rings = io_get_rings(ctx);
+	int diff;
+
+	diff = (int)(ctx->cached_cq_tail - READ_ONCE(rings->cq.head));
+	if (diff >= 0)
+		return min((unsigned int)diff, ctx->cq_entries);
+	return 0;
+}
+
 /*
  * Fill an empty dummy CQE, in case alignment is off for posting a 32b CQE
  * because the ring is a single 16b entry away from wrapping.
  */
 static bool io_fill_nop_cqe(struct io_ring_ctx *ctx, unsigned int off)
 {
-	if (__io_cqring_events(ctx) < ctx->cq_entries) {
+	if (io_cqring_queued(ctx) < ctx->cq_entries) {
 		struct io_uring_cqe *cqe = &ctx->rings->cqes[off];
 
 		cqe->user_data = 0;
@@ -836,7 +850,7 @@ bool io_cqe_cache_refill(struct io_ring_ctx *ctx, bool overflow, bool cqe32)
 {
 	struct io_rings *rings = ctx->rings;
 	unsigned int off = ctx->cached_cq_tail & (ctx->cq_entries - 1);
-	unsigned int free, queued, len;
+	unsigned int free, len;
 
 	/*
 	 * Posting into the CQ when there are pending overflowed CQEs may break
@@ -863,9 +877,7 @@ bool io_cqe_cache_refill(struct io_ring_ctx *ctx, bool overflow, bool cqe32)
 		off = 0;
 	}
 
-	/* userspace may cheat modifying the tail, be safe and do min */
-	queued = min(__io_cqring_events(ctx), ctx->cq_entries);
-	free = ctx->cq_entries - queued;
+	free = ctx->cq_entries - io_cqring_queued(ctx);
 	/* we need a contiguous range, limit based on the current array offset */
 	len = min(free, ctx->cq_entries - off);
 	if (len < (cqe32 + 1))
-- 
2.55.0

