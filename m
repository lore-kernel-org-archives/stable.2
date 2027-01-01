Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833786;
	b=TDS4SE5zpcT2LE4A3fdA6wQXs8YFKWnGZ12IWRyaLsxLzGHwfDTyjq8EsgrdMa7erpr8
	 O97WYMAN+Z9lBHq1vRUeVCa5dF/B1iHKMtPuRr5Yl+BHtEws7AEZfMOCQ32d7niXNACfq
	 oS/nwN9pl2y305x1uDxwXslYQRqZq2VxIvTQwuYE6vLJZQ8LT40ZxkkA5uFajPn7kHL0z
	 QAIWh+tTq1XJtMHEsFbVgrrUXkmme4pB/fxwLMLVELgGR4CNw5faWbuiBngCrL6XTZFt8
	 frE6YmeLe2bKPzqXIrNLwP04PvNY4zvn+ePX2ets49S3f0u42mJt5KCJULT8sulJupA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bX8cBDZ5sEi6VIlHCWscCWIBeAlTQ2s6ONbqkPbB5MQ=;
	b=M1JAloX7VQzZB21nWbwI6Gzca1zRZNsAtcztvPz72UEmIoor59lvyT2D+HnB40hon0uM
	 lQrlNIt1xv3QUH5YvsL6qMky0BW7XGwqDaBuzUYJyskhEvuNoCjCIZkysDuh6FYqSJKo6
	 S+J9zXVy0W8Q5TgewWYiEpqAond4GL3grppz/SjBzrQgbIchxP0Gkmh4cMJrLP/IwQfpK
	 5YM6cXXMSPbvIW35K+l3uNK8vYTfzWwRDNtmR0vLCPgj/hOo0rxsCpCgDt61lpRDlCUKX
	 uB9VbqZt03SQJbXkpQZgyK4yOgGG2wde6g8f3gLGLt4FGPNWUaElPI1C5So8lHAvNRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="G781Hh/0";
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05C63606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:03:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05C63606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=G781Hh/0
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86662cef137so4584122a34.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:03:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833785; x=1799438585; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bX8cBDZ5sEi6VIlHCWscCWIBeAlTQ2s6ONbqkPbB5MQ=;
        b=G781Hh/0rZ45/LG/jZfbefdhIulM3U9rxCpjuOqQ9wzFG+liQPsTv7roRfjtnDn84F
         qA5k5HWthKZvE84gmObu0rPZ6QKAdILudZRo+Jwq5xjtyCzzM/QjeJW57Y9/JNBapHSS
         MSx47ixTea+HRjp2UkzHCW+ydWMs8wxWkAcRf/v8mAMAiSjvIsNB45mXpFGAkfIH2oQ5
         o/Mf1b+vysDNAArs7yGEmy+OJ8x6m4zHPnQMh02wLyuHBbcfmn4+qldavrN6ZWy+08+u
         Gg61B9ubDxT08aykxMk3AM5rKd64M+McPlUB5RRJhn+LXF6Llkr6Qdz+AU3KOffm/Sys
         1TPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833785; x=1799438585;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bX8cBDZ5sEi6VIlHCWscCWIBeAlTQ2s6ONbqkPbB5MQ=;
        b=dNDUukqI5sqeqH5/rxxAlIniD965eteUCdyddVWWkA32wXj7MF1rm86/ffv/p6482S
         eg+SwDSW5Rax4FmlzBowcLc1tfH5PUmDrx7wuKSy6BRpsP7zAvrjqi0YEjfOOZanK6mf
         /Yor1D4aZJBAfgQvXq97kqppyNADsdQ7di6SrhziENB4MRnwftDZr/rpEYiv8g1xVmjU
         kSa5KJlZJuHuWVptPx1KkDQgpA4j2/ALAZ95ufat0AyW2lPak9LhghRvugccFXYZkHOu
         B1E3KIvy7/XawrOR2aiW3240cMg7TIk07pHqus1OdBI2qqYerIEHLpyZ8XrnzlvoF0gx
         xkrw==
X-Gm-Message-State: AB4q+uFTrQlwRlkukZULh+tx+0Gz5GgxekeXg1tkAkL8H5W9TYK5yEnC
	Zk6fnbl2u8+MKe4s6lbMBaPU9mH0p0qNmCZKr60gUWU7Wa2n7vZQyUj8TmRtzAzvvA6YWt/tTPV
	IjZP0ai0=
X-Gm-Gg: AZFdTZc5lJl8JjmSNo8LD+H5cLInukKX7e8PpKzHo2MjoHhP7XwLgVURTNRMyDnrwdo
	5JMvkyOVp5TFf0epFQMwogQuD97mqgpwvgnOoeL56o7AdGYWyTS6SZBiWwuV9i5Vlm8Fca1AqPt
	rpLQ0vKoGNkRhX8ef5d2miW4oGt9bVwo78v3jhUj732vYRCzvhZim23/oIyePPwbSaQZNvAQrVA
	iFZ/hnZ+xwo1+WF8VG9EtMYDo/w6J1wMx4k72Egx+ARyAgS19yPJyyVTvOHfrNRGQWvRNickD5j
	TP5zdDHQAaq+JT8AsmKo5F+e1K0VwA0R7MhZqkmWw2EM5OkdsAgvIQQDpJFkw/XFMMAGHe/WDUa
	vGUPgvBc7EUIzzNt7EQOCiRDJadw7cZsIq0J1IAMws3PVZqz3V2iup9XCy/DWUy4YR1259A6iZQ
	7SSvIZmIKBEcvBxX9ZPpbEJKK7YM4Pt3zA+2Z/MsNWUZqeQYXbU/3fe6uSpml0RYs/mSKRbYFtg
	czwXBKlNdLnpLHvk8T9I4Mr6YBm5tMdrzSZ19AepJyjvKmWBrBsZ4egvW2iPdqAxiPkFAbJsWsn
	cxc84hgCFihwLp+HxZQ7c7ZvepIvbEd8zQR7G6eCAvcEx5++Zwk82yfJOuy3Dqk/NorPIvpkaN4
	EIh9R9FCHoBeV7rrW4gkkDOyRNPiCfWVW+iHX0C497xH9/mjrkqNlZWChqnEaQBHSIzym2YhHo3
	/1w0wh
