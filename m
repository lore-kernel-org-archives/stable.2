Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256577;
	b=eoVq/lYs1RDNebZS0C+Ia7smEDyUMvIolXXFzfT/wjPqsizR1g4hFPORsn6YImsV/jvR
	 dc9wXsQdiX4/PBRPv4wb6W2RNo7yBKCxsYkakl+0JxOXpV5xd17UC5wsKfR2ffDtPriOj
	 F6EREn1BYg2ubn+HmgUtqjgLEk7h44cax9ZtWV39xPK1+L0BnF4wOceqKPbWcpOTufvFT
	 LWIDC6/9dQ1R/QXcuhy7npsvu2HZm+U7sNfhR1Q0UZg9IOc8SE+Sk/biBeO7iVIv6eINk
	 u4u6qh9VHhCPCQLtstvAxhoGgZ5Qp9tWAJwGJ1l+6j6k3XwXV1xZ5fst8klpXpvdlcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rlfhy3RGIslePyeZAQx99ERCJCldgQy7fxSHGPnjCYc=;
	b=FJiwkKb+9WqYYOcSifcBl4kUNNRsbAl0zUXua7/3Ijk63rp0UhXoor1n8FOtcbiocUsV
	 81e4aK250gaNTYkYX688osS5Z/1WkyYt715rBNkRxb8sScj3EPOnyJ+BFfXmRRbzHAvTi
	 nGL3DrdY9MqeqX7d661wGKZL3FyW5uKaRKFBbfPDqIMq6LAfajqDkrv7sjFqwH7iHDj+J
	 mVO8xtqHPW9Q6uEgTW+xZzKMZuI7aJ+CJ+IuhpXKFubG86Nf4O7B5UI6CJzGHciTGFWc5
	 S5eZhHz55O6SsIOkRgdiVhKvLpIDEiTxOllyDtS96UKtuoXBveHYh1MyRhAhinNvB5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=gY1yG33t;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09819606A32E
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:42:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09819606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=gY1yG33t
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-8665b74fb4fso2330417a34.3
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:42:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256576; x=1798861376; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rlfhy3RGIslePyeZAQx99ERCJCldgQy7fxSHGPnjCYc=;
        b=gY1yG33tFG+3uy+0WKyUwp7gbEUdSurfpVe6ih17um11SgixwFOGgTCboYQVurGqOd
         A79NIZmDx7hYKyPwk1Itt5/AWZ6ylVBosKyE9Fc4bsldJt/6X8TwXYzVjIMymP31lOHa
         C208HdkIE+8tNerp9pclKv9it2+hhBGohU+b6lIGKiKAdJsWz2v38c8zGeRjyn8hmID/
         BWLfbaz1ZAvP1V5h2WCAofPOVovE2uqpWVCQISa403fL/zV3R3w+NL6/ZyTiVOe3sbTR
         07RMMo6m1iaRoujh+OQiak4zXg0U96f1gytVsqgJc5E63CoxZyrb6E4xtlURlQWjvJll
         jazA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256576; x=1798861376;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rlfhy3RGIslePyeZAQx99ERCJCldgQy7fxSHGPnjCYc=;
        b=ID0IneFldcWJQsv/oqBo0z/8MeBdRkMH80CTcWST7xW8yZakn3iIu8oGZWtigyNWQo
         JEYuD8dvWNzcy8QyVxFphIiwHJszpGn2tMFj/GqVgGr2hrc1amMbrQvosbi6F/3fy7mJ
         MllL0jFIKdBcu98482pGsVYghUtHBMyFHwV8h/kzMDqgQwOYLK6cBOjscgsgxyE2h9ZX
         91CWkRtDa9ZW7ir7yJKhWn7qgWmGbRs0Re4y17L8IgKQhg0KyyEXKAl9dzruUG4YTod8
         ZIFUoRRHqQRRC07w7xCzQHKpmJWk4xZ2NHyL1YthnCYEljIdiN7BwkKmko2p6HTPSun3
         /vqw==
X-Gm-Message-State: AB4q+uFlKxGQf/kG1mJUp42iM4CbGFhfTddqPLXCHQM2hk+2N9pk70iV
	9YdFqvLB0+lxcdsMdXgWiSmfc5u6V2NHfL4pAKEXtQqB2b3QQQ9aLyMaI4eEt3aM9HpNp1rBjHG
	DjTwdZsA=
