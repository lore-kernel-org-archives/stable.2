Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833924;
	b=OPXue6VmMmUifnx3YEk2a9UCwTGzKxsYjpQ0v3MlBionURYHNQQ0GpXg+2cqnYFU6LqG
	 4Rct3QNoKYDO+4K34qQPCpR151vODeJBJWIgPfygNO9J2TMjNxTr80RHVXZjFVMKUxmvp
	 wWu2TPiD8XNHl3mBtMn3a1dng913ZVCSewDb6MOiWgia/sXxScpcdogW8oVqx3Cpo6d/6
	 y+smfD61SLGH9RmOGprgi3TCWWBJTQWkOZX1VBwyMa20+VW2IGR3INX9e4w6yIMTai9mp
	 NFOYyh3taz2dQO/wTm3BToI3M8TAcbrj/SQnot5RE0obI5mGI5sbMFzXRzV/bdUTMRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ynDwPG9oiZSnvL7RuXLNzbeX2glg4CuA2MB7qrZ1KB4=;
	b=mXan4utloIB1f6/9Lp/zMnoKFlRC4PnSOlbF0qsZeTKMIIoURneiVikgORFAzP0kZi6t
	 7DOzIbYkDRVSO4aelh357qHLGWG1snsQqzIiaQQsRTrhebAqLidaqd+h4UU02i2t/x/yI
	 6Fjy5oh+dI4VB5m+kl0DF4Ey+KKCVGGuysoOrf8SIMNgml1SEfSXkaVXlR60yE/sNGfYz
	 HtRs1WWCfz3EROnt3bBpYQr8ZEEPa+TYSsV76Iai1I4+8kSpU/uA9bQ+OLG+qJtc7a3Ce
	 qDrZEt1sZ3CfvwcF/ttpxSrOlvxhJusANWTc1OGqcWBNjAegag3JX1FI3VU6q146xXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=xiDz3YZG;
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE57606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:05:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CE57606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=xiDz3YZG
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-5848dfa44b7so5013817b6e.2
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:05:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833923; x=1799438723; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ynDwPG9oiZSnvL7RuXLNzbeX2glg4CuA2MB7qrZ1KB4=;
        b=xiDz3YZGFniWU50bO03I8LL/qWY2m0SCXGFNI64H41J9IkuCXc2FY8+Y3/eIJ1Wwyh
         juTQnlnd6U9tVp7i7LRW4S0lGVB71DqozB2fLrEVZETzhqP3YQoY65xb+GK73ym9NXG2
         0qjam7Ixi4POrbY6o6kJNe57arWKkJ/VX/ghSTAzHO5P+OyM9H9oreL/00/QFARRVw98
         UBJxG+2bYNGtmMs+iG5V+4xFdLJy5Fwe/0hsDjkgdwUI8H85qDRZ6epXq9aM+vD0rG6U
         sqXoWT8ghn7INB4tnmBhAS8cG0kHbt0gtmMuQPkia2s8j2mJaC669DhvKOCj4oSjMCJA
         uV8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833923; x=1799438723;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ynDwPG9oiZSnvL7RuXLNzbeX2glg4CuA2MB7qrZ1KB4=;
        b=0tzRFB7oWJ/T8yqBl/hNa1HohlTRLm9B43RdhZCwfoVFalybjaoIdEtrJVYXtbmdfC
         6I6+IqDlOcIv03s65ddgd/mv48jnsQ2xDRKYnE4bIcuKH0rAnIjuNRiC/ZJRPmmj7jqC
         kc8zTp9fQit1WuSA6Uv4vOP8qYohSacw87NVqjgQIdr0iJQEOEqjwZubS6pyNWQee97d
         faISh3L6VaOBOk/Vhc7TO4gePKxr5cbSPum9ViG87SEJx/T6D8MKEdo4AcYTRrWQQ/30
         +kUlBYpSNjw9lRPLS2yinFYhFfqorAjYRL02bTHG+LrI6x9B+SJE5g11Nkafg4zNEwMB
         CLRw==
X-Gm-Message-State: AB4q+uGm367Ku/2qVLK2uURofQ2Q7LNDeBuVEpOV02gQ7pgfapr4m0ts
	TK8CFTsk098Bmtk+opFG231k2K3trcuFrGfO/sYNEIk2b2NfLmAMLt7+IWXBINZeah2ZjinVrIC
	I3l7hv/k=
