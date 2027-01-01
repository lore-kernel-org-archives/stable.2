Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833804;
	b=KV8PaJX/VyR7qTLq8ilr84nr/vomOfWVkc3Wri4iXo9u2TPq5NIBU8hIdrPxiOtTLAeO
	 xQ+XFvlu5ns9Wbl7O53GudldfLFql2Be1dgE50nQXeWHmazGN5M0Y/ZuxbaGeQvvdAF8s
	 nOKPIrTMFjui+OWq/nEXRP/yCwzNhsoBawc7GwB/PB5j0Yw6xlRpLxgN+T7FgiQ5GufrP
	 dcS7+sEYbdG18Kk+t8dxKEA4RxyFG2AO3HAP+rQ8CpY/CI2dG4DGJO9IACXCoEP2u7eho
	 6dfJJ4tCzJIIUWkQwTrI/7LrmMrkzMYt8gmzx9slRUMlUiI/iJJKmF2yNpnE5uCOn6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BdHTbLNqbTkQPLznqYkxRY6l/CwRnvhr9iEZP/VX2k4=;
	b=hmlp4Xl341b2V0Illt58BFUDZrrverWzFs5D268CwWHkG25KogzoIgXejJBw8XUUWOBs
	 lW1Nm8JpHH/qdxk8fD62xtBIlvPfdbIeBWj0WIrAqlor/6tmuFQA/Bi07SXEOmrhaG7AX
	 xiumlqOTRQ3jR2/Ow7Oymzamb65ubfH04ZzI00Snh44WHRb6XI7CRUT4Wve/xVzMtBa2o
	 E9yQIlvqCU7qvGWNkkXgpv00Ve/c/lvmL5+JQ/9PMhR8KmxZqBK2Wd7bgz68fnRSSb6yF
	 DgigGsMh3hbWWKmRJYPtIUSpA8fJXHPMRi7FiglKl528czrBB04sxL6dkCVyjF/CbDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="WHpLB9+/";
	arc=none smtp.remote-ip=209.85.167.174
