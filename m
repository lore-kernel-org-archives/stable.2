Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833895;
	b=n+mrrMX6tSMNzWYq6hdPRQ23oTTlRhwG7p12Hz7At1ijKv1wSY1gd2S9EkoyCv+v9d8x
	 ZtWjhzYvd9AhtlJgEM4LglXE6BPTNwUcjuN7rSi8WIKA1P5mPdyfaJT6oXBeHQUOGWo02
	 4aNTmQrZ4gSdgchFTHw+UnQ8DcvQjKIYhdufUnTG40mU5tvBxIvlspdR20wOtrVla90cA
	 +2thdrawDUsIwdrOswrrsjWrloXjrYjxe6sScENE5JufIUOituKO4ztEFiqHVurYLyhXu
	 /F2655hvarB1MP7uYw5aVpZuKSvt246SA5sUFxgtR4Fs5zfCLE1MqnKLgFA9bOSXpZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GwM3wP0SxKLEPK8J4o1ApshKQMZj83z61TUp4wz11go=;
	b=RiTDIch64KgF3U30zKvSHo93lOc6r0wLWeSOXXvSede++HVJx1FVGGQBJE29B6fUuP1M
	 DpDp9V+234F+ptjhm8V7lE7MmC7JAfM98gLQbKzh9yzJd4zG1UgoigJZttgA5O4M88s1U
	 8+hopaALFk0BPYqpKFXyqFIs9wlx4WZooqZa4FP4fsHcYyaQX+Q/iSxb0uGxb8aIRvrKu
	 7Ae20TFwZChTy9gvfC7MakfYqZq5sEfp2PVEv8n8yMHPQJ/KC+796W+axflO7JYEarnT6
	 +4ob73TvwSnNuZfy3ZbtXr0P1tJF+H4EGDzEl4y7AfucT4hqYfGtDfDbHBSeKWVGeUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eBv+tcKA;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B645606A684
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B645606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eBv+tcKA
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-86667bee4d4so5121053a34.2
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:04:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833894; x=1799438694; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GwM3wP0SxKLEPK8J4o1ApshKQMZj83z61TUp4wz11go=;
        b=eBv+tcKA3LO2PZO65PhKRFVNC4H9vbK4qos8A924BYOburEW3jWtWjwhpU0vBTeVQs
         L0ljWAW5ODulBa9j9TxyQRs8feDQS0OA0aar0TIz6VCPuG73cCWDBSvPypOVVymJPZCu
         wTC0Jnan8aw0zr0bMUNPpzQG1bo30CMEj1Gxxg5FCCEAH4TZ8vh39Nt8KOhhPa1q7qI0
         81CWQ6uLVQsl7fIRBFPos1XD5Tyf/+97BEBtJwb/VsaNmpFZCDDIwegeRYRdnFf0r6Pp
         VYGWHUMk3SSSK9oHT8UpRJSVuVY3/rT2NWeAhI7IT4zBGI8guAT7y1hcmCRa6BhLoKXO
         dJSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833894; x=1799438694;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GwM3wP0SxKLEPK8J4o1ApshKQMZj83z61TUp4wz11go=;
        b=NoKyoSEbaRyZhNxchlvR0MScBQwEormrEJyXLmIgv6U0xzFxx50DKED0emeXwTcJ1M
         PhivD+y++yCHOXzZtJhic6S3NZbVzxtGmvcf98l6G6zywsZvm/KWmzdJcsNV3xiBENGQ
         ZzG/Tk+z3ZNFzJSK2PB7V5TYMmAgrIEzVxZpE9im+RAeXLauxJ4ebZx6A1xU0LddnLy9
         vo+ooWoFcM2Hg7pQJmllp57+iDlixeRTjPsa8l/Ndi+kDV9t2FEbrF2fWzcEFPxBBo0u
         BHJ1qcU5FGdumV+pjPUCF788NeM9k9r0WxRHQUIFMMor/I0jYK0neLxlZAPEfb+bavUq
         wZ6A==
