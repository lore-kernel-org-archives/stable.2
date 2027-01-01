Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833829;
	b=4vsVz+CXjXvSUlBRKdWK99edd3S56x1/ya9QLQEH+9OgMviFQE/9QGkLnykNfC11LCr2
	 756L1aKmKc78H8y/OsTcRNknVtODdeC3UgtSBJJYE1pZ6/iFmeGiLo1ilvB7VmpO+m+r4
	 9UNX8bL4bBbMJF3kmYQVgzvc5vrpkDFkpaBDOkDCVU0wdUj5rJbs7bASIWeY0MDbDoKfV
	 nsP1k1t/JYVQXgu3l+ey93feq6miJOHqTPCjocoSvT1Fo3thLuropG8RhC2iaiFaP051A
	 J6zhmIJ+Qvj0/jXqI0zWi4zSeSUJnmFDuxksyORWQOXhFkEc0uUWflryCzBjoR5ruqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1Ailmk/K5KSovuZ9fqhMCR8o1pczhilrm0aPVIpZL8I=;
	b=jIVkCtXJuraoXLJIcMvT8SkmRN14nCOCPVALID0Xlxr41VGUDqil84j+SRx13rdhZkpv
	 /DJga99M9URXNcjtNYRw7/SefKt8OB5pdmhLZo0byOxvFw9NOCnXb4cOAVDjQ3WgCJjyp
	 JMb/i5tADgOAvi62CGVTBgsUY/bEZYkPKR56whRLZqLFIk7Y5Xm6EorOZqwZg+r+ZOTt5
	 Tuu4wfUDHdXYuIsEZPkqEuZHjNFxFKy7qcf4us4HTEM3aHVOyxNnSHHlBqtj6L4E99mbF
	 PK3+wyRUYOonl9wVOIDYF+AvnuWIkT/2zYP62X4IuICJ66CTqRX3JFK8kG4/3qEkNlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Z9+FOeTs;
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FB98606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:03:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FB98606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Z9+FOeTs
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-580417d2c44so5169306b6e.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:03:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833827; x=1799438627; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Ailmk/K5KSovuZ9fqhMCR8o1pczhilrm0aPVIpZL8I=;
        b=Z9+FOeTssZzaPO2oXUbOseYhioLfs1WfvcEu9Mc+2JxGNES3VCr3JgX09tZM0AI4Sg
         Lkp0cEly5+JBOfflIEN0eJegELEN+Xp83Kc7oLRsdOdVnwsoNUUuuIjujiuSvLDUnGXc
         ZXgfkh7liQ+oZowxU5RnaxYFB6oYPWDS4jJMe+IaDAORsEiXrXW7PbEnrKbXH9/cIexV
         +YBSjo7eDk9rYXwm01JusdsQct76zwSSu3lg8Ot39YpmYaETWuZYnxuL/7lywrKLxBsa
         JwBt4zhIqFaryrr6xZHMkuOk3LY+cDINJr847MtqljQEqe9MKFghKM6Tk+iqqJ95IwSZ
         pk5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833827; x=1799438627;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1Ailmk/K5KSovuZ9fqhMCR8o1pczhilrm0aPVIpZL8I=;
        b=hZ+Iz1nvWxiWDCypkkqq9fVydlvd0cE6g0evPTmF2WPgXDoMBXC9siT929qD9rNEmX
         SQ2P9tndVgd46L1e6GAYohrWt87U2drwgHOMyY+kMkZy+HAND8tcJEkb9cZxdcNYZe/t
         j2Srrw1oq1xrFTkgmDc9IpItROfuvugQE2v54d0v4Uxqr4B52vyLwqljeEWX8hTkfv8Y
         APekXw8VVlokS7FraY8JNRKEIWB8O2cXCWsR//oGnuHlunew6XygSaCu0yShy8JCWxtS
         UdlsHHcNwPLYTFOmfQYhQlfZ2GuSuT+bf3EapbsN59xETR4azfNKMWpBFsX/MsOPO8V5
         OMNw==
