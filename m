Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512412;
	b=MoMYOyUN3NO7QVhieMx//na6rjPyTz0RWnCkZ7LEjkxZ1ooU2ZODJnr7+RQaQXC0tUtd
	 vam2aoiDJdse3DvLx8F6mYfDP8BWSYRAZ6KZK4HJa8Zp2qUn4C1Dy/R4/6TaEzh6p30fB
	 h4ghfmoPg3ZMyXr0LVVIIlG8YbvX/MzN1Jw14bl2sTXXJpA2FXrV69d0SKuiJmpwJkLZR
	 iFNllUr0ZB1MyubYBUUQwCSqrsdPCPegDkDjKDF3y2nG91+xqQhegxgHGn32sIE6sx9aF
	 KbEiY+Ya2axLtmU0igjjq6DBBdZi/OlqRIDuxyJZzq4qRdPZZKsfmgBxfAvPRc6tD/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tD65O7GpQeR0vtZrIz5dqDULpbeE8sgFOtcrpuHu0nA=;
	b=R+ufPzOc/cMDCx9xZ3JuKsjeGwLvl1g5EFPW8/BeZFo9s++nS0LaatmypqCwxTsodEyh
	 ITwPU+/AuU/Dktg4KKmedb6yhM7o8vlgvQzltW7+e95kDhAjMgtLhYcS0A6M0eJ5fDbrD
	 82/4NwFx/c1yr0fmh2tSiIICjz8C03l/Q+8kpwZ7e77hJSZVY3exGt97eQy9TnJxG+fOX
	 /rruCASoSJj0h2+T+0agzbANXQxnl2g/aEE4AGvk4v34BpOYmKMBY4d6RFbQ/V7nMdtaP
	 YDmWRCH+CkMiLWFuuD1j8BJ1kx4f0YEC2QndOMTmLwWboqMN+5BeDfmCd4+wAVmfBCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=G1Q6woaX;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B88A7606A31F
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 23:13:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B88A7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=G1Q6woaX
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-86103aaac12so1862849a34.0
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 15:13:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512411; x=1797117211; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tD65O7GpQeR0vtZrIz5dqDULpbeE8sgFOtcrpuHu0nA=;
        b=G1Q6woaXVP2ZyLitosJDXtzYmrDYGXICDTJjnPBGpEXTuUw4N3ai16xk30g+2CIf2n
         X+N9ugHGQE4cDWarvZS9JKz8ZQbxDrSTjIWNPduj2Od0EROnSrhmaB60xrCf/qNsnxhL
         hYzkjFHNjloEa5OqXlqG9moL4wv3GWPorsYsadXq1hX7DWkAll7pfyQHTUIfSQ9ceeAG
         /1lZNajG86bDcecIa3Oei5GTZapxxqYzLf3AgtQwDM3lVfHzYOCY09zLi1BoJIBzeiH2
         hwGhMithOjbDSNcEeMun88acms8cjSpPRHosTgGYmkjJLvITQdOR2NV/I/hxVMD/NVRh
         YwZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512411; x=1797117211;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tD65O7GpQeR0vtZrIz5dqDULpbeE8sgFOtcrpuHu0nA=;
        b=Ey4s1L/NGyX3BNFkvvi6a6RKAi1dxVmLHr4Pu5xyo+958yMVZ/tzNh4URhQWmEeBNT
         f+7kJ5uwrJ52Qs6ePly3gVla7Jyah33TIU9hrXN6OrP9rMQrS9k0NcqEwp2JNABXc+0l
         OciT0C+y9xae43cpU8NCl9uKLtCdfJUaJX/uWvWUA1aBw4I4JzzqV3WtCtdOCunBj1Q2
         focx0PwGrcKJAo4pEqZ1HDkAEwtvfZH+9H14621c60j7M/JhHr0ufIuZNih9yRBXpllZ
         O5NUkDBC/c/+7Rc/424jTiY+DIgEa9bENMucCuqyX2g2JRMwhdxBRrnYAje2NsormG17
         uTPg==
X-Gm-Message-State: APuU4Z/MYubhXpJY4rwHn6en/HH1iy3SYnD2nGkCNmlaNp37cUp/uyv2
	w9SsM9fXk5LAVeFzG8YntToaLzdmU0y1qtsHrtuohRyyIoZ0xPol+1AI+gMbOl0QIBkIG3rwbcg
	5e8pwt2I=
