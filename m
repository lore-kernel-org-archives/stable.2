Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254960;
	b=kGEmgA7zyClBsWFUiJAzihzO9c/iv4v/CFqjCbsUGleV0WFhjYVmT3vwxCVIMbU8qtdq
	 QXrFglVw9byy14mkcJt8uGtDNTbmW+vA8x664pr67l8FhbLLI5hh9hFNSsRFcjNlPrcDG
	 SiWFyNZMHgY5qGCYn7JJFbH+GrvzAmCWT+gX1j4COte+a6muWd4WCFUkJMfve+KtKy6RN
	 ilhqWOAZRGwwBP/OTtEmW+PZF+R2zXwSXLbcL2L6JNGOKZVnOucp/NZdboxewq6bU5c9F
	 l+oOVh1dgiVPeIn/mVoOA1z74J5If7B1qtEbwsCXXFBfhaAMEEK3eD6U7I6DmphWa8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=izPHpZK2dDxDHf8Mn2gky1/ANGYodyGTEBBhACVOooA=;
	b=wUUgQQHLPyBOLdTmSXPNmMeBYYO/sCubO4ATf29eD8r3MEXCYetjfKsti8y3PdKH90DA
	 iggCqVKnngMKgP/Ge6jVpTE2VR8xCa3kcdTkBj1ofqcg+XgjRU58vfjARDmu+faE0BnWp
	 XWl9AZTESgeD0b9FEeempHH86cas3yn7n9Qdf9UVFG7fHZQwsC6r5UEp62O3u0qz8OFNP
	 jAX9uodXW99M73StvcnvTJfJXB1cp68G3OQLuJjCk/Iz3X8093i9TOCn6mwNBbRKTnWDX
	 PGE0/xS7vKc5mnam469Eh/lj3jGPMCyUtew+mW+uCjs6/N1T8QQcg4anq4tPy9P7hdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=f1WQVqHf;
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C4AB606A339
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C4AB606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=f1WQVqHf
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-48e9476e26aso1398037fac.3
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:16:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254959; x=1798859759; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=izPHpZK2dDxDHf8Mn2gky1/ANGYodyGTEBBhACVOooA=;
        b=f1WQVqHfqfwEWUi6SqcBHVHsy/sKHXl1zpWapq4PciZeJmIo1eFllhumy2Rvi2pQHW
         J72UAsWf+UqqLipe9CzDMFMJEVSAqE/qVhKwGkDk+vsZWGfhNta12xjRg+QldwqvsZwg
         Aj0svmfD0uKFtELZrs8i8dbayTcgCjl161GlT8LG4xFiNi5uN2isDdGGcqcTuqd1JwKo
         yr5EVkBpJo3bIXrQr8pJD1fxU8b0Uv/Qkw5mVRyr0o0IHoZusghfwBVhhPpffhVIe3D3
         ttHvY4+FvYEwJzvDB4OKYoX6dJEQwaBhNX36n3enb8ch9wD2hFbn2e0vpHbtjiFwjGZy
         2mLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254959; x=1798859759;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=izPHpZK2dDxDHf8Mn2gky1/ANGYodyGTEBBhACVOooA=;
        b=ad9wOs8YOrzLK3PJP/SnOIk/bhlifS6LnWIJyoUTW2vMQ4fun0148YJc2SnSIElWdp
         CuydZHSu4QN6XhPvYO4asyxFs/X90NMeTpNq5cSjAGxgxBvEiEGJs36oj3aznehoT23E
         spOoC7QP25KuCQFIjCrdNLrc03ioYhTWOEkVphcJJBTYXr3iGwrOIAigiyqwieVTIuiD
         AlbI/TdG1czh57mqn60Vt5ud8ZAC5rcaQcrGKbQ3nsP8qPhZYZTy87KJRd8t4ms/yQGv
         eG3T2VQnq3FQSDVNy5u1K3jtM7cnje4ObAcHlZ7WsTt6IMiPV1uqX0rrMCqD5obGq1l2
         Ub1w==
X-Gm-Message-State: AB4q+uEeR7DRSs3qRrnYfTJ6DHOcAElIpUV/4QXt2VAaa9sXsIgrX0KI
	sbTz8Odo9xY+HqzLW+pmciZC1wxNZSJkIJZ+uG9Wmgo9MeKq+COxjfPYWqDE6JpHmC6l0sCR4EJ
	mRvnYkNM=
