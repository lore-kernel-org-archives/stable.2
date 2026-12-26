Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254956;
	b=TLHH7OxJtSDKqYAzgH2SLFOWC0/27fVW5O48cg12LPWiyr8RcILWmNYAQwc2AIXPNfob
	 3Vud+58XOJaJqThNC/gAuTXzmeqa4HR+89pNNxeZCioDithmMMi86muSzQFiehfyrMlCb
	 YauUyrzhxOuMH5IS0H0VBK7DtyN5Y4CnuzduA9VjB1QV5SWPmmGi+e01lPw7o9S4w1roB
	 bC+ahLB3+SqYsbyWgriySN6o14eGj1rbfdZws3aZGgO5itV7+QQp7yEspUPsYTRVHkS0j
	 sf2CfjarWfaak8QsdZU+q8gAK1aE9Ytz/SH9hcOWBXhUVvQ1pI4f7S2Nee+F9baqZfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u0jsoR2av6RhmGKwXzBH2yc7qKKdTdILPhcvGC0BNiI=;
	b=uZs71OkQjp/p587JM3q6WMo83p5hZuXa/rZsaYFm0R4UV0YcxFePcHRTYnXQdB51NUxI
	 3P5gDXLprvJO67fotEZ0IRoPd0UN2hOW+oVHdQ23HGsfBQiXXmsn4S5MB5AXyMzNsIigD
	 8de0FbPYR28dICpZeIh3n8WtLy4RGr4BNlrajQ79zpAc94MHtZ3liGXF40QiB46TIPbos
	 1QxqlZbAnWqxM9nHB8yig+3z2w7t3CMsEN9vOa47W9xMO7wLviz1MH2DLqeU8v0DAk98u
	 6Rt5OZjiY0jYVBELAHFHaTj/l+w4Muk4TH8Qvu1ZP/opeIEiQj9WD3hmiDgEK3yIgcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Tljy3RR4;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB863606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB863606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Tljy3RR4
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71dfc4d5104so2278555eaf.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254955; x=1798859755; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u0jsoR2av6RhmGKwXzBH2yc7qKKdTdILPhcvGC0BNiI=;
        b=Tljy3RR4h/wxwl4+bkIvTlKcBlxcpwss+gpQg4NRIvSw0rU1/3gRd9KSMgP5fwGo3/
         Z7L6qUBqnQl4BVwCP3uS1QvDTcB33xY5ZK+9+sTL4viWOZVFX+zTbICvo1t3LJeQAWEY
         O/GKS8SHorp+Kqcaz4e5CIDyCTvJNAJRViGBvugZmRy0dK0YayZjFlwwvZvBi+F+oFYx
         53/QOXX0B+FVJV3J7idISVoitKw/F+v0+5pTWoG13oZ+h93WFZScupkG2tbHtBt+bPpZ
         g3qlO1ebNd+HJ8qk9ga3a1sHCpvBRRF7zh8tBtQ7IAfwjX2TynrCU5dMadn9ke27UlqT
         WvDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254955; x=1798859755;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u0jsoR2av6RhmGKwXzBH2yc7qKKdTdILPhcvGC0BNiI=;
        b=XwXBIzsw39SZH+VzkNALBZnYC9cz5KFZPcMngmzCRBfNy1fSNq20aAPEgleXSmihvk
         ntLa7Xbf4sPvJzl2eoQjs45bAbzg83/YFNABi1/lgyGlvX44gKO8ZXTapUufdyEezB5d
         7iiQ3+hX3/ZRAXRbNP0lNS4fuqNqa59i2DrVGLG8u8rB6K9wRvwtZJGKlhPazGKkx1VZ
         stZ8tnN4Rgxuom9Q27MyyFr/arvTVYh0QpuYsQUlBsgEBOr0bT3bDilEfMXBor3EMVAi
         j2Bpx1ol8qyLW6ESWqyEo9EaFY0yv3xrMgkS+1iCj2kJk4tqv6XIeVbdWd4Ec0+TBa+s
         +YGw==
X-Gm-Message-State: AB4q+uGgSYobrKmOVkmmqBmQFeL6w8hjU/s0Z0qQPXxQDN9/AAeD9Z9S
	/hUPDUToPb9XOYgaqbKe3WHU2zIMadv33Gacag5yV7cW5mpLNcNc7JAnFZK2MC5NZGh0T9/EgQJ
	4yOvKZ5Y=
