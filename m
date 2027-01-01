Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833907;
	b=SOj00hFNEbYqEDiH0XcVFsv1O8u8bkJpaMCJtOynhdcIzOR6pTK5rhihrVrQQqCoeK4k
	 h2McWH9atIbufRhg51eeGKbocks2oZv9vdDGYEtMPAmxkpQuNX1kc6TaIB1YqgNrB6kvw
	 Ls2jpr1/Z7PKBLGNsvAllzmAxI6FcufKB/A96U8aaAgXFsWxgye//3QgNw85LINq1ydr4
	 lRliVaHdR3MvmvNCK46PQfNr4v0OyFHB5aM+yrWOyYx7cVF65zuTq2CUTX8nuO2hMZmfr
	 c9YSsKxq8fmbD8DXORPB5khKHEufX3GVG1bNjglDGo8hOnp9zoIcywpPWRP7FEsc/Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QxYVhkSGVNiTWgY6W+EZq4ihsQj5FtbQlSTsD6aSioc=;
	b=yazxg7N72naIfqbjQmNhekDUGhvU8t4IjJyGaaSw4jOtQwTZM/fxgMquQ7VoePpMnFE7
	 KWyapPbgLdytP/L3jH2IWyGhAAjNms5eC1izwZrAwPQeT9PGu38v+LJqACeIGMn2F3rnE
	 SgOyAzJefIzMt3BchuXMFRU3honDje2VpK2+S7+AFlxoyRnwMryzJ4DobajateKf+gAdo
	 2KsNvrXWEK8W4RLgSPS1N9UXeMoXbtc8ZZEomuYFd0Q8YNczSxQqBkbUHdR8+5wTg01u2
	 +fS9qr2POxfryJ6Lnj6RFQNpHqFhY6j5mvQTbRlSQOHVj3OOBuA62rRuEFfB9fC+WzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ZHHYrOcu;
	arc=none smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71994606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:05:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71994606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ZHHYrOcu
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-483c607ccb4so5884121fac.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:05:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833906; x=1799438706; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QxYVhkSGVNiTWgY6W+EZq4ihsQj5FtbQlSTsD6aSioc=;
        b=ZHHYrOcui/QqXaUmiwk37DdHOeNR0GTU2QpSPoGTnbPndQzVM+qGJxp9SFEESO/W3B
         /khrOJ9HpPrdnZeP4tq37x8PLiIQSCuwcFzM4vSSluZ22w5dIDvZMGKADCT07hXTklHy
         ghAmnXcnMU7Q9kLk+T/i5Dwnf3WQN7gHZyd1twWoREruWG9g9LuLdeTfRztXQ9a1Tcw5
         VR2Xi0hqLJ8Ont0SYAjvitXAeogoaT0Hz7MRDDvwXGmwjancyw0cA7IGBZYrJgY3q7cR
         wNbvaZDkAo5LfGprutN8tq1QMWKP2Ve9yh+TvfhSLIoeSKlvIE68inqJ5h7e2k+FTQqC
         QyhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833906; x=1799438706;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QxYVhkSGVNiTWgY6W+EZq4ihsQj5FtbQlSTsD6aSioc=;
        b=BZM+nqBaw8RHoyWNswiX6IuuK55nJ2RJYr011k6W7z5o2Syph09ioCkjvryFfV54Q5
         62TnsQTvNYxvm5SyYvqSNGXfKo5E0O4DKW17sa06OkU3cZ6o0m8UD1NFlFi9eVmLD41+
         yOw/ufUoOYeecjKg4VfsoomiYG1QpkhcaQSkvc+Tynp3YFOf2iOisSnDfXifYR5P2b8J
         enPX2dhfR6dRX2b2SauIZj/Vs/teLovwgbgBbrKozfeu5nCof8J7E8uqIGpmL07PC5+U
         tDc/r+1N/IaqqqXCIBv+Qohtcs1zAg3F11R+HgKdiagud7KXsyj9ombHNdAiVlf4gYp3
         ai8w==
X-Gm-Message-State: AB4q+uH71nDu74vnP/1mVByUXpK2wAveo3ZL0uK2x+PZX/5dt06PHX5E
	dNXHl01p4l8zQqmZQUiIOYPt0Wi/60/eI6LCFBnK1gU0r1GeIQo3pUu8DXZs7bFV4z6K7RsChX1
	0RQWmhr8=
