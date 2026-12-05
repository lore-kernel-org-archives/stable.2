Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512338;
	b=vMhnQqg7GF6usJFIlsFd6IJfFnOTq++MGjHr43aOkWuUJ+NmVaUVyy4/PZT2mjUK9giG
	 +dmquJd7d7y/cH5ZTN7zok6aCdIvzTAmN+DljORMIwzXjtPlsDPggS0lUoDr8g9BGl6e0
	 QTp1xSNzDVYq8YVABniK5hj75r7jH/VAX+jggwKZjUAcYRk1ck2vHwPd0VHwvXk6J5zwg
	 3foxiQbcYksXHJu2od9Ns2gq1zetKwfGeK4ak93zJZ4Prb27M6kV4JtxH8+UX/q9vNxvV
	 2p8zZOOL4thPb4Fuhg7TK627Mfg5y+wcHVAUrztjhUikMkN9PBq/YA25B8LKW/Gndug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YiKLP89FdWc64KV6n3MCUmlkDquPAVFDpYcoCZ7dMyk=;
	b=bfgP37vFSZB4x2K/not1tdGG85UDS263jD5xM4Tutfg2hut0oferIhEbYrzCA17lzJy/
	 5p4CX9Kc6RtfNsULY98H9Iv5p8NGtb5g9MWYbJT5+79yB/K//IP48laAE2fJr+cFLXpPA
	 r0hctPJU7oWODJeD/YTYFoV1VE50c88RbtK52EfCnNjjGThTq41RRU1bWKGpq48Bs6bvC
	 JEOwZuz6RaFsoUy1r9pcvSz04kK8LxuY6fPfkdn/KSfZc9jFN2EyhTARSYudD6qV7L2AQ
	 KgAu5h4aztKkOUQC+3eGXrwFQdxesVOmD3gv1ndJvbAvu7PVPHKls6vxhysZniihLnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=drWZuXWj;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 640AD606A333
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 23:12:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 640AD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=drWZuXWj
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-843b6f8e2c7so3245277a34.1
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 15:12:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512337; x=1797117137; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YiKLP89FdWc64KV6n3MCUmlkDquPAVFDpYcoCZ7dMyk=;
        b=drWZuXWjtE95fKkJ9hW8IL385G1kYAKam8qtvmN5RCkJ113GQUrUPh64W7J34KnGKY
         SNlNkQjLGFgeWuFTKVDt+91bmPk8e0qtTLdEDJybX4JlCI7mEKbrAlA0knjTxWXSzrYN
         3egC5vOx6UxC6XM9chgeudxA4vq9Mdz04t0p9TAgcBFHJD5i1GHBYuf2M9wzIUdzYcaP
         c6bklR7j/wy99KnaA0hSFnSCv/2/T8TiRJfobCkCq6RPRu/jjbI4caD+cjRMLGydjdui
         diz9mYGhbrMnbEWeBRtwomixdRgwSCvEilbtgJvueG8WyAkQBgYfmFdBjgEy+SEQlFeb
         Ba5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512337; x=1797117137;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YiKLP89FdWc64KV6n3MCUmlkDquPAVFDpYcoCZ7dMyk=;
        b=e2N2J/+04jX3KNTGDp5QZYm4PKJctEr+2sMcdKl5l5ae5nGL3vWgQZT5opN8yZg9wW
         PoLQyEnrHPcFXZEHencYxczA+FDiT1++osd27yP5jUVEvMQIQScTjYmvkiCfW62k9QZE
         TJNVL7pgLx3Y+T2PmLWmFA8ZUTT/WCqw/RY4iTBdfHtpEQF6K2fnQgIf+sEGkXGjx7px
         mhkJXqpQYJ0GH61gQLpfnYecUBYhqr1G4A4reXpdxXp/vFN88f9NEaS0NBR/UVjGbYAC
         tqdiSmhNhLb+UGNGvKpM0swkGodecYIxxztmg/dBhTf1kjiAREJvXQyvjR3DSIjgSe2q
         jDaQ==
X-Gm-Message-State: APuU4Z/qrNzQTE0x4rl+rn+7QwWnskbjJesrwcFUoXLybzmlwK8ADvWb
	vlDVLWe5KtxTQucg3sT7QjWmgw6rsAL2O4U6Is1Z6Z8m6LfpMQLqF71ZBm5UnZeZhQkNeMda5p3
	31ul1qtY=
