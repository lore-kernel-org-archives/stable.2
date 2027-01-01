Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833877;
	b=Ood0jpxRNWr/QcB75vOaXRLZU2Ryrcuu67SqKyEhmJ/HGSv+BmtABrburcgt+tjT1TOO
	 YRheuzauTiLLqEis12VWPSO7Yce83iCZxSNWTWVEHc1Dp1RgbeWMFVfuA9N2zxS6cpoo1
	 r/vl73n2SFXd5PmQZh2gLHt2JH/XiRFZLYxFP50bYyVVkVZKyAL57/9GdbW2qvVjr37ni
	 UzoeweKk28pRQEmYn3HEdesazcU+LwQRxwsRxtNM3Pz5wpFssiQ59QO24OPC76F7RlXEj
	 2IHYF+yPqehOg12NbVfc9/xarytQfhMTdvMdD+k3pgy37ad8msZl65whIuIxdHmeqew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3rRBCbD1mUGSrOY4tEJEbz6xq/QyUo89PRahdSiDXmg=;
	b=p0Yla8tJudOGgHOmD5YeuO4DRFOm0hUA8chUNj2ciBnuzYATc9dZWDR/XSLqjdLylWiN
	 sglBCwZsHX3Jw0Q1WPtfAIvl4E4HstMieIWPsFxAE9fbkwnBXB+i5Iw6dD0cy7ZHtxFql
	 KHgKnvp0yx+apT2owIiB5F+GlBKZwer8SUGB21uK67sV9Fudne3APqE/VyFri91NRuLk+
	 KYv/z+fy78mhBnvm+Us8f+nm5MFNJb7ubhAmCrN0SVv5ksjuRA+3twfX+Nr1/+n8izIfK
	 o7tOpbSzI9p9D/j6tkipsGjPBGPcLPZGOjDBbQpaAefK5TVXSIk1DNhQ8oGJZU7XdOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=VXwTP1cN;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90EA4606A685
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90EA4606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=VXwTP1cN
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-866c0001811so4027884a34.3
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:04:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833876; x=1799438676; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3rRBCbD1mUGSrOY4tEJEbz6xq/QyUo89PRahdSiDXmg=;
        b=VXwTP1cNArRqONy4RYcZlsXQOb/zXmAwfr4Omo2jQid1xAQG5/BDe03Uhsrhi6AJc2
         gRsMBXwfb9ut0tX7PK3bKfRJn6MsQCrvSSK7ZZsYBw8cUBsvChRPeMtQh0QQRyChww/p
         K2nBFVvTWgMpET6V8vgABydGH3+shE8ujZQPHYk3c7ronpF5pQwxDU0xxD8NLx5b+N4v
         7WSo6EayhqrnMO/FtKojWh8h5buzzn8CN+4xY1/G20njq3jL98V1MtyUaXBFBjbdU9zB
         UCzaBQXuysRzDJlAP+jR3U/JAmC/IzPrzXKgUoY4ncHwe2Ty54E2V4NVY0LIk65f4oOE
         3gUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833876; x=1799438676;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3rRBCbD1mUGSrOY4tEJEbz6xq/QyUo89PRahdSiDXmg=;
        b=E+WRMoLQHovceBzNTGwr6bDUlsFr2kzJ07Dl1LynOKn0n3OjVBMYEoh/g7Nn4Bi2+I
         tZ6k3mMhKZPSumjKH9hjp1LHx6pAAE2SJjCEeBSWr4AttgEWGIRiE3IKus8JZBPQ8gfi
         4KxTfaT+PT7mbWPHtU0opixiKZ1EuDH1FpMB4dqFIRwkPOaoI7HlP92nE7aFCdHmXnuC
         gzOVFA0rmqRYvQfute3G6wq775KTXGD9vwi0TN/18e9ETcqyjFRsiKn39LbwbPxLFYBf
         0ClgbkebOzot2c0hdVbO+8jPnbMmkpWDhAQZQhu5H8cM2Zt5UeLyrcm1y3cB+91oAHEJ
         Xu2w==
X-Gm-Message-State: AB4q+uE5pZsQiQIknClX85GJFspaJ+B0fFH0XrB+uYBT+sYmkCykT1b1
	a7Ij1cxpe5nXY3jU/pRN0Sl2IJ8extJ+4NJeKga9oUY3vgA65Ljpwh5rgtT46QfygQcf7xC94wm
	8cYGIKMY=