X-Gm-Gg: AZFdTZfMizsCracCy94zemj+iE86+JRmYTrsmHBW8Z8+rTyhudmdfeakElgMKK9X6FD
	w/E1H/O074MNcaP4Gushcm+zrWy582zFIBmQeFX7+P8GFVALnxtuGdaQwTPhXsSAJ+m71GRjVAC
	fdAuGES/fpYOghT7a+0t2e/Tq+z0bA+kGX3kxutyYYOOh4+XhpS8KS4riGZok8711aW52ulLeEZ
	7He0yRyXWWo4Ox/QyzEVDXPIQuH02Ipj5BxLZdWOhsUXuo+7s9D9djmWry7RpBdwcITx3Z1Y9PJ
	4vaiaz/k4hQ1lCDDNonB3Irjr7DD9UmKGSHGdeTWG3NGEBALdsEEgSgM1zUzpngrM8z6bUVnFN0
	+yrhUrqes3zb56GvqKndE7RCVB26z64MxG4EdvrInZ75d7xUPChU/K4YPJ0Hm68qVUxJgqfS4GK
	GtW/jhfeTv6ItaLFpsDQB8wRGx1C0Rpi/S10qCDeP72pzRFpBWn1JO4Eltlct23FxibC+Di5JS7
	5ok3cRQzHMHFh7nBS9wAZ7JgtVHgp9k66rugtui1JrCr5CqIIg/lrSsUbEITVKWkBA0LhMMzzZ8
	PFQbix9n2k9kjDR7lSw4OqsHvD/y0Yck8/G7Kt0cRcuA4a5turm/mzbj0fKF1IxID4mhSv7uIrQ
	Csu31rT7bTPbCKDvpNxWdGdT51TKnR6NoTW0BjNUEWjvC+rk8kFkyu/KDhiYquztm+1nYliVUPI
	fvXS4=
X-Received: by 2002:a05:6808:1902:b0:4d6:90d3:e189 with SMTP id 5614622812f47-5899d3b462fmr27944568b6e.50.1798833906510;
        Fri, 01 Jan 2027 12:05:06 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.05.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:05:05 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 10/21] io_uring: don't get stuck on a 32b CQE in a 2 entry CQE_MIXED ring
Date: Fri,  1 Jan 2027 20:04:35 +0000
Message-ID: <20270101200446.2885154-11-axboe@kernel.dk>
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

From: Sidong Yang <sidong.yang@furiosa.ai>

Commit b8d0f9b9c426a4a647e4292f1ac5c79f8f5d0244 upstream.

A 32b CQE doesn't fit in the last entry of a CQE_MIXED ring, a dummy CQE
is posted there first. Since commit 4f3c75125533 ("io_uring: check for
room before posting the dummy skip CQE") that is only done if 3 entries
are free, one for the dummy CQE and two for the 32b CQE.

A ring can have just 2 CQ entries, which is what setting up a CQE_MIXED
ring with a single SQ entry gives. If a 32b CQE is posted when the tail is
at the second entry, the check fails no matter how much the application
reaps. The CQE goes to the overflow list and is never flushed. As pending
overflows force later CQEs to overflow too, no completion is ever posted
to that ring again.

Cap the number of entries needed at the size of the ring. With 2 entries,
the dummy CQE is posted once the ring is empty, and the 32b CQE follows
from the overflow list after the application has reaped that. Larger rings
are not affected.

Fixes: 4f3c75125533 ("io_uring: check for room before posting the dummy skip CQE")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Sidong Yang <sidong.yang@furiosa.ai>
Link: https://patch.msgid.link/20261225032131.1539912-1-sidong.yang@furiosa.ai
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/io_uring.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 9122e4d1c82d..4d343a207b67 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -805,8 +805,13 @@ bool io_cqe_cache_refill(struct io_ring_ctx *ctx, bool overflow, bool cqe32)
 	 */
 	if (cqe32 && (ctx->flags & IORING_SETUP_CQE_MIXED) &&
 	    off + 1 == ctx->cq_entries) {
-		/* one for the dummy CQE, two for the 32b CQE itself */
-		if (ctx->cq_entries - io_cqring_queued(ctx) < 3)
+		/*
+		 * One for the dummy CQE, two for the 32b CQE itself. A ring
+		 * with only two entries never has that many, it has to post
+		 * the dummy CQE first and get to the 32b CQE later.
+		 */
+		if (ctx->cq_entries - io_cqring_queued(ctx) <
+		    min(3U, ctx->cq_entries))
 			return false;
 		if (!io_fill_nop_cqe(ctx, off))
 			return false;
-- 
2.55.0