X-Gm-Gg: AZFdTZduppV1M6PeInd+dfYA7GS6r14R3f0iYcT+4ARuoqtvKNlxQwC7qU9P0yoaDWx
	nQ/FTN2L820ZnM+g0Im6xYTr9jAGmvr9DuE+wT1js3Wbxk6t3JWZmNK25o3vU2pa37uOnJoGdg8
	kVCyZWPi1aK+JP9qL2/gruyOHTjihDaLrGxPoItBhdaJUbT2/wZPxTEJJZPqsk6IL51PUcEjKab
	PEn1byrKwj7fH8BnKHgeIax024oWs1TwmJ/dfuwMRGQzoK/T73kCSMRvnaK1em3xq0zlyGBcHWO
	R3NJks5vQXHNekcXjYIYJqg080ABfEllJBgU46OqkJFBPmP7ZVsCiHaOwAInHKEMQ4l6aPKeLiH
	HCdTN0ifzzM32i+vwtP7LxZJwEg19/pQpPINqnsPf/ylaBqICJfTo5V7rG7//m3mSUCUHqkZcDp
	yrIFnB3qmWhlXdHKdUCS86zpv85r2Xb1jrYnEShsctGXriX/wP65CKKAPsCoxMRRHjXeRLDj3lK
	4XpVuYyKHskj8ogEi6W3UyochS0TxbBKKC2XjH0YJ8WzLMI92lRjD/QNsh6Jvgu6gqlF1Mg8OQB
	wuyehmNeVhXO2KyS4TYdKsGS/3WKS/kxFMhNkr7KqTAR+0nP2xd6qXe3DE1CG+bj+RhLh+bDH9Y
	YIVFR7qs3ekKLqHdvFZWkeN9Uez9G8EIGwNQn
X-Received: by 2002:a05:6808:2219:b0:57b:cfef:5844 with SMTP id 5614622812f47-57f2082b755mr6161616b6e.40.1796512337448;
        Sat, 05 Dec 2026 15:12:17 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6fe2ecsm4086916b6e.14.2026.12.05.15.12.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:12:16 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 14/14] io_uring/zcrx: don't sync dma-bufs
Date: Sat,  5 Dec 2026 23:11:47 +0000
Message-ID: <20261205231147.4095031-15-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231147.4095031-1-axboe@kernel.dk>
References: <20261205231147.4095031-1-axboe@kernel.dk>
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

From: Pavel Begunkov <asml.silence@gmail.com>

Commit 7e3dc305a86e40ce1f9cd926ecd06d339468f5cb upstream.

dma-bufs follow different synchronisation rules comparing to normal
memory, the user accessing it must use proper API like
DMA_BUF_IOCTL_SYNC. Don't sync dma-buf backed buffers with the
dma_sync_*() family of helpers.

Fixes: a5c98e9424573 ("io_uring/zcrx: dmabuf backed zerocopy receive")
Cc: stable@vger.kernel.org
Signed-off-by: Pavel Begunkov <asml.silence@gmail.com>
Reviewed-by: Mina Almasry <almasrymina@google.com>
Link: https://patch.msgid.link/8e93a756a3b8fea2be7935d34e1b833fd98e40ea.1796301395.git.asml.silence@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.18 syncs one niov at a time in io_zcrx_sync_for_device(),
which gets the ifq from io_pp_to_ifq(), and io_pp_zc_init() takes a
ctx ref rather than an ifq ref]
---
 io_uring/zcrx.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/io_uring/zcrx.c b/io_uring/zcrx.c
index 385e6d793d17..133c0ca0a559 100644
--- a/io_uring/zcrx.c
+++ b/io_uring/zcrx.c
@@ -299,14 +299,15 @@ static void io_zcrx_sync_for_device(struct page_pool *pool,
 				    struct net_iov *niov)
 {
 #if defined(CONFIG_HAS_DMA) && defined(CONFIG_DMA_NEED_SYNC)
+	struct io_zcrx_ifq *ifq = io_pp_to_ifq(pool);
 	dma_addr_t dma_addr;
 
 	unsigned niov_size;
 
-	if (!dma_dev_need_sync(pool->p.dev))
+	if (!ifq->kern_readable || !dma_dev_need_sync(pool->p.dev))
 		return;
 
-	niov_size = 1U << io_pp_to_ifq(pool)->niov_shift;
+	niov_size = 1U << ifq->niov_shift;
 	dma_addr = page_pool_get_dma_addr_netmem(net_iov_to_netmem(niov));
 	__dma_sync_single_for_device(pool->p.dev, dma_addr + pool->p.offset,
 				     niov_size, pool->p.dma_dir);
@@ -902,6 +903,10 @@ static int io_pp_zc_init(struct page_pool *pp)
 	if (ret)
 		return ret;
 
+	if (!ifq->kern_readable) {
+		pp->dma_sync_for_cpu = false;
+		pp->dma_sync = false;
+	}
 	percpu_ref_get(&ifq->ctx->refs);
 	return 0;
 }
-- 
2.55.0

