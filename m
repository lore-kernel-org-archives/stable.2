Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254984;
	b=HwU+veC2X43hwtob/IS8bZoG1HYJKyuRLmDYZ/s32uGfC0H/VADiR37rXl083rxZW2+c
	 y42FqOVJ1Seketflq+dOXK0Sf2aFuCjoHQev18mtvHEQJMDmxvkJPMcU+5BGnRgqOLQHm
	 sG5XL0Xm5aTclp9LnImpx9nHh8lRBvMBLESU9su2JTLqpzXv507PT1fEojeRkXtofbngQ
	 gQrP5povGng4z4CWFqGRKB0S3bwoWhjoRE6HBjl3H33B0i3avlnH7CAjmb8CK0aSyNf7p
	 QFNWtentcCep2CH0hOnpudvFcyG5UiEO7mkOfoBvYI+hbeIRbgxAZHbhNJwLm6l/mGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JzujoonbnhPq3rxhAFU032ryXn9SMvouVXbpjsn+kzU=;
	b=tl4rur8EWpRrt3Wg5lai1OngxvUjzj5bT4LFg2YcCOYTmw5zo3KSDfa4yqbfx5SkCbIl
	 8belbDQUqCE8VvKMncg4jQG4NzS3RsG1PsIKma1iaVEtkXE2GfDkUgJ71bLng6zY7RNY8
	 KlNNeCENw7mHCBv74dRt3O+KExMVztocnjTIYiR5U0laMppma1vN11nOpgpFq42q2+xDY
	 3C6XtCq1MN7yepKVW+rp/mh5ugmHAc4PkB3Akw/hJnOd1B8zDBmXog+cIYBuS5PILeI5o
	 lYung/45aJFUPop4dOKn758IoeKT2/jBe5dAcoiZoNziW+GwTl/qgFK3z/EvApNxpwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=rfGfoHIt;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 028E3606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:16:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 028E3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=rfGfoHIt
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-86649c36fa0so3551419a34.0
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:16:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254983; x=1798859783; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JzujoonbnhPq3rxhAFU032ryXn9SMvouVXbpjsn+kzU=;
        b=rfGfoHIt2CiEYI8ZhkhwkZ40Dn7nlGoH0Q90K5nlyykn6L3PaBqRblMeHhrFaFQEeX
         S9xH4eLB2knEhiKyYvhHaRAZvmimTCjHyHeKQCFkzoX6Cn5EelSZGqO5V6wQsJ/eOTYX
         CLYwUbBDIKOD3/qIXiK8SSMbgAHCZvXvQYB3+Rwt5i+yz/lH0B0Hk/f+F0vp0rZecUjG
         +sZ61KUpM+Wq5zt/TWdtg6/CZ0Jp1w+UQ1MNwp7IIqCXWfy0yI2ttpWq+VuPSmrf1lrQ
         ZYmJ93iR+UxNs9pm2DMdhD1fcJ2V4RR9a0QgYP0jFCCm+R7PG27h/UqodXPxz1jqQuM1
         p8mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254983; x=1798859783;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JzujoonbnhPq3rxhAFU032ryXn9SMvouVXbpjsn+kzU=;
        b=Bc4ZskHkHPEOxt8eva92nUL8vj3ORriz6GBSeSdnz9hBMJaTSzwI38FHhRCKpBrB0W
         2wvasj4oeKw60tvu2+2RLrqy3tVWQwrFuoOfAQaInnQpQyWmX5f2E/7mdh6ZyAiIEU2n
         ic1obd+oo1I/qXUbOAZt0VOCDXOxeaR6XuwoO8wi2aeP7Tg1FM9CbjBGpqZk5x5328aj
         11hW9YzVmNUPvUttTbL3eCmA36+vZNk1ZPXdB6UCkhFWQUsz0vkQdIuZ/pCFbG/cSrzE
         nnsgL3MfskiK65Ukm0gYcLzyDSwE53bbuDLyt1GNctJc46sBojQRCbgbYeaMIhPJmPl7
         oWPw==
X-Gm-Message-State: AB4q+uHwsHkB50pan0rkamE1xYxoCircekZGXp57sxoNIgNdGafyrXn2
	sYeYphr11vHJaJauSgrHhmrFXOtSN1CWubB4qdDCnfCIFhoExF3vdSo1rDS1cfSMH7/jxAJLnuc
	DO3HQUlU=
X-Gm-Gg: AZFdTZcC4Bir8LWtv1GS6P3Qhgf1I1FYqhAj1tZea5C8S7ADxmgLO/iysqoEl4J7tAQ
	FY+UqiQxglzelkyLXa0BY3eg1oX4KP5ordPhzR71nzCU6c42VJr/5e9nJ0p8nwdylEuv08jNEcm
	WHy50xYt4KzwoXz6n25IZE8XlTg7vsIU7mNKKgZ1h5vZKlwNzxKErAspdOaTVjsAlPqRvRz2FYD
	sQYKSDlcHEcPrCCdfS2E638UPQzob+wS6ywHAW6HLkTtd/O9W/2/VlcdXnS9KLVv1lHgMEwBJiH
	6Xi1HAaUyXhxHpu32lVZm8rI0F64dxHp9/53S30QC5v1CX9vbqCobrXKvj7z2eCCkZ0VcRoaHMQ
	i9v+T/3NG9qXJnklE7HpZ7RTTycw9j/8O1RDd0TJe/LinJTjKw7L66VgAQeuS5MDi6zL9q+Z4vK
	ESlEraksvIYJ9bZz+qdwhlRwhs0MfY7CkinWgXvM1JBpZCRMKKrrPspx0R6ef213RmhwB+NFT+f
	FU3NxfTlnv2hOh5gOZXKl2LSEmkAtnJhzdzJ4VX/SRN48i7OpgNGuOMP0aZBEx5zumfgzIQE3rL
	cDyFfh/fTYofYex764eYoqkxhgnwca8RnjtI3fQOhAAsJct7N8XE5b9xyJzzjYDJEWk8gTfC8sl
	yn2h+OXc7UGVVJ8D1WXOAgjx28w26AWbhhUtwO9d0Yot+ZrmEvjcjI0U6Jw==
X-Received: by 2002:a05:6830:6e82:b0:866:5d15:3fe8 with SMTP id 46e09a7af769-8667b50c6eamr8790646a34.26.1798254983072;
        Fri, 25 Dec 2026 19:16:23 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm18859627a34.10.2026.12.25.19.16.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:22 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 07/13] io_uring/napi: use ktime_get() to avoid 32-bit overflow in busy polling
Date: Sat, 26 Dec 2026 03:16:03 +0000
Message-ID: <20261226031609.3146085-8-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031609.3146085-1-axboe@kernel.dk>
References: <20261226031609.3146085-1-axboe@kernel.dk>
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
index ade35aff6375..79a5f55a096a 100644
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
 int __io_napi_add_id(struct io_ring_ctx *ctx, unsigned int napi_id)
 {
 	struct hlist_head *hash_list;
@@ -111,8 +105,7 @@ static inline bool io_napi_busy_loop_timeout(struct io_wait_queue *iowq)
 {
 	if (!iowq->napi_busy_poll_dt)
 		return true;
-	return ktime_after(net_to_ktime(busy_loop_current_time()),
-			   iowq->napi_busy_poll_end);
+	return ktime_after(ktime_get(), iowq->napi_busy_poll_end);
 }
 
 /* Uses an absolute deadline, so the napi loop can be re-entered */
@@ -152,7 +145,7 @@ static bool __io_napi_do_busy_loop(struct io_ring_ctx *ctx,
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