X-Gm-Gg: AZFdTZc8xZu2g6PBcFUDoSNi8gULHTvBjgZr+6jSw8gLEp4LW+x2Zufud8CRJqguzlt
	P1TMPA5VWgyR3Za93qGHoO65lfNPQXU02NQid8fCDFBy+6791CDXqrPEwCTrHNFaeoV2beqAayY
	7HoTdwZ+AcYAqn6MtDmqawj+vGD6aMkVK1Nxa6AHFKhdwult2etPio7ORMpdA775VWnyJ7dwSET
	289t4TFK4inPgNMVdTMBo0ufFngzW94D/EiWuBk/Xwdv823Oc6p7xR6Ic+qQj14k5+MvXmjGHOe
	6F6b2vHjj1CyxN5JCc56QXAQ1gBdrHp6vTp8EOaUcVCLWz/JbOtgNGunzzg68mZ0h+ZyHtUKpW7
	27n0wWsTLGNamYVAQUfdVPdeliJ09QQj6QLxD4rKKyBCaOKxOHY+wGF42TNAcTErcc5F3nHwhCA
	j5MowJC9ynlHOitlNkEwRuPYT5Y2pl5ogZ3Sn5OghoCzFIvWzcD81USErER/aYfJLzWjHXDePlq
	2fou21vScq3xESveA/mZ7e07NUtKST+QC+k/3J8hxamknCPKLlYP+h9NWWnM2vYHiqNUktuVeHF
	/nS+dWLBc81DIRUYf+g024xdmHZnDlzMNRcW2ddR+4JvVFB/DxWGLT1uBwdJyHgINRqh9iqHJcT
	Amoy79Lg49Sc5+9UlLtHSSXtIGfOXNsWWqcaskROwgpAeZv857tET+M8rrw==
X-Received: by 2002:a05:6808:3a16:b0:587:604f:7964 with SMTP id 5614622812f47-589a2d3c9a9mr30723003b6e.25.1798833922657;
        Fri, 01 Jan 2027 12:05:22 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.05.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:05:21 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 20/21] io_uring/net: don't retry MSG_WAITALL receives with MSG_PEEK
Date: Fri,  1 Jan 2027 20:04:45 +0000
Message-ID: <20270101200446.2885154-21-axboe@kernel.dk>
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

From: David Zhuang <i@dz.ax>

Commit 4c25bd97ff9cfd044e7dfa67f0faa5c667ce84cf upstream.

If a MSG_WAITALL receive on a stream socket comes up short, io_recv() and
io_recvmsg() retry it to get the rest. With MSG_PEEK the data is still
queued, so the retry copies the same bytes again, right after the first
copy. The request then completes with data that was never sent.

With "AAAA" queued, "BBBB" sent 50 ms later and an 8 byte buffer:

  recv(2), TCP          8  AAAABBBB
  recv(2), AF_UNIX      4  AAAA
  IORING_OP_RECV        8  AAAAAAAA  (both)

If MSG_TRUNC is set as well, TCP copies nothing and doesn't advance the
iterator, so the retries keep adding up. An 8 byte receive returned 520.

Don't retry if MSG_PEEK is set. The request now returns what was queued.
recv(2) does the same on AF_UNIX, but on TCP it waits for the full length.
A short peek that would have been retried now fails an IOSQE_IO_LINK
chain. IORING_OP_RECVMSG with control space already skips the retry, and
can complete short with its link intact. That doesn't change.

This includes sockets with SO_PEEK_OFF set, where each peek continues
where the last one ended. TCP and AF_UNIX return the right data there
even with the retry. But the peeked data keeps the socket readable, so an
inline receive could use up all its poll retries in a loop before it
blocked in io-wq. With IOSQE_ASYNC it could collect the full length
without that loop. Both can now return short, with the offset after the
bytes that were peeked. Also, an offset that is set need not be used:
MSG_OOB on TCP, kTLS and sockets on a BPF sockmap ingress path ignore it,
and there the retry repeats the data.

AF_ALG keeps the retry. It ignores MSG_PEEK and doesn't leave the data it
returned queued. A cipher whose input arrives in parts needs the retry to
return the full length.

The problem was found with the help of AI coding assistants (Claude Code
among them), which also wrote the reproducer, this patch and the
changelog, and tested it.

Fixes: 7ba89d2af17a ("io_uring: ensure recv and recvmsg handle MSG_WAITALL correctly")
Cc: stable@vger.kernel.org
Signed-off-by: David Zhuang <i@dz.ax>
Link: https://patch.msgid.link/20261229-iouring-waitall-v2-1-5f6509f55e4f@dz.ax
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/io_uring/net.c b/io_uring/net.c
index a29854755130..dcffd03444b9 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -162,13 +162,21 @@ static bool io_net_retry(struct socket *sock, int flags)
 /*
  * A short SOCK_SEQPACKET receive is a whole record. Retrying it would append
  * the next record. AF_ALG is SOCK_SEQPACKET without records and relies on
- * the retry, so leave it as it was.
+ * the retry, so leave it as it was. This includes MSG_PEEK, which AF_ALG
+ * ignores.
+ *
+ * Elsewhere a peek leaves the data queued, and a retry could return the same
+ * data again.
  */
 static bool io_net_recv_retry(struct socket *sock, int flags)
 {
 	if (!(flags & MSG_WAITALL))
 		return false;
-	return sock->type == SOCK_STREAM || sock->sk->sk_family == AF_ALG;
+	if (sock->sk->sk_family == AF_ALG)
+		return true;
+	if (flags & MSG_PEEK)
+		return false;
+	return sock->type == SOCK_STREAM;
 }
 
 static void io_netmsg_iovec_free(struct io_async_msghdr *kmsg)
-- 
2.55.0

