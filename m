Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254906;
	b=SBuYcVf77lOpJ9NtGtiM5r1ayqmCWQLY2T04sY7EXhUaWzAvo1vY+70yjPQ/fWZY4a2k
	 qBGBj2GBMOcmP2znHFxRrQ2K747cpoOGfR0uxm0O53bQDzZmyyBWgtJeGmKyKWDG+Ct8Z
	 8VoJ9erbJBpmaL7MXFJ0icK6wpKQTcOhqutZpOtE0PzbF/gHc6p30kuAReSPcLFajJ95e
	 ehZtENVm9FPWlTsj4UR4moSpUVpUGDWPqtZCEfsaxaqhvyeBz2s7lSP5Izn/uPkgQ+u3h
	 fQ/JWBFnA8Bd+MoHgmIUCsSyk/GoTB6PLD1USX2D8w76OjCaQXs4etg8KOh4OUP+cpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C6L2+6mF07OrL7itgJKtbOYK1mK0Fn2bQOr2nd6ZYME=;
	b=B4H+3nzvlZC5UC7s/mf5FPIq64EHmPnLa90ZxbdxBLcZHj1pkBjglQvYbz6Iv/tY2WbE
	 dM8LgchrKuXPFHaChP1bYqmmBSNOpN+oau6DsBfz9C0X+yyzWn7jvVsBEeRIU32jhi3JP
	 pvdZsRXUeS2d45IMgphuGApCBPAuFrNpUSQzoBhtu69fZIkZxzpG1xpftX8g4Y/VzldcL
	 nwllOR4lsAlUmJjCLAF357UsBpj76DDlnpcYWHwNZl9h7XCPkEfc129z6ZkNexXy1TQwE
	 UEPo8QxlTYXaMItYNiJi81+84W5Vg7Y1iikLc8q0QroFwZ2t7It+zMwfzEcEdPr7+lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=wnWGcBg9;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D44F1606A321
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D44F1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=wnWGcBg9
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-86667bee4d4so2231930a34.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254905; x=1798859705; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C6L2+6mF07OrL7itgJKtbOYK1mK0Fn2bQOr2nd6ZYME=;
        b=wnWGcBg9Dr37TWEYRzkO5h6tgyaHznQBEpCSjSHpnCksQwqSg1XLOabzgycEAGSa60
         C/6dqLcYOpzO/yk3PKMNHpjDyirfNun3tHRjOvWLBxwnuWmVaM6N7gkwf7Y41/Z9yM+e
         dxfkR1cZicoS5t6soUF64KSrPvE/FL3OlPc9/APdfAZ6a4XVtQ5tFLDfXNQIJT0l3+1X
         8y8XpQ7FLICchYCGSACk/yErZdWjQCGi5sbDRK9KI2PptmDG15TJ5qAWRYBDjK0EbAhX
         YYsbJKsq1n4UDxjnCkXwP9klWBBxfCzmtj6jNnhp5vNwSyFcxdfsFp1B+KlCbTfu+WfL
         ++pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254905; x=1798859705;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C6L2+6mF07OrL7itgJKtbOYK1mK0Fn2bQOr2nd6ZYME=;
        b=0q1DyMLQb01+4aIHJv6DY0yBoy8f3hYBrv3icLK2DPz2ev7t3EzoySCW5IOd4C2Sce
         nP19MHdY3P21ysQzbV8CaWcNLbdk/p7/f0OHHXp/KBtLVi5KEqfM8V0zfW18xMZpf/gR
         ekYXqKGq5HSiD3k3gHvGGDakHBPhLjhkm6zU4T8IR9pTrpp3DvOU2VA9oii9WPWR7nPS
         Rv20vo9z/+JyC8WVLypq27IDsOuBuenBeoEk1rtfmmaBUpk2cwo5wFlH9GsrYXBeb0A8
         hnhn+kWG5vBMCwpJG3KAYMlt2veb+ui6IHTKFUgi5LGAXB7ia1ayqZYwmnLwoCGhHvLc
         7JsQ==
