Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833891;
	b=k5VnZnTXb0isKLQCvSXBdEfiUUV+HlwAzYS/NEzvhtuYB9CCBI7kerVLaDfmKmvamkci
	 rujne5+ZpsozqynoKw4WoQUxQ3b2AP+X0BoQ3N52uRxquMNNaehiQlc+njzlYjMLElY0/
	 HI80Nfl8D14noh2pxzELgumN7igdIQiV99O5W4cVhSI02TKa7Vkh77NI4qVSoe0979dGp
	 NeOTFN4ba14Y0syNQZBYE++6fpZbTiZJ+WzDeSyXJ7oOc0PAjB3VnMXlPRHzKbWkYS+op
	 DSBYduu1wC/d44eLGdYmVqqTd59Nd4vkj228LoyZZAaC5Wt0cZ1sjXUChqSkcQiKh7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S8OHV68EMtLFxHkJP5wfDSqIwUO+2Cb/7ML8qjJOSIE=;
	b=eWaPgv2oXh9rDXOwIGn/37BYnkmybbIHV/L3ma2qW7Nj9hjq1qmMNopGGTuajpzEBjr3
	 JRG4KYMzV4XJhVOLrCyDiJ60CN4wNf+i/b/7sJhZGFM3Ed59JOYKq7D8RWagBeIExIIIK
	 onH8Fy9fIq0tTy2v9dOndbnm6rmZ5BVVBGEs+crZcOKqDXyQA0HV5keDOpuhRTCWxQ/9O
	 tMZyPfFFTXJhO7vQQCdOSphIrKOnLBe1Ll3jeNj1mFbep41pl4i/yTZ+Jyj2i6UrjS4SZ
	 A4NW0MDlDrmVQNRl37ElniZVEbn6Z8yIhQHZ4MIlxfGrbE+INaSevgPVQiS3L9UNm1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=gK1FWGW8;
	arc=none smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D11F606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:04:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D11F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=gK1FWGW8
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-4d7034a99a9so5727896b6e.3
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:04:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833890; x=1799438690; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S8OHV68EMtLFxHkJP5wfDSqIwUO+2Cb/7ML8qjJOSIE=;
        b=gK1FWGW8l++C6O8uEtaEfp5XwK5DRb86S5oGQJHZNTEEJ+8DE5Tv0wxWCCRjfyVm0H
         ZLbQSuYAvRpBFhEhOnBFrNJWlzmJKS1lrDEGIv56VPuAgffKwh+jAWnCDiQ4OtgbLo3q
         iWYlLdT0K73NFChU6xFUu7m49B1Eyk/Wz/iPNqWgUAwxxdKe5Zu6dKtQX3wi3JpaKAvz
         Lx7fJb2y7k9+fipx0IDuw+8PkN05tJ0D4tTp2+zD9YDHnp7Wh70chltFrB/sjsaLGgF8
         cpJdrgLJ5oZwZs1nLvSaMT8XRF0Wt4Z+GzWDs7suU+viPOu0Th6uZLYCybtkF4qG4QXD
         2o0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833890; x=1799438690;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S8OHV68EMtLFxHkJP5wfDSqIwUO+2Cb/7ML8qjJOSIE=;
        b=uOJKhKLnhVYKB6XYvMUInKMtV+9Paoxz9zHyASBqChAuwrJO4kEIH4xSg2GehDBM1H
         P9bbbBYAbWYn0zbceLUA4BUpOFJ0kZ4AVcgl3/EMrmghYwl5c5HnRrJ7HrVzfygTFWS2
         VbCDnA03YOLnsUxygzbHjcf6Eab1bzAXCMvFZHCzVKnAFmRFhQLA2NXstqSQLSikOv8J
         Rnynq0j0hHjty7bwE5sgDkSGbrWeCsPtezCbBgKQw4TU/xS5Y9uMf0VeKUKYjrpMIjY6
         w+R+JF5LszeL5qqWd/49fSqCd88oLG5Zny9LxXXIXR0SosK8JQ8yHapsYRBziYSlOGOk
         XNLw==
X-Gm-Message-State: AB4q+uHkqgPGcuJz3ATdteF/kUhY+LRorhaxISv0ZhRYFF9w7gXlvbcS
	FPHkKw38wVQszWHz0+t4hiAJq01+1c2Aftcxc4l0hnl2QZWYNChLuYYEefBmo4j0KMqFM0UaaOC
	7ZMFW5Vo=