X-Gm-Gg: AZFdTZdI7KpJQRPek5IRZjQaN3BKCa+88ywUb/Y7ukPzSdF0zs8MnVH9YauOXBWmrFC
	t+fk2IwUzV6HMpkOHuhDyAHbMteJqSwn1cNL6FvIARGS0bqbtNGrYx7VVG7bPsVeqnP7+Q2I56V
	6M3iA+6iaECuz7UjhZJIL74GIFN9AHQYdbeHmgc9/qTRy3euAG6P38UE5A4RGIRLLW/nvUuewkt
	r1CScPtOeM+c5AnyCaRBgI3qEaAx/yvJlXhJikJgKH0vMmje+QVfeoSZ+ORV5giRi/g0SDLEekE
	zrd3L9Ryys0XmwDpDyG/zaQ/KPQMkYeeOk0yF1J8tN+eyVRgpPEXr+atUzSEaLVIYHXnhelBZJi
	A4jq+1/yok2C/6xN7K4uRjJx7RwRYiYVeognii/JYKv+XXpHIGcxa70ZGMJuRIFeN+1KnbXDSlv
	BqNqsKfzzQXQYJHA1dl54Y0qykmpX3ilnHpMdirMqc/Mo185daYAr+9YiAMaPrgthZMaJQDUfbv
	diw8/smIHnGLKf3cnVST+mxGMz4LaE0IHJ2NXZ0TvA5OBK5coV4+2Yu5KBhD0bm/LObLLLnMIQB
	OyMKBSDmkQkA+dYgzMDuEJzaYNx2GJi7u+wbUKqSWsVMipkuyhzeaCQcjke5RD1N55eJ3kr2/eW
	YZNDkiFUgQpVulGyHdh8k263iGAL0pgxf7mkQVij7d6JFl/5PMzKWYyTbHA==
X-Received: by 2002:a05:6820:c3d7:b0:729:8591:fc77 with SMTP id 006d021491bc7-73ac76d88d6mr6922845eaf.61.1798254954776;
        Fri, 25 Dec 2026 19:15:54 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-528f7acbbb8sm770588fac.1.2026.12.25.19.15.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:53 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 13/17] io_uring: clear REQ_F_FORCE_ASYNC when reissuing a request
Date: Sat, 26 Dec 2026 03:15:15 +0000
Message-ID: <20261226031519.3145372-14-axboe@kernel.dk>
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

From: Yun Wang <arsenova@a7snv.com>

Commit ebb178754d2d0c7dedf06571fd9c1d54f7b43c4d upstream.

When a read or write is reissued, io_free_batch_req() clears
REQ_F_REISSUE and queues the request to io-wq, but leaves
REQ_F_FORCE_ASYNC set. For a request submitted with IOSQE_ASYNC on a
file that implements ->poll(), io_wq_submit_work() then issues it with
IO_URING_F_NONBLOCK again, so the retry that should be blocking is
another nonblocking attempt with IOCB_NOWAIT set. io_rw_should_reissue()
allows a reissue after a nonblocking attempt, so such a request is
still reissued forever when its completion keeps returning -EAGAIN or
-EOPNOTSUPP.

REQ_F_REISSUE means the nonblocking attempt has been made and the
request should now be issued from blocking context. Clear
REQ_F_FORCE_ASYNC together with it, so that io-wq issues the retry
blocking. The request is already being queued to io-wq at this point;
the only other effect is that the retry no longer sets
IO_WQ_WORK_CONCURRENT.

FUSE regular files implement ->poll(). With a FUSE server that has
FUSE_ASYNC_DIO and FOPEN_DIRECT_IO and answers every READ with
-EOPNOTSUPP or -EAGAIN, an IORING_OP_READ with IOSQE_ASYNC is still
reissued until the server stops failing with the previous patch alone.
With both patches it fails after two attempts.

Fixes: d803d123948f ("io_uring/rw: handle -EAGAIN retry at IO completion time")
Cc: stable@vger.kernel.org
Reviewed-by: Anuj Gupta <anuj20.g@samsung.com>
Signed-off-by: Yun Wang <arsenova@a7snv.com>
Link: https://patch.msgid.link/20261215180229.100214-3-arsenova@a7snv.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.18 has no io_free_batch_req() or io_req_clear_flags(), clear
the flag where io_free_batch_list() clears REQ_F_REISSUE]
---
 io_uring/io_uring.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 679b244f50c2..7dbda11e61f3 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1639,7 +1639,7 @@ static void io_free_batch_list(struct io_ring_ctx *ctx,
 		if (unlikely(req->flags & IO_REQ_CLEAN_SLOW_FLAGS)) {
 			if (req->flags & REQ_F_REISSUE) {
 				node = req->comp_list.next;
-				req->flags &= ~REQ_F_REISSUE;
+				req->flags &= ~(REQ_F_REISSUE | REQ_F_FORCE_ASYNC);
 				io_queue_iowq(req);
 				continue;
 			}
-- 
2.55.0

