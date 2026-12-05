Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512400;
	b=rvD++RWcwti+SOQ2tjquqKspaz2V7D5pCnlWLDpaQhR1zexCbUMFX7PhlokzdCY9/gvl
	 13GsWCLIqmp7Z/s5l/LfUA1Tt7lTDpUWE2qfsPZ6eaT+l8eEhj13acKpuhoBVxQVK9NTP
	 8EeH2slPI5F8CTzt5+9pvHa6QAvWeOaRmegG/QgZPSvD8KhyXQgShKmW70I6KIZNITGnw
	 rCpXt0lr0zksGjQLQA+E7EpPn8BEZb4Yn4F3u+Uw/C8QOK38B2t5n8KtrnHmAzEfR7hTS
	 bTj+83dwhyFkLXpbElW3aVRjIFQK5Oc78275828CSuF+OCj7TOaBfWy9sUEoOUvRk0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sd/SZO9yIEIVsS3m1iVhEZ198IKSIDBwGTscvuFtJTI=;
	b=R48vGCcKK3DC8hcSzIgL9biw5Wi4eAHgiIYu9bElbm5p/ygRGu0vpjWVrhzW1Pn9xTNb
	 gkaEJYl/gIw/Lgo00r+usWEjW/YTSGh84+ccZbqi3BcY8y+usRY5rtli/Tu/qaJg47NQR
	 yhX9wdULXPRPsIEI0t0DB0pIZ5MSIokH4iB/4LEI5/iA1wN9B7UBaKAm46fH9+vxhNcO3
	 /WTxipPlvQrYejsSzzwNMVtd2wQ/y8ms3mcjoiCPrEE7CU7gIm+TV6ay7sRNYyO2MDZHB
	 l/WDThFV/KUlubIUoLNayhyCpV9EWDMAvIU2kmJXOkEBEYTfWhL7MhkBZZ8ObEMJj/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=h2FZVzaf;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44191606A330
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 23:13:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44191606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=h2FZVzaf
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-862bb0a189aso848663a34.1
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 15:13:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512399; x=1797117199; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sd/SZO9yIEIVsS3m1iVhEZ198IKSIDBwGTscvuFtJTI=;
        b=h2FZVzaf8bQCO0ySS3eEUTtv3HnznD5LFWZRSXoOE/AKs169Z9D1KOrSTnFKDJwqaQ
         hXkp5n/H+2NRoR9zkZYHFMAD4WfDUzF/WQEhVv6zW/YCapzXHKud1EJqbK8AXcI0lOBc
         78PLCpgzaAYZ5k+2OGZheK0JUe0VnFpmaeJz83MwD/1A2pDRSTFrNlp0TURJbIqGYlbW
         6fA8BQr3IF5rGk6hh5ipM0S43ErCyIPZSAaLrHYWreiZ4Hf4xPRkb6k0ibFZLR9kvLM3
         2nFrzwNmKqmvxhaXU8gjKd11nSI+1vnw4tLoySrul2tDuuYy+8HDwKqqrvw5CVbCkhEg
         LHQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512399; x=1797117199;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sd/SZO9yIEIVsS3m1iVhEZ198IKSIDBwGTscvuFtJTI=;
        b=aIYklU8WtIBk8kV9UyeJdrJv3vPj2LCw9Z7poRnX64UREySVrSI/BvVb4VdQ7RbYHH
         MnZxbY+mj/AirO2mLhhHAz0+iLFnKPQX8bJKlo1swpsf1IlgkFxv/g6rk5XhRcMZesc3
         hOMuiugT0/5jQu/XcUeJkvvKdDGZfLF55ZV1ePgKmTrPi9Dkuesa7Z3us7gYNoYUKdub
         7IwTjPbEkCO0/D9Yn/DNJSm/c2q/fPUQIyog+eP2LzZ1CdyzuRs8COLvvDXFgd2XBqpx
         thE+hagQynYmZc0t5jIqQa6rk85JKr79vsz3kigQZU6/DT/XyQQ86V4QmzRBDi5HtWvu
         OFsw==
X-Gm-Message-State: APuU4Z+etBovNvszrU98wP1fCivlkxLtbvJbqRu9hQF4XsmqUBJd1lVP
	YfmuhJn+Lz83zOQS4CnR26LwgbOLMODqn5BQxugSbg7LT/q2NTVA1l+j05xmC2wMLf66nSiH/1r
	i9bLNDVg=
