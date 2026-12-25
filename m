Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798168899;
	b=OJMW4xf/fNlrb0WGUtWx2UDqYBzo2U963PuqkrggmxrI7LlDiuN2MZsQiOVOoKZPog8u
	 qQRA7DgYoM8RqyFV+mUAJUVUseVcSs/XHM1gcRRS2vHvTOp/MPL67PHd5QURj/l+whBWs
	 tuFw/rWTBQoKK3o6d5/v5gQvYg4p9AYrwRKL92J157RNjTqcjpkyup7fqUW+6xhafMIsN
	 TEy8akjQQBqyrm369kLum5AJVEZ+jEznfk5wUEappbH2oQ9PSpa6Axfup4IlOVMFL2n8R
	 GZTSctbEJz9gISmTTuv+btrXBM+AVhnRALS5PTvTlRJJDKd4bB4x0j8Di/aLB/SDUkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798168899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zYUfwFvKQ+P6ro2GNqfSKbtBl9ZtX3PEhaQxXw0fNw0=;
	b=wRCa2fkKTbFSwH6T/NsaB24wQzPOhINkzRXghchkXXPojLZXu3FBMyhQJyQ1JDQJqdjB
	 966Y2pTJLaDGh+E4UMUzQEZlOJ4d1lrSnhYJIZECaV9neGhMWbUqqNFnl7myURuhfsTft
	 2rG6Q/Nw5qmrLxFUzqaaXAC/gx7MyhQZ2u+TmMBVTji29iaJ1ymKNK3dVrFbnh2WphEeF
	 y5tYkpoR2oDcVtWayXXmUXi0OITc9BApPQLtCtvG+Ue+gkPYjtSAv/vLfVO47xNgdRGCc
	 1rG5ldTTca/tRz0po6HE5D7nLRmAkoHauXScqOBF9u0MRvJuR61FMA8SHESpTO9cajg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=furiosa.ai;
	spf=none smtp.mailfrom=furiosa.ai;
	dkim=pass header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=KUQpVYjk;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA228606A321
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 03:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA228606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=KUQpVYjk
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38af265f23cso6658272eec.1
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 19:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1798168898; x=1798773698; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zYUfwFvKQ+P6ro2GNqfSKbtBl9ZtX3PEhaQxXw0fNw0=;
        b=KUQpVYjkDOwJtcXP0ndmkGayD7yNHSgSljwsBKngEkHg4qOJbaVGu9Sh326rl26KA2
         daogmohGGlpRrWerFgYcXgDpKEwgvMc6TA8Pz+O568KOCnheg/J1h5COhpqi7TCPbgkn
         gDypbFesXNM/U18yzPB+Ki+Lz/35h7X5iZ3kY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798168898; x=1798773698;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zYUfwFvKQ+P6ro2GNqfSKbtBl9ZtX3PEhaQxXw0fNw0=;
        b=c1ijkf35TBWUOaqrYJLuKKqIcPXXhfEoKOcE4/YftKj/yHZukzGZOsEjApIhaKyqKP
         bCJ/J15uskY7AmHIzNOF2Ilt2QkBq0m2riIKwdEKIsYVzLgmRfcSro+CP6opNPUSp1BE
         5hbC5mHISDAcdVdH/w1rTadipHiVifxt8nh82vmSnUhsGZFPeMW1ueE3zTCrbyAS28fd
         eTgT7XtC3AkCAYWE+SDVA75eF2FxCmPsvgaoSSQvZVWzVlM11CmBJvv3QGZvn3CoQLNF
         JbR99ww/pdWXnfwPs4uePDXBjRzkIfwH6ncFILeHDybfWFAYlBwplDMVyKBi0bEddklt
         PgOQ==
X-Forwarded-Encrypted: i=1; AL+hErEXUPnN//er3qeQtZ8izAd7jL4HTGU+sLqc4AgU0D8VbhGw0xuYdqrCle0Avz5nUg24QnG+ZyE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcKoqz8xYIL7sst6IMNN+5ooBMBuKu3bJc5UDkrzPix3qSXjNq
	OF1vagjLKn1fXVDNGF/mkcggb3DUKexZKSoEY+qZgQqIrDRBDoQq+4WMcPD+bYgx/kc=
