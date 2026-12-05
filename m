Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512377;
	b=F1+PL41GvMxEI/RaCm+d3fWO3D9TEyFL1ya9+/WoSdi5m1PSd3LFp1UyKYkSLcEDLl/L
	 GN7y0F1S13lOlrH/jYfkHV0Z5o9oMwKPG65zNorergDoP9vgDq2khgtoAEWz1Hw7lJPbT
	 C8arWUatO0iuvqqsZYIBZB47xz0YVHFZHz+A3w92pW18GCsOnDgrJGmTV3WMFpCuhrMGK
	 ByRy7pRjdSHdKdENbiH7b5Qas1Vdk7LM/xPTo4BpAIadtT/vrVJ/nU8nB3LQIZ+zR8Bpk
	 sl2YrQ4Zv/UKZlAwYltHQOnjHqYxETtwV3qdCPW9Fh6hzpp+w1OLiaTSQL/l9U/mt+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f9+0A7EthAJCf/vHofXAhWYGoijc5zlEg4EglnlGnLE=;
	b=A3hva3BLrpQ5vL79x/SSkLBhy49U7bJz8LSenR440754x4oHATvyO4R+8+kBIx1vVNNM
	 E/5eHOxmeifTuHs4AvsfNIOXrb30g2CjrfohruY5ZI9E/CeerooIJ9Q3Iq6WbgnJdWtJW
	 3PwQzAKxVBuHq+GqV+CtFC3FenvcwNJPSfyUBUxCj+hcqSeY0DphjuT9U69T665Lqgl2m
	 1a2nRYL/jOO7ZivEufqMUQ1tEd4jp8O2BwfR2nA7T1dZ+if43A1z89ypZMPD8MDuDPXU6
	 vPoQkEQbMtbXwAz2xPifrRSlDl/HYKKyiG3bjUyWTknyB5kf/GXHcKuh/nVjCPTPx+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=RpKddfFV;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1DC7606A330
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 23:12:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1DC7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=RpKddfFV
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-85a5455bd3cso1220251a34.3
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 15:12:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512376; x=1797117176; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f9+0A7EthAJCf/vHofXAhWYGoijc5zlEg4EglnlGnLE=;
        b=RpKddfFVTxymWh9f8NXMXUB7XUDTs1m+7YZnGripGj0cMS1q4coPfGGHVArYR0XXpM
         8fUnGFEHjLSW1dNyq84vMjiS0BMHsDKRTyTFfUpLzMkIv/xPq+qsOgwBkSz7zOuBXLpd
         QWoUAbVoMdxJbbzhgjZq3pD3lfefcyaUB80KTj4ly4m7h07qf1BDP0dB4ZfoJY8PTn+f
         MXCOAmimVuUZiTcFuNG2ke9PO/bVHqnOR5iHaNTsWls3ZetZHFcVyIthEwVXgoeu/7vt
         Q/aHiBICfHAGbbXhw6fBaujDXNRxf8ntGtCjb5vR2aZ3ecvVaZCzdYRwlT3FWDlu95gL
         caLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512376; x=1797117176;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f9+0A7EthAJCf/vHofXAhWYGoijc5zlEg4EglnlGnLE=;
        b=Jr7xUHfHFjl9dqOR4CYBWD46fOwoKI0rHpjUejdycep3UyIX+uEauvRfBqj68of2UC
         YyANHhPWJFq2F0XjKS89FjpwfkWNzC+8yKG57/8V4XFhv2rLi/jIe++41QTHrBq78w/1
         dMLwfrhz4QUjPVkjfIS2EGGeMghZlC3pnDYphAV/RcBJ4YEo7zGxTRLO23LWUZweZTtb
         dGBI73hA8G8iK1IFxbSoB5Z4/GJ/0KyJY/72Kw68/QFgAOwoOPLqAhXCL3g64h4YNjKp
         +c3BR7Vhqdl1GLb3N6y4uyU94gZ3WHvvSivpQpGuzY5n6mPFscKt9VCyQUbkNgsDT3Um
         yQZw==