X-Gm-Gg: AZFdTZc9+u84mw5GssSRC+rzZBQ4zMLcUN2CwFO4B2/CP82YWTmabtegZTkZDzV70w8
	D+zP76PFu8dhzunklZBdXIdC2RINsF8OSyvnoyjwYAcBckMXAGe2kCtGp41amvlfJybOQFK+OAR
	LjBXvGuCeBsQlOtfOT0+//E9IC8eXCab1d6mGYy7CdRXaNmrM6KjZGh/S2bMDeKTfi5QxiG/M3N
	vekiHdNAGmCo7b3N4plGoLS5NxWt27yMIRdLEPhHM+x3My3cbk2sBrlgL35CAKZFP5I7NYd5PaW
	sRkZyR1g7Y6L6IpvLvzX18YwcgnMYaHxrTO0lpLOY3cuW/tYLcACAAkaUXlQ19L/RA1XzlHFnwW
	08l0nCNrNR0BME01lNg6BRHFcVtrt10O9YOTB4LgphYx5Usg8o59xSlk+rP0B2TamrQLuhP+ceN
	Nnjw1UyXNOBTMQ0yVpUldxPPzU5ILpES8MOZj1WgzQLQv/9mUIYw2Sm8a9CukLGIVwp7+9JqEoF
	9qr272Fac4RzSZdqpRMDklfF4XwNIhvtoSki8FkGpkVhfhhKpZIzec7m5z2AZyhUzF00YJnKyT7
	0jhvEHCkYJecYDrkvR6/DAuTAraRkBYYiuLD3Cvtzl/D+dSiS822RnbGZ8SHcakS7gL4MbyGIyd
	cGmZI/Qma8jsc8f4JVZ7hDxd8cGjfpR9ud1D4D7houJto0ci1CtYexl0vFQ==
X-Received: by 2002:a05:6808:1201:b0:596:f041:7fc4 with SMTP id 5614622812f47-596f041936dmr9412531b6e.5.1798833890319;
        Fri, 01 Jan 2027 12:04:50 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.04.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:49 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 01/21] io_uring/bpf-ops: serialize bpf_io_unreg() with ring teardown
Date: Fri,  1 Jan 2027 20:04:26 +0000
Message-ID: <20270101200446.2885154-2-axboe@kernel.dk>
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

From: Pavee Zheng <pavee.zheng@gmail.com>

Commit 3ef2b935f9cb583f7d01718962dcb6e136f76335 upstream.

On !PREEMPT_RT, bpf_io_unreg() can race with io_ring_ctx_free() and hit
a use-after-free on ctx->uring_lock during mutex_unlock().

A mutex must remain allocated until mutex_unlock() returns.
bpf_io_unreg() holds no reference on the ring and relies on
io_unregister_bpf_ops() to serialize against teardown, unlocking
ctx->uring_lock while still holding io_bpf_ctrl_mutex. However,
io_unregister_bpf_ops() first takes ctx->uring_lock without
io_bpf_ctrl_mutex and returns early when ctx->bpf_ops is NULL. If
io_unregister_bpf_ops() contends on ctx->uring_lock while bpf_io_unreg()
holds it, it can acquire the lock as soon as __mutex_unlock_slowpath()
clears lock->owner, observe the cleared ctx->bpf_ops, skip
io_bpf_ctrl_mutex, and free ctx before __mutex_unlock_slowpath()
acquires lock->wait_lock:

    bpf_io_unreg()                    io_ring_ctx_free()
    ==============                    ==================
    mutex_lock(io_bpf_ctrl_mutex)
    mutex_lock(ctx->uring_lock)
    io_eject_bpf(ctx)
                                      io_unregister_bpf_ops(ctx)
                                        mutex_lock(ctx->uring_lock)
                                          lock wait_lock
                                          set MUTEX_FLAG_WAITERS
    mutex_unlock(ctx->uring_lock)
      clear owner
                                          __mutex_trylock() succeeds
                                          unlock wait_lock
                                        ctx->bpf_ops is NULL -> return
                                      ...
                                      kfree(ctx)
      lock wait_lock  <-- UAF

Since commit a905ff43362e ("io_uring: free the ring from an RCU work"),
the RCU grace period runs before io_ring_ctx_free() and the final free
is a plain kfree(ctx), matching the original layout when
io_unregister_bpf_ops() was introduced.

