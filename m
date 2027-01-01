Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833765;
	b=yla0AvaNlBg3HMNxWx4H8wuT6v2tAXmyIANBxbLewdPWdVy3o9i+VlSSO0INQvUJtb6X
	 L5o/+Flw7n4O4ZMPE1zsrR0zoBIwo5LWsSYMriQyDGY5a9m4brw70WMSm2F5Du7c+C9xu
	 +BP4yEyXf5fsKa6beUKge5AGV5SLA7ks93BI9bc0gyIorpVJAAfR1Hs/vKijfTDyYVnlU
	 Kx9bNplsCX2l2CyMpGN7WHS8RXE2ESeE8B7jwAgT1wLE6HyJXiRK63Y6Z15t9s2Mic5oW
	 sxnAaAMY3X5aEbxaJ4AgjUOhIAifupxxLfI/nDtEaxsqDH0uOq7abPm3LwzPdy4AkhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nEqGRnVcZwCCavHMqpqNpIHn6CUnxsc5I+9BMIX0cXg=;
	b=LXfDkmuN6kFSww2NqpYST0GmA9EL8zCs+dFJb+0w8nNzfWWDDDFIJn3CEeehz7/5G5ZC
	 8NJPSEcbbPCrDTYwYYmw9j25JBq8Ji+Q3PAy1YOQTEC0Gyy50fMBlClS25tn8SESdRaed
	 HhL3i0pN1xnR9xCTxWutLj8cAJepl2UUuwful4CK7wTTYf17E2d+sLCcpZOELXCnbD3Co
	 q0khwqraZhrOWEIVIK3nBLy5rUUhYztBdAVXR7CyT1as6QLwER8Ke0yQjGBTw/Dse7Io3
	 lRtYQxYQp6cPLgll6UBucOaXhUtcbk7VCfFKIJ05iXT0TjEOdMaFfF3hiaU/6II7l/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UDLqRxPj;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34970606A684
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:02:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34970606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UDLqRxPj
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-868794f0d31so1817732a34.3
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:02:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833764; x=1799438564; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nEqGRnVcZwCCavHMqpqNpIHn6CUnxsc5I+9BMIX0cXg=;
        b=UDLqRxPjM0lmRiSzAHvijQM71dEQKElDRE/1a/H5Cf8uk8HOe2pKHOOcM2qdB1hZTW
         Kugwh9eBfv/NhwvLso6Oyai70mWJ5cXnrGMS0JzXyoedbfYaJLK5rDhd2FoMMhqVSNUl
         gKVYeOkHX4O+ztnEmUHzUn8vBgcN98iA5iciZk8W5T7t9wfZkxNj08jJTENmtbqG76r9
         G0ehzqoe2UD+0hne3/33FM/46PzYPfK3bQUk9tLm0//ljBFDIh2vdxAmFpiPSYaatFqq
         9f1m8SD0tZh33NQQl5s5iRi+l826TP7/7cvQRYPCDh4CsulY9yl9V57k8Ddggjgq/FuL
         DLNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833764; x=1799438564;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nEqGRnVcZwCCavHMqpqNpIHn6CUnxsc5I+9BMIX0cXg=;
        b=wuL0+DKST21ZGUZ6wNQhqa3HC7hg/iGnJ/QQ+aLzqrFW5pp8V6a/0qgPdeCNg6vpie
         75H3UyjzVbpLlLHQgkVe9dP+E9pwDewW89v3k+Ox7z1D294gLAHwQ+wdwTXohs5dVXXi
         otb0dGbV18TacLJSvv3p8knLqrOZeZkbkdVsL27jbLdMi4XCgw95/wlITLmD6qkPYwg2
         Hyj5SczoMtwFVJQoE6CyifLCk+qC52CPqiRvJtb/PJDm3ziXuL4ERNhgUAYxcLJPFj/V
         eZiJex7NDX0PyYNlJ/385ynoSyLit2ofHQOfItXHU/L4gHHLKvaYuLJMW6IDBMWwtILS
         qzOw==
X-Gm-Message-State: AB4q+uEHs8pz7OpUyhONwfKjN6tB1krCAorje/0b9w1Tqf8jLDBUlAKv
	k+hF7kTnGnIHKOhHTYgSfUIBcFsXmbf9m7AXloBNWmeCbNG7DjQeJH86qWlrvS/KMklC3kkx7D3
	CRGIagQc=
X-Gm-Gg: AZFdTZd/wQg0qwf37Y14K08GBj+eaoVmbykgLWYJ8XfqTD75HNbkKNmlqA+dYXc8Mjh
	vLFEi8/ROVp5uj8CGeYnQPxBUULiYZmVNOngQpi0T3VvlDCC1jHfK9vhGs2wSgayTIkWKQqDkIC
	oikprfotbHeo9tCKZIXvlHKqQUOnaGJO0IH7htVcqljwT329nLYc5m3PP2nPm12ngQwbi+7Vi/J
	Sh5BnhGGGv1U9h7M+IOYCx6cK69aBMEJYcIZY+zBdVA48vA+Y9ZPXbs8o2bSLeltm4NGx9qrNiW
	eobINPviAcS/xugl6uVtGOe1qVXZhwLuXWiymXlbiEXrdSTU1pAe/pTjxbHyUAppOKm2O1oiQKg
	47cQx8QZqGEsF2L1Qiw0+20VX3CkNB1iRu4/AfUws7LP333x1FsFc4Bn9NCYfeMJb6wAuSp6k9i
	y+7xPkLUoCP3kmQQa+WbUUxHImIhiVUeZU466bYqdK67+vrCqo8fnspol0y33Ba6XufggHBsM5f
	7JTwrQ9V8Oxn07VRT6nIRPNN72RuHaxuv4em42/z0LI8W2KHuU7xRQ3UmB6xsre4AspSc4wGM7C
	YBitoMWzc0LRExcupNt3V46iEiJkBvmDxlhw98obQe5bBPVhhlg4Z2aMza73ZyV8f1tvYsJ8cgW
	lUZHD+dzmKN7ALJJHob49VBwGZ2g4SvnbpWFxQt1HMxDTQ/NwpZxBatyZuw==
X-Received: by 2002:a05:6820:c746:b0:71a:eb81:7717 with SMTP id 006d021491bc7-73ac69620d4mr19834482eaf.70.1798833764177;
        Fri, 01 Jan 2027 12:02:44 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120a18a2dcsm34373783fac.9.2027.01.01.12.02.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:02:43 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.1.y 3/9] io_uring/poll: don't claim a wakeup without getting ownership
Date: Fri,  1 Jan 2027 20:02:29 +0000
Message-ID: <20270101200235.2868480-4-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200235.2868480-1-axboe@kernel.dk>
References: <20270101200235.2868480-1-axboe@kernel.dk>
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
index 10786e84b372..4175e71fca99 100644
--- a/io_uring/poll.c
+++ b/io_uring/poll.c
@@ -493,8 +493,9 @@ static int io_poll_wake(struct wait_queue_entry *wait, unsigned mode, int sync,
 				req->flags &= ~REQ_F_SINGLE_POLL;
 		}
 		__io_poll_execute(req, mask);
+		return 1;
 	}
-	return 1;
+	return 0;
 }
 
 /* fails only when polling is already completing by the first entry */
-- 
2.55.0