X-Gm-Message-State: AB4q+uFKZlRKDbE5Knma9S26yDRdsCV7uHqOdzmczLU+wYe5Ui8iALd1
	Y4TAF9WEBvWVNf4o4qLtI5qjLmh7WV0q2A7tQ4SqatUQhjZ28H2l+RVkEhoFVXkBnD9GDFp6JMc
	4T6mtJns=
X-Gm-Gg: AZFdTZfrOQplRHz5Fn1uqzS1aUub8tuyFTW9JqFF8bNB7B8YubbWscCY4MqHhUzV3T1
	mUE9zapSgcu/fBoFJRrxH0CSbBzG8qoJtsaSOQM3uB8TKq/87Eq8tDDXzV6vszqtgVH5G56eBXm
	do9ZLAFN3S2p+2iAdnYKm1f6PnTv4NLFV/IsIkvKsuKOZl6X1f+TnHVKADar/D8bygSCOmYFI3w
	wWa5tQq1MFDZEx1HUb22LliSVmOoTDh4w18mA0igwImhjvlE4pzYUoMEXQHBndRUqkPseHVneoA
	KjCaJRzNUC1SLH/7sVT7ntJu4A8yQQqMxM7FJBVAV7GHXi4sbKgShJ8gD9cFITwm4M90s2P2IlB
	OGitYOTzsH5j2dbfVymu2C7sPghuzJeJcBntXM8OQNEcKm2q35QMrd7gCW2YbhUkWOjW2ff/XZs
	CTnCsV7s9qjogwEeqVcLmU/FoswF8P/WQmO4/SVG01oixLu3CKXvfAAuVNqbhRGQ7khyXEHZwwf
	nioxgjFXV9EtVTZDuTtFL/DbF1JZRIJ1CNIfSFulViNz+I7R6Heu76AjYCFshYxlowpuSb64t0e
	VKylxChHfnNCjJTUDWr31BB1YCZqeJRa54ZqlFvKctII95Fe29zWxlgYyNdHgBWrFXl7RoZo43Y
	UtXx/RhsI7dXP8kmgPW3aEUcSCHp4kR4lE/2I9sTeLM6EIQDK96SaGRzV5Z7fMheFi7GwDfMDBT
	2cj/w=
X-Received: by 2002:a05:6808:c187:b0:588:2622:1199 with SMTP id 5614622812f47-5899f1fb77dmr27432480b6e.67.1798833894053;
        Fri, 01 Jan 2027 12:04:54 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.04.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:52 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 03/21] io_uring/net: pass on the wakeup when a polled accept fails
Date: Fri,  1 Jan 2027 20:04:28 +0000
Message-ID: <20270101200446.2885154-4-axboe@kernel.dk>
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
index cb1b7fa39127..a7415ba2d24b 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1721,6 +1721,22 @@ int io_accept_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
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
@@ -1757,6 +1773,7 @@ int io_accept(struct io_kiocb *req, unsigned int issue_flags)
 
 		if (ret == -ERESTARTSYS)
 			ret = -EINTR;
+		io_accept_fail(req);
 	} else if (!fixed) {
 		fd_install(fd, file);
 		ret = fd;
diff --git a/io_uring/net.h b/io_uring/net.h
index 51fda715d3c0..d9d3bd5bbaca 100644
--- a/io_uring/net.h
+++ b/io_uring/net.h
@@ -42,6 +42,7 @@ void io_sendrecv_fail(struct io_kiocb *req);
 
 int io_accept_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe);
 int io_accept(struct io_kiocb *req, unsigned int issue_flags);
+void io_accept_fail(struct io_kiocb *req);
 
 int io_socket_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe);
 int io_socket(struct io_kiocb *req, unsigned int issue_flags);
diff --git a/io_uring/opdef.c b/io_uring/opdef.c
index cf3aa2242cd7..a3b0c305d9ec 100644
--- a/io_uring/opdef.c
+++ b/io_uring/opdef.c
@@ -651,6 +651,9 @@ const struct io_cold_def io_cold_defs[] = {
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