Narrow the ctx->uring_lock critical section in io_eject_bpf() to only
clearing ctx->loop_step, remove the ctx->uring_lock guards from
bpf_io_unreg() and io_unregister_bpf_ops(), and clear ctx->bpf_ops last
with smp_store_release() after mutex_unlock(&ctx->uring_lock) has
returned. In io_unregister_bpf_ops(), check ctx->bpf_ops locklessly
with smp_load_acquire() before taking io_bpf_ctrl_mutex. Because
bpf_io_reg() holds a file reference across io_install_bpf() (which
publishes ctx->bpf_ops via WRITE_ONCE()), io_unregister_bpf_ops() cannot
race with registration. When the fast path observes NULL, the
release-acquire pair orders the completed mutex_unlock(&ctx->uring_lock)
in io_eject_bpf() before subsequent ring teardown and kfree(ctx), and
bpf_io_unreg() makes no further accesses to ctx; otherwise,
io_unregister_bpf_ops() serializes through io_bpf_ctrl_mutex.

Fixes: 98f37634b12b ("io_uring/bpf-ops: implement bpf ops registration")
Cc: stable@vger.kernel.org
Suggested-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
Link: https://patch.msgid.link/20261216-patch-fix-vfs2-iouring-bpf-ops-unreg-v2-1-13ef7153bbec@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/bpf-ops.c | 36 ++++++++++++++++++++++--------------
 1 file changed, 22 insertions(+), 14 deletions(-)

diff --git a/io_uring/bpf-ops.c b/io_uring/bpf-ops.c
index 419a515a3a0d..dc20c7b45e66 100644
--- a/io_uring/bpf-ops.c
+++ b/io_uring/bpf-ops.c
@@ -197,7 +197,7 @@ static int io_install_bpf(struct io_ring_ctx *ctx, struct io_uring_bpf_ops *ops,
 
 	ops->priv = ctx;
 	ops->link = link;
-	ctx->bpf_ops = ops;
+	WRITE_ONCE(ctx->bpf_ops, ops);
 	ctx->loop_step = ops->loop_step;
 	return 0;
 }
@@ -227,15 +227,25 @@ static void io_eject_bpf(struct io_ring_ctx *ctx)
 {
 	struct io_uring_bpf_ops *ops = ctx->bpf_ops;
 
+	lockdep_assert_held(&io_bpf_ctrl_mutex);
+
 	if (WARN_ON_ONCE(!ops))
 		return;
 	if (WARN_ON_ONCE(ops->priv != ctx))
 		return;
 
+	scoped_guard(mutex, &ctx->uring_lock)
+		ctx->loop_step = NULL;
+
 	ops->priv = NULL;
 	ops->link = NULL;
-	ctx->bpf_ops = NULL;
-	ctx->loop_step = NULL;
+	/*
+	 * Pairs with smp_load_acquire() in io_unregister_bpf_ops() so that once
+	 * ring teardown observes NULL without taking io_bpf_ctrl_mutex, the
+	 * mutex_unlock(&ctx->uring_lock) above has completed and no further
+	 * accesses to ctx remain.
+	 */
+	smp_store_release(&ctx->bpf_ops, NULL);
 }
 
 static void bpf_io_unreg(void *kdata, struct bpf_link *link)
@@ -248,7 +258,6 @@ static void bpf_io_unreg(void *kdata, struct bpf_link *link)
 		return;
 	ctx = ops->priv;
 	if (ctx) {
-		guard(mutex)(&ctx->uring_lock);
 		if (WARN_ON_ONCE(ctx->bpf_ops != ops))
 			return;
 
@@ -256,20 +265,19 @@ static void bpf_io_unreg(void *kdata, struct bpf_link *link)
 	}
 }
 
+/*
+ * ->bpf_ops is write-protected by io_bpf_ctrl_mutex. Check it locklessly first
+ * to avoid taking the global mutex when no bpf ops are attached; observing NULL
+ * orders the completed mutex_unlock(&ctx->uring_lock) in io_eject_bpf() before
+ * subsequent ring teardown and kfree(ctx).
+ */
 void io_unregister_bpf_ops(struct io_ring_ctx *ctx)
 {
-	/*
-	 * ->bpf_ops is write protected by io_bpf_ctrl_mutex and uring_lock,
-	 * and read protected by either. Try to avoid taking the global lock
-	 * for rings that never had any bpf installed.
-	 */
-	scoped_guard(mutex, &ctx->uring_lock) {
-		if (!ctx->bpf_ops)
-			return;
-	}
+	/* Pairs with smp_store_release() in io_eject_bpf() */
+	if (!smp_load_acquire(&ctx->bpf_ops))
+		return;
 
 	guard(mutex)(&io_bpf_ctrl_mutex);
-	guard(mutex)(&ctx->uring_lock);
 	if (ctx->bpf_ops)
 		io_eject_bpf(ctx);
 }
-- 
2.55.0

