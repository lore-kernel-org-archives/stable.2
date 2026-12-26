Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798255009;
	b=arZFirx+8l7yqoUs4cpWTT0O9HWLl8ZkTOzZfvCVX+70icqXiv9q2y8NnZrMBeiuQ9Ug
	 /iPNWVStkl7GkU1e9qgM/F/Orsq8+beNbTuO/wjoyOvugIRe+kCRkhUSQ7Er1g26Zf/RI
	 5lP37D44Y/PFJ7r+DUHzjF7SDw+Gv7d6ZttXVbJyioqNm9+68L32qr372t2DUyHGe8L/N
	 4y4BlWJHB93j2V4DQvni1KzrMymFfuWwx1zVwB6jxB2Dx/dQ2H+nyriktjaCNbkVgZt5l
	 hnB++IUm4/4KeGcYA0yT3ZMB5Xp1ufZiSDUpuHcdAbt+yDU4LvRbo4zjfTbugZ+uK4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798255009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f1vfHAeZ5onN/8izccZ6zr7Oq0gnSiKpawdB0wuFDec=;
	b=102nA+itx1ly9Df9PklFSR8Gegp84I1vScuCIoSk1RPyC183rdrgPrdn5IXkgD/dUprJ
	 KEcsn4UqA8S4E/g468o/Ev8h+ewYKUp1ck0QwPjASCVPgv6umHWTf9xso/tBeb9ODvmHe
	 c/CR8wQQO6apWzMQPgZ8g4yQj4pEnJJuX/wg1OAlRTShCoRn/6QQBd3VjG2b+TvpahiPJ
	 x/GcBnv+ipUSXnxogNn6jKL/R2gU4BUoKzmVClauBLFmIwiJqYQV/i2v9aYSwLluu0n8X
	 ZMbZRza1koYvKWSmF7mxqZ8nv8tB2VhLoGipqMurmb+gAnDnrWhwnQ/EwG2kKYXFBZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=VgPRxOvj;
	arc=none smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EB02606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EB02606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=VgPRxOvj
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-4b190cdc9feso2216716b6e.0
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:16:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798255007; x=1798859807; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f1vfHAeZ5onN/8izccZ6zr7Oq0gnSiKpawdB0wuFDec=;
        b=VgPRxOvjQNZBptYkMwDT/Nb2B9z2Gdu3E8C+q5J6yHyzulwUgjzLLhxikP+6aagedv
         hDAvj+zkJUCwGW02DmLA3EKAT8oHrf4XX4MHF0eGbxJKmb4+QH7CQINqxRR4gdA87BOc
         6JEyVbZJqq3DRusj8mFSz+1Bbg7M7RYtttV54wX8f1JbesS1zcJjQr/jlbuxMNvBdSp9
         FWRbe2IwFsuFGEfXsizytPt+u8cmHuh8ZcQTDPKeAIetbjykdGXhoEM/6fIRK2KMDxuA
         VWQikc9ndWIK4e7vNiNIhhSP9OZ+nKVz8fCnr9tiXZC0mhmuvBlZ/oTft8Y78hGVJu8J
         bupg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798255007; x=1798859807;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f1vfHAeZ5onN/8izccZ6zr7Oq0gnSiKpawdB0wuFDec=;
        b=XOdcZjXzm3HlpXwQDR0PKlo9W9S6O5LLjVy18W2Oo1asBO4ACcUff6OQ5lQ0f+cJkT
         UIvE8yaWuupu7QNvzekcV5wxlSMm04RWQipRIZ15MDXAyLLWl/jrvIs7wikaGAAeEPQJ
         fKeoCbkulKB24EJXdqBs+r8MBksHoWSjC2ZpgxqIk4wByILjkUFDofLZyY/MtinGfpAP
         b2T+vbSWobr7KxAFyGjrY+HQxtXtY55OF8r0kUUI+JqEvV/IcAL//9mDNQ3KEnNbwiVW
         frVsLJlKHWKrnbVzG1RI3aGpPIVmRMFFT2tox+ROC4gV6YT2X4EXCxNEaL+h6ALpDONB
         KKHQ==
X-Gm-Message-State: AB4q+uF3/v7tETB224Kl/NpoG3LXM7LnFoOS4Va8XukuZoGf+/0QJ8m2
	J3Yu5Kc1ruewfLhwqKUMPP2SO1GVVGzWB4FuGqDLBueHO87tczPMUcZu8bcZL3b6UGLr/jQM7/E
	sXO+zw8Q=
