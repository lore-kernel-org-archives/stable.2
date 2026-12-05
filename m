Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512296;
	b=XAIOXNZLMOuQW826jJS0GwxnunuBXpUr7uBzAx2kvQEDFFHH4N8Tldaxt//s0AmT8ocr
	 OX0OO/7NJRWSiZ2b8HzY29/VQQungTq6T2RHjUXvXosh/RUl8ZpmtCuZhw1PDhYmwabEn
	 awJw4tycc9PwllZgr3ia0jeHFEHbWWvg663mwOypY18bI4NCc2hcfDyEwruKY/uvuIcid
	 Qzf9Mc7mQk6UfohRUJCJLbUMyvkuaDmAGJshHFqPW81u3jx62lvRQuFWsuthFJGrKFP1k
	 jIMValzrRo/E39T+4afXpns9oD5DlGqZYbAzJv5zNC9PJKdaG5eeK9tdbISpNZ6bxbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nStBgBYr+mAssPIZoGpXmXE1YzU83MXHtn2gF0PDzCE=;
	b=mYWELYkpaPk8mWv5oDnErOHGHlDe/mqVJybq7RG3Jc51rmY5yLRmCrgGxpWz6x5Lsu+n
	 rBwhhZytO9o1vHHDKg77mGkPCQa7/vVh8smJVimMXvQKER4KPOBWY7U/hJHTBRtj+eBu2
	 ALvuoNuzGWekS4W13Q/CPC/XoOx+c5KOsCMZcEyL7VZSC6YXglCPXEBP9Tqu77j9poHdA
	 1iArn3mqV+QrmEPjKbgEVN+swHDyfyuZLdxSbI43sQIM7MZ7mj5xSy7uZSKsILLs5Ql36
	 F2WiBL1kU9d/M8bUiE8dXhcuTgNA2ccnuHTJ8H0n2SWXILrPaNpCyaj6Q06ASEpV1zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Cjkt5Lp6;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 746D1606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 23:11:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 746D1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Cjkt5Lp6
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-862a19300b7so748157a34.2
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 15:11:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512294; x=1797117094; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nStBgBYr+mAssPIZoGpXmXE1YzU83MXHtn2gF0PDzCE=;
        b=Cjkt5Lp6LHtFtsTkxq8BCGrUqWXjbl2DWA+rG4Hq7mN7Q5d40Z/zRkXsLe7Sxgdbt5
         /WNDGv8giIvgobQRg6qPFdtgPnjQotlh3RW09YsFTIjn9WzFfbeteSrZrQJW2mE1mNN8
         olUHpH2y+wkD2cOKRY23kR2XOB0E/zOIOCu8pIU5YuRubBcN44o6Jq48Hz80oiHiwW3W
         rLTEqg9rKfcLCaglpkGcaK8a99nVKzheAd07DNyy2kI24KUSAuPtUSYJ4m3WeTNJ7MH/
         zj8jt4GlF8dmUMvdgtZT19X0rKmttQKnx4+LIGDtH9yLzrTum20heq6Qsaosm1itixUK
         GJAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512294; x=1797117094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nStBgBYr+mAssPIZoGpXmXE1YzU83MXHtn2gF0PDzCE=;
        b=LANz9xgh6nCkoSa8inUd5zfW0BK2hX7J/HfpG9kv63GaF2wLOEYBBs88pjkY9bBX5R
         1vl1YYTX3X5dRCBT5ud3reHk8XIGmQffgXvbUSfL4L3P7eE8mPpoJEyRMbuBXzbOG6Dd
         l8ONgdj7qej6FcYpW5Ev9HI2seSqTBp7G8o4tynqKRyyWMfHHeVfZbKaSthwdA+f7IYC
         ej4J6YfhcWlxpetiQbriV/oealenKprZuIhzx158p+h/a+KmjTH3a3SDCn5EJnZdB36l
         3rMQx26SUT5j10E93iKeH4sAEEvrCDXVlJ50kh1M4z8mzOkyTQXYe6erIWmGzooBvfI1
         tnFQ==
