Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833808;
	b=MppFdTQ6QWIfroTCBVVvoA+3LTzN9ZwwZV5lKXtd0xCjbNGCHWYfPWc0mYZQMLLqfrAG
	 tAk+hGhOwSGgx/S366zFwxzYObz1xge/9j8dUtDmqQ9lhAaCpV1+xLtgB0kv56rw8x8ml
	 8cfru6GJgFWSyYBcjNRn6G4d3drgBsX8+rKYLUZ8aj/UjXybkbGFHC7PFZL9H6uJWx3si
	 T5GvFOP/XB9N1Lgu0cmCXDl8ToxmnLXd8UelgP8CtDHyAqG3E/t+XXj63ss6LMj2n2YXj
	 A2uvkiDNbc9b69LXc3z+N6kfUBmZH48Y4x3NIQL2hP7ko4tOHIadh8oSiK5WKQobFrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1xFTqXG+wYtk3MZD9TANxTMWSANzQrmcRYp40Eevy0k=;
	b=0B+STpFsnhtoK6qcNrCha05Wzo+h0LusPQdwBvEn22sT5aKOxt19p0AndrGyBrAZyzVD
	 eJk8kAYLvWF3fGRpc2zPGJLGevHBal9K4+wpCWWTwGzUR4fJ0dvrAoT5ls8IMzGAZy5bV
	 cUMiGkE/8K4cBB6zid9N5v64SXNlWqruIrUYim2ph/0rHrwC6wPLfVFcao2nN6S2wJ72u
	 w6jZOfoOm1X3QsYFtj1t0KBP9el8mIjruwv2XSZBS5tqjTXmbsh7UMQQNNsCQ4UxjMC9L
	 zA36o0f4h5P/of7EPmZxjtJOoJV5bcvdvOAsnOWjqcTSj6aEha2M7Le6admcMfqz7Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=GlftUU1a;
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1104606A689
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1104606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=GlftUU1a
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-582f41d47d0so5102545b6e.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:03:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833807; x=1799438607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1xFTqXG+wYtk3MZD9TANxTMWSANzQrmcRYp40Eevy0k=;
        b=GlftUU1add3kr0B+WtNoj7irVit0OYFZDtZfc16jl75aOj6lP3lv/mYaS8Qz4nBvyn
         KFLEsANuCvC+Ope5z5NG7KSs7C2jC9E8eH4rO6mNDvs7qHSM/GGSss7b0b1fLeAq4EzU
         NVmSe3yiv+voK0UmgAHirc5ty7vasL3IkgAzhIC8GWq8nqsXm2HPSJDT5GefWTohc32x
         0fFLniQsIU9hVuSc0BjB3qNcwZhoKrAveUW7GRTSxide/7ALSkvJ8752hMkYtYietHdF
         FvZacuZmtc/JNK/RUo7hAtARaRGyN9GgMighHbR0PnxjhLpa+zKVhHuM6NVsXZOT4o6s
         Uvog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833807; x=1799438607;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1xFTqXG+wYtk3MZD9TANxTMWSANzQrmcRYp40Eevy0k=;
        b=D0dgc8Pzdz1huZwf/R7QrolqpN/O03SyeNN75lanTsP12JQnfT/pI8AZjkwiQILMT+
         sWKJOC2U0eBxgMDiCGwa/DvHfjdsFTvRVT8MSTY2IftnjzK2KO/614ILOFyvDbBsNj8D
         d/n3OipPpCIaN3llVhIDmGDhswT2B14PfEDFVrFQ9R4/VBJTbSQwIx9wXafRHT8fRvCx
         znkKvZW6CEVUNzUIJyvUYVgMKq9KXHcxtE+B8nKbT5TRssi6Kc2ErH86yIXbCz+6yN7z
         N0EGP1Fy0O0un7Pb5XP4ElvbUK9Zt6AZYRw41ziVTux7L8KMddyKJzAK+YAVu3DBv9mJ
         yRyA==
X-Gm-Message-State: AB4q+uGIJVqfLwOdO0L9bsfHDZHmeuw2xIdtwl5m6/97yqpiCzX1BFqK
	+bY3PaJM8PPWZp+JLC2D21QXHYEW5CTgkzzR6pGev98buXpIdjNWfkI3AB7uAP1P2aFUawvpvU/
	v7m1tKkE=