Received: from mail-oi1-f174.google.com (mail-oi1-f174.google.com [209.85.167.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 060F1606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:03:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 060F1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=WHpLB9+/
Received: by mail-oi1-f174.google.com with SMTP id 5614622812f47-4b28d9537bcso6190329b6e.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:03:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833803; x=1799438603; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BdHTbLNqbTkQPLznqYkxRY6l/CwRnvhr9iEZP/VX2k4=;
        b=WHpLB9+/OjCYhHFbtr5DNDtnTtuQklYrrYJ0mnjAAUIlN4vRoA4kE6L5hQqQxVkZF8
         kG2al2XxiAN2NIVkJ6Bz2ftISHYIc63lFgz+0bge0bn2VbNVpzoPQimyWjN0+MoObLGJ
         n9louDr7j7E+hJu1SNqWsbIwBQ6G/txOb4twCVa79Q17iDp4O1aeoj+hYbcRDn+Cv74V
         owTrAItoVzq9lQwnQPOLh6vPYR/zCKoXjWPe5T/3yDg6DzqzA65Ci1Ag1bWindro/HPa
         Lwx4NNOHKGzUJmUcYfgZYmNqfS8wfWBdXiiu2r6a7i52y+YTcq63/j9dYgRutrybaqBG
         cCzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833803; x=1799438603;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BdHTbLNqbTkQPLznqYkxRY6l/CwRnvhr9iEZP/VX2k4=;
        b=cO2rPLZ3jXM08i1a0yV2WCpd0o5cn1I07Yw6T1WD/HSsp7PQwJwu82yMKkhfZQDMDC
         K2ie/sf7RButTKkiCRl2hsSzJxLhWlYGHkNeNMzJU1xndlCEhju89SLo09KpCH3GP/H1
         SuQzHzf6EiceVEtH7pLMc3I3CyNJKo3YLcbzHAwy9ryRWfkPXV4eM02Gjk8cgWptboP/
         ODUycOPzwv9V5wixKL+7D7VR671+/zLcrvfmNsoPviVf72zc6AxHRWOet15Nxhv+Hbma
         c5+AIxUTOBr+iCHY9ZwskkuMlSeUPd9nJEhvnL+IOjevwojmdzmXV9ev0cPRoxQgcume
         r6VQ==
X-Gm-Message-State: AB4q+uFASRv/bq176Gxbac9RCn1t9fmRZuxM021+2ZyztwShHPYCiPIr
	ILZExQqwZXPGz5n8tVLWMExTHHBJjUDRlNt33/RWKVRE9wneOtAF6e72ha8g9eYoGmHuIZnaEjJ
	yGAxv/lM=
X-Gm-Gg: AZFdTZfvB+UmKE6MRIdqIJH8VLzGhK/TBI8Jkw0Iw/AWyIRS7ULd0AHGAid90HN1HjQ
	ipAcAPb5nckfDlJZRGq5P9pkAL0IlSs/BUdI/p5wSG0q/2geJRzPFBPkNaGBjBfshlgDSJS7kfp
	6xzq+ToD3QtMu4aswOeVLlOn94E9HKwelkz9sINY26VlzAKflwQzxPRLqrNlXe0MYJzKZ+NCTbl
	vgS1Pji7NeM+a5hmDhhd2claUrEr42tdk8nVjS1wHfviW0ho/IkhdtNof2eGm4BN0EoNSJ1RJTA
	KR0CTfOsrN7jvfoMv6s3x+5l9YiVZARgrpOOUYlJb9oWe+w68BVYc5O7Wdr4YIizLkysAQOtahV
	cZ6iS7rGgZsMNGg+KV3dgJGZNBCpTkFSWa24wwjkzhXxXMBhcgdPe8wxm7WR2tZPWIO3LFiB9Ra
	+x9xYQb1Cvqaa0Ap2TtCWLfnDR/zjV2t0qJYiFuT6NY7f9+0LRosxEiiRQQe+RGk/xAswd5nAYK
	kNoxyLyeSRRPZxWLd7DDOkKUrZ/yqc0SalNJAGVO0RoXLPfzFWbSaR7FSOsEcM9AkUeTqBH0f+0
	Vm7UZnEiG3hbTdhR843DeytxYDrT9ilJX2aEWvOCiDU7sy0qtzsVVx4Xp2rK5XHl0fleBRvMU32
	FCHFfb8ddKEp70YXgMI6DJy0nvyUKTYymuUUnaTiybw/Y1MIySDA1WcSdLQ==
X-Received: by 2002:a05:6808:2389:b0:4b8:46e3:e229 with SMTP id 5614622812f47-589a33439ebmr21608001b6e.21.1798833803111;
        Fri, 01 Jan 2027 12:03:23 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm30190160b6e.11.2027.01.01.12.03.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:22 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 01/10] io_uring/net: send a blocking connect() that got -EAGAIN straight to io-wq
Date: Fri,  1 Jan 2027 20:03:09 +0000
Message-ID: <20270101200318.2874063-2-axboe@kernel.dk>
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

Commit 94fccc794e9c9f14f4cb94902726f579bed336cc upstream.

IORING_OP_CONNECT on a blocking AF_UNIX stream socket gets -EAGAIN from
the nonblocking attempt when the listener's backlog is full. The request
then arms a poll for EPOLLOUT, but an unconnected stream socket reports
EPOLLOUT right away, before the backlog drains. So the poll is ready as
soon as it is armed, the request is retried from task_work, fails with
-EAGAIN again, and so on until the apoll retry limit is hit. Only then
is it punted to io-wq, where the connect sleeps until the listener
accepts.

Commit 71537ed81110 ("io_uring/net: don't retry a non-blocking connect()
that fails with -EAGAIN") handled O_NONBLOCK sockets, by completing the
request. A blocking socket has to wait instead, and the poll can't tell
for how long. Add REQ_F_NO_APOLL, which makes io_arm_poll_handler()
return IO_APOLL_ABORTED, and set it for this case. The request then goes
to io-wq at once, which is where it ended up anyway, and a cancelation
finds it there. -EINPROGRESS and the one -ECONNABORTED retry still use
poll.

Closes: https://github.com/axboe/liburing/issues/1706
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.12 has no io_req_set_flags(), set the flag in req->flags
directly]
---
 include/linux/io_uring_types.h | 3 +++
 io_uring/net.c                 | 6 ++++++
 io_uring/poll.c                | 2 +-
 3 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/include/linux/io_uring_types.h b/include/linux/io_uring_types.h
index b9bcf8ba820b..2986ff12db35 100644
--- a/include/linux/io_uring_types.h
+++ b/include/linux/io_uring_types.h
@@ -487,6 +487,7 @@ enum {
 	REQ_F_BL_NO_RECYCLE_BIT,
 	REQ_F_BUFFERS_COMMIT_BIT,
 	REQ_F_BUF_MORE_BIT,
+	REQ_F_NO_APOLL_BIT,
 
 	/* not a real bit, just to check we're not overflowing the space */
 	__REQ_F_LAST_BIT,
@@ -569,6 +570,8 @@ enum {
 	REQ_F_BUFFERS_COMMIT	= IO_REQ_FLAG(REQ_F_BUFFERS_COMMIT_BIT),
 	/* incremental buffer consumption, more space available */
 	REQ_F_BUF_MORE		= IO_REQ_FLAG(REQ_F_BUF_MORE_BIT),
+	/* a poll on the file doesn't tell when to retry, use io-wq instead */
+	REQ_F_NO_APOLL		= IO_REQ_FLAG(REQ_F_NO_APOLL_BIT),
 };
 
 typedef void (*io_req_tw_func_t)(struct io_kiocb *req, struct io_tw_state *ts);
diff --git a/io_uring/net.c b/io_uring/net.c
index f830a728b6b8..5332a1cc3078 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1858,6 +1858,12 @@ int io_connect(struct io_kiocb *req, unsigned int issue_flags)
 			 * with -EAGAIN, like connect(2) does.
 			 */
 			goto out;
+		} else {
+			/*
+			 * Go straight to io-wq and have connect sleep, rather
+			 * than bounce N times. This keeps it discoverable too.
+			 */
+			req->flags |= REQ_F_NO_APOLL;
 		}
 		return -EAGAIN;
 	}
diff --git a/io_uring/poll.c b/io_uring/poll.c
index c1a9f697a023..379931eb93d9 100644
--- a/io_uring/poll.c
+++ b/io_uring/poll.c
@@ -768,7 +768,7 @@ int io_arm_poll_handler(struct io_kiocb *req, unsigned issue_flags)
 
 	if (!def->pollin && !def->pollout)
 		return IO_APOLL_ABORTED;
-	if (!io_file_can_poll(req))
+	if (!io_file_can_poll(req) || (req->flags & REQ_F_NO_APOLL))
 		return IO_APOLL_ABORTED;
 	if (!(req->flags & REQ_F_APOLL_MULTISHOT))
 		mask |= EPOLLONESHOT;
-- 
2.55.0

