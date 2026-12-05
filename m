Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512337;
	b=nD1MjzrMI4CakzTT0zrY8ZvyHM862cRheYSuu6cMnOJ1VA9CmC57Cz6vyoYSfcx82nYK
	 dsyiphqKqx9yybrkktsbkHGcBMVk3OmitQNenhYV3wyi6+l/Z1Ym52NMu2Q5f/Fw1XebL
	 ph21evnsMdqZu/GukGNSbJ/71HcWktCf1fj6dYDeoHP2Bx8wGYWlHpEvOLL0fN9fqWUo0
	 BBHpN4wws+AX0dRYl8EBeFgROjUDUI8OkvJBgWu1o7kZCj8586XbpkExmnVa/wOAqMU+p
	 FLg20+RQmAMaAsnL/ntavgJ8qJy9fhf2tgz7dTw3xpe4X/QKEZYm6M1UR74MvmGaNPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4WzaiHSOsry5f+hBkqU4cUIIqj5ZbE3GidDXeOaEaY0=;
	b=e4wU08h2BF0JBmPW2QR8seoi9+H2GYS2e/zuRPH05calqs6PRTlJ0wMjgJ1TFlMuX9f8
	 63HCh2tqZIsQeQ+beH0/HeG03JwQPGVIwiCKAS+cLzkLuOOyTLTchBQeW0kYfJUWQCAOV
	 TqyrCuY7KHvkdgdSaD/r6jMlqhdgaKIjI4SLao7MF4etCN04KwPId7JE1Z+n1SWwe9ZCe
	 UY396u8tNilxAbEuNmycZlVGx7iUHYw3gQX5gEKvKOL3jYPhZA6HTjx4vzrzgiEd9WyQ8
	 q2HjYmIBzg4AOTWP9ZVn+V2L6jF5DB5K6CFi7xE9QxU7mHuYQJk74w2kH/6SHSDwYPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=avSqvGUn;
	arc=none smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5F83606A31F
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 23:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5F83606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=avSqvGUn
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-451a49abd8aso2154451fac.3
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 15:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512336; x=1797117136; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4WzaiHSOsry5f+hBkqU4cUIIqj5ZbE3GidDXeOaEaY0=;
        b=avSqvGUnDHyggmLVoyU5Al6W5EBisgXKhaGoeqYlQtaGbR7/Dc6x1HGt5QBCSCL6iT
         DBu6wjnQ7PDgkTCv4w182795arvNCO1X5zWQ+oES6CoelF23Yms23jLX+IWNYZg7LGpr
         Bk4ddfA4r/+i+V4nCOfsM3q2luEkv3vUpNPkX2ifSCI+MjEL8xRPiSUUdLwMOF8oH9LY
         fu07L4Lfob0XYaeSWtMDvlKHi+2dyiNbjkjBZ80Zjgp1t8UOdmxcrsEw020Afk8r2Zcc
         Cm4comJF9AoLr4wWlljsM26Kct/AuE1+K7UNh1V0Dr2LtBRrbSPcp+caI4xgk97VbENu
         BxDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512336; x=1797117136;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4WzaiHSOsry5f+hBkqU4cUIIqj5ZbE3GidDXeOaEaY0=;
        b=sbwjb7GCP2ZdetGWN2mhLi2BUoiUeRXrCd1OYebals53U3o0yCmjSxCc/fteE+40jh
         6MIO6kNhqLBIXJBFFnaIlwzh7EUMbBV1Ezw+5luknrZ9tcgYJGmaWsryNbLgZgbyp1vY
         g40UsW8Ac4F0QzmJmLlOkeBtw5tVenM2t6XsGk3yMq+4K10mRS7bejLvX7DValgcf8mF
         633QN4eI667lYfJDQyRiflB/PYbk73BIiCX5801/cd+eWeMDn/7f0EPwxMkYJhZbb4pZ
         GhjdkLaYgR0NM2f5BUZMji3PDOwlUrG8E/NBuV4EAsEHg8JFuByd3G7WsaewIXF0Azq4
         mcjQ==
X-Gm-Message-State: APuU4Z+5IHUTkm2jaX5KHbA5RLZsciqLCprUaOUlL5qKvrLMx4wRmeem
	hD3CYjPcoUMEFbHhQLVmuZNMhTyZQf6/yfY6Dj4N6TR8pZqXQl7Y91mYCryvG7WqN6h41qZoG2O
	F08n9IQw=
