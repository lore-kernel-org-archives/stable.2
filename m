Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256575;
	b=2q29Lx5wIu4DALYbnnyqRMvGyk8JqIj3MCadbf6KCiYibwLHGlN5XlbgDOUz0ZGeKBBH
	 5iry7R+uqcO7VOfKM4aqPaHqBcBShZKAmEUXUm5UCFagGFXIOZ6FUIJQggVjZHPdkHqez
	 pCGSbc0W36R/DI8QMu9bPsu+LYuAmHCGazmD3h/JAuzuBOrvqlGL0hPBKMh7Do1d0JCTz
	 fsQY09RmkAf+Q2ZBMN4Poi54dE+nGk6l9H7+RMiN0MBNKvOVW8SUlRsUYISiDAiKPJMGS
	 VnC+8UAh+EcFcVIVPJ8Dq9kCKMNZuFXlJUW9emSolhg1hoNZSaL+jan5QdaD4kYNfrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bLsynrasagu08/CdQcat63zSEcgwgBZJ8JNO0xDPZOE=;
	b=yFV1qRssMGojEvzpGyMo8pEUExqgHJTseKqUTSiz9U5vMPAfTG6lOh1nJu8wvvr/baKe
	 csESUk/Suwx+OgAYVLbMxmnQzn/ZMfsPzJgtVOiLKLPwLyRy9kojGg6OGzX4apJtWLzv8
	 MU8m+zh6pNyOI5xC2eNugmW/OmgnJ0+Sk+UM1GkoO5eYRIMLhKqOneHWx9qFSBhe6Lm/U
	 EFP110QgkylDLuSeQYWZbVixlM7+nH0Q1RJFR89wuTh+uwerIhbAqyOAj99dnVkRqXzJs
	 bRyrRNkCnow4PJiQx6AVhs0fm1iEMhHGWOlTazCJS1yxLTAF9t6x5JnAJcRv1r4cUAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="y4FsF/f1";
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACBC7606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:42:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACBC7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=y4FsF/f1
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-866c0001811so787712a34.3
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:42:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256574; x=1798861374; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bLsynrasagu08/CdQcat63zSEcgwgBZJ8JNO0xDPZOE=;
        b=y4FsF/f1glevkinxGHoMMDFnAuH8U251lmb85cOFNzLa+ulT8Qc4wrM/teQob++Zul
         0poemnC1xyHkmbgvKVj6J2hqBNmlilt7p3uzY9fu8A4azWoXPR5K2at+gHoupx1k0kUa
         VSszWDTap6YymOrfBxLXxyiZ2FMCnyMncqDlhxsV5BYT+tN9tNQt8DZhQ0MvudesXyFd
         avMTfVQdowfqRMmkPT0p5MhJgzDnbZl0N2jCHlQY6OCxP0wZwVcL9CAC0Hr8EK/2iWig
         XOJn9c2oq4YK8FXbeHCdtphno9nYzIIrJBcpj9ps0ACMFEKsKfsoEiO8f2EjD84W7JPq
         NIQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256574; x=1798861374;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bLsynrasagu08/CdQcat63zSEcgwgBZJ8JNO0xDPZOE=;
        b=QxA8G1E5JNL1UVKz1ebgjXr4chiqQwBrOW60hquffuywK+hteck7pX1glpC+RpQD2t
         T/D9dvgrkYbwq8vWb6nJE7AdvG9YeB7hmi4ag8vO1gKgi6HqmLr+iQYPla6/9TssNhav
         y+mDo2Br/Ej5sPvuOkFiMNPmmbxNkDsYz7B28KHpjFsBwOIIIIyM3vMZzZ6waXtYwiJS
         Sb/v5DEbxUgzGGoc8TGU6y9PJcgK0L3KtTQf5hO0GhZ5sAgDIPi4FddA/fKm9RwjyIP8
         1URAXAvSoDnR3u18Zrc1I3hAM8RLCOjGjN4FcH7ixn9yZsQ2shTwQXKpqxbzE1I72Cw4
         W/pg==
