Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613110;
	b=hKWp/aSucScYKYubuRWsMRt8otREjvcu/WQ1HCyEjvUvtU3Ncy06vyFLwiMRy/+/LTwK
	 v8VrtlalqlqIqDVDWnlkbg2j9yOCJpiPFlKP2v67nKnkOGpfB1vKg2DoKNJCzShUymz9s
	 6HQ+237b+kJzFaaY/OWrnMTB2TmGFlXvWQMlbcskotALvKOOSNv5OfW9p6zxJ/RA6Y8FB
	 wbomnK/hRCnVdullrhh17kfx91UKpaG1ECfiNxJjFZihCKjkraob8IYEZ6kEZn3xuc/7M
	 hYXEU7eSdVV8oGV7vzx4Mhzf7R4lOu1SWOfSExgAgDCy8k8Snis/Gy9PVsgQzOboKCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NiosGxGlCCoQY/vL00uDH+66z6/wFnn2w2ZJ0ws/5l0=;
	b=00cwjGqOdBRzF+cbbRpxMkxJuMBNk9TPSOXCWrn/TyGHlVzYPVYODxnzu4J4gXFHhHpU
	 A+KrSf0yZ5zPUCLoXCD+TtYhTcUIk0fTzXJM9dzLhnJIzF+KhLpTQHF7mexxaZU5mqY4w
	 LI6w+f+GvhGBmYuz/c3hS6Ru85Imu4CpxoRoKG7GY7zhH/2LuDGUf5j7KyriBmlRK+uWE
	 gB3ORqN5sRs7CT0utJFbIbkmjdCoqaIYT/7JfcscvHDRgY+bU27YiDDMP5MEsbF/hnCLE
	 PRkeZWVRbhmvc+MitwEmhM/6ixj2pHq8O5Gqv10+UMQUqquOndEGoeT5tAhbdkerpDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Tk1JZO7X;
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C253606A338
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 16:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C253606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Tk1JZO7X
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-584558af349so213245b6e.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 08:58:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797613109; x=1798217909; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NiosGxGlCCoQY/vL00uDH+66z6/wFnn2w2ZJ0ws/5l0=;
        b=Tk1JZO7XB3UC1o1wzy5wx/sh+nRIGXc7Ka9ysIw7z6VLi75diryaYIGFA+eIZywjTI
         w8RDAF/km7HbM+gwWcfxHahX1tsdCsHGj7VNQ6TCSyIvTIoZyzaXsnVq7zxsm+NlUIy8
         Unii0TULUHTImkfh31kn/a9PqmPRuK+5K79yZGIy0EZ70udXvujmbOwMxUlDfjci8si3
         itSBYdjKRKCt3jsSC/Is8fXqEJx6RDhZ/O2BVbIRRq3obi7pFRjpqMDFB54pDLH8IoOI
         s4TXfZ8V6nQrRJsLlcf9MMGUZCPRmhFvjF0KFFGWzVeZHJnk0VzggnDljtWyGqJ2ZD1B
         EaCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613109; x=1798217909;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NiosGxGlCCoQY/vL00uDH+66z6/wFnn2w2ZJ0ws/5l0=;
        b=aI193poDHI/0uzZ/Gv0Nz14ImoKmlsSODYckPJgGYOqcb1KXk7q0C3G+5wonAMjQJk
         roK4TVe3A8XDgEwFGMlvhm9XPbRAKk5Fmgh14SFzZlzQQhBeCD7lrTlk6t+sZNO496ox
         ZUyFM5BxUcNx7n1VrAlwJRSgf9fwW7phu7QohnP/NJr5C7U+BigZth61jdZX5H3yLwgx
         o+NXMtMiRA3+gmnHusN4NC+A4NCC0HKCJgiRw6E7cXWrc4c7yO22oA50ec3H19pnGwuI
         8lb/1Aiq+S68wEXHryM3ISIYQQ5YZId4OFEjWZZBX+ayYzCVjhU4/itgiJoxmlEwx2vh
         Pufw==
X-Gm-Message-State: AB4q+uGAWC/fI0i2j8ODqk5OIg1J11u1wyInGr5uBGYC3ibhIQ6sh92j
	pNMz9U1ZmNj0EJnF4XOjd/Kx8jtvX4uAGb0ElLwjRfspAUBErV2xp53ZKbFZUXHzS9DNs9hQb57
	pUDZahDU=
