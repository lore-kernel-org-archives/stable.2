Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833855;
	b=4xj4i6DjDgTgipF8gZkurhoV6l8+7O6RPAI/uDuWB0Ar65CCIx+dXyJDWsOMGOTVZIOh
	 BhrlX7HKWBsP4E+vV4STJxCJ1vIiKnSkjsVf31pTfo7WPsXIJoezrd0cL1Ad51ZYDt/WX
	 rUETuKYylg0xxi5gZnfW11yVkWqxMozu9aPJydM7UqrnbgAVd7lNM5CxA6B+dyl+ESKm2
	 tw9bpdZ3yVbhKFIfshM3m/32RBd2TAbBV0VY/ETs8n6ktqS9dN19VFOFC8zIY2EnSh8qL
	 Haf6DnqbPY4qUtgGDNiSzOdX3Wkf1iqzYp3NVTHNe37HNyqGSwlkcrveW1yT3S4ohwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S8OHV68EMtLFxHkJP5wfDSqIwUO+2Cb/7ML8qjJOSIE=;
	b=HJfcsXX7pkkCre3HzAo+7BAc15VMr+qjmPkJ703KLJ2xV1CdAC9frm7Io8oB1CEOUsTE
	 sy4et2DFZdbpS4scYeSv5txnP8+R6wArWepGTjmOjkFhJH+vGfS5TGLa+KZMrkGkZsrcW
	 yALkH/sOJJcy3esEZ5/W8woI7dO30+ZHEF1k/L3jhNkPZSNdP0sEo/F1yCSxwGPHzd8mc
	 xbRAjw9qep5Skcu5ynfb4TSda/amOTI8/rxsyYElSImrYSiqzKywUba60YzJcvHqw+rzl
	 lTxpWsKzF8G0uy1chAku3Ivw5KvhQs70mpN5ns6vcWYo6k8SDgBZEWTvzmt8Zru0YXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="gQXj/jbo";
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F37B606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:04:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F37B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=gQXj/jbo
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-86667bee4d4so5120877a34.2
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:04:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833854; x=1799438654; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S8OHV68EMtLFxHkJP5wfDSqIwUO+2Cb/7ML8qjJOSIE=;
        b=gQXj/jboMtiB+7iIWxQSCGYukT7/OyhaXYfDUa0//btEBXYw0yONiD6hkr0oqYtz9v
         dkyQx4J812TpZoOCsKuv8GrXHS28D53XQOxOLu3lP+jaTcoIgUwfLOjiE8JLDcymPZtb
         fdaAhIxM9/9dbOwWn9w8KPGT4VWYPKCMAc/Xu+VTuaLR/w8Yzc78ez3+Dpjta4qtd3X5
         /aTljfgpUX/cEmGCpThB4ROJcfpeDboTq6hofrgCcrfk2sAzJXBJYRkYmVFWTeK7u7NM
         tGgR0bg1oXNZVMW+H23PGPWPIslrh3Y5BZ9dV1fNyCh0iqzXjOoPV3haoR/aD/davemW
         Gfig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833854; x=1799438654;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S8OHV68EMtLFxHkJP5wfDSqIwUO+2Cb/7ML8qjJOSIE=;
        b=rjdsSQbZKbTDFRi2agCDxuh2dTcfYFws3tQnoUFrqnyAKnAXohBscqZQUZ0weQc2+s
         V6gfFZgXhdzE0HQh/5tK5ab52Ht8fli6O4ssHyX7uGkXz/L1E1CN5bWxh+mX7V4HW8Wv
         pqCXuLDI7Er9K/5RrQFh0LT+JvTVD8dS4KEvqr7KsX5YZdGI0KgUCpm8p04UnaiL1z3b
         stlflBYu8c39ygGoMrGkj1z6LR+kyI4yP5aNEefCg+rSEJMnXgAZ+0pNat2Kh4DBddOc
         n9p1FQgd8p/EXu3s2GY9KWL5XDj4r+FCto9/ASI6j9TARvopqbiPXgAOQ2sIZn+SQLw4
         OkHw==
X-Gm-Message-State: AB4q+uEPYYHAKiqarIy/bG4w+DfK8afGElu9EYU4b45oeacysXJasNuy
	oId+Av6bgv4if2EjszHgGZDaChpiid6NHA1FXtySv8Owaxk4SagZK0LALyicNkciPnv9lQ8TnJN
	Mmz6G5pM=
X-Gm-Gg: AZFdTZd1ZgNxn7CWQRtqjGr0p0UHoyD+NcAmy9ELFSBcejPqrIJj4ZVOtD/Ig4KJRI+
	N4bGkmIZf7GGqoGqpTxpVG16yk/rMbtbQF7mmFfw8sutMmZGkIQE7+5KBcUR6Khs9o7Zkycp/sN
	AdBukyJEfcRkm8U2j0xRmIehVTiTFm8KYhJK2hG3sZffGaPj+6/OCG/idKguaitj8Ddaq4DX5Ek
	D7h5em3l1iRuF/1J3EMVBE1rpv4N7X7MuaEoaSajK/BKS83MOhRPiWBh80jIKFoveBEMwaWWk1/
	uf5GbgaiVTm7zbcOdlzvl8YChbcRhfKDbi7HrJ9WNBAjKe22VnyAWiWCWXwF05TUZz0htlRRNvQ
	u7ZbQseBvrsIobVz3zkXKEcE2HA1ZMy3fUD9Jv1fUGbZjjNnLPxn+v3EA0+KaX5DqXjfZf96bE+
	TiTPQBRtZoJcg1+cN7erSaT3Tv/hVUv0QWdFXPgUCUG4nXVO3vzF0nZDmB9ylrvORXmStVRhFCv
	Di9959lH7yc2rMQT2xlD7BmFgk56NXebypICrXUwdTqLOduU6HP4KTk6ugXKrZzVItQ8hqplVHx
	Hxbj2bUftLWtpUpvAyg0kHEZo8SFXZLgQlSp9tHFgSUJQD+dcBywqqH990OJFUrt9KV/sNhW0GI
	Xt+o8mKdjGmRrXSUXXl0qLbg8me48Zh74EivZTmxa54pLtGCvAyfvJTKDXw==
X-Received: by 2002:a05:6820:16a9:b0:71b:817f:8731 with SMTP id 006d021491bc7-73ac6b4c2b4mr23769932eaf.67.1798833854218;
        Fri, 01 Jan 2027 12:04:14 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm35251263a34.18.2027.01.01.12.04.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:13 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 01/18] io_uring/bpf-ops: serialize bpf_io_unreg() with ring teardown
Date: Fri,  1 Jan 2027 20:03:53 +0000
Message-ID: <20270101200410.2880912-2-axboe@kernel.dk>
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