X-Gm-Gg: AZFdTZd7W9auXNPbA1/t/31R6Dfh723Y8dPUK6CO1qG6qG0K5ndPsB4Kpt2M3BqY1+/
	EL8fSwOXTEncWDrJ/ZShwxcq/hlc8KeWWbmyDuGRpEfn4IETrOVXehU7HKlGvy78fxJppYpIVQ8
	GipEtytwvbIbpy8ZMEtQqDdNFA4J6vvPyXvxEWKYYipwmAi2ufzoKM4to4Ta3KSKh+XLcH+rusH
	trjg7+n3zaeD/LAC4Y+n5F1IOJT01LptlmepXveOSGYOz4Pk74jmGPbSuSfQDJqTOa8QrukxWfd
	SyL4dRvcX1jEaefXDpthhOZHuoPOb91y2mkdT3ky6BupO5mAobhRVzmO1QU+4r28mZkssIFqw7c
	Q3WpjlzXAdzMMGpcSKCkjhVNW67+6O5jIlTvr/EJ7KFQZLR4hyGFAo9HYDOvSSzjajrO+3pyWRL
	0hfD/Juk5quLmwl/kFUwTyufWPQ2BC6Vl1u6BlEcclwQ8S9s4L2jzuoW0inx+40AKT248j6RsWI
	LrR5PCGmv/V/W9XqDsA+bqugYfvxaHoWNcAkL5WI6vr3lQDV1JA9nBu82ff2hS8NA6APPx5HWce
	Db14OEgo5US1oijhbFpgwfbRAZAjyIcMKMzULOrb3RudsWd7pt4RfKveDNoiI/A51OZzbu0a5go
	0rV9EBeV3ypeOKnCDqEiob3ABjQ+dgijtte+ac49s4q/X6qX/G7VkMslnHeyL4U7AKVufD8gUsh
	PDwrc=
X-Received: by 2002:a05:6820:c746:b0:727:f320:2109 with SMTP id 006d021491bc7-73ac45c5d47mr21164526eaf.15.1798833876667;
        Fri, 01 Jan 2027 12:04:36 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm35251263a34.18.2027.01.01.12.04.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:35 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 14/18] io_uring/net: keep waiting when a connect retry gets -EALREADY
Date: Fri,  1 Jan 2027 20:04:06 +0000
Message-ID: <20270101200410.2880912-15-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200410.2880912-1-axboe@kernel.dk>
References: <20270101200410.2880912-1-axboe@kernel.dk>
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

Commit f589bf8bcd6ec0e4df2251ceb02eece29b6055e2 upstream.

A connect that returned -EINPROGRESS is retried when its poll entry wakes.
For AF_VSOCK that wakeup is often not about the connect: freeing the packet
that carried the request wakes writers through sock_wfree(). The retry then
finds the socket still in SS_CONNECTING, vsock_connect() returns -EALREADY,
and io_uring completes the request with that error although the connection
is established a moment later.

io_connect() already handles -EBADFD and -EISCONN on such a retry. Treat
-EALREADY as -EINPROGRESS if this request started the connect, so that the
request goes back to waiting. A connect on a socket that something else is
already connecting still fails with -EALREADY.

On x86-64 with vsock_loopback, four processes with 2000 connects each got
-EALREADY for 7849 of 8000 before this change, and all 7849 connected
afterwards. With the change it is 0 of 8000. The same loop with epoll never
fails.

The bug was found, and this patch and its description were written, with
Claude Code, an AI coding tool.

Fixes: 3fb1bd688172 ("io_uring/net: handle -EINPROGRESS correct for IORING_OP_CONNECT")
Signed-off-by: Dominik Frisch <dominik.a.frisch@icloud.com>
Link: https://patch.msgid.link/20261227180545.76213-1-dominik.a.frisch@icloud.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index de216a30d045..6007400e04a7 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1942,6 +1942,13 @@ int io_connect(struct io_kiocb *req, unsigned int issue_flags)
 	file_flags = force_nonblock ? O_NONBLOCK : 0;
 
 	ret = __sys_connect_file(req->file, addr, connect->addr_len, file_flags);
+	/*
+	 * The poll wakeup that led to this retry may have been for something
+	 * else. AF_VSOCK, for one, wakes writers when the packet carrying the
+	 * connect request is freed. The connect is still pending then.
+	 */
+	if (ret == -EALREADY && connect->in_progress)
+		ret = -EINPROGRESS;
 	if ((ret == -EAGAIN || ret == -EINPROGRESS || ret == -ECONNABORTED)
 	    && force_nonblock) {
 		if (ret == -EINPROGRESS) {
-- 
2.55.0

