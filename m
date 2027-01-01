Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833901;
	b=FikSXUorWWLhJKTiF+Tws/NB9ZPhkMEaCnBYGJDEWi0+2MjNdW6qxTWjqj1t4wVJjv6s
	 XZHJx+nJVYFT2cJ54cOaHLvOEE6PhdtOK0MkLF8ih+ImIUJfuASLiwaC8qX8/Bo0dc1PT
	 g/hA6jZz49S1J3Q5L3slX2BLMoj5X/z5yXbrmuQg8plbt22zceJow5wr08JnikZkNqtgg
	 ZDOG1gKLKdU/pd4U6zdrmFra2+zHYVAcd5wrNp8Mr98pJNrSCQLboJd9BWnVl1mMyJZjs
	 /Q+IVBe997wY88i7oteZeU/dGdnl9Z9uu3V2vJavRcw4SrVZXzhUyd4TTvU03phFj6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RKdmP/idiAJZE3Vf9FAr1YphJZ8YqBSWNhFfF8Iy9+M=;
	b=CD4wkHTd7bITzPdh2mx8ZEhcxZvl0skphYOGmNx8WllRQiOH2aLcRBhqP2UZONPEtnqb
	 NMsIgdTDCc5yRdyTO1+OdVa0ATHUIU3Og8OhulVIq+pcQ/qPfR2q3c/gzEBuIEEfPkq5W
	 nR5VZ8vSpFXDuxUoPnWJmPNhZ2+tYgjUgx9LIJeENlXrPGBokT+EchDcHGkKy54b2V1b7
	 q3bbiuRY6b0hUIBQImGi2dOfX8Pw9j1ky8Ih3DbiHtlF3bqj6ECnO5EY8Jxz+6tPsFBV+
	 vtEfACGR4YkcmGrrXnC3EGcGcrcBOaLMaxX0FIkK1Zqego3+U7XJAqOawQiL5Ym/FVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=f9Bnku4j;
	arc=none smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A543A606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:05:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A543A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=f9Bnku4j
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-5863053fbfdso5446364b6e.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:05:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833900; x=1799438700; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RKdmP/idiAJZE3Vf9FAr1YphJZ8YqBSWNhFfF8Iy9+M=;
        b=f9Bnku4jqkRZjIfY5WGlN/4E69S7XM9dxVx/M18X45/Mf1wCWTacx7xUx3vE4fPyRr
         REovdudt8NyS+YKwovPDJPNWKOhWS8tuv7qO9nwmt/9dyfOixImMVSMSKLFbdoQ9LftG
         cL+yYm+OROlHMUiOL48my2nNZPLVnu6PMDElekW17dAjGDYR8uaWsNv61zAfTV6p6qU2
         7EqoJ5WQouinH19n3Z5m+l+0HDS2Y8XRGeXo5uB79r16xfnRLaauCP7Oqb6cvn1grE9G
         7cH8ViKo5gQu5tpW149ENDl/i9PfUt3x0CyonXXR7UJWc8QC9m7afDbjn6TlszhnHvSo
         KS+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833900; x=1799438700;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RKdmP/idiAJZE3Vf9FAr1YphJZ8YqBSWNhFfF8Iy9+M=;
        b=kdsrCu3i5M5PwoH5EpZllpQzIoqOPPbh7oCibhxrWqaLN+RhSJ/Td2KCfKUVcGjne8
         2MYtIP3b1CPsnGYOQcraS9ybgsde3t1Fm+eV65L/00XRb7uoh7NEK+smsMCl9lo/6ZBx
         P/PmQ7QKctlSSUjU59In+kS6BKzp3TZTPgpK4fSWY9rIffQrs17dUrWKf3LIwoe/QZIu
         fEjbqk8y6dNnNZddpKty63yx6LBfh3jVGxvS10TlrPkYh5YKGzFnCEGbjhFF33a8oY1O
         MNjwMHYUFsUrHjSfqKhA047JUxmMAuYrUHXH8ue+Nzl8vT0apPTZK1AfB33pic2fHzJ4
         4V9w==
X-Gm-Message-State: AB4q+uFLyLlVuCP50MEytYRFf3miAIycpowQ4Y3T8YnJMxJIrvaySThG
	CALMnDCn0Ub5YjC6eVent1vpcxgXLYrbfwvtnl0r2SJIpxJbCKO/CeVAn8t2wYQvJPy4Bu29PLg
	FG0YJEIs=