X-Gm-Message-State: APuU4Z9I+Q4U62v5yzJEprJjhn+vKzzX6jRyb3nEd59lHLxcgUgBhPLa
	QUohsG2+GlcrOd6nFD5aG8GUqUfX6sdFs9tvZRYFXQBY4hp+1XWef2Cz9/ZgVeY+V0yUfR930l0
	RgWb//Kw=
X-Gm-Gg: AZFdTZeakQKFm8IYzvRmBcSyFvbW/yHnXKIyWvPcW0mpgGXg4lQ8NC+yKkzdxpPiB+9
	8fcYqSv1lj6zj8QYEAz6t/xotnKKhA82qQ53wevfUrHpXQEX4nMoWHeU/lc2MpKnCdO3pAvKKyj
	HSS0CpZ8KKNdsgXtkl4pjJ/YZFuEyt1CPz3OOnQ2YYPbhTsHanZBz1ydYUaeQFiJV7Lon+/6bkR
	AprMW/yCFsszLz7JwDKjXelgU9lCO/U1RN9rgnsV2eh7+pY2b8tkwP6JSGT86PiBIz9f2gEQKYm
	buJpxWBoS5oIO9tUOa0mCkjMfk1pHBPOB5OR+T6fcFrmkecgZwd51Ma2y82qHZDhPxYHZxh2F0T
	4K5hhthITdFwyeRGYWI3oQRqZPMYtl+21CYhn8D+ZO1LszwJkONWYOGbUnyIuejlRa0dwD+lXcX
	ngpN1otIuhgYStU4wFJ6j3X9WDBK1uS/nMIw7Apg1ABHJWUWrRbcgrfnLzPQI4yDGZiWofJ5VlL
	YEorFuJw7TLFTlyXaZUGI5PBvumB4H57UVH5LyHh7s4aNP3BMihYuaFdrKSmPkSJ6PsjyLJi3Df
	m89EGwvEWs2SE0gnapnBC89w2v4ElCKrToqqiWgOujnrXzrpxK5r00Vg/2jWin4E3KKCuhbXTdd
	gXMrLm3dZ/BWrgm0VpwHaYjzZEq4X8sudLBBP
X-Received: by 2002:a05:6830:4c02:b0:862:ca2e:918a with SMTP id 46e09a7af769-863f89bfcf3mr7095225a34.19.1796512375927;
        Sat, 05 Dec 2026 15:12:55 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f7dd42a8sm6279788a34.0.2026.12.05.15.12.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:12:55 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 12/13] io_uring: close poll activation race when enabling rings
Date: Sat,  5 Dec 2026 23:12:32 +0000
Message-ID: <20261205231233.4140988-13-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231233.4140988-1-axboe@kernel.dk>
References: <20261205231233.4140988-1-axboe@kernel.dk>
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
[axboe: 6.6 has ctx->poll_activated rather than IO_RING_F_POLL_ACTIVATED
in ctx->int_flags]
---
 io_uring/io_uring.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 11f7679eba60..0f5b7ce5f618 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -3200,13 +3200,14 @@ static __poll_t io_uring_poll(struct file *file, poll_table *wait)
 	struct io_ring_ctx *ctx = file->private_data;
 	__poll_t mask = 0;
 
-	if (unlikely(!ctx->poll_activated))
-		io_activate_pollwq(ctx);
 	/*
-	 * provides mb() which pairs with barrier from wq_has_sleeper
-	 * call in io_commit_cqring
+	 * The poll_wait() barrier pairs with wq_has_sleeper() on the CQ
+	 * wakeup and ring enable paths.
 	 */
 	poll_wait(file, &ctx->poll_wq, wait);
+	/* A stale flag only causes a redundant activation attempt. */
+	if (unlikely(!ctx->poll_activated))
+		io_activate_pollwq(ctx);
 
 	if (!io_sqring_full(ctx))
 		mask |= EPOLLOUT | EPOLLWRNORM;
-- 
2.55.0