X-Gm-Gg: AZFdTZc3dXPq+QR145pLuyj22h3mAsMgEkKnTKUptG0xgR/P3QMXmsQh/v4tqPLjdm1
	My7N8OMNhPE5BVzCbjGumTwLPQL+g1zN5y4IKcXGfzTXE5SOfPS0sFOEAiCZtA2lyaW8zEispzc
	RwnMtnUdWPoVxGGP6OJhx9yDvLOMruhdzTU1kCd+GfwtBPf+0Yqaz3yV6RCodfpJxsccJosz5LE
	lhwFHeLulfzMAqekMhUqZko4lLSt1znta+FesT1KrT0r9q7k2VmuunPlgH4yIMbS5KtyLLelEiI
	W7N5B7R8VFBSjbnvPOG6EQytzwwitqmjb1y8T+OGaMG5Q/qQSDiq0eXvg4kC7qqrFlaqDQvLiPA
	i58enWdAcCUFKHI0525Q9Q8e0SWHI/uGMh3JziHTx4YCAE6xPxfc/SufSJo6WU608SgdGDovZb+
	Xnb38GhuN3v3dhe4CWR5P1j1KAEiGHwaLU0nQl2YAUbOsb6KqB14gaT9bVkVe4+iCqVI0HpW/qQ
	MJzpu9tchsr19x7ls+H26+ugy2m7pm3MM/CoDAVXIU/avpqDTgH71eAwP2f6+0qp3QPkuA+GdS6
	bBfHn64SCV4UHq07AgJG8sgVQ/9qu4LNFvGSWBEFIf0V8cSdagRvvqXAQ4V/jD3l5/NngDwJNmU
	sardr4BpFYJ3gEd04JXQZDQDIxp4esnETfO0D
X-Received: by 2002:a05:6808:4f67:b0:525:184c:7952 with SMTP id 5614622812f47-57f20791140mr5926560b6e.16.1796512335762;
        Sat, 05 Dec 2026 15:12:15 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6fe2ecsm4086916b6e.14.2026.12.05.15.12.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:12:14 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 13/14] io_uring/zcrx: cache fallback availability in zcrx ctx
Date: Sat,  5 Dec 2026 23:11:46 +0000
Message-ID: <20261205231147.4095031-14-axboe@kernel.dk>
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

Commit 5c727ce042988df45232cfdb6599bb46116fd69c upstream.

Store a flag in struct io_zcrx_ifq telling if the backing memory is
normal page or dmabuf based. It was looking it up from the area, however
it logically allocates from the zcrx ctx and not a particular area, and
once we add more than one area it'll become a mess.

Signed-off-by: Pavel Begunkov <asml.silence@gmail.com>
Link: https://patch.msgid.link/65e75408a7758fe7e60fae89b7a8d5ae4857f515.1774261953.git.asml.silence@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.18 has no ZCRX_REG_NODEV or zcrx_register_netdev(), set
kern_readable before the netdev lookup in io_register_zcrx_ifq(), and
its io_zcrx_append_area() has no WARN_ON_ONCE() on ifq->area]
---
 io_uring/zcrx.c | 9 ++++++++-
 io_uring/zcrx.h | 1 +
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/io_uring/zcrx.c b/io_uring/zcrx.c
index b725dab91732..385e6d793d17 100644
--- a/io_uring/zcrx.c
+++ b/io_uring/zcrx.c
@@ -409,8 +409,13 @@ static void io_zcrx_free_area(struct io_zcrx_area *area)
 static int io_zcrx_append_area(struct io_zcrx_ifq *ifq,
 				struct io_zcrx_area *area)
 {
+	bool kern_readable = !area->mem.is_dmabuf;
+
 	if (ifq->area)
 		return -EINVAL;
+	if (WARN_ON_ONCE(ifq->kern_readable != kern_readable))
+		return -EINVAL;
+
 	ifq->area = area;
 	return 0;
 }
@@ -608,6 +613,8 @@ int io_register_zcrx_ifq(struct io_ring_ctx *ctx,
 	if (ret)
 		goto err;
 
+	ifq->kern_readable = !(area.flags & IORING_ZCRX_AREA_DMABUF);
+
 	ifq->netdev = netdev_get_by_index_lock(current->nsproxy->net_ns, reg.if_idx);
 	if (!ifq->netdev) {
 		ret = -ENODEV;
@@ -974,7 +981,7 @@ static struct net_iov *io_alloc_fallback_niov(struct io_zcrx_ifq *ifq)
 	struct io_zcrx_area *area = ifq->area;
 	struct net_iov *niov = NULL;
 
-	if (area->mem.is_dmabuf)
+	if (!ifq->kern_readable)
 		return NULL;
 
 	scoped_guard(spinlock_bh, &area->freelist_lock) {
diff --git a/io_uring/zcrx.h b/io_uring/zcrx.h
index a48871b5adad..e1174fa957a2 100644
--- a/io_uring/zcrx.h
+++ b/io_uring/zcrx.h
@@ -42,6 +42,7 @@ struct io_zcrx_ifq {
 	struct io_ring_ctx		*ctx;
 	struct io_zcrx_area		*area;
 	unsigned			niov_shift;
+	bool				kern_readable;
 
 	spinlock_t			rq_lock ____cacheline_aligned_in_smp;
 	struct io_uring			*rq_ring;
-- 
2.55.0

