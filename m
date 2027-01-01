Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833807;
	b=GtfoBj7JJSTDPZQjXuE5FIeOxSCHs9TmBXt/O36wJnYm+kePi40t07eJ0788ku5lzbAR
	 Fhy6yS0em+zU9mpKjpjIJ2yH07AK8MBynceAGR5gXny0AKnM9UeEBw8wgFYCd7Qbhb2ps
	 /e+4FlIefhmcrm89Z90tb6wBAqp2pm+XLarYvAW/lUGtb0d30HF09HY51aOy0G/FolC/r
	 ufofm4SnWV65bOFOdd91zjd4Zew0LqMg2WxbS+e/+bTZXtk9vJKoEWqvh+6oLK1KXud54
	 ukVviYahmkg9j304A7RvGQohheIZl+BRNglwRmJGUQ4a8xPwYAmcxjuQnpVRNOJY00w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C+u8aJSBxbwcX6yr7vLE+gMvHztLtXxg/5ivKRlJtCg=;
	b=a0gRSa3uEtNcwWIrlETWxCFirTWLQIelWa/eTpXTVFXmwBpVjFCWh7Kcr4RuyUblnw8O
	 td/bVUlfVFhWx6Fb8mPPYdw5izz6Yy60QiAQOvjrvxvNHDh0Hmw1os+ll31xgRCwTOY7s
	 fYVJ51jL6WT+QOek9HMalUBX9+uTxkqTBayUyAj8Ld3mSAId6qQcBnt+bcXTnOjsX566P
	 FbBVF581ABt6TS0K3NJq4xZIY7OtNnpDRukH03TT+x1UuedWu5YXwJUFjoz/WSgYXOiDW
	 5pzaXN7NkNLdxWtdWuX26qkNxyEuAtth3JISzY4K79mRV+sBpCSmm0elYNRkQqlqQkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=PyQrfN3O;
	arc=none smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 411D5606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:03:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 411D5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=PyQrfN3O
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-4b28d9537bcso6190342b6e.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:03:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833805; x=1799438605; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C+u8aJSBxbwcX6yr7vLE+gMvHztLtXxg/5ivKRlJtCg=;
        b=PyQrfN3Os49N/fSA8jxvSez1msC6V16x2B0BYjBZ+1nZ8WqXGUOxASpEKFNpjH2Lmg
         Q77XfahVGP54zxa+9ewiQoYVvLc7rZptEaRdJA4UTymcQJk/QArSww+GgnbUP5/X4Fsa
         DAQLRkcp7SejxkQV3eE63tA4M9gh89MbEZIj5i39PBePhGEXpYD+uzajUS7tvdfuGjNk
         U9Mu2uNo/kJ+xOtgRd++jM+ZfRONJnG5FSMreP2CHMYSQcBeX9RDQ/NAlUIkR8LUmQiD
         Qqv3TXs7Phz5gXfyH6WYk4nHY3Z8JS2dj2KQB6Z0lp/7tO1OeeQHCldMNdMlMSXgRYGT
         wGVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833805; x=1799438605;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C+u8aJSBxbwcX6yr7vLE+gMvHztLtXxg/5ivKRlJtCg=;
        b=n+H89IiHVLC/xHI3P3ywjoKHDuI7+Ej76wrWK7WG6YcfuvYVIozlqhI3Z0LXU9BY8b
         9s2AOwIdob52TNqKbqJgnNSQoHDesD73R+9383i7iEcMKmwUHEMEWHAf88n1Rmv/cOV4
         E0Ue5PPvFc6dTruedmQI8KokWm+F84TqQyyZ2Ftmwil5mdd8mOssOxYlrQzIkvrrL7Rl
         +VUhXwQUaogC8Aq6QCCkMWRcOoGkPYUGXoeLVePa7HHOJhHl/nvl9LdhcSIhokyKfPIt
         nNIDOPGDmutwBDgRHOQTSMFSx8BkwlcE3BpRp9sKkv1/wf2nf8LQbFSuUnHc8P4G4w7T
         r2Mg==