X-Gm-Gg: AZFdTZcJKOGzv+uGtXheTGqC38YdAQWsiDk9oj1qp3TVkFveOOYeg3zimO7+WYGJAfT
	y+EcDJ+SIMAHgTktSa06C7KpWdQeiwawIbpT5h1tkh9AQd3N+PuYUepn6kIc2Zp1BMHVQ6+KiJv
	+6KlvTyvOx1L2XrE6TrwTllIvQSYiPbCcZJnMzI1rL8TFkW95tZX6YKUvWyb8JioMBFIhyW+xjj
	NS9JQs1SCInq4CDZBmBHOViYMQWaouulCYjxqzl3TponkyLY/qMCtjxPSRSddVdLM82iuzALl0E
	XR0/GuKBEu24zXiI+jr1mFAk4Gp1ZP8KdBXR0ZZ0G1VKz3VuXXViM8ezARw90BrPDjJ/npirkHr
	Y0KIrZWgYHlfQq29+QVO54T216cmvxfPK1knknRShmEfYLO5y1EGgDvk3em8d61Yu5r4gjF2Fcr
	nusa7uWk+U8/haJCL4S8YswhvXNbFO0pDF6VHA9hIp5+XBRjkgfsZJ60oTsnWD6XE/pWRkd+QrV
	g9T6CTOhWlHSyt5EcMx+k45Ngtq5Z0gLwc5q92KOGL28Pbk8PoKH54mYObkVNOrvkKB2X1Ff4zd
	gxfkKKywXaIPPIWCWAIdxE/6RUXy6GLxFdrNq63+2NzV3PPSpU6zFGacvt7zJewKJSkNgQhucF1
	I/iXrli1BVxp+cFdzRBUTwzEr/shJO9LQiuTodcsc9bZKrtKZgzUDu5N381PWTcgfWJiD
X-Received: by 2002:a05:7300:2306:b0:36e:aa5c:7851 with SMTP id 5a478bee46e88-38b27837dc3mr16431981eec.27.1798168897795;
        Thu, 24 Dec 2026 19:21:37 -0800 (PST)
Received: from smc-tnrt2-11.nest.netbird.furiosa.in ([221.149.27.193])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm58156275eec.19.2026.12.24.19.21.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 19:21:37 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Jens Axboe <axboe@kernel.dk>
Cc: Hui Peng <benquike@gmail.com>,
	io-uring@vger.kernel.org,
	Sidong Yang <sidong.yang@furiosa.ai>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] io_uring: don't get stuck on a 32b CQE in a 2 entry CQE_MIXED ring
Date: Fri, 25 Dec 2026 12:21:30 +0900
Message-ID: <20261225032131.1539912-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.43.0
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

A 32b CQE doesn't fit in the last entry of a CQE_MIXED ring, a dummy CQE
is posted there first. Since commit 4f3c75125533 ("io_uring: check for
room before posting the dummy skip CQE") that is only done if 3 entries
are free, one for the dummy CQE and two for the 32b CQE.

A ring can have just 2 CQ entries, which is what setting up a CQE_MIXED
ring with a single SQ entry gives. If a 32b CQE is posted when the tail is
at the second entry, the check fails no matter how much the application
reaps. The CQE goes to the overflow list and is never flushed. As pending
overflows force later CQEs to overflow too, no completion is ever posted
to that ring again.

Cap the number of entries needed at the size of the ring. With 2 entries,
the dummy CQE is posted once the ring is empty, and the 32b CQE follows
from the overflow list after the application has reaped that. Larger rings
are not affected.

Fixes: 4f3c75125533 ("io_uring: check for room before posting the dummy skip CQE")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Sidong Yang <sidong.yang@furiosa.ai>
---
 io_uring/io_uring.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index ce264b385b2a..d1e2c149ad53 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -804,8 +804,13 @@ bool io_cqe_cache_refill(struct io_ring_ctx *ctx, bool overflow, bool cqe32)
 	 */
 	if (cqe32 && (ctx->flags & IORING_SETUP_CQE_MIXED) &&
 	    off + 1 == ctx->cq_entries) {
-		/* one for the dummy CQE, two for the 32b CQE itself */
-		if (ctx->cq_entries - io_cqring_queued(ctx) < 3)
+		/*
+		 * One for the dummy CQE, two for the 32b CQE itself. A ring
+		 * with only two entries never has that many, it has to post
+		 * the dummy CQE first and get to the 32b CQE later.
+		 */
+		if (ctx->cq_entries - io_cqring_queued(ctx) <
+		    min(3U, ctx->cq_entries))
 			return false;
 		if (!io_fill_nop_cqe(ctx, off))
 			return false;

base-commit: e7b9098db8b18fb4371855c8917f11a6a042a2d6
-- 
2.43.0

