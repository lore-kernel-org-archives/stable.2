Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256573;
	b=omODkKG6XSSZ+YSgm4SMuXCfwQZOowebljkYuopcUQo/r2psM4D9ynb1869So52bgY01
	 SbUDL0HDs/IenYvzGib5cXklkEtP5EWVjfGPx5EH111q3r/6ZURmvmsAuLNheGtp5Y4Gc
	 gJvgODNC56OmkppWOYLoyng/XEiCfFYRNie56OkFKNm6sFAZWNpdAM3QlUXF5/GBLooT+
	 MPwFbdMee5yoaNVXl01GeHpGd6oAdwxfS2cAi3kp7P5YPXYIT59ShCwpMsShtmEx2nRNO
	 5mLzjPewByxnE+rwnpLbN2siuSkg1xztrP6U6JoBfI8ylc4/iQaXmQYJO6JaY3qiipw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Bc3uylX7AX0vEUgaCC4t/ypmuiB6pw0fLi5zGdtLJlE=;
	b=xTOUHm3pBtQ50p1ffk14AE2qyqfzEWuoFakDAigIABZTY76VXOTZlio5QAQBIHI/e2zP
	 BvqvUOvYMcZK7bs+qa/7rj2uQvyoyVqDUR+Ms7Wlz5CvTjfHD9IHryBEDw3+IgWoHWfmK
	 va2SNYsUC62/Ei+DAc/ntPBkGE6rD6OZfB446soB1V31IlU/h3nX8wY7ngVYSvyjXpy22
	 KX6XwrPq0XRIyb/U7HIa5bNrx88n7BAFTaxwFY6kp6RsfAT2Wpg13XsBnqgcOktV0FoOQ
	 n98artw5O7RACnZkPfO2EzRjgsJfxh+CfVu2ETT2RtK9YSghjqJXmEaPcGA2CtPy5jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=vyENa8AH;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D50606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94D50606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=vyENa8AH
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-8665653f0b6so2674976a34.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:42:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256571; x=1798861371; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bc3uylX7AX0vEUgaCC4t/ypmuiB6pw0fLi5zGdtLJlE=;
        b=vyENa8AHPpC3GcuBvSZV+z8du+qjQBkOxqUxKTlOYkh98Gm50tLT0uM+MqnmS3H/H8
         7MbuvROf6GFx63zpmFSmfRFzzGERlUBAecBatMPrKrbttqtwN5royCYkyOoswlP3Roaz
         cg0d/2SlxPCRJfa3bvRFIS9lBzG9vJNsaanbRQy/Fh6x8Z4NYGJAMtJAcrApMMZGWBz3
         NJQb1mJ8qb4VXnbIqBO1flkqEzi9M6rqjOt0Vt/6CfKGmmlQg1ugpSpZ10Fl/ADowJSd
         KT4CQ+0otgMI+yOQ406y2T6Uk6zS31JzYYi7ApvPqKkXcbaU1zdzKT2imc9M6NViVP/6
         Ce8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256571; x=1798861371;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bc3uylX7AX0vEUgaCC4t/ypmuiB6pw0fLi5zGdtLJlE=;
        b=Dzhkhdy4CQO4iAatabTkQ5UxXO+JaEp96h/naREFlIRWqpN+0cKM5SjhibIGogXObi
         OfpWedu48ZrgEtOa9yqkoM7Er38V76POL2q8EYXwcO9QGxjPbvds14QyQ2fpZDFo3rQx
         fLVEVR7xccO6BLxobfq4zggj7d/XpfkXFB+h46YRwt+h753awFj0reR77HIeD8F8YGCQ
         EeeXlCzWhc6P/uj45KpD9PJo1v1DfJniRXzg4g8DoZUWMoZjapgpFBRAU8SNApO0YwiI
         rKUbLApBAPBCsGrA+hZ7w6YwYMdfmwQKOAG8AJ3vhPbMDuk1txnQjv2Z961M6ToMZcZt
         D+IA==
X-Gm-Message-State: AB4q+uGyViQDTGAhlJhtujPORdbzJ5rMDLECmstazyxecKZyhAeVydDo
	bM0faQ2ThA5k8cSLJBKRQmRVh0+GDaMjuU48zyBsco6wHAgYcCDBYaNNlvdPEKuHu6TyhGSdB6d
	J249LMCY=
X-Gm-Gg: AZFdTZdYI93rUvtjbjd8RQcMCUcx4mCxN+ePAO+GhE53kcHoPkd7U6lVpYmsZ/ARLN/
	gbWXlQdh+SiDJ7wl4KPIlYWS7+qpkkejdGXYo+rXNw6ifzNZk75hDkQMdgVfseQ4bYv4pHaHUJE
	a5ZqCo3G8R3Bza2RPaVntjIl38iOXzrU9k5vQvv3nlm9UlA/4ovEaw2Rwgr/UY3lGoPYVLsj8Ky
	FPjebe3UtkaFJzfsOMFLtMx1/VnIv8V8UpLgIPmIgfBXgcIjJhUrQ3K7GyMj0Fyj+3TdeQ/K6d2
	B+XnNnk7VomrwMq+IhVKRwZBq7RrNigAgiY1NS8jQOEzu6jTIT9D28v8VzZ8ZCMAVymPdREsLIe
	Wpm219iFDHgqyL4eXeegf3RZKQhcTTP+KVy/1C5cNEwv43M3JvxsFitzZDfKtNiG2nKiV/4TSqQ
	aMkWsOciZbWs2CKOjQXL8OIIXMZ2o6/WvkyAZyA38kKZ/rntu65v0Js+zDBQdJPJOD450jM+kYS
	1nlqurFJhMb81JpmHgUHdo0HWCknlFEQIov2QHuBsmd1y6und1PSFVh/pRdjxVrSjLyWINLOdST
	YIzSHRZuW60p5DB7aRv2XBEgXvMuCa/sDW+oFch2HDwm8sET+kvS2rv2oJTjEeb3AwmjPMCQZtE
	A/6VPAhNPO66xwRkaaP/oYc0fMa4gNG3F1a2ub6GxH/P+uu0LNHWkec00ww==