X-Gm-Gg: AZFdTZcKpLTRKKWhG2dRlhdkU5xkJ6BCrMA7pnLeyQhRtJfH4oV/EvhO5O9N9q4r3ew
	oE3R6CwuvfDXdC/n07NUUiyYZiP/HIDYA+E3wC8+9JUZQswsNy4hv7kCooLgd8u8ed7wP3mzsSK
	2o/PQrf5zSYFmrQu8SqNSAPyPu3IUFYlWQJgWIAFaGybU//tCHn5s8J6fTDPcsRPSsSZzpHkNUS
	lShtcUEVANyOVN+3k/7GjJlCgDfOWUfX+SV2mcrA5i1dK0OibHCySKhkiJdpGNmddgO3ufkVqGj
	yng+SfZPvcMUIEJB3+i40I+f3O2XIfpBBOK8GP5yA6zffYr3nKrIz3SL2E/9oDme3a5wFTIqqIL
	ppXjkToEBh7frzzYRng0J6KzDcwIkmpqc+JRSxHr0fTEfE3qcwxfhWDONEFpthdJQWCcof68xX2
	InoJ4GRa17sQ2yF8utoD7/BkP0hhB7Hp1wjMdsrxMXU7nJ6YtcQB21WyJLRYpJueMI7WTzyesZW
	sElnFfShBJ5d1QZrltzWA5U3udOCw9LzAtCzYKh5Pez/B497KddeflqzJoA4joq2UllQDWXNXWK
	MkmQr6hpUhJLlWiy7/g0qQpcFuICZvXssjVz0LPZeUmGXYwzatpSXw7G9f0E7mKZAeG6DnNAHhw
	JcQFd3L9pMGH0sNWJvpXclQ19eATR7XXc+6yEhfW0U7aCq5oDBQq3dqBzOA==
X-Received: by 2002:a05:6808:538d:b0:580:3d1e:f6d1 with SMTP id 5614622812f47-5899dccf405mr11844748b6e.31.1798254959664;
        Fri, 25 Dec 2026 19:15:59 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-528f7acbbb8sm770588fac.1.2026.12.25.19.15.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:58 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 15/17] io_uring/wait: clamp min_events as unsigned
Date: Sat, 26 Dec 2026 03:15:17 +0000
Message-ID: <20261226031519.3145372-16-axboe@kernel.dk>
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

From: Yichong Chen <chenyichong@uniontech.com>

Commit dfc777925f1ce3d1e990c5da2ec6f214426c87af upstream.

io_cqring_wait() clamps min_events with min_t(int, ...), but
io_uring_enter() passes the u32 min_complete straight in. Anything above
INT_MAX is negative by then, so the clamp is a no-op and
io_should_wake() reads cq.tail + min_events as a positive distance from
cq.tail. The wait returns 0 with no events available instead of blocking
for the clamped count; min_complete = 0xffffffff returns immediately,
while 1 and INT_MAX block for the timeout as expected. Clamp as unsigned,
as io_iopoll_check() already does.

Fixes: 816619782bdc ("io_uring: move min_events sanitisation")
Signed-off-by: Yichong Chen <chenyichong@uniontech.com>
Link: https://patch.msgid.link/20261124055416.1641002-1-chenyichong@uniontech.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.18 has io_cqring_wait() in io_uring.c, static and with the
ext_arg already parsed, make the same change there]
---
 io_uring/io_uring.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 7dbda11e61f3..96c50b52f7e5 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -2829,15 +2829,15 @@ static inline int io_cqring_wait_schedule(struct io_ring_ctx *ctx,
  * Wait until events become available, if we don't already have some. The
  * application must reap them itself, as they reside on the shared cq ring.
  */
-static int io_cqring_wait(struct io_ring_ctx *ctx, int min_events, u32 flags,
-			  struct ext_arg *ext_arg)
+static int io_cqring_wait(struct io_ring_ctx *ctx, unsigned int min_events,
+			  u32 flags, struct ext_arg *ext_arg)
 {
 	struct io_wait_queue iowq;
 	struct io_rings *rings;
 	ktime_t start_time;
 	int ret, nr_wait;
 
-	min_events = min_t(int, min_events, ctx->cq_entries);
+	min_events = min(min_events, ctx->cq_entries);
 
 	if (!io_allowed_run_tw(ctx))
 		return -EEXIST;
-- 
2.55.0