X-Gm-Gg: AZFdTZeDInOks7OqeNw6w3BJvQFWrgC/fO9NkUOufu+97hPZoTIfP//Y/FYs/B/POth
	eBQv/V7Dl9tyx8z3NGshHTmgcbJ4q/KzTE0G4kypmbVh2AkdlKZEe3rL5pnY1hpd+MqxTHhXKW+
	rHdEcNoqw+DzpYw8uSWROOxDGxk+a+BLKLenSpA5Z5a0JLwoGjWaObWCGLMpagNolhEZSsxf+Z9
	2bsbJWqFNT3O+Jk8TV4z/GqwQizHnYKtrLntOxShqTJ7xVO9lnB08phdeQU2iY84YylqZxWj9JX
	ISTX9xircBWsSlz1O8/1MNc3BWL8IIYs2jYHi/Nllhj8t+6L48vGVv6hCalJ2NtH6yQQwVhaW1K
	pu2IclJaUwXwjU75KyhpCBeP4vtN1oVEllBvgwFTLpju8XMkTMvkYD0/dXme0y/kXg91WA8pr3f
	hOWxB/B6sI94lZnkzaCH93BFAY+oAtNdeI05V4B00MyMAP/KV2LpbJZ88DZKLr8BwBEl2D4fSRr
	GwMJDb6UeLeH/4iZw4aPjO0CnsjFkhafknhut4xa/bAkV3mUtiqjRya+aAwgBvrrD/Pc7LE6wrV
	22nweqAZhx5694quq/NALZRjkswEhV7pUnIwPEzFy9EEzGDbbwwUwVEB5hes5tj4WWNPuBb+f10
	gqzp/TymfRpV7RIdJcGmfajoNRcNJLilYDS4k
X-Received: by 2002:a05:6830:4125:b0:862:b109:249d with SMTP id 46e09a7af769-863f8a2f7ffmr6426496a34.31.1796512399217;
        Sat, 05 Dec 2026 15:13:19 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331ff6sm6269737a34.22.2026.12.05.15.13.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:13:18 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 06/15] io_uring/timeout: hold timeout_lock for the link splice
Date: Sat,  5 Dec 2026 23:12:56 +0000
Message-ID: <20261205231305.4158103-7-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231305.4158103-1-axboe@kernel.dk>
References: <20261205231305.4158103-1-axboe@kernel.dk>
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

From: Chris Mason <mason@kernel.org>

Commit 40162f8314a98948e0791b580024bbc899d2ee81 upstream.

The exit of a single thread that races with the close of its
IORING_SETUP_DEFER_TASKRUN ring can cause a use-after-free of a linked
timeout that has fired.

io-wq calls its match function under raw spinlocks, so there
io_match_task_safe() walks the link chain without ->uring_lock. It holds
->timeout_lock, which is enough only if a linked timeout leaves the
chain under that lock. But io_req_task_link_timeout() does the splice
under ->uring_lock alone. Once the ring is closed, the closing task runs
that task_work, and with a drain active the flush frees the request:

    io_match_task_safe()          io_cancel_local_task_work()
    ====================          ===========================
    lock ->timeout_lock
    io_match_linked()
      req = head->link
                                  lock ->uring_lock
                                  io_req_task_link_timeout()
                                    prev->link = req->link
                                    io_req_task_complete()
                                  io_submit_flush_completions()
                                    io_free_batch_list()
                                    io_queue_deferred()
                                      __io_req_caches_free()
      req = req->link

The fix used here is to hold ->timeout_lock as well for the splice,
which stays in task_work and under ->uring_lock.

Fixes: 49ae66eb8c27 ("io_uring: defer linked-timeout chain splice out of hrtimer context")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/timeout.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/io_uring/timeout.c b/io_uring/timeout.c
index b46a50b39517..cdc41634c324 100644
--- a/io_uring/timeout.c
+++ b/io_uring/timeout.c
@@ -392,11 +392,14 @@ static void io_req_task_link_timeout(struct io_tw_req tw_req, io_tw_token_t tw)
 	if (prev) {
 		/*
 		 * splice the linked timeout out of prev's chain if the regular
-		 * completion path didn't already do it.
+		 * completion path didn't already do it. io-wq cancellation
+		 * walks the chain with only ->timeout_lock held.
 		 */
+		raw_spin_lock_irq(&req->ctx->timeout_lock);
 		if (prev->link == req)
 			prev->link = req->link;
 		req->link = NULL;
+		raw_spin_unlock_irq(&req->ctx->timeout_lock);
 
 		if (!tw.cancel) {
 			struct io_cancel_data cd = {
-- 
2.55.0