X-Gm-Gg: AZFdTZeBNynrRnXZot7GCwz0bKAyKf7NAHResnne8NQeiP6HhfgRNnTxH0Kq14xJ1pr
	tlcV57+6Hj3vmvupFWeoeLcZHpybCM3XSnZjoG3aG8mLGKo6uK6EAewQBsJcBsD3M/3KyTmOsIw
	SupigN+fe5+3RuN6D+rsfAGYgYn4j2U6t3+fsWhcM0WfEWCb1alfXK6vUlOUyvwqfaV5dtOhFEf
	GGi+E+BJLWkZqVmwnXSrttjyO64VMfS1+fJlNgRlYdvUPJJpojy+uVM1gwzbhQc5Zoa4u3hzqbi
	RfP53gqcz2ZLyA9riyiAAvE1w1tNJ9od4xOZ08ZCMzls2cj7jV93UAbYwWlkZ54J5HlYTI7tJoD
	L0vQ45eIEfxmUt4BFV93qm3p2umV/hGzXpK6pAbtSxDRXKiKOPgcxfo/+J55hI6+fnPM98XflSK
	m1YrVFEKK3tNVvplgTyiRMWBJIAYELYJquEI17bXkhpDIkxp89zpzLdkPqHSUIXWi72SW2xcuWo
	HaScdcGP5AuX2kk6H42peirKgd97OyrU89nnvAt87MItCyABn+Zd2F9/QU+zt462dchWDjNwsYN
	YDEdvY9cOIDVHCQrAB/BLdMUVpAgHy+V7+rctGRdaTR5+SZBzJAMGmHQ4qXnLsWvAGm0IrupeIe
	rpdA7fO8PTXuwpskSu0egNRuHVjntM8dz1H9CJKskrtcoYmAjFuVhWlsYNm9jK5nXu8Fmmtq7M7
	YqEkU=
X-Received: by 2002:a05:6808:5088:b0:580:42d4:cd12 with SMTP id 5614622812f47-5899c7baec9mr30789724b6e.15.1798833899725;
        Fri, 01 Jan 2027 12:04:59 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.04.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:58 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 06/21] io_uring/loop: check task_work_pending() before sleeping in io_loop_wait()
Date: Fri,  1 Jan 2027 20:04:31 +0000
Message-ID: <20270101200446.2885154-7-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200446.2885154-1-axboe@kernel.dk>
References: <20270101200446.2885154-1-axboe@kernel.dk>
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

Commit ef3a640da41c54572874f94a7a69a41d8df9cb51 upstream.

Unlike io_cqring_wait_schedule(), io_loop_wait() does not check
task_work_pending(current) before entering TASK_INTERRUPTIBLE sleep,
even though __io_run_loop() only runs pending task_work after
io_loop_wait() returns.

Requests submitted by loop_step() can queue TWA_RESUME task_work on
current (for example, ____fput from IORING_OP_CLOSE, fixed-file
teardown, or deferred fput() on io_uring files). Because TWA_RESUME
only sets TIF_NOTIFY_RESUME, which doesn't interrupt a
TASK_INTERRUPTIBLE sleep, schedule() blocks with the work still
pending. If the awaited completion depends on that deferred work (such
as a pipe write-end close delivering EOF to a reader), io_loop_wait()
sleeps until a signal or an unrelated wakeup arrives.

This was pointed out by an LLM while testing a change that defers the
release of bpf_link files to task_work.

Return early from io_loop_wait() when task_work_pending(current) is set
so __io_run_loop() runs the pending task_work before sleeping. While at
it, move the misplaced closing parenthesis of unlikely() to cover the
full condition (non-functional branch-hint cleanup).

Fixes: 033af2b3eb19 ("io_uring: introduce callback driven main loop")
Cc: stable@vger.kernel.org
Assisted-by: DeepSeek:deepseek-v4.1-flash-1214
Signed-off-by: Yun Wang <arsenova@a7snv.com>
Reviewed-by: Pavel Begunkov <asml.silence@gmail.com>
Link: https://patch.msgid.link/20261219034738.2729132-2-arsenova@a7snv.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/loop.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/io_uring/loop.c b/io_uring/loop.c
index 2340459164a1..c1a4cebda7cf 100644
--- a/io_uring/loop.c
+++ b/io_uring/loop.c
@@ -22,8 +22,9 @@ static void io_loop_wait(struct io_ring_ctx *ctx, struct iou_loop_params *lp,
 	io_cq_wait_arm(ctx, nr_wait);
 
 	if (unlikely(io_local_work_pending(ctx) ||
-		     io_loop_nr_cqes(ctx, lp) <= 0) ||
-		     READ_ONCE(ctx->check_cq)) {
+		     io_loop_nr_cqes(ctx, lp) <= 0 ||
+		     READ_ONCE(ctx->check_cq) ||
+		     task_work_pending(current))) {
 		io_loop_wait_finish(ctx);
 		return;
 	}
-- 
2.55.0

