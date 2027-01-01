Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833840;
	b=IlLw1H3V4ZnoRVSCMIRSG0xLTrd6JySHKURIdOa0z59DRWtNvmJ/P8Vt1i9ClEM3ylOA
	 9Na83OXV69ShPXnX2COCRdGG51tUcIR1pdLcLIevBDFAuZmBj6kbrOVCpFiIywzESD4+A
	 N/5mGdeO5OAPk+/TTag+2a98W5AZ4ZvbT/It3G5sULg8njJNtocthpKm+Tv83BaqR8r/W
	 L9pAwvR28H8AChJKC0ytMYbCNlo1glTwGE9BvAKTd/Jg0azdU60FoliK9fVXlBdSBioao
	 OdiCsCFRLWHwEzPRlFVl7y9L/Eaqh+QGdgb+ieOO/6hw+RMzg2RKeh8nFsOyH/McPng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dG5iWcdpcKFuL/mRT+I45OZSw+0cb3IgzIegN8bkMRo=;
	b=0ZgLWvKFLMTIkhCEDnLbD5ifAtc7xjBFhcPQwAgOigfcmHeidd6vDd8F95f2sEY+THxd
	 l63dZDq57n8ZJWrYxAX/J5vDIUjSUGG5UnCtY/uRDqLn2txNbXWVK6Tqt1HdUODFToM14
	 sZwqM8dgzKA2BvFVAgRW1VlHW/mGcqDSxgjRH3PneJbZdBo5iVaSBN+eiSudE+l0HT5tE
	 jU09TTFI7Iu9AejAVpd2qXWaEXBzf+cjiZwju7r0/swLtxMrzmiKQLXa9+Ubiy2ukb4HQ
	 u8DC3KJ6VKyiESgoEKkMqj2dQsjZn41V+ofGDEu6hlLABFQcatehmVjx3+V/8Cw6VYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=vb1AoCnz;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08BA2606A685
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:03:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08BA2606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=vb1AoCnz
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-732d3364b75so5050116eaf.3
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:03:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833839; x=1799438639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dG5iWcdpcKFuL/mRT+I45OZSw+0cb3IgzIegN8bkMRo=;
        b=vb1AoCnz9m4ohWB8Ajafyft6WlPwArKNj+JrlBWiYNkCqD/GLw0XzI0WtyW+h2NkXp
         qxK45J4wY+rnQDgqFeCqIxwNyrHFU0JZKJT/RiqYiX91P+AoBVdZipHedjEFFIo0JHZk
         MOHE19LdA91cRTO1Vx3RWgk5Mowtc/l7fepmYONwNLqNKJFE8Iw6xYQ4sw5/n3DeV92/
         REbH92X595610zQf3NVAXURWquXCdp594zxYxwpLheHJupNMaluIYsmw310PDYb9sBOV
         qxhKKt+T3NUJXiMuUdCGnoPf5w42zzdtMp+ibbWrlM++uSkDmaH0M4fHvVUe7mfnDxQa
         3Nnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833839; x=1799438639;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dG5iWcdpcKFuL/mRT+I45OZSw+0cb3IgzIegN8bkMRo=;
        b=YwTdixiaIdxar1aA6M+uVUyaVFwq4d4Aj8ucTaWE51c7qwxn3JffBwSp0xluxRPOzT
         YihK6eWfuE1I024iuUBl4Ed4Im1T1tmkUZQYxG7P7JQMNYL3k9OqGJ+VWrKvPNTauAWB
         1llF1JdJwUV9KxgS4dooFcKDThSncuR6h1U+zepTiVI4k9/hhUnvTL8ZPnM8MWn+W+ux
         3IFPeFrU5eLau8WXH37VLLd0sVUut5thtG+kQlB8x8zFI2TFOyMTV3NOWZtBC6RNwecw
         5BNF8J06o9h3J6VUGD3WwbdlacLkon7hp0HlEqsbC9cU3Io2o6vcQNJfSItZZAFwm07O
         qc+A==
X-Gm-Message-State: AB4q+uHD8XeqgRwJLYMJKdvSE5lyN+SoyT6kky0j5FihvYXkWGIqgK0O
	OuratC5X9KMv7dM1O3kceFDFwn+41KhV/gN0z2auQSc2A+UOnVtxy8x+yhgpY5+OpjIDMSd4SIL
	Urr1N6h4=
