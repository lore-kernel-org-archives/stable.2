Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833910;
	b=PytpVe6yOAzgJ2YfvodWG4pny6Xl8CdcNZI0gNzraAPQiAWhzkpErjWQ4//IDbZsvY3Q
	 oLIFIT6ZF1NCGnb6FqHodu9LzULTejC1Jx1jCKq/KBv13ZYNm0fx8jU54xB2oA+LS1E23
	 QXMH0Qi5yabjsZJYPrxvLy6/Yxwf9V3x+wDdK0iksnVIqVCcnUaUgsYfH6GxXKLOnj/f2
	 3DzK+4kvKFaM3+MO6evt6fMmd8p58cftjFVK8Y1PSi24LNH1SYj+7y26KQZJVTAEqzIZR
	 2cmD7d62IaVujizADs62FHAl+kS4Bpqsan8ADkQv2UnefLEmcPjcrb68ePAMk+KZ2rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qdXPpFNn5zgNoobxXARfOXUAi708MuVo+lVuvh/H8uU=;
	b=P2VEenfeVtJmPmy6ogz3JY3r/o+M8ziVWQ42VJnLzxyZXgDSKIbTB5cQozvtmXMXI4sS
	 FJBJPUxfKWeGvL7uN2bLCI5ILyY16krOG0fpQpwFfQC4ved5HobQqZOSH2nct9zCCqRaH
	 LYsQ87p5tLktTFN3GT5U1VbsCO2bOvrzUemT/yoIBp+rIkamTulMKFD2rnC7c+7xcZ8U8
	 I/nWcx1iGT0Db3nRMgsRokxwG9UHhCQftoOmJgX7ye+zvj6gueCgNmXfuv6vBRSoIE0vd
	 NafwZ7QKxZUcYHNTyseSQbkeW7NlaojPG1Mm7TINJhFn0EwgD66DI1fcTn8d98+MN2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=SUnftw5U;
	arc=none smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73256606A684
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:05:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73256606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=SUnftw5U
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-58b241fef78so4604756b6e.2
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:05:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833909; x=1799438709; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qdXPpFNn5zgNoobxXARfOXUAi708MuVo+lVuvh/H8uU=;
        b=SUnftw5UhdjjebX7cvSjprXLnJHNfr/6M6nMsp0w5rFQCIxnTCkzKQ/khtjiM5mOlD
         TLCCXlN8fvLMj/RhTd5aFcsvONQhEzVWAJKYIy3FJbDgtEtFf98V9fPZjpTSF88WebVq
         d1zHKMRKUxIG3qrJHk5s1nEj9xsHyP4zXh3jPHvHGv5BBykH4FhRhB2ce1bI1O6KgxeG
         XEzXm5OHfEMDBkjHxwVQL+EU7edjddBbuoTKcz/VBcjXecoV3rWyrzQrVfoAiDWehxoS
         ZGOfxJiuPTRrQmDT9OcwXSQKLllixallmPcUgiD+JPWgOp++yQhXHIXWT7REPKwOLKNW
         RCxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833909; x=1799438709;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qdXPpFNn5zgNoobxXARfOXUAi708MuVo+lVuvh/H8uU=;
        b=Ti2Uji4B777VNC74zzFdPBMCvSGT0dvtSeH0uIJULdllBDZJOoWReTm5gTkBW2CUAb
         YUMkel13dd8Sg5gOC5EXAuZdnjV+jQYU4tXWzqQ00ThB2ip8YvFJ+05nPW/NArpGDGCn
         Ad65T35v4dYac/SLTboBvqKSDHGonqvy8tpnUoLjQdCvNE5SreceOwjWPnvvg33Mov6e
         5ErKOvj1ogJh8gimSfCtGHIjXQfQ1IXLbglNjSCV2OEebWqP5uHCQvBJXeQZEZ5dKFYu
         uuQRY37nWUsoW/n7d4kxDityr54wgw6S1IMckG6Iw67UHuQS4fUUmdQa8hR3X5iGNqgJ
         a1vA==
X-Gm-Message-State: AB4q+uGznO4S3PoTzV2/BgZG1MVYYTAkr5U3UqqPV+I/ULZBem+pIfNm
	9HiERI+BFre/zIAhdwQ76dZS7gMUfMAT8XCD3TW9KM7+rjwBt1DnYbra3l1osE1Z9bKMPW0m0nN
	bTd6d8ik=