X-Received: by 2002:a05:6830:410c:b0:829:2af1:a07d with SMTP id 46e09a7af769-86683fedc12mr12779585a34.5.1798256571607;
        Fri, 25 Dec 2026 19:42:51 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.42.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:42:50 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 09/24] io_uring/napi: use ktime_get() to avoid 32-bit overflow in busy polling
Date: Sat, 26 Dec 2026 03:42:16 +0000
Message-ID: <20261226034232.3326424-10-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226034232.3326424-1-axboe@kernel.dk>
References: <20261226034232.3326424-1-axboe@kernel.dk>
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

From: Jingyi Sun <1045704958@qq.com>

Commit 2428ce5997072fa7161ca4176c4d87dee1dc7cdf upstream.

In io_uring/napi.c, net_to_ktime() converts the unsigned long value
returned by busy_loop_current_time() back into a ktime_t via:

    return ns_to_ktime(t << 10);

On 32-bit architectures, unsigned long is 32 bits wide, so `t << 10`
truncates the top 10 bits of `t` and wraps back to 0 every 2^32 ns
(~4.29 seconds). Meanwhile, io_napi_blocking_busy_loop() computes the
absolute 64-bit deadline:

    iowq->napi_busy_poll_end = ktime_add(now, iowq->napi_busy_poll_dt);

Because ktime_t is 64-bit, whenever `now + napi_busy_poll_dt` crosses
the 2^32 ns boundary, `napi_busy_poll_end` exceeds 0xfffffc00 while
net_to_ktime(busy_loop_current_time()) can never exceed 0xfffffc00.
As a result, io_napi_busy_loop_timeout() permanently returns false,
causing io_napi_blocking_busy_loop() to spin indefinitely inside its
RCU read-side critical section until a signal or work arrives.

Even with a 64-bit cast `(u64)t << 10`, busy_loop_current_time() itself
truncates to 32-bit unsigned long and would still wrap every ~73 minutes
on 32-bit kernels. Since net_to_ktime() is now only called on
busy_loop_current_time() (which derives from ktime_get_ns()), remove
net_to_ktime() and call ktime_get() directly.

Verified on QEMU ARM32 (multi_v7): across the 4.29s boundary
(t_before=0x3fff00 -> now=4294705152 ns, dt=200000 ns,
end=4294905152 ns), net_to_ktime(0x400100) wrapped to 262144 ns with
ktime_after() == 0; with ktime_get(), io_napi_busy_loop_timeout()
reliably expires past 4.29s and matches ARM64.

Fixes: 342b2e395d5f ("io_uring/napi: use ktime in busy polling")
Cc: stable@vger.kernel.org
Signed-off-by: Jingyi Sun <1045704958@qq.com>
Link: https://patch.msgid.link/tencent_7E0A0621177867B4CA1680D37BF741DDE607@qq.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/napi.c | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/io_uring/napi.c b/io_uring/napi.c
index 0724c608777d..0d6877a4d924 100644
--- a/io_uring/napi.c
+++ b/io_uring/napi.c
@@ -32,12 +32,6 @@ static struct io_napi_entry *io_napi_hash_find(struct hlist_head *hash_list,
 	return NULL;
 }
 
-static inline ktime_t net_to_ktime(unsigned long t)
-{
-	/* napi approximating usecs, reverse busy_loop_current_time */
-	return ns_to_ktime(t << 10);
-}
-
 int __io_napi_add_id(struct io_ring_ctx *ctx, unsigned int napi_id,
 		     unsigned int mode)
 {
@@ -132,8 +126,7 @@ static inline bool io_napi_busy_loop_timeout(struct io_wait_queue *iowq)
 {
 	if (!iowq->napi_busy_poll_dt)
 		return true;
-	return ktime_after(net_to_ktime(busy_loop_current_time()),
-			   iowq->napi_busy_poll_end);
+	return ktime_after(ktime_get(), iowq->napi_busy_poll_end);
 }
 
 /* Uses an absolute deadline, so the napi loop can be re-entered */
@@ -204,7 +197,7 @@ __io_napi_do_busy_loop(struct io_ring_ctx *ctx,
 static void io_napi_blocking_busy_loop(struct io_ring_ctx *ctx,
 				       struct io_wait_queue *iowq)
 {
-	ktime_t now = net_to_ktime(busy_loop_current_time());
+	ktime_t now = ktime_get();
 	bool (*loop_end)(void *, unsigned long) = NULL;
 	void *loop_end_arg = NULL;
 	bool is_stale = false;
-- 
2.55.0

