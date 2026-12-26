Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254938;
	b=v/L5gop6aSevuJ8uu0L0K2IxlMggvO4uxnqCfWQQx9mc0a+JeX+X4oDBWYuOEi46oYvu
	 D5nqkJcOBE6SPqiVdkYA5XHT4zyDO/GxqE5Gh1tskfqx6jOro5u+gSqbY0wp7aOX9fy72
	 ZnJ/ySufoPwKAIpsjBVLlgRJKN1QCyJviVgCZG+K3xagXKWdehh545tZQxpyiAVtuqaTU
	 bOi6AWZ3y5BqCKbwEdSJ+0E4rjr0+fcFSbO7B7IkjGD3WEx4+5TvF5I5XRd2LL+Ztlyiy
	 V3w6svCpds6SC8m8jKwhtVtQYaZP8sXZO1dxclOfvTbtADhQUjTGFwxAoU9CqXlSbOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1cDpWGE8o5PGL90z8x8ei6Bi3lluDZGOiNRHdlOEMdY=;
	b=wa/p//C50vfnmLmY4rDk9+k2ZVJ0deCQlvtDBACj5aTYtGoj4qIrNJPzhytsXjqCnFD2
	 OemQe0I1GiXvuuV3EtK/ocHmBeL4bd+PCSD5XfyVVZ/U5J8FZ+GCBtt8fTQhoh1AFruYN
	 Yl/H/DqVDZIJ4R5Wobu0FKq+ozygbbWZOI+LVCTqkd5WK3HPs60MMb91y9MpkJYXEEMcO
	 ZyspRNGEMsP8hhYb2X3QxIba6cn1XcboTEfaNJEwL2KyHZLzrYNFWCA8RAqhuO1IfG+IO
	 gVJj5iM6HW6fsFZ7/VqNNs4g49mfVDyyJF1DRLjW6bu+YdV6/tazG1ogw7tA5PDdZnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=C30SzxJX;
	arc=none smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67056606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67056606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=C30SzxJX
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-55650fe1f0dso2283220b6e.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254937; x=1798859737; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1cDpWGE8o5PGL90z8x8ei6Bi3lluDZGOiNRHdlOEMdY=;
        b=C30SzxJXSTvsWW6cvl+/sYPybomhj/UFtO1FRt3AZoqTUZ7Ksry0ZegilQyn05ZOg1
         xG0Vf52PFFhyViVrAR+lUQgfRfuhqI/70B+YnzAa6rKn/7/7FMcldSfbPpNS3uTJEne4
         iPfvpDYZ2ePNPZp4+/aL1QCRUPgDOKAQdMdBGAnH2cW0FsVxfnzDsjzpflkvDwj8UyQN
         CQ8PCTtQh4Er1PL0gboeJeK+7hBJ7hXsu93okSj1IBt5TbFp2m6b/kNswXvqpjUjjXq5
         TCzvm3502GmcuvOhl4dM2IRbPf91WMMi8VXbQ8fWFJTOMrCw5qFBzxFop2cdTwRwntPo
         0gyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254937; x=1798859737;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1cDpWGE8o5PGL90z8x8ei6Bi3lluDZGOiNRHdlOEMdY=;
        b=EzJvPTDGzCxEnHhD0VPqj+43iz68JDcxb1j8wGaMkZcl4eHk3qWr0vCtY7JXFv7u/5
         ttQ0qzXe1USgWh+oOf0+M8me+qjPWUuFw14Cz03aDFzxAhpGM9WeC73rVora5udwasPi
         HrZ9tC41/VkBGtIYg+jDZZRKp8hbzNYssc9tAYgIFDG1huT4JHPUyfcKYhanMBtrjDcp
         DuD4zwB3zrMZa1biFLpw5MVv4SyK+pvc65Rqm2qHbGsmWVQNaI7+XW222lSVAKXBONOM
         WgA/mYeXxNPwUU2IrOV2nOwCpakqBud2uFx2oWR4+ouEFsaVclQ9SbaD57vaAUDvcp8I
         x4OA==
X-Gm-Message-State: AB4q+uGIiIX+GMzOYvIS47hqtQSUyb8w9Hn9DVSERgUctOv80K1lqIkN
	/gT/jKXWfi9REHZYued6TIsRbaYqGK4XP8/hXASdhzGkCiyToZ5fjzjUrotP1Nn3SxxDlUFLNlx
	8+SnHk6k=
X-Gm-Gg: AZFdTZeJyhHOkVQXeaz24h59bjpMAmWRBe0+nCGZvBU/mtjRhVZmnXQKt5UVoeAjcP2
	YSknnZUx77ZedtJJDoQfGMpGuve2+Q80BAd6ZtR2vp8PFKj7UaufBFjR3Uv64AzuKdqc5LBmecr
	1T7paY3LzxZTJ4DOO8d2XXXJDMrBgD2j883uhG38KA+ahOP1zCMyTqPcSRLYvmSPzkz5C6wRfzI
	egWfv8yzG0IvrbO7dKGgtzRr4J7yqceN+W0wii435SjBjG0ddfZ8XX+0Who+mUyppI0m6eLAKpq
	AraUOt4dxFJXiefQcSwQUoj5Kcumqxy8YkHN1qLkt6coX+n7bu1LHybJB/J8mWr14Dy4xLtqTA6
	MFoLX4RL63RI1AtthFcoXk+plz5Zen3y/WwedvVD/+xnGDaM6ldS3vGXDf6FGsrBMrIVAtb2iEP
	t6kh9NgCUwrY+4nEUnkkD6P4c5IDYFhPKsyUmm2uOnNwNZCmbHe3NU00TplpEJUUPvkM0Xb6p8O
	ksCW9hDvnsmnElHiuSGnxJwZkk+MhfwJ75ALIqwxTwz4E7G9VqVH4Fh3R3/zkZOKocaL2A2sIKM
	9SHxnuLntsTsTW1LkikBId6Y0NID9auRNcJn7C25svR0zavgVsNZWT2bCqZkOZvmww+GT3kRwRM
	L3GtXzEYRYXh3Vt2lFgkGgokoL5e24jXQ1704PpwrSncr4THHdFzMeQfRkQ==
X-Received: by 2002:a05:6808:2389:b0:586:9258:74e5 with SMTP id 5614622812f47-5899d8b531amr11250276b6e.56.1798254937406;
        Fri, 25 Dec 2026 19:15:37 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-528f7acbbb8sm770588fac.1.2026.12.25.19.15.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:36 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 06/17] io_uring/napi: use ktime_get() to avoid 32-bit overflow in busy polling
Date: Sat, 26 Dec 2026 03:15:08 +0000
Message-ID: <20261226031519.3145372-7-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031519.3145372-1-axboe@kernel.dk>
References: <20261226031519.3145372-1-axboe@kernel.dk>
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
index 46f5854f05ef..fc3b0d5d260e 100644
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
@@ -132,8 +126,7 @@ static inline bool io_napi_busy_loop_timeout(struct io_wait_queue *iowq)
 {
 	if (!iowq->napi_busy_poll_dt)
 		return true;
-	return ktime_after(net_to_ktime(busy_loop_current_time()),
-			   iowq->napi_busy_poll_end);
+	return ktime_after(ktime_get(), iowq->napi_busy_poll_end);
 }
 
 /* Uses an absolute deadline, so the napi loop can be re-entered */
@@ -199,7 +192,7 @@ __io_napi_do_busy_loop(struct io_ring_ctx *ctx,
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

