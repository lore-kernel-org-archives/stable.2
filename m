Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833763;
	b=00CjYKr5aV3KmHKgQsAqAvTjPFE3rnPpiFiCl4ndxN6JAN6qiGRwgCbvfBheNKS1B8Di
	 1ZRR/ii7lPZQljSFyc0ofh+BuQApsbtlVWi2iq2HJuKjwqlAnYuO3Bz/JGLMGPZCDl7jS
	 HwErANCDK4uBvJNBm5yazOg83/u2Qs3NnKl072tBegkLPu949V22lWZiCtfkZCUIg3GUw
	 fd2M8oyFU0/PPDw1ll8N3m/9Tpy7gSmhSVmpqovfJTwSB0JSlhfNh5Cc+sPgKhO2548XX
	 BF/E8wlHc8kt2nV4/4pWqUF3Bthght8HIOvGnkEf3ruLmxVmWKO0zKpn9RRXJ6ZWPKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vVN14g5//vQXZQMvzPE11N/IlPtkRwqZZr85V2PYGHQ=;
	b=yPXcQPpUpD6T0EXCWqxo/OQK6q4MY6YJ6l3PwLo0ke7PNmuLLqpdgqmyMQrzyIG0uHU0
	 lqpS6f6dL2PebRMV3JWh3nULihoBSQuT4XBpEZwM9NHHawGYSUZvZqNnQQOYMCuSLGhYd
	 QaP+Zoi9Zr4Y8sstcSYfVbmmSi45YHyRg8S5+mv6nzRIOmugnI71OXsiUV/CnQlvW3m4n
	 jmjX5H0qaBqpSibJnYN1IhCTBukK2Gpk6LD4CflgiPeX8sSzJyRV8SnSB/MDkCpESI+EI
	 Oji8q8+BD4O5LJUAm0Z1+4Ab6tEggRBmKXPbjs/a72GjUlOtGJZLAkSV2tNUYhJWdQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=wVkr7CB7;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9462A606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:02:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9462A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=wVkr7CB7
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-732d3364b75so5049880eaf.3
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:02:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833762; x=1799438562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vVN14g5//vQXZQMvzPE11N/IlPtkRwqZZr85V2PYGHQ=;
        b=wVkr7CB7hikXwFJgnoaM5WL0VwZOFnMH44dWLmgtNBWLt/VY6Hggho9biPxVXK04Qa
         d9f62trlJm1Ce9dfPazbQ8rLc7zSNRmgkZs2IBA5W1vwWiVpfYufxEMalRhZU7IWR9HN
         s6OFcY3/WG7vBNFWaqLdYIaEjt4CPnmcWUOD9GpwVbECLie99z+dEtIYtj3fp1/8MFgc
         4VnDSrYJ8Tet+fG5Csp8O+/6UDWp+zbXSgEP8pqzhEjgK/VmKmdoT9mfg33M8rWSA8LM
         VgoQqytoO30y2RmE81y+4dsx9RxZtqzJCBlx3pzhWUtYNEB3CfcHY69zHQ2qk+6y5GAw
         MW8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833762; x=1799438562;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vVN14g5//vQXZQMvzPE11N/IlPtkRwqZZr85V2PYGHQ=;
        b=Cuxf0BTmnuTDrZyBFK6B820S/+KzPaa0yqW4dswvBENQlY5bwIHCT0LVmaR8HpTPR2
         yX8jSan8XJFzqq96d+oOl1bp1X6ibBDNyRjwbB0qfURbKn79YZ3VD0lLi28ZHoDU/GxE
         kpFA766Ffyx/OWfjuzYtp8Bm//VVpJioxfo0YcapVeOpSi9PruV6aa80WEFau+cL7qNu
         CSYjT+AMcLGaFPHBXGTWx2j9Qt1DolZ5e0nnhBYLxL0X/j/JZ2RTSQyJe0tFQCdzIdhx
         UGhDBkVoeAua6tTZvgprZQSMSCRv267U696cuUkUYChPzp1q7f7VV52n0KPt896aVCI5
         3l+w==
X-Gm-Message-State: AB4q+uHHcgr10WXKeqJ67QZuvmOZhjbW2Yvs7k2xBEiZG/Ae3rWujP7E
	/xO25nJ94qNrVREljqFHJ6NGR1AwxjlrTx55ImufNRgrv6mrDDKdzHAwXBLM/hogK1VF2Toc41k
	XxFggijU=