X-Gm-Message-State: AB4q+uENj631erUEIddmviTw2nTDRi4nc2Gt6w7mdlJwt+C2zVOrsuRT
	AggkmnTX2Cq7QLmQLklZU0V0Yf7w23PXmN8TkD/8YKTSLr11jMqIqdSdZDWVmE8tIUG9Q7K7iK6
	yaTTKMYQ=
X-Gm-Gg: AZFdTZdalxIZtK1A6WBXIOyJrBuES2uUH3OW63P8VjPTndW32rg/nFQ134+ab33kq85
	wpihl+cmjnQkdDkZ6xBjoB+u9Fa1+ySMpQTGHsvJ26+yKVwGKEcy5GTocysoDeegSNJq/N/JMJX
	Qc/YizO7yYjp2v5a6h8qDWfEvGbRitK3kyLNrHFpeXr6THlttRQl3lKGik4/pXeA/dJPmdFXXEB
	RpFCpyh7EF3CpQpLKRLinaHrvQxfAQeJRPBWTx3Z1+8DvdoBdrt8V2L7oxsRSoSYzbbRBbY3QwK
	Xqz02W0vfDiB5mFKZVhtBuDKuCmAYx2+iP60yobAW7UyA73MdNy/jrfmnxpkUth0g54cdppYZmt
	gD9m2c0yRGT2q+mtBukwrRPR7Wkzd69JOBtkILbdlA7RFM9cmWRsgNu/D9QSS3pmP/5CEDN/fWb
	pB1gws0wilzh0G82S/M+rphpxufmkalGDzVsYkJmCGhl3YU1XRJ4OTLYJ/9nMu94bbH5lR3iV7g
	gXFMmPzcH+rGmE+p3mDhSU7IEygaqRnH31qmLbl2Z6rJCTPPgzGA48Bbj8W8obwR6htFmbVsP82
	8fQa4431aKFsnZN7WcCNeOuCVIDdyJT8uvy/8jHwvUgfZlYDcEBpO4oqaJ30EY89z32WFAHJWb4
	jxds+Aaghdpj0wXexEfUDvvFC6y/+WXd7g+1dVyRhxwxmXtRGl1oVUngBVH7KEkNyJYYVVE0fKs
	dFwSo=
X-Received: by 2002:a05:6830:4c0e:b0:862:c685:84b9 with SMTP id 46e09a7af769-86683fe3f95mr11248398a34.10.1798256573780;
        Fri, 25 Dec 2026 19:42:53 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.42.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:42:52 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 10/24] io_uring/cancel: skip SQPOLL in group-exit scan
Date: Sat, 26 Dec 2026 03:42:17 +0000
Message-ID: <20261226034232.3326424-11-axboe@kernel.dk>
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

From: Zhao Gongyi <zhaogongyi@bytedance.com>

Commit 67597874f25097d8e22263205f0d10f168fc5511 upstream.

On group exit, tctx_inflight_exit() calls io_timeouts_armed() for every
ring the task touched. This takes ->uring_lock and can wait behind a
busy SQPOLL thread even though that thread owns the ring's requests.

Skip SQPOLL rings, as io_uring_cancel_generic() already does for tasks
other than the SQPOLL thread.

Fixes: 044e5f30b3e0 ("io_uring/cancel: cancel and wait for all requests on process exit")
Signed-off-by: Zhao Gongyi <zhaogongyi@bytedance.com>
Link: https://patch.msgid.link/20261210160535.54513-3-zhaogongyi@bytedance.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/cancel.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/io_uring/cancel.c b/io_uring/cancel.c
index e6be39161fbe..e96facaae369 100644
--- a/io_uring/cancel.c
+++ b/io_uring/cancel.c
@@ -621,6 +621,9 @@ static s64 tctx_inflight_exit(struct io_uring_task *tctx)
 
 	inflight = tctx_inflight(tctx, false);
 	xa_for_each(&tctx->xa, index, node) {
+		/* the sqpoll thread cancels its own requests */
+		if (node->ctx->sq_data)
+			continue;
 		/* unlocked read is fine, the caller re-evaluates until done */
 		inflight -= data_race(node->ctx->nr_notifs);
 		/* takes ->uring_lock, we hold nothing on the group exit path */
-- 
2.55.0