X-Gm-Gg: AZFdTZfcSr2mFlqzip/by4RlLvhGTbEBuW30F8tEsbQHy+dmo+n2kgrn6i4sGrTvY1c
	jAAECK+O7FPUyy2B+8dASPDxSeLM5R1A8WMaRaL2WSSXJWLiwzamgjdyM6sDUizIqHWlp2TuXi2
	hFYqhcm1y/oT81AGqm2IUCOcwuOppawfru0fbcjrZRP5A2NZ55Qi0syza1Xc2dojizAFBQqvkeX
	ZnPZ4bBGh+WiUN6V5OtLnasR+e8BZazD1FSqsWoAHyEW1DxCwoKcgHv78JpssneHqxIwO5eXKsl
	QHFjHRIrY6WoZIGJlmQkFa+4QPAtY9+KBwJf009ydN/6cnCAOm6qby4cncPhBRf6LSgApF0zu55
	dwpvTDNzkK06oNgsmfTJGj+1RSZwppj++WhLK4nQ81fXn5a7eLkYdtz1QJDYfOqxxRQwBZijmG/
	oo/iI6oL7SaHsvrL3KkytiiS8Im8Ue1uuUnSJIK80M18KQ1GmMDqJpq3UNCetNEkcdwpDlnixuH
	AXQemupeBbnqnJjZZhPaJj6PiITiAkol7+kFees/sPI+veWdYFhTXrF0nO3PoTJLLwX7xfV3QQX
	7NdbGxUbDvxkJeewYi+fkIRGf0MsB5/e7sTfFBr8VKoJ3IxlQ0FqbSpiBWr2FRIsIKmu3bq7rNy
	rtF5QqkHiPps5J30HjEretu5gxFDq6ZJmtDdY/L87ld2HaxHE+pAYRCJlzA==
X-Received: by 2002:a05:6830:4411:b0:7f9:555:1df0 with SMTP id 46e09a7af769-863f89c3c0emr4848160a34.12.1796512410888;
        Sat, 05 Dec 2026 15:13:30 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331ff6sm6269737a34.22.2026.12.05.15.13.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:13:29 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 12/15] io_uring: close poll activation race when enabling rings
Date: Sat,  5 Dec 2026 23:13:02 +0000
Message-ID: <20261205231305.4158103-13-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231305.4158103-1-axboe@kernel.dk>
References: <20261205231305.4158103-1-axboe@kernel.dk>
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

From: Andrea Parri <parri.andrea@gmail.com>

Commit e20a070b2a2ba35411251850c8969c1ac1838433 upstream.

An epoll waiter can hang with completions pending when polling a
disabled SINGLE_ISSUER ring races with IORING_REGISTER_ENABLE_RINGS:

        CPU0                            CPU1
        ----                            ----
        io_activate_pollwq()
          submitter_task == NULL
                                        submitter_task = current
                                        wq_has_sleeper() == false
        poll_wait()

Neither side retries the activation.  The activation flag remains
clear, so completion and deferred task work paths skip poll_wq wakeups.

Cure this by registering the poll waiter before trying to activate
poll_wq.  The full barrier in poll_wait() pairs with the barrier in
wq_has_sleeper(), which ensures that either the poller observes
submitter_task or the ring enable path observes the waiter.

Tested in a 2-vCPU x86-64 KVM guest with a reproducer that races
EPOLL_CTL_ADD on a disabled ring against IORING_REGISTER_ENABLE_RINGS.
v7.4-rc5 missed the wakeup in each of three runs, at iterations 177,
505 and 26826.  With this patch, three runs of 100000 iterations passed.

The bug was found with the help of an LLM, which was also used to write
the fix, the changelog and the tests.

Fixes: bca39f390585 ("io_uring: add lazy poll_wq activation")
Cc: stable@vger.kernel.org
Signed-off-by: Andrea Parri <parri.andrea@gmail.com>
Link: https://patch.msgid.link/20261204174710.131485-1-parri.andrea@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/io_uring.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index f10035424a78..e0a145071261 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -2370,13 +2370,14 @@ static __poll_t io_uring_poll(struct file *file, poll_table *wait)
 	struct io_ring_ctx *ctx = file->private_data;
 	__poll_t mask = 0;
 
-	if (unlikely(!(data_race(ctx->int_flags) & IO_RING_F_POLL_ACTIVATED)))
-		io_activate_pollwq(ctx);
 	/*
-	 * provides mb() which pairs with barrier from wq_has_sleeper
-	 * call in io_commit_cqring
+	 * The poll_wait() barrier pairs with wq_has_sleeper() on the CQ
+	 * wakeup and ring enable paths.
 	 */
 	poll_wait(file, &ctx->poll_wq, wait);
+	/* A stale flag only causes a redundant activation attempt. */
+	if (unlikely(!(data_race(ctx->int_flags) & IO_RING_F_POLL_ACTIVATED)))
+		io_activate_pollwq(ctx);
 
 	rcu_read_lock();
 
-- 
2.55.0

