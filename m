Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833858;
	b=RF3O61W0kA1Ds1Dbiz7nML3rMmVipLrvmTrbBhmcOmnqtfzGaOBEUWnoivgwOjMgVyDM
	 6RSPY36JG9Upj2yKvPM6Amh1nTTpWWCXedPE406oieX+S2Cn6eF7xp/HbjBJOrDLtnzLr
	 W4gn5qffOksagRwArPB9smEOwSNljfUykvAo6Ok8X/T09uNduIfZuGVqgAeF0mj+Ztrqo
	 JuO+vbB4m8h5zs8GbQImMSgrEXJ4DrvqpWytqrkB6y/sur/Aqx5a1PRH/+Lc+rp30NgmA
	 Ge08ord3qrLp6lTYpvEtO7kKDY8PRMnAdAnY1XNtcBciXBgrxaQeK+2O7M7drkgv4jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QDQWvVozhXd/bBouMq2yfn4ZnhibYm3ItGTSj9bwuyE=;
	b=GRfvPUL9Zj2/KQ+5dFmdz4vk8erdTq1qLQNX+yd+Nr59Q7fJU81Ch5RkmoKMVaRVWCWh
	 MyWnR2rjTx+SNIW/PEz3eKla/kN/Do2XHCJPR6208QKViacVcNzuvdYlgif9an6xbrFWX
	 hrBzuilL7eoz5uw6twBEoEwqNVx/7sPw1qaKqMM0ryLwPfRnp6AHXw0SLxd0BCOkdZGCc
	 5aKQGJH/3ygaeVQtbkQlYRTxRWL/PmniQaFpm8zbJmAXMnt7UerKZo7vAOb3i7YwPYaBh
	 sWcaj1lfubGiVF/bo7qag+918GcG7hvYSz9dPL/YVIWgQcyP1cwxGJZpYTvDYfzPjqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yIMUGDoX;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E26E606A689
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:04:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E26E606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yIMUGDoX
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-86869a01f0dso2978516a34.2
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:04:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833857; x=1799438657; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QDQWvVozhXd/bBouMq2yfn4ZnhibYm3ItGTSj9bwuyE=;
        b=yIMUGDoXNLyVPZ3TJHuaCSeTiC84s395KFTuXYaD6hcTexuIrbXi7F28zbRXXIoGRw
         NtO3NV/O/UfP5wynMjCRuOxhpVjz7DxvnWU6e5toT0uOKJ+pDm+56lzDjA/GBJJSA6nI
         bwup2OuuzzDVydT8OKUey6P57CdoF3fbrAHY81yhYFWWvL5JeIPPOQxLw8XRq2shIwcL
         AuAu7aSKh+jCRkW9iBcw/pK4oH0J7ZqRfV4YthbLwQxTWcBNSdiKN2Z6q2yi0whGQ5lb
         ssTWdnjhfu31iXaqNQvqwI3haCI3tFuXzZem87P1/jXzQua3skff/C8lnhcORRMwNAsz
         ubcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833857; x=1799438657;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QDQWvVozhXd/bBouMq2yfn4ZnhibYm3ItGTSj9bwuyE=;
        b=tZxyw1SYHj124u+B08tCYDWjQ0V3s626pNtO82YQ6QmH1i0fWfOO9DIt619eN0l5XD
         O1kV8U9VyoIwSL2M8Wks8eRSLATs+zHuH8RRtLsuKA9kCeUtJXxuRKKv9HytgtD66u0l
         ErmxbYVqJuVtZrMmcsRVRGnblXm9oP2gsNBQX8Qpkhuanx8vkOUxp5LWn0U70mYRa9gB
         D8g0BTCo83voKIxeK6Ue29wWm3reTxNgeCiuTiHDiU/WhJyCXvjcPh13yOUoWTQQkJF7
         zSkFMnyB4B3yhn6gZTVJBO9d1mpHM1m1CRAjZRwt4u432EeCqEskUsNwBKKr7fMrXTK+
         e0Pw==
X-Gm-Message-State: AB4q+uHK3JwgJLJcpHciEzoW1egfcYB9ncVR+dLWgKOl4Nf+79IfNo+9
	NvdtMJiH47U7TYNemiVYH+mTOnwZPUFFDVv4cxbEXh1HqTp9uwU6NRBrfJCUMHzKqLD0EPLxcJ2
	ngD8l8VI=
X-Gm-Gg: AZFdTZddoPcVACOWlaQhfJ0f5/dXjorOeESlO09erzBNXE79WfFPrJQwLhSGgJeS5MM
	yyLCpX5AcX5H1NeURvrGl7IiOQSAdAh/fJhYGxajajCAGbzzvZg3jcm7VhWNou0MtYEpBLIAG5f
	evtC7nKggeEBS7LiEZN6HyeJgAXvHmEy2iac3i5B1rg103+00LlOLgHlOJ+hipNU+8mM1LNoNoY
	zZkt/3WPdfsu78EVElFx6oL6ZX+UQWm4Ia04R55uYQ7cPRdEh8wuIuBGC28y9nmI5cFrM89Tw6D
	h86V4xwjI7dsG6GxtuLyR5jCknrjdvq3RdkG3R5EDyvL6r7e7WMdUpMhM7vwLSKKR+bEKuhv0aN
	IHNPfBl0jJyVM6XzIzPv68poIu4zNqkOo3j+neVqH99G6Z8rAFgeK6i38OpRad0HIhtVPW7siLu
	fhDfkpRDSnTCqVbqRnDlBOJl7U25qIc82sQo7vNweUhnbxAqIGRwa0GXEtUQsfzvpSiQmrMtlqj
	C/g3QPGVBEyWrxtpFNERYSkFrrez5IPu8M8SknQZlytsv+ZEhsM3THoy4lV1xcqFnUs1Y3e34YK
	3XDof8SDk66BCrGMdnDhsOZiZsoaYJpMBc+1Usl44IszZCiV2O3raFvjEAX830Lm36HJpdMKlc7
	7qGEeWIIoFjDHF73jMIOggcT2f3fBZfRu5ecKxmN0V1hQY9NPdvlRF2k/h98=
X-Received: by 2002:a05:6830:34a3:b0:868:a6e0:2a17 with SMTP id 46e09a7af769-868a6e02afcmr1369983a34.14.1798833857546;
        Fri, 01 Jan 2027 12:04:17 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm35251263a34.18.2027.01.01.12.04.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:16 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 03/18] io_uring/net: pass on the wakeup when a polled accept fails
Date: Fri,  1 Jan 2027 20:03:55 +0000
Message-ID: <20270101200410.2880912-4-axboe@kernel.dk>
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
index 14f7357a480e..10543a431d9c 100644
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