X-Gm-Message-State: APuU4Z8bqRbdvQxMUOao2f1U4D4yFb2KkMRtkuS7Fi9fxkA2JTMYbTzs
	meQLhE0DIwqx5wp3jiN0txd9rcN5i1m2xk5whnQH9pD4UYbsXS/z+Iy/R1FZNCg+FIlmMNULT+T
	aPsRm90k=
X-Gm-Gg: AZFdTZchACPpeyuWokkl1IrojLjkiubxdjGFJR8UUga2XQUeLkA6+WP6m3kwGMRCQxk
	9sD/yQUZTaSlTmR8F9hxJGOfjF4in0jYY6swpsQADvVgerSJzB0HiXlS+JrdSV3PC4cACIycdHE
	X3EDd4hJcM6wsIJYR4n6RjzRgvGXsdjfqmqRw0jDeY0omJFEXwEUQS1GEPTp14sE/amsjuwNMF8
	76jK2k7ZMbXu4uDJ8JbjIpMVNPw2+qvyJ2iqV9fAMBPl/ehgdowPbsVv15IFePmiodTEbGCY/TI
	XEhGrqZHJvuu88i7cmm7ZNyAqXJArzQ2W28YRBQZcArZojhuClJxcYhfChzz5bDCe/T2K8MoTVk
	TV7gZ0gloPoD/H63cpnh9baFNxm2jAdhoVgF4vDMaXJPX4x8/LbFio3qfw7tpzT9e3QQuZSx1FO
	UM7IHEmg75PdNhYYDM4F8KBnb2uFnX931UOAdTgYo9CNIVGpknljBERON+UdM4slAXnaA7Ti007
	mNoklc/KpKavvdbVfsN9KmH2KuszsPfQfLlbOucZ1rWL3MinqEHwAacaoTYBOtheGRXXFBpUhvn
	+9DoEifAeb2Rah2TJ9o9ZvabG+dmZybsv6ZTLjiJZnhTeInLsj0G/JV468GmEVR7KQuhddBspUm
	tZvq5HYEN6ztAM5/3KxbHHFfVajr/7cZI5wXq+lQln52LrSlf/dlyRj5ihA==
X-Received: by 2002:a05:6808:124e:b0:4f5:7723:4c9c with SMTP id 5614622812f47-57f207134b3mr5663821b6e.30.1796512294449;
        Sat, 05 Dec 2026 15:11:34 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f65febbsm4163964b6e.6.2026.12.05.15.11.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:11:33 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 13/15] io_uring_poll: kill the no longer necessary barrier after poll_wait()
Date: Sat,  5 Dec 2026 23:11:05 +0000
Message-ID: <20261205231107.4023506-14-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231107.4023506-1-axboe@kernel.dk>
References: <20261205231107.4023506-1-axboe@kernel.dk>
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

From: Oleg Nesterov <oleg@redhat.com>

Commit 4e15fa8305deecdf20233558ed9f7a8a62b708fd upstream.

Now that poll_wait() provides a full barrier we can remove smp_rmb() from
io_uring_poll().

In fact I don't think smp_rmb() was correct, it can't serialize LOADs and
STOREs.

Signed-off-by: Oleg Nesterov <oleg@redhat.com>
Link: https://lore.kernel.org/r/20250107162730.GA18940@redhat.com
Signed-off-by: Christian Brauner <brauner@kernel.org>
---
 io_uring/io_uring.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 98cba5672475..0ad03f222bf5 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -2912,13 +2912,12 @@ static __poll_t io_uring_poll(struct file *file, poll_table *wait)
 
 	if (unlikely(!ctx->poll_activated))
 		io_activate_pollwq(ctx);
-
-	poll_wait(file, &ctx->poll_wq, wait);
 	/*
-	 * synchronizes with barrier from wq_has_sleeper call in
-	 * io_commit_cqring
+	 * provides mb() which pairs with barrier from wq_has_sleeper
+	 * call in io_commit_cqring
 	 */
-	smp_rmb();
+	poll_wait(file, &ctx->poll_wq, wait);
+
 	if (!io_sqring_full(ctx))
 		mask |= EPOLLOUT | EPOLLWRNORM;
 
-- 
2.55.0