X-Gm-Gg: AZFdTZe0pgzWR9Qa0sDF4rUkf3z1WrsjsrVy50UBJA0Z8x580H7uj0vCukDlxULZcMM
	r0Q8pastFmH2T0YM1mwobosQuXJzCqnuXs+FS6DrVgv3vbOSUjrUY1Bto7WTIkXv0ISFAkqGD2H
	4s+aixFg9mSTvUi+v91YlPCWEUYG7iQmOS2/TCtCyxoB5EfLaBP5qHdmJAsPrgwB5/UWLpFC4RQ
	VgwYZUTa78uC0PeHHvRRGZT/FY3Mq6bHTSV4VPK8JTKbxeA3ggiI7/JPI6z4HFWVL7111b4M9w3
	Olt9Z1ziPpN0HjvBcWqqU1N9XyiAnMdWN3IcNLZ6Ixt+XII5847EnohVdgbuk+J7K5H1B6hMZBx
	1sBCzKWL/Y94UQsas9tKxs4R/XCKGvwtczliUxImcwjVP3H/d8j2GCOyIy0YHFOZnbSAGPJ+hed
	cZcKQ6AeNX+hKOTLKNvawvhA/KmowSd1ZtknBQz2VEt+1dKMcLGci1flF1bttLmHNZrxD5ahvFk
	H0dXaUiFwtDA16Tnog2D7iOCWFCziNKRBrjUdB4zDEFw5NEirb+qEmjKBLXDOtS0bwhHy5djXDg
	1zO/oQ/LRKh68OhJP3wPMwAedwq1Yb1/1z+nEtyCUPlfw8i1wid/0pHi5fl6d5VuchpDdrYUq/8
	88KuvqRaGAv3e/IWXxmrN2GwDe2QgyvX8Dy4uLkle2fz7wiIamHl49dnCZA==
X-Received: by 2002:a05:6808:15a4:b0:4d6:90f3:74b1 with SMTP id 5614622812f47-58272143ec5mr4438043b6e.49.1797613109282;
        Fri, 18 Dec 2026 08:58:29 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm5889443b6e.13.2026.12.18.08.58.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:58:28 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 3/7] io_uring: fix free entry check for 32b CQEs on CQE32 rings
Date: Fri, 18 Dec 2026 16:58:17 +0000
Message-ID: <20261218165821.1683067-4-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218165821.1683067-1-axboe@kernel.dk>
References: <20261218165821.1683067-1-axboe@kernel.dk>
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

From: Hui Peng <benquike@gmail.com>

Commit ab5853c068b1d654d7c4a535417ca3eb3e67403b upstream.

On CQE32 rings, len is in units of 32b CQEs when io_cqe_cache_refill()
checks for free entries, so requiring cqe32 + 1 of them means insisting
on 2 free CQEs where 1 is enough, and a ring with a single free entry
needlessly goes to overflow.

Check for a free CQE directly in that case, and keep the cqe32 + 1 check
for CQE_MIXED where the units are 16b.

Fixes: e26dca67fde1 ("io_uring: add support for IORING_SETUP_CQE_MIXED")
Assisted-by: LLM
Signed-off-by: Hui Peng <benquike@gmail.com>
Link: https://patch.msgid.link/20260919203516.2581409-1-benquike@gmail.com
[axboe: split from Hui's original patch, edited commit message]
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/io_uring.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 93eaa2e5df15..433826cb048a 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -881,12 +881,13 @@ bool io_cqe_cache_refill(struct io_ring_ctx *ctx, bool overflow, bool cqe32)
 	free = ctx->cq_entries - io_cqring_queued(ctx);
 	/* we need a contiguous range, limit based on the current array offset */
 	len = min(free, ctx->cq_entries - off);
-	if (len < (cqe32 + 1))
-		return false;
-
 	if (ctx->flags & IORING_SETUP_CQE32) {
+		if (!len)
+			return false;
 		off <<= 1;
 		len <<= 1;
+	} else if (len < (cqe32 + 1)) {
+		return false;
 	}
 
 	ctx->cqe_cached = &rings->cqes[off];
-- 
2.55.0