X-Gm-Gg: AZFdTZdelySMwSgy8IFjMJm7/Dps9rMiyk5WTOxy81I03m9T2NBKvG3Ezn94aPrFqyI
	3J/9C3EBedZ/QYgGLaiNUkmbV7oeLtwVnyadkTwEObwrG8jn4KZyDblmqSFBRPZsquWN1tAvyBW
	q403Y6LqJlvb4//3cmkoaTGar+3VDm2qDkazCf9dQw8F3ZsDR+zCew1gMI/ORghtYeQ0FLsRbuL
	p4Kka3nOMt4/wdgpWGxoTdMJ4bmB/fQjyPnyYex7kjFqcbBtvo50ZQs5+E5GLR+e/HnBcl2e9rp
	y/5STKURNTl7TyjdzgxnEiOtyokYEU3qW5IbpVHCiBLhvR7kQ+lmIGeAOWEWGkzP+wdOr2B2Tmo
	LT1f0dSMPGRLyWxf5oDti1UQY9eY/82s/pikdT/gJLPQOnSmq8olMIJDaPJE36vA1AlzevG7e5V
	Q9evEvguvNKY3II7N0aCsX+fdZshczTfUcw2uFiC0etFJ+KZtY61jhF2/b7I9ETIDxhv4Nx9Y58
	/Zv15PwNvgm+GC7crUmtDmrPcoUObCZAWTT0vdFHP9zTUytrjdpzSqcLrY2aP5YVj9JiOIm2RxC
	BMNIASnGOh9TYS2gxi+em7CYEWArON5u9NC2aoPL7z1NjHPK8KYEiUy+16nef2VBnnwcu9E02cx
	q01+CAGB9IKHrcHV0u7KzN9qTIMKqROO+FRzgwRR/zWUa+psssO5lMnWTYg==
X-Received: by 2002:a05:6808:f05:b0:580:3422:3bdd with SMTP id 5614622812f47-589a2a2997bmr10474032b6e.11.1798255007676;
        Fri, 25 Dec 2026 19:16:47 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm15222319b6e.11.2026.12.25.19.16.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:47 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 4/4] io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET
Date: Sat, 26 Dec 2026 03:16:38 +0000
Message-ID: <20261226031638.3146773-5-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031638.3146773-1-axboe@kernel.dk>
References: <20261226031638.3146773-1-axboe@kernel.dk>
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

From: Samridh <samridh@modal.com>

Commit 7f8ecf0eea7b8508bc0abe0d9460f9da9663ca2c upstream.

io_net_retry() lets io_recv() and io_recvmsg() retry a short MSG_WAITALL
receive on SOCK_SEQPACKET as well as SOCK_STREAM. On a SOCK_SEQPACKET
socket with records a short receive is a whole record, and recvmsg(2)
returns it even with MSG_WAITALL. The retry appends the next record to
the buffer instead.

With records of 50 and 100 bytes queued on an AF_UNIX SOCK_SEQPACKET
socket and a 120 byte buffer, recvmsg(2) returns 50, while
IORING_OP_RECVMSG returns 120 and drops the last 30 bytes of the second
record. If the second record is 70 bytes it fills the buffer, and a
linked request runs although a short MSG_WAITALL receive fails links.
With one record queued, the request waits for another record or EOF.

Only retry short receives on SOCK_STREAM and AF_ALG. AF_ALG sockets are
SOCK_SEQPACKET but have no records. An skcipher or aead recv(2) waits for
the rest of the data, and io_uring needs the retry to do the same.

Sends keep using io_net_retry(): kcm_sendmsg() can return a short count
for a SOCK_SEQPACKET message and continue it on the next call.

I wrote this patch with help from an AI coding assistant (Claude Code),
then reviewed and tested it.

Fixes: 7ba89d2af17a ("io_uring: ensure recv and recvmsg handle MSG_WAITALL correctly")
Cc: stable@vger.kernel.org
Signed-off-by: Samridh <samridh@modal.com>
Link: https://patch.msgid.link/20261217-samridh-seqpacket-waitall-v2-1-8b677b928ef8@modal.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.6 has no io_net_kbuf_can_retry() in the retry conditions of
io_recvmsg() and io_recv(), only the io_net_retry() call changes]
---
 io_uring/net.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/io_uring/net.c b/io_uring/net.c
index ce0627f3fdb0..be21db4d6279 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -128,6 +128,18 @@ static bool io_net_retry(struct socket *sock, int flags)
 	return sock->type == SOCK_STREAM || sock->type == SOCK_SEQPACKET;
 }
 
+/*
+ * A short SOCK_SEQPACKET receive is a whole record. Retrying it would append
+ * the next record. AF_ALG is SOCK_SEQPACKET without records and relies on
+ * the retry, so leave it as it was.
+ */
+static bool io_net_recv_retry(struct socket *sock, int flags)
+{
+	if (!(flags & MSG_WAITALL))
+		return false;
+	return sock->type == SOCK_STREAM || sock->sk->sk_family == AF_ALG;
+}
+
 static void io_netmsg_recycle(struct io_kiocb *req, unsigned int issue_flags)
 {
 	struct io_async_msghdr *hdr = req->async_data;
@@ -912,7 +924,7 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 			}
 			return ret;
 		}
-		if (ret > 0 && io_net_retry(sock, flags)) {
+		if (ret > 0 && io_net_recv_retry(sock, flags)) {
 			sr->done_io += ret;
 			/* msg_name and msg_namelen are filled in, leave them */
 			kmsg->uaddr = NULL;
@@ -1012,7 +1024,7 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 
 			return -EAGAIN;
 		}
-		if (ret > 0 && io_net_retry(sock, flags)) {
+		if (ret > 0 && io_net_recv_retry(sock, flags)) {
 			sr->len -= ret;
 			sr->buf += ret;
 			sr->done_io += ret;
-- 
2.55.0