X-Gm-Gg: AZFdTZeChc2ILCC5m6Y/lnyL7pDySEyRIdXf7wCP+2Jns28w+8e2ff6g1ecENdDPX4m
	1fmw0hkI4881eq+WMTcwO0bRUz6HeUxqAySxl+NUZJ8nHT7Z+kUhEmsaVzeZoJHJQ5ZdO3xtuXn
	LVfYTOfds2+GyoYkQ11eBq9fb3shDMTnJ4iqdiqAbLwkWvHlCANx3k1pDrcdlGzQv0Frgru9mHx
	6mPNeCPPN0EoQWV5wFGzX7F9M0btv4iaIhoBVgsLqSfW06MZqVIdogt5RQmtd0tQZ/vxfSW7Eiv
	8+PjCMEgv652pYqMCkjI1q9fEA6YuqNtkC5qxYKJFR692y9aFWISxOSjZ+1g4v0Fu8EgzdMgkcf
	f6/lI0+WZrDTMtFZcq2j/1MdAsfTbyTdQFGSg+cj2l2c9oEXL0lptpPusY1T0G0XmboNWc/zToQ
	ijmzuyUAZQqAwOH4o5oFcfcRB3fypZHxlirlCgZ3NPjW05cqJiWN4siv/1nxpsTf0XTfZvhUisV
	BlMj0cxb4zwoZWuSj/acQjBS8hErtoEmB7/s7XixS0ylYhPXBRN7Pf1QmY0vXU9gLVePP7Hm3j2
	EzSg/hPr9eCPJIFxB8DF5+xTXDa9cATnzlvtBRsGkpPFEX5U2BfNA0oIF5A+5rqIx2p1kD0OcsM
	2a5nG1hCLd9F8rpJX6KWoiskuDsexLzEU99k7/xfyDkJehCTvO8b+2rUZciE=
X-Received: by 2002:a05:6820:a78b:10b0:724:24b9:ed72 with SMTP id 006d021491bc7-73ac561ffe5mr16812332eaf.41.1798833839009;
        Fri, 01 Jan 2027 12:03:59 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5220f0d9bc2sm24484373fac.8.2027.01.01.12.03.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:58 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 08/13] io_uring/poll: don't reissue a request that is still queued
Date: Fri,  1 Jan 2027 20:03:35 +0000
Message-ID: <20270101200340.2877106-9-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200340.2877106-1-axboe@kernel.dk>
References: <20270101200340.2877106-1-axboe@kernel.dk>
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

From: Dominik Frisch <dominik.a.frisch@icloud.com>

Commit aa744f9b77bf1b604b8cba9648cd487541c02113 upstream.

A read of a nonblocking signalfd ends with -EAGAIN after 127 signals that
the signalfd does not want. signalfd_notify() wakes the waitqueue for every
signal and without a mask. io_poll_check_events() then finds no event and
reissues the request, and each round uses up one of the APOLL_MAX_RETRY
attempts.

The reissue is for a request that io_poll_wake() removed from the waitqueue
and that nothing would wake again. It only removes a one-shot entry if the
wakeup has a mask. After a wakeup without one, the request is still queued
and can go on waiting, as a multishot request does.

Only reissue if an entry of the request is gone. A wakeup with a mask whose
event someone else took is still reissued and counted, and so is a file
that reports an event but cannot make progress.

Fixes: 6e5aedb9324a ("io_uring/poll: attempt request issue after racy poll wakeup")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Dominik Frisch <dominik.a.frisch@icloud.com>
Link: https://patch.msgid.link/20261228223547.67226-1-dominik.a.frisch@icloud.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.18 has no local 'events' variable in io_poll_check_events(),
test req->apoll_events as the existing check does]
---
 io_uring/poll.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/io_uring/poll.c b/io_uring/poll.c
index 68f18778b9b3..7ad866e037b7 100644
--- a/io_uring/poll.c
+++ b/io_uring/poll.c
@@ -223,6 +223,19 @@ static inline void io_poll_execute(struct io_kiocb *req, int res,
 		__io_poll_execute(req, res, tw_flags);
 }
 
+/*
+ * io_poll_wake() removes the entry of a one-shot poll that it got a mask for,
+ * but not one that was woken without a mask. Must own the request.
+ */
+static bool io_poll_still_queued(struct io_kiocb *req)
+{
+	struct io_poll *poll = io_poll_get_double(req);
+
+	if (poll && !READ_ONCE(poll->head))
+		return false;
+	return READ_ONCE(io_poll_get_single(req)->head);
+}
+
 /*
  * All poll tw should go through this. Checks for poll events, manages
  * references, does rewait, etc.
@@ -283,8 +296,12 @@ static int io_poll_check_events(struct io_kiocb *req, io_tw_token_t tw)
 			 * should be safe and attempt a reissue.
 			 */
 			if (unlikely(!req->cqe.res)) {
-				/* Multishot armed need not reissue */
-				if (!(req->apoll_events & EPOLLONESHOT))
+				/*
+				 * Multishot armed need not reissue, and neither
+				 * does a request that no wakeup has removed.
+				 */
+				if (!(req->apoll_events & EPOLLONESHOT) ||
+				    io_poll_still_queued(req))
 					continue;
 				return IOU_POLL_REISSUE;
 			}
-- 
2.55.0