X-Gm-Gg: AZFdTZcX30TV/VepkqGcIlrXibwJfrUjPCjej5WVMQ/qbbenRnLai+Pe1Qdgs5PjVwA
	BoZ0Bw/qRU8qCcYk0u6wpvWOGlsTKB51ZhWx95hdHs/441dW20YOfGF5dOt3hDArEPBS3Aw8vGU
	umtFXN/lRHGgD5mPr89icmW1ysnyPxVjStuFqEgLw1bPBysLllAWZMKV7Z5nXGZHJNZDFhOK/jl
	Hbeh1BSyjZjHoaKLFhe6AT9ykfiZhD/Ifuu7X7nebrXoAyu2bBp41haZVwwcupN1RCFGd8zKY8u
	WIu4rZrx9m4GUkhCsV9K80xch04huYj2UrCLPJb3oNz9eqfVmuqY86lQBh7RfDFU3fNUG1zov1E
	9EFEIBWWzwNofrsR9A7YOXBeujwYPN/PVrD8lZfQRZoQstjMd7rBxbuGNflJomLvHRJsGTMtAxR
	bEpGzbPBq9zhefL9tY+Z5dDTSul+lyR+tNBwdjfpHi/Xgp2EV8b97rWKSqTutvpwS5a+rOAcKEJ
	uI82Td29eXFU8ebL454kYxQWB5N30JR+wBbqFKCJqOMZZ3nKAL5Q/TCstP64/Fq7pNWfqHLX3He
	6dL5AyzC9jOEFItIznq4eGaO5Ed6iO+Zdk1miWx+/nNuvPf3UztTlLcjCO+azJweFeLTwXn9rnv
	boGaCyjprZW8AMDn7nN4oQFSe3jj92tHrvtwAJxix8q5hYSwcwyD/Brcq2RFW86sf8AdI+otlvS
	7alVE=
X-Received: by 2002:a05:6808:5395:b0:580:4a63:5af4 with SMTP id 5614622812f47-589a049672bmr30613470b6e.9.1798833806859;
        Fri, 01 Jan 2027 12:03:26 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm30190160b6e.11.2027.01.01.12.03.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:26 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 03/10] io_uring/poll: don't claim a wakeup without getting ownership
Date: Fri,  1 Jan 2027 20:03:11 +0000
Message-ID: <20270101200318.2874063-4-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200318.2874063-1-axboe@kernel.dk>
References: <20270101200318.2874063-1-axboe@kernel.dk>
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

From: Kavish Sathia <kavishwer2301@gmail.com>

Commit 956777df0039358d52c33697e426effef25dd127 upstream.

io_poll_wake() returns 1 even if it didn't get ownership of the request.
That tells the wait queue that an exclusive waiter was woken, so it
doesn't wake another one. But the owner may be about to end the request
without handling the event, and then the wakeup is lost.

With two accepts on one socket, this happens if a client connects after
one is cancelled, but before the task work for the cancel has run. It
also happens if a multishot accept ends with -EMFILE while a second
client connects. The other accept is never woken, even though a
connection is waiting.

Return 0 if we didn't get ownership, so that the next waiter is woken.

A busy multishot accept can now cause one extra waiter to be woken. If
that one finds no connection it re-arms, which counts towards
APOLL_MAX_RETRY.

This doesn't fix the case where a request gets ownership from a wakeup,
and is then cancelled before the task work for that wakeup has run. The
wakeup is still lost there.

Cc: stable@vger.kernel.org
Fixes: aa43477b0402 ("io_uring: poll rework")
Reported-by: Syed Ali (GitHub: xuckless)
Link: https://github.com/axboe/liburing/issues/1704
Assisted-by: LLM
Signed-off-by: Kavish Sathia <kavishwer2301@gmail.com>
Link: https://patch.msgid.link/20261219122836.62140-1-kavishwer2301@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/poll.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/io_uring/poll.c b/io_uring/poll.c
index 379931eb93d9..eee71634d590 100644
--- a/io_uring/poll.c
+++ b/io_uring/poll.c
@@ -488,8 +488,9 @@ static int io_poll_wake(struct wait_queue_entry *wait, unsigned mode, int sync,
 				req->flags &= ~REQ_F_SINGLE_POLL;
 		}
 		__io_poll_execute(req, mask, IOU_F_TWQ_IN_WAKE);
+		return 1;
 	}
-	return 1;
+	return 0;
 }
 
 /* fails only when polling is already completing by the first entry */
-- 
2.55.0

