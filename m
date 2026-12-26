Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254951;
	b=3ZP0fe1NRNwINPNtMmAv4w6cfGn1LC3ToahEwgYKc/Ku7awBJ+Ux2t6d/RQP+Lk4xwAN
	 iPY7fBIFxg9zphcvuDA2ygU8lojDFiZlJNtJJ8rtFzFaHMfBMb37siU9tiZot+T97abO5
	 U/FOb876NBN9WwLjeHarIBdyeosbXl/srZL513otoCauLiIS8cqIhAFYVBP9gciJclZ98
	 Zo/tjG/V9X/kTcE9Ba+cdXbKUYC+DyDndKBKbADu56pWXyvlSZ6MJGXA5Dc1n9dnGXLvu
	 gnLinIk60oMY5Bej7yfHO9dXlGGGUD2F4ulWKPwFaR1/iauJpPhpmUasBH+sCxyV98Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/OoVm3XnJ3sqkjP2JX3hIcJ0+DoQ1maWQbdr1D2vPiE=;
	b=U+g/dR4Eo++o6zbKs3+uWrnAi1F96OVnZlfbB33ief8sz7MSeuBSwGrZUImMct6guiRk
	 rvKwVZIeMtw76K2tp00VcCUvoo0KygXcrfskIlFZjdB15fJf7mRLj0/di7TnzUt58k8Eh
	 usOt1XC1NqlZL7wpbHinY6Kek7RBIxtEShHy55ohhN9Sgf3cPXENufGncRG3v83FWwP1v
	 oqBIjLU7Lm4Y5aFszBjTvQ7XN7g0mcD2zn3iaJdFCA4ZnOUBIs11xnWx7+af0PcGHR1//
	 apjv0nOEmJCWVYdJ1mLN1op/gaT6EN7Ghpq6Q6jYtY28SjKZude1/EdvJ2RjbCCjTzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=TBiiYSDV;
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E49606A320
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:15:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1E49606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=TBiiYSDV
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-48eee44b908so2164309fac.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:15:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254950; x=1798859750; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/OoVm3XnJ3sqkjP2JX3hIcJ0+DoQ1maWQbdr1D2vPiE=;
        b=TBiiYSDVVS0f6WSeYUiAx5RsmAybYBKQ4qnaGIEhF8ZQjG2/XNujHS6iwdzakZXawO
         BZpfi1kUqhuSCC2g1DTLGZtRRYBQjVhOO5icOboNjKZwm5CiBszsL9UlIn93jDu31UDt
         AWezuvPruuaCcXWVOI+o96nQM7AuiyZhD7MA6CD+4+zrXujvCcwAp6MM72E5rDf5q/vO
         zXXJGTeMFCsWzoth8b12brqHW/JPYJxSoiVetCIFC8WQna8P0loiotv/fzb61y0zHBVd
         YEwg66vLxRcr7830IwVKt2MxZwS9gJv1p9tVEScmXXv2EPw+reBNJ+jj8IqdwkXORI2+
         mVgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254950; x=1798859750;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/OoVm3XnJ3sqkjP2JX3hIcJ0+DoQ1maWQbdr1D2vPiE=;
        b=i5Ii1xgEki8KfjKzbjqbUhwr2z1Ivr8y8A/XQvArx8lbuIGfrys/2Jf4oQlXMGx0el
         xKm5712KEw/Ax6AWQcmCD9V/i052VSvDVvl6Ew5YXC6KmzxXrAVxclCTdTgsKkpBBlbI
         aQ3vsxZmoyacuEl17aeCNYyVqfAXJuc/DaLReJmed1yvC7awoNM7CqrjgodBYCJ6vyAb
         OD59uZPfhgbdGvX17x1g9NALU/QhvgES+IQYD+isSVEKqgwdMbhDrbOPTiHTGBw/LO3d
         TPPB/mi3+R4aLulBppJIofDWZUNfDRx6/dEYsqIvKmJX81LcMoafZRdqUnIp541jmVyp
         M0WA==
X-Gm-Message-State: AB4q+uG5b8Gc9r7vN+e6cMAmVvm/0laknOzDsld5vXUvLbRSMjALxPJ9
	kCRWENtYU881RxFkyUrqVh3qKWrGgaJmHKvWgKQR85QudNaRrFtiUcj5lKkqZ0XEGRwh7Y8c8Y7
	+ZgIaYCU=
X-Gm-Gg: AZFdTZeyhPg2V6twst7a2M2Cbvw902hfHxJSF2xHWnbpOV1rMKCN5kBvMmos6lDuXxX
	g0SlxDBcD0brl4mbfnbGYjQn1oe1HAYasAAqB6sjMjRovBJblejIi+D7O6dS9AwJVqDXvSM1qHO
	kyvM4Y+8h4nHv1exFBKFhD1STCk+2S23x4zkRIPXA8dUI9YoHJMU4cpMR4TiuN4zaV2g2jxOxAH
	kTwdMgr9NhMcAkFMdAVdBwgMPi2uFRz0aQmGTfMGhiZpq47XmBWmQGn3R4j3i0aOiFGfY3YtfV0
	W5jq18FwIBv4ywUY3SIjLinNOfxtF5mTs16GQPp08ptVlypyd5OAKO1b2bGnISoi0L6EkNNqo42
	+UgxnE8G2wmGqJsTiYoFJpUUu+MPsLSPX1fWCmwJ2p166sNT/e7MfcOoeuDZ+BKmAlXEcJbZeNU
	JYNLohOrqGSh50Avl6j8VKLwPLI2++DOhLVPFB7aV1JDl41rVnIaMJZCpnZ4LYS8Hud5ipceMce
	PIACszfFKKWZFCj3nXb9B0TwgyuD+F57W5ZlddqNGeF+YNcedWqu7IWZFod994i8YRXH3ZhzkAU
	diXQJGsvZ+OWxgnazr7W09NWeS4L8WUe/OFx60xrcB0ASn81QF/8i0n9VCs9wR1kByF1j0tHxn0
	c9TOVvv3rQQ8jEXobtmbbKaOyH6HSzsAZQIuQAh7mzBLLRP2jwWXbROOAmg==
X-Received: by 2002:a05:6871:5305:b0:49b:a468:6415 with SMTP id 586e51a60fabf-51a7731fb0dmr11394593fac.22.1798254949836;
        Fri, 25 Dec 2026 19:15:49 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-528f7acbbb8sm770588fac.1.2026.12.25.19.15.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:48 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 11/17] io_uring: flush deferred completions in io_req_post_cqe32()
Date: Sat, 26 Dec 2026 03:15:13 +0000
Message-ID: <20261226031519.3145372-12-axboe@kernel.dk>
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
index 55e9c5eb9791..679b244f50c2 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1034,6 +1034,9 @@ bool io_req_post_cqe32(struct io_kiocb *req, struct io_uring_cqe cqe[2])
 	struct io_ring_ctx *ctx = req->ctx;
 	bool posted;
 
+	if (!wq_list_empty(&ctx->submit_state.compl_reqs))
+		__io_submit_flush_completions(ctx);
+
 	lockdep_assert(!io_wq_current_is_worker());
 	lockdep_assert_held(&ctx->uring_lock);
 
-- 
2.55.0