X-Gm-Gg: AZFdTZfuCbCK2j84YpGapbpVRcq3GFyPfsgC9fRTacpT/uh6eYpsq43U0DCs4/k9qC7
	1w8ad7kteEzozOBn/fPgUtxC9h/TZArYJnmXgHjboqJ1eC0oVoGn31mIYJ1Stb0dQab3t7RTUYC
	CZ5kpep7dTNAuUHjb8rcdi+8zv1xQMf0zyF2CjMIZOWrSIozBjG+Kp1ZJfmxk51d6NEDwG3RkyU
	mGzGZcazDfVJE8e4DNIoPWSorJ6yJ4jP+9abJK6BD5tkAoIUylHfySnMPUPJW4JDQcitA4rIfvz
	Ps46DigR9HbGdvsbOU49fas9DkgRrkEq/2CQ73ssrQ2iYKbZGMEbOgcW4aTnoCn7do24dVzr/G+
	V6xS0j5MfOkMRd7XihDsJp3aLBKRHKYBGtc8IR3mhrdYZQR2QGjLaw3bvgX01j1e2gZp39WyK28
	58q3jpDgfpA6//gaUQ6otf2uMJr8SShTghyJxDSc9TWweGQ3INuSlWbRvfGicbD8Lqn2NveXGEW
	CxPipGxCVbT81Z11dTFThBL6QQz3FxxxdPvlLiPiuYxJ50wMd+VTNTCdJkIN05Dunhl+U9QAObJ
	VLnzhEBWA42r8jxIgeGmPnxDWpcMe6JG9U5qn9Wjc6p8sPYPA04eZIpdR7nM/MkYDkhhgofVc9m
	q4SOnGNmGVUiR/dJ/WNxa+1q6NvA6EKSX0SzcQDCXH2BVfNGUMO8A1VJFaQ0VQX2o5r4JrCFjVs
	d6714=
X-Received: by 2002:a05:6830:2683:b0:866:5c14:ab2c with SMTP id 46e09a7af769-86684038a78mr11724139a34.20.1798256576060;
        Fri, 25 Dec 2026 19:42:56 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.42.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:42:54 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 11/24] io_uring: avoid 32-bit overflow of min_wait_usec in io_get_ext_arg()
Date: Sat, 26 Dec 2026 03:42:18 +0000
Message-ID: <20261226034232.3326424-12-axboe@kernel.dk>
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

Commit ffec39621f40c5a13e94e504f80e515ed4ada6f2 upstream.

In io_get_ext_arg(), min_wait_usec is a __u32 value supplied from user
space and NSEC_PER_USEC is 1000L.  On 32-bit architectures where long is
32 bits, multiplying min_wait_usec by NSEC_PER_USEC is evaluated in
32-bit arithmetic before widening to ktime_t (s64).

For any min_wait_usec >= 4294968 (~4.295 seconds), the product silently
wraps modulo 2^32.  For example, passing min_wait_usec = 4295000 with
ts = NULL on an unmodified 32-bit ARM kernel wraps min_time to 32704 ns
and causes io_uring_enter() to return -ETIME after ~1 ms instead of
waiting ~4295 ms (verified on QEMU arm vs arm64: 1 ms vs 4298 ms).

Use us_to_ktime(), which widens the microsecond argument to u64 before
multiplying by NSEC_PER_USEC, in both the registered-wait and normal
ext_arg paths.

Cc: stable@vger.kernel.org
Fixes: 7ed9e09e2d13 ("io_uring: wire up min batch wake timeout")
Fixes: aa00f67adc2c ("io_uring: add support for fixed wait regions")
Signed-off-by: Jingyi Sun <1045704958@qq.com>
Reviewed-by: Li Zetao <lizetao1@huawei.com>
Link: https://patch.msgid.link/tencent_7BF8BA57151B424BF0CC689D2D57A7E7EE08@qq.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/io_uring.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index e04c8690157a..a51d5eedfb0c 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -2766,7 +2766,7 @@ static int io_get_ext_arg(struct io_ring_ctx *ctx, unsigned flags,
 
 		if (w->flags & ~IORING_REG_WAIT_TS)
 			return -EINVAL;
-		ext_arg->min_time = READ_ONCE(w->min_wait_usec) * NSEC_PER_USEC;
+		ext_arg->min_time = us_to_ktime(READ_ONCE(w->min_wait_usec));
 		ext_arg->sig = u64_to_user_ptr(READ_ONCE(w->sigmask));
 		ext_arg->argsz = READ_ONCE(w->sigmask_sz);
 		if (w->flags & IORING_REG_WAIT_TS) {
@@ -2795,7 +2795,7 @@ static int io_get_ext_arg(struct io_ring_ctx *ctx, unsigned flags,
 	if (copy_from_user(&arg, uarg, sizeof(arg)))
 		return -EFAULT;
 #endif
-	ext_arg->min_time = arg.min_wait_usec * NSEC_PER_USEC;
+	ext_arg->min_time = us_to_ktime(arg.min_wait_usec);
 	ext_arg->sig = u64_to_user_ptr(arg.sigmask);
 	ext_arg->argsz = arg.sigmask_sz;
 	if (arg.ts) {
-- 
2.55.0

