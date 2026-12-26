Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254941;
	b=C6tDk6A+bTNPfqIFutr08BQrF8635WjbgOVvegM5nVVjcDJWNoAzIPolxuZnmB+e5Gxn
	 N2jftd+SPaUWTisFs5YHE1Zeuvxc7EqFIBidqDhmi2yQBnF7F8ddj60kF/0SNzkTyB7OB
	 KzMzaUJzzG6Ljxic5xQa+LAYpTnWFYvqsFcyGDi5oVdHK1QzhphSxVcK8GY2+JmZi78ip
	 5gE0SVZDCeGqwNaUEZ+HFNYHmAacyCfJ55sNYWelDgTrI5q2TGkVLdgKJ60GcVInZHc2r
	 GtSGrqJcp8Cgwedg3cZGXK8U+DECgrbJ7HhZtapbCVbg2xFTPqp+SCMMxL+IVHgxB8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nn0No0OO0jNUMv9iQbP8MvyNAhvSMWy11XNFYl625To=;
	b=sMLD2E+ugFcGuzCFe1j/ldzhKCOcI5//LUh0STwmpUfyggOk6nEAFFCcUFAPpcXLg1+v
	 Pp7bkDHMyUQI1J2DMX/Me9pUHEGkM5GtT8P6IUv0CzXeGwfgNRBIn1vK3a0IYPcG7D2ct
	 pLKBFqiijIGeMOpCZyJwAtPALsD8WRNMJoDuae9oF/G1vriI88o52tJUX6+r045cfmqUa
	 wnIEyEfPC3R9yxnaT9ZnJ0ks7KVdrELj5LVpmx/VNie5zMioAiyIulWCJE8+XDka+iKEc
	 eVaAeSxqLvX+k9bhnrUosMy0NYr3QPeeg18Jt7gd/xqX2sBuGRylOUOli//Hds5xr5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=rqor+Ai+;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3AB4606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:15:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3AB4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=rqor+Ai+
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-86579a5c818so2653161a34.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:15:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254940; x=1798859740; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nn0No0OO0jNUMv9iQbP8MvyNAhvSMWy11XNFYl625To=;
        b=rqor+Ai+mnRAhJ3cBZCZh0ELYzm69FxBJyXF5OQMek3r4SddjntrrBdp45a7Se7+z1
         Bbh/GSnCCwju8HSdwOJ4vF/OJG02G3TosDlg3HcjUkbpLDGnRV/3PF3Bm8cP6CiRrj1q
         1F6vO0Zi4iNJ29Bf5/HAlfc+l0yA/hy39zkJlgeRhKUS73JTQTbRs/q8ZmiMpqjYkc2j
         qnjtE33+0IFMUiRuBoycpDJyMrgmeZZH1gRKt1+2qNQCaHuDFno12WmTWj9dgUP8HBBp
         FSpRnAnNdzVpBDLcVHeo330C/YvwZkAOVATldCioM1oIHqTJvtz8HZsWQYVWBJKxSO8c
         NFEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254940; x=1798859740;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nn0No0OO0jNUMv9iQbP8MvyNAhvSMWy11XNFYl625To=;
        b=pWyBc+EzcWMvqK+3HO2oA9s6k5j5yJNaPjd0mAcIQzQbR+/pcMUc326fc2L82bk6Gi
         mROtMu3cTvZbFrvz+vSAcl8vDcqEUhqvLEnYIcdhiQrnD7ZuByx65wS40+k36sWKoE18
         DT8CQVifp+EnwKDje/IuAZLAucuCxKc4shiX2xgGOg1rt3jXKe0b2imtnR5a84C4lqPI
         dIlq0LYq8UEoaQbn58h7AUMl1Uw577+jXz/t19FVTuHPJjVjnnDikl7/F2qk96XsCj96
         FZ9uV5dURrpBTyYxEcjdDlpKYLOHuuLOLyslNfnLtFZo5TARqeRLHc4nxpcS/DE8XzQp
         0Fag==
X-Gm-Message-State: AB4q+uH0eWOfYlYnd0wzWV4wT+1PaSG3mc1JcUNVLmpQICI+TrhOQK9q
	AAgSRRwORu3CZMMg4/MUOGu9cWFbWLPgEMaazagO7kAetMaogdf5w343hCZuH3S+pYVXPW20kYp
	AIYuKbWo=
X-Gm-Gg: AZFdTZfeiNQQyVLRW+2Ze6nNcB7/H+PFZAlEvLKLnGGBOhUqPqBvnI9lNTD3341M34h
	LzNHH0Aq8/tja9wpU11Uv4myk88+nmvMllIzU8tx3j76Go9Gi6gjfOfBhaYQCXeZw1ub97EzxV1
	vhNEmCmm8zxQkCoIxR89UcqWPYV9HQY/OJxz9sA25v6YIKhPywRnxMTThZt98Q5AdtRjQEORQjB
	RnQlHuup2AlNOT4eTmf2jE98cJYCzl3BYeYVcZ+gR1ZV4kVvQz+4UCPmQXiAXq8M2JqQ0jisnLa
	urdZB8+n3GBaxzm6QqUd1MQEGGuTx2xpUL4XOTQeCuF7Z5WdwG6ka3Zk+rkmZ7gReVQyWUzWh6q
	Qyjexa1OQgY0L4xd9Swj9YzXshhJXmYuGS+cybL9p8KAZGJNVQVKPETfDJHk7ZRh/ODqES64VsA
	krgMxVyZ7fKepfe3+ens2mBum+w3B29uZiAr94H1tV9r6hC1YoJ9WOtLI5ZyrTMWvQrBybHGSQy
	eC1IhaGoX0SDdoZDNU61w8SBEHT4R75L1Nyf+RyGp1k+ifMgnzUF2awHmEohna4ypYEqdmRPWTi
	sxnHXu7x6dGcjkH8J1jLtSwvfVBIgqV7Ji8JdmOdpGmbj1RkOac3U2kf8yPNSF6i0vIcUXE7NE4
	JBNqGOfy70uhMdvi0q7CL83w4Og/C5ylITghX7hDo59v6AmNKwUVq4s/zp2B0iKPXNMlvORY3sD
	hNpyA=
X-Received: by 2002:a05:6808:1909:b0:572:e8bb:4f51 with SMTP id 5614622812f47-589a3973342mr12626123b6e.56.1798254939730;
        Fri, 25 Dec 2026 19:15:39 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-528f7acbbb8sm770588fac.1.2026.12.25.19.15.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:38 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 07/17] io_uring: avoid 32-bit overflow of min_wait_usec in io_get_ext_arg()
Date: Sat, 26 Dec 2026 03:15:09 +0000
Message-ID: <20261226031519.3145372-8-axboe@kernel.dk>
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
index b7877d43d027..55e9c5eb9791 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -3400,7 +3400,7 @@ static int io_get_ext_arg(struct io_ring_ctx *ctx, unsigned flags,
 
 		if (w->flags & ~IORING_REG_WAIT_TS)
 			return -EINVAL;
-		ext_arg->min_time = READ_ONCE(w->min_wait_usec) * NSEC_PER_USEC;
+		ext_arg->min_time = us_to_ktime(READ_ONCE(w->min_wait_usec));
 		ext_arg->sig = u64_to_user_ptr(READ_ONCE(w->sigmask));
 		ext_arg->argsz = READ_ONCE(w->sigmask_sz);
 		if (w->flags & IORING_REG_WAIT_TS) {
@@ -3429,7 +3429,7 @@ static int io_get_ext_arg(struct io_ring_ctx *ctx, unsigned flags,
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