X-Received: by 2002:a05:6830:7182:b0:821:a094:b26d with SMTP id 46e09a7af769-8668405491dmr28704131a34.13.1798833785007;
        Fri, 01 Jan 2027 12:03:05 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm36188620a34.10.2027.01.01.12.03.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:04 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 03/10] io_uring/net: pass on the wakeup when a polled accept fails
Date: Fri,  1 Jan 2027 20:02:50 +0000
Message-ID: <20270101200257.2871077-4-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200257.2871077-1-axboe@kernel.dk>
References: <20270101200257.2871077-1-axboe@kernel.dk>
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

Commit e53149d853859d3c3ca9d0b1a12e1c7a6aa923ab upstream.

Accept arms its internal poll with EPOLLEXCLUSIVE, so when a connection
arrives, only one accept request waiting on the listener is woken. If
that request then fails without taking the connection, no other waiter
is told about it, and it remains in the backlog until the next
connection arrives. That happens when:

1) The request is cancelled after the wakeup, but before the task_work
   queued by the wakeup has run. With DEFER_TASKRUN that can be a long
   time. The same goes for ring exit, and for task_work that's run
   with tw.cancel set.

2) The retry fails before the connection is dequeued: -EMFILE from the
   fd allocation, or -ENFILE/-ENOMEM from do_accept() allocating the
   new socket or its file.

Add a ->fail() handler for accept which wakes the listener's waitqueue
again, if the request was polled and the listener still has something
to accept. io_req_defer_failed() calls it for a cancelled request, and
for a oneshot or multishot retry that returns an error from task_work.
For those, a multishot request has been removed from the waitqueue
before ->fail() is called. A do_accept() error is completed with
IOU_COMPLETE rather than through io_req_defer_failed(), call the handler
directly for that. A multishot request is still on the waitqueue then,
but it holds the poll ownership and hence io_poll_wake() doesn't claim
the wakeup for it.

Fixes: 52dd86406dfa ("io_uring: enable EPOLLEXCLUSIVE for accept poll")
Closes: https://github.com/axboe/liburing/issues/1704
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c   | 17 +++++++++++++++++
 io_uring/net.h   |  1 +
 io_uring/opdef.c |  3 +++
 3 files changed, 21 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index 54ed63bbe07c..60fff31eef2e 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1428,6 +1428,22 @@ int io_accept_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
 	return 0;
 }
 
+/*
+ * If an accept fails, it grabbed a wakeup that no other exclusive waiter was
+ * told about. Ensure we pass it on if there's something to accept.
+ */
+void io_accept_fail(struct io_kiocb *req)
+{
+	struct poll_table_struct pt = { ._key = EPOLLIN };
+	struct socket *sock;
+
+	if (!(req->flags & REQ_F_POLLED))
+		return;
+	sock = sock_from_file(req->file);
+	if (sock && vfs_poll(req->file, &pt) & EPOLLIN)
+		wake_up_interruptible_poll(&sock->wq.wait, EPOLLIN | EPOLLRDNORM);
+}
+
 int io_accept(struct io_kiocb *req, unsigned int issue_flags)
 {
 	struct io_accept *accept = io_kiocb_to_cmd(req, struct io_accept);
@@ -1464,6 +1480,7 @@ int io_accept(struct io_kiocb *req, unsigned int issue_flags)
 		if (ret == -ERESTARTSYS)
 			ret = -EINTR;
 		req_set_fail(req);
+		io_accept_fail(req);
 	} else if (!fixed) {
 		fd_install(fd, file);
 		ret = fd;
diff --git a/io_uring/net.h b/io_uring/net.h
index 191009979bcb..935bdada14ae 100644
--- a/io_uring/net.h
+++ b/io_uring/net.h
@@ -51,6 +51,7 @@ void io_sendrecv_fail(struct io_kiocb *req);
 
 int io_accept_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe);
 int io_accept(struct io_kiocb *req, unsigned int issue_flags);
+void io_accept_fail(struct io_kiocb *req);
 
 int io_socket_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe);
 int io_socket(struct io_kiocb *req, unsigned int issue_flags);
diff --git a/io_uring/opdef.c b/io_uring/opdef.c
index 2d0a7db940fd..d3238413cd56 100644
--- a/io_uring/opdef.c
+++ b/io_uring/opdef.c
@@ -499,6 +499,9 @@ const struct io_cold_def io_cold_defs[] = {
 	},
 	[IORING_OP_ACCEPT] = {
 		.name			= "ACCEPT",
+#if defined(CONFIG_NET)
+		.fail			= io_accept_fail,
+#endif
 	},
 	[IORING_OP_ASYNC_CANCEL] = {
 		.name			= "ASYNC_CANCEL",
-- 
2.55.0