X-Gm-Message-State: AB4q+uEyAiv8M8TvOXob3ZGV9GJvBk68P+mpd3z6M+ZKGvr0uqQkCNWl
	IQOBn1So09tLdA/QWU1ECbs8T+HP7+5RQTQMFCHhZU5AdMXDwSpiq97mx7Z8ae2SHo2IphJPbqE
	IhSA2pjo=
X-Gm-Gg: AZFdTZdpJyLzX5CE5H0zQcsVpbgnrQAKWxHqc1Ia2DI7j1y/YwcGhdYSF89G5Q3+Biu
	iJcMXMsa5Wk6m3zcnn8rauljUvH1g28UokLVHoO9J4PQUUykUptPsZ71zrCMSeAXcHmb9b24uTM
	rTzox9FLFQzDaOnkFub01i5zjpadI81tj5MOunPrnbQ3AQrGtSLirEdl3k1T7f7JaWldSMDLHVU
	8mcESuewnIT/1N108Htgfp+GSawwNqmxcCvR4PUBUS7rpfQTB401eUDr+k7R+bfLrx2v4vqx9FH
	pe/aVYtUUZ1jQUjis4hwHLN2CeDajXSURfcqE+MFpSQZHobhXwo7ZI9P0FFiBPOirSPhE+Tqcvb
	D58BcYWyBqwLinm3jghQxESDu264kQASXDYqoTMO7f/9C64QUlQKGI7NeJuFlsX7qtNcpZjlIRi
	JkqFVj6fofCUbbNs137Ja2y++kMR3vlTYWiKnpb+JHRLkxFtdXLze9lY74/AgcKSc66s9YosHVk
	BHnh4dMEtXy+4yOk1cP0dIrVVctSLsFxhxzdYqTmwx7Tz4Y1Y84+nZ1tcZAl54ES4KSGMJLWVG5
	0x7n+jNak4IMPcyZuJ0MbEZ1VGiBkTrLQu8ublbrK2s8eKUxjV6PMtKt2KEXkQTIce968pPdvW9
	+ohHwc1yoyBEqHMa4rVnRbC7BRrSzZ93JM7yfyT3/U2Qq1cJ67B+8bWPbWA==
X-Received: by 2002:a05:6808:f05:b0:567:e971:200c with SMTP id 5614622812f47-589a334ebbemr25797896b6e.41.1798833827190;
        Fri, 01 Jan 2027 12:03:47 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5220f0d9bc2sm24484373fac.8.2027.01.01.12.03.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:45 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 02/13] io_uring/net: pass on the wakeup when a polled accept fails
Date: Fri,  1 Jan 2027 20:03:29 +0000
Message-ID: <20270101200340.2877106-3-axboe@kernel.dk>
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
index fc1585e4d6ef..776ef485a841 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1757,6 +1757,22 @@ int io_accept_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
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
@@ -1793,6 +1809,7 @@ int io_accept(struct io_kiocb *req, unsigned int issue_flags)
 
 		if (ret == -ERESTARTSYS)
 			ret = -EINTR;
+		io_accept_fail(req);
 	} else if (!fixed) {
 		fd_install(fd, file);
 		ret = fd;
diff --git a/io_uring/net.h b/io_uring/net.h
index 43e5ce5416b7..7aad2b01dca6 100644
--- a/io_uring/net.h
+++ b/io_uring/net.h
@@ -41,6 +41,7 @@ void io_sendrecv_fail(struct io_kiocb *req);
 
 int io_accept_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe);
 int io_accept(struct io_kiocb *req, unsigned int issue_flags);
+void io_accept_fail(struct io_kiocb *req);
 
 int io_socket_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe);
 int io_socket(struct io_kiocb *req, unsigned int issue_flags);
diff --git a/io_uring/opdef.c b/io_uring/opdef.c
index 0a3b684d72d8..11d74f630f45 100644
--- a/io_uring/opdef.c
+++ b/io_uring/opdef.c
@@ -635,6 +635,9 @@ const struct io_cold_def io_cold_defs[] = {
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