X-Gm-Gg: AZFdTZeuYMWlXGDS9NzGR3kPkGvNF0ocfmcj4xxYiAWhsXP1m8K1qsnqKa7bxIZdSIi
	pMxk4rjajmk1r9qcbgjY9fOhm/Py4aMXizlGreJIoGTDj3vZ5/S12j5DlIFsZfgu2SHD5JdGIMO
	E4JZ7hhBYDSbXGFKmx/he/AtnOtgo8R2Sa8HrfiDt72prO4OBPBCxrSBjJaJi2T3fY5iQVvM/en
	C9/y5etmLYVSQ8QF7m8JfOgb5GirR8jqvwdsoH3GETkgZsOU6u2Andy1AmiZ71c4NDP0MVzukKa
	OH5OGd1IGZbxnkH433j2KoZW04B2XDTi7Gr6GlLnox3fUErmdqz5EKDTCHIdOyNqWBpDXf6X44p
	g/RqXCzUYGOS78XGkZ4YzfPJuKV5jv6buLwdo4K4C5X7qlIE4u+7E2Bn/+UF+Ty2zvQvmQm3sEw
	XtAcde4/pniUHtFpsxzRS0/9Ic6hfu52dOQb+nvvNpKPUiOyAWLfP3zckuyD+Nsfm877XytGluk
	x0ooI+/QDSfzypWGdx8KxLxMiIguhJFHY9F0Pn6K2ZMuHbaPrgiU7BC/qSZB0gQlMbE/ibEelIT
	wSYGoq2xpKtEc8MZdFGbtjqLta09xIoxL2U44Ll33UOGSFuKhER4AjurRR9Z6DwIBkAOeEIpZsW
	yfJUcN7dWflxwPDdQmbH2N+BjUhnoVdWwt+VFT7PHZJiwKgATdaSeu+v9VA==
X-Received: by 2002:a05:6808:164c:b0:585:1af5:26f4 with SMTP id 5614622812f47-5899d7b3fe5mr31131131b6e.19.1798833909527;
        Fri, 01 Jan 2027 12:05:09 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.05.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:05:08 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 12/21] io_uring/timeout: avoid double list scan in io_timeout_update()
Date: Fri,  1 Jan 2027 20:04:37 +0000
Message-ID: <20270101200446.2885154-13-axboe@kernel.dk>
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

Commit f9572951d50937b191e9652a0dc603f8bcb47212 upstream.

io_timeout_update() first locates the target request via
io_timeout_find(), validates the update flags, and then calls
io_timeout_extract() while still holding ctx->timeout_lock. Since
io_timeout_extract() invokes io_timeout_find() a second time before
cancelling the hrtimer and unlinking the entry, every timeout update
performs two O(N) traversals of the timeout list under the
IRQ-disabled raw spinlock.

Because ctx->timeout_lock is held continuously, cancel the hrtimer
directly on the already located request and move it to the tail with
list_move_tail(). Also defer computing io_kiocb_to_cmd(req, ...) until
after req has been checked for NULL and timer cancellation succeeds.

Verified with custom timeout/update functional tests, a cross-CPU
update/cancel race test exercising -EALREADY, and liburing timeout
regression tests (8/8 passing). In a 4-vCPU KVM VM pinned to CPU 0
(warmup + 11 runs, updating the tail entry among N armed timeouts):

  batch=1:   N=256:   4.64 us ->  2.38 us (-48.6%)
             N=4096: 155.0 us -> 77.3 us  (-50.1%)
  batch=16:  N=256:   3.96 us ->  2.22 us (-43.9%)
             N=1024: 23.3 us  -> 12.0 us  (-48.3%)
             N=4096: 120.2 us -> 67.6 us  (-43.8%)

Signed-off-by: Cao Kai <ck@hitmux.com>
Link: https://patch.msgid.link/20261226130103.486775-2-ck@hitmux.com
Fixes: b088ae34d4da ("io_uring/timeout: no ABS update of multishot timeouts")
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/timeout.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/io_uring/timeout.c b/io_uring/timeout.c
index e9890d81db19..0a2e334541ad 100644
--- a/io_uring/timeout.c
+++ b/io_uring/timeout.c
@@ -502,7 +502,7 @@ static int io_timeout_update(struct io_ring_ctx *ctx, __u64 user_data,
 {
 	struct io_cancel_data cd = { .ctx = ctx, .data = user_data, };
 	struct io_kiocb *req = io_timeout_find(ctx, &cd);
-	struct io_timeout *timeout = io_kiocb_to_cmd(req, struct io_timeout);
+	struct io_timeout *timeout;
 	struct io_timeout_data *data;
 
 	if (!req)
@@ -513,9 +513,10 @@ static int io_timeout_update(struct io_ring_ctx *ctx, __u64 user_data,
 	if ((data->flags & IORING_TIMEOUT_MULTISHOT) && mode == HRTIMER_MODE_ABS)
 		return -EINVAL;
 
-	req = io_timeout_extract(ctx, &cd);
-	if (IS_ERR(req))
-		return PTR_ERR(req);
+	if (hrtimer_try_to_cancel(&data->timer) == -1)
+		return -EALREADY;
+
+	timeout = io_kiocb_to_cmd(req, struct io_timeout);
 	/* for a multishot request this isn't a sequence, keep the repeats */
 	if (!(data->flags & IORING_TIMEOUT_MULTISHOT))
 		timeout->off = 0; /* noseq */
@@ -523,7 +524,7 @@ static int io_timeout_update(struct io_ring_ctx *ctx, __u64 user_data,
 		time = timens_ktime_to_host(io_timeout_get_clock(data), time);
 	data->time = time;
 
-	list_add_tail(&timeout->list, &ctx->timeout_list);
+	list_move_tail(&timeout->list, &ctx->timeout_list);
 	hrtimer_setup(&data->timer, io_timeout_fn, io_timeout_get_clock(data), mode);
 	hrtimer_start(&data->timer, data->time, mode);
 	return 0;
-- 
2.55.0