X-Gm-Message-State: AB4q+uFTfidEBrCDn6eMHItWaJqM5WSw1fNvpFqhofAClJv0l+stou4l
	tw+YUHSPBwr3aJLZ+44b0meAi946vs4yUmiXot6VSW0OvTHSXX8n3l7QP1UfBVaGDvCCiFzX0Bw
	Y1sedIF0=
X-Gm-Gg: AZFdTZdTaERdOao+9K4yNiuP0PLFM/Pk10cEYjxeecYRI12I7xUeI+UG/VTOq2mOg7L
	3P2jxAZglK6wFYwZUI9kdu/23d0eAxVpeotthX2FTw+ykE0fVYhPwdcNQgtbQuwk1iKwbg0FcIg
	frlFYH5TpdElYMvhXCtN/H+ijHUbmUbpof0MZBOzLmvAU5ZwPUyZnAY9Pk7gSEUbtF3sbh1BsEy
	/eoZVJhMaM4rA5SqzkPKrqHFbqQvYuyPCNen5ve4NgRHvgXq6QYIBWrAnJFhELoq+r7Eyrp7h9k
	dU0UZYtrpzzuC1ay+Le+b+LnW4uZ26W22luZ2hNhfczFY1kvVW8FWj554YJe3SuhQebMn+Jpajg
	yRxHIXPB8ulSCpNpFbHrvSDRBSW6ZJMYEtDKAYLPRjbdgn6Cf9UJAjtI6LrFb+N7PJZo1KpPnoQ
	1PgucPt2bcAVYRnulra3wyaA4FLZ387Sge5ZANZwGG1HTTWMpoRTQ9R67Z5aQn6fMTogHoFBwx+
	R5Pdy4BnZjD5SfW5GQXTBWLfTEiunyH89flm/tuZ4jhHRhj88ECScoufziZv/IBsC/iP4cZjhGF
	fxDIMSTPEUoDSzLRCNL4KpxUnROBnFfKajE+M3J+1Hp2PfRyiLejKRgSbm5dACYQdP8zYcGNNmV
	thbM9XZA5H3yHFi2RHm+IDLUPl5fOm/aHM/gpkmMySRKFURuB+GqxrJUCZxelBgX4LnL67vYJKp
	aIWwQ=
X-Received: by 2002:a05:6808:10c4:b0:55b:fc1e:bcdd with SMTP id 5614622812f47-589a2d301fbmr20983780b6e.14.1798833805200;
        Fri, 01 Jan 2027 12:03:25 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm30190160b6e.11.2027.01.01.12.03.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:23 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 02/10] io_uring/net: pass on the wakeup when a polled accept fails
Date: Fri,  1 Jan 2027 20:03:10 +0000
Message-ID: <20270101200318.2874063-3-axboe@kernel.dk>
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
index 5332a1cc3078..fd73ee28c839 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1671,6 +1671,22 @@ int io_accept_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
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
@@ -1715,6 +1731,7 @@ int io_accept(struct io_kiocb *req, unsigned int issue_flags)
 		if (ret == -ERESTARTSYS)
 			ret = -EINTR;
 		req_set_fail(req);
+		io_accept_fail(req);
 	} else if (!fixed) {
 		fd_install(fd, file);
 		ret = fd;
diff --git a/io_uring/net.h b/io_uring/net.h
index 52bfee05f06a..0492f1020ddf 100644
--- a/io_uring/net.h
+++ b/io_uring/net.h
@@ -37,6 +37,7 @@ void io_sendrecv_fail(struct io_kiocb *req);
 
 int io_accept_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe);
 int io_accept(struct io_kiocb *req, unsigned int issue_flags);
+void io_accept_fail(struct io_kiocb *req);
 
 int io_socket_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe);
 int io_socket(struct io_kiocb *req, unsigned int issue_flags);
diff --git a/io_uring/opdef.c b/io_uring/opdef.c
index bbb62d2ab2a3..fa0781607dd3 100644
--- a/io_uring/opdef.c
+++ b/io_uring/opdef.c
@@ -576,6 +576,9 @@ const struct io_cold_def io_cold_defs[] = {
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