X-Gm-Gg: AZFdTZdbDHsuvaPomMHcUzvjsJbhEvEhKmKjqX8CekxsBgQTHwaoxaCJAyTsotMR8w2
	nWIYQY0k6sHFXM2k7fHosLAw3dEXaQLTHsOYp7dqB0/uP0DM7LflqUcCrz1iYiWwawaQT4LVWOM
	tTlJy/LcpUH/STcPVikQMahohXC5havQC21OTenujxcthpnZ9dxNYV/M62TDnFtnG/UjhmpSNrs
	bA2CQhOxRjlAWi7FIDreHbtXzae0+R/c9thwTe3N8TCkyUchTwAvVd2y74v6Hjw5jiTDQ2bDxd8
	CVEf85BymTnmFKlHYdBqBPtznFEM4105bMlspU9enHcHDZL8zthmwq9lzTEcUO0QJBR3BIqv/cF
	h6MkpOltSfWNNqDSSW7U/Ux0pyw7110zn5hwt0ndKwlVXq7fTEyPBc5q4O7LJQqm9OHnkyZEwLK
	Rkj4CHE6cQf0UvhD8MMilIVxsTCCE1I9KHR6OPlo10J4KE1Sbvjo+6l2otlRxZmwbuQOEpHY1LC
	MzHp51hOG8K0rIMgD80U5pP08BLnr/b8BC3FWsU0f5EjkYJh3IqxivstrCfVadms3tPf9eAjpEa
	LeCfoEQv0JvaadIFtbDo0YTckWzhM3+ag7Ym1pSnVtV+Ym1jyrs0wtpJZjF/DRCx/Y9Rd0GFG+C
	yLZnO0qey772RYJBBrBnTB7iW0tW4TBMJ0cEbfkTWalgbSiwVFrz9pGfd/w==
X-Received: by 2002:a05:6820:a65f:10b0:71a:e96b:d51a with SMTP id 006d021491bc7-73ac45c6239mr17503385eaf.21.1798833762512;
        Fri, 01 Jan 2027 12:02:42 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120a18a2dcsm34373783fac.9.2027.01.01.12.02.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:02:41 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.1.y 2/9] io_uring/net: pass on the wakeup when a polled accept fails
Date: Fri,  1 Jan 2027 20:02:28 +0000
Message-ID: <20270101200235.2868480-3-axboe@kernel.dk>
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
[axboe: 6.1 has no io_cold_defs, set ->fail in io_op_defs. Keep the
req_set_fail() that io_accept() still has there]
---
 io_uring/net.c   | 17 +++++++++++++++++
 io_uring/net.h   |  1 +
 io_uring/opdef.c |  1 +
 3 files changed, 19 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index 39e82ce75d51..978120cc9ce0 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1371,6 +1371,22 @@ int io_accept_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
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
 	struct io_ring_ctx *ctx = req->ctx;
@@ -1406,6 +1422,7 @@ int io_accept(struct io_kiocb *req, unsigned int issue_flags)
 		if (ret == -ERESTARTSYS)
 			ret = -EINTR;
 		req_set_fail(req);
+		io_accept_fail(req);
 	} else if (!fixed) {
 		fd_install(fd, file);
 		ret = fd;
diff --git a/io_uring/net.h b/io_uring/net.h
index 5ffa11bf5d2e..bad171637c54 100644
--- a/io_uring/net.h
+++ b/io_uring/net.h
@@ -48,6 +48,7 @@ void io_sendrecv_fail(struct io_kiocb *req);
 
 int io_accept_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe);
 int io_accept(struct io_kiocb *req, unsigned int issue_flags);
+void io_accept_fail(struct io_kiocb *req);
 
 int io_socket_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe);
 int io_socket(struct io_kiocb *req, unsigned int issue_flags);
diff --git a/io_uring/opdef.c b/io_uring/opdef.c
index 3aa0d65c50e3..e1bcc65f979a 100644
--- a/io_uring/opdef.c
+++ b/io_uring/opdef.c
@@ -210,6 +210,7 @@ const struct io_op_def io_op_defs[] = {
 #if defined(CONFIG_NET)
 		.prep			= io_accept_prep,
 		.issue			= io_accept,
+		.fail			= io_accept_fail,
 #else
 		.prep			= io_eopnotsupp_prep,
 #endif
-- 
2.55.0