X-Gm-Message-State: AB4q+uFMaXn1sCH8NRfaS1f0b+YXSsFcQfPjb0CBbAsysdOnzv06kVJI
	CUedGZtIxqXsfaTzCr7YrWDhGZo9Gq1wlzyslOLexv0s+FbWoAFSROapCuNcsRO4NxMq1TsHKFO
	AiedghWo=
X-Gm-Gg: AZFdTZeqM6zeshBkobm01XZHZDE6MlwGMJPwf1qrrAbMVuvOtBrv4k+KoG4NPnHYX/N
	V4ILKhQhR5qgIZ5xadkOXt0SoYZuHixyW7OF4SoX3G6GeEJi+3VPsbsDW2H5QDz5JjDIJYUbIPC
	WYA3R0+qka4X/FzOFe8CLyw4pL9YtBTaRFKf60S06hI/wp3VhbecQWghzImAoK4DiMPQFCtYgG5
	fqguMIZw1X+MA32lJuiEsaeSYOWXxeSA88+r8cn2jnEH/vr8vZFPWBcn9Nugzbd6mMBRET1qJ/J
	Ii1PWXuRg3CsJXuJiR10WLZFyubFMiv40Z3j+NlKsear0BNzHGN/kcDsi4ENGpWYMu1LvWIupV5
	eDv84FD4BjjeGvvlt5vwcgFv07zuxl28VdVxdik/KOLN5Mf6vtjO0LGbfqoI4sbNGWsDjpYM+sJ
	eHGy7KDWBVs3/Ya0/lao101XAva35L71hZVE01RwqIV9m8X685OgzytYp/jA6sX/NzPqQZefnqJ
	JxA+3e2yxIBg8afa4Rlysxf0T1sJOhILtfcmBY6ixV1HNy3/4q12EP/2ILxnc15FZUpFFE/t6gM
	yFW0czqSj45bntwBTARI5XD9k5eZDE9cFvpg32OHxkqZ+nFbP6wg3SY/ZRLroBdDEopnxr66zjs
	9sBJuSUXcw0EozRtNQAfAOmwWIt5NIaEIMx54/VSBVeUszW9/KJ6EI57gng==
X-Received: by 2002:a05:6830:4388:b0:866:5662:43e5 with SMTP id 46e09a7af769-8668403a184mr11195562a34.18.1798254904933;
        Fri, 25 Dec 2026 19:15:04 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.15.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:03 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 15/21] io_uring: flush deferred completions in io_req_post_cqe32()
Date: Sat, 26 Dec 2026 03:14:27 +0000
Message-ID: <20261226031434.3144574-16-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031434.3144574-1-axboe@kernel.dk>
References: <20261226031434.3144574-1-axboe@kernel.dk>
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

Commit 90101b16b003beeddf4376b6453660b834656513 upstream.

Unlike io_req_post_cqe(), io_req_post_cqe32() does not flush
ctx->submit_state.compl_reqs before posting an auxiliary 32-byte CQE.
If earlier deferred completions are queued on compl_reqs during the same
task_work run, CQEs posted through io_req_post_cqe32() (and
io_req_post_cqe32_overflow()) can overtake them and be observed out of
order.

Flush ctx->submit_state.compl_reqs before posting, matching
io_req_post_cqe().

Fixes: ac479eac22e8 ("io_uring: add mshot helper for posting CQE32")
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/io_uring.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index f5e5bc4409a2..180f61938769 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -966,6 +966,9 @@ bool io_req_post_cqe32(struct io_kiocb *req, struct io_uring_cqe cqe[2])
 	struct io_ring_ctx *ctx = req->ctx;
 	bool posted;
 
+	if (!wq_list_empty(&ctx->submit_state.compl_reqs))
+		__io_submit_flush_completions(ctx);
+
 	lockdep_assert(!io_wq_current_is_worker());
 	lockdep_assert_held(&ctx->uring_lock);
 
-- 
2.55.0

