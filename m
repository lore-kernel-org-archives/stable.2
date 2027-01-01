Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833818;
	b=sx8yzlhpnINZ5HPgVvDIwCHB7hxNmcSVKPqVQjTrcNAhFO0nEBQKjXNipnvPHvTUCYlQ
	 TfygL9/rtSgvcjPv6iSiy0zPDVlqVKx+YJNl9zWcRB/GbtklAQW63CQB3gUDC2C4Fub2k
	 dijAnEz4819ZSgLcG6rWzolkud7tDz4/iDSRX/xtyxTedp0ZrctutKkyRCW3fnWeN+7Q4
	 dGlS13IamPVGwtBUMZ1dCDLwz1Cu30N5wRF7qoDPHh17WB7ykH0qlCNuD2hGQWygzoMOC
	 iyNrXLzp7qKpr6TDGHpzGnoUGkkAns8btBfwpNkbkd0PBpGthsH6xUkJ8UhgzaJ6l1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Dfov1hymVcHhz1jEI+3nnlGyT2XUJs+8gSNbV/6Ulag=;
	b=m2PJCXkQzxee9x/7sKPm4aNTksdnieKgG8ReZOchmRzh9fbZsOX0LT8oHQSRsK6NPB9A
	 fAcgKbGmxPHbxF/swapllj8GGE/bv4R3gY/fI42bVWbwFt8/cY4ilZEIbVPq50ytfws2Y
	 dO6HQaEW0PblY/sYrjwYdnO3rTOUWACcj/7wv83lH+WFCMm1wnVX+x6z8XhzofGc0IVkS
	 V4ZWfq0/pTIfKgs+PX+VHL4z0YlV+FVfT0moHURCu97B3SDHINHIhZh2HJMTMIj5k7ix3
	 iFqaHvYSe/rvAY7Lmq0KOPHQb79NnQHu2WyZsCrxFkOIy17ofK0SxdFRI3M34D7dxWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tiaTJY+k;
	arc=none smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6666606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6666606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tiaTJY+k
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-5876ee16bb9so4670343b6e.3
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:03:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833817; x=1799438617; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dfov1hymVcHhz1jEI+3nnlGyT2XUJs+8gSNbV/6Ulag=;
        b=tiaTJY+kGmI2/1PfbNnFtXm+Eh+HpT5XaQ6s9df0Igjnf8oQN0pL87vwfXZG2Fx3NF
         fxpBYAxFntNfYvuw4I+i7tGrarbkkq0Dkdf2+dIVyWSUA+vTmROqh5jAgyw7pagBBx9O
         jryVDl7l2Yr5tN4iqNfqnRvCr5hhSDT+evIWIF8Ns37y9tVkckYNe+JRY2v0BoGgSTX/
         bkguhleRlYQOM9ubdwor4WWci5RSLRHkibOgySNygNOP4PV/Jw4IY+vUo+QEyUfmKsWd
         hJdm99M070wUgMLf8s51vMGMXCfCptGyam/R+toQ4DGK2P2D3uq5M9YLuU4D0wMpJNaf
         88/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833817; x=1799438617;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dfov1hymVcHhz1jEI+3nnlGyT2XUJs+8gSNbV/6Ulag=;
        b=zWq9QWnZEAUUJrsoCZdfauSmpuALCIDaSD2Ioel1/hLB6lsSDmpeELvP9Q7aX0cJqj
         tVLOv8sz1MIK7XxmC0ZzMU8aO5DQpOdkNd7vl+j3J7On2fjpQW9xhE7ZcqQT3jokr9wk
         FezXV3uMAAqX7MI61Q25VhU5y4yKjs/18oKLmvUDDbxqrj+hbXwFE0x/mXQEUKgnucuN
         f+RgsWwhPGfeffjsGUlQM3huwdgikRWMTKXskQUTFus6CsbrYnb6kKx/obM08QcplZ1l
         Bw2BN2leeHbklzTiLDKffPN/m5bxl3ydGFuFUjnGhhn6DmssKP75JGOmNMikfXEm5Zaa
         /O+Q==
X-Gm-Message-State: AB4q+uE+AusuAVp27HKWBdRoNofgFS6ZnwpO5hj+UBPiFwBg3PFKw4SQ
	aTClfXZnbhYAE5SlIvcdQgIu4IqXiZ6kvvK/C+hUXHXEo9+JfNEpzyRjCIdgpk2AeqiefrH9xwe
	lPY52TbU=
X-Gm-Gg: AZFdTZfo/KqazYZPjlH3Z3XslbZ6vxFiw2bIDTENHP+0PYXlO1gdV+NrpFmmfLucbUw
	DHuSGtXlTebAh+NF/IFyQc4sEP5F4P+1UHsfzFYix7WUyKoZdnwMPGo2sO1Jt9HYNmzChS9aVAg
	TXp087uOTUSKripTsPeWqsuewhQGfIXEDG+yerxyjuD1QwHPqVIGjVIAntU3N1s5yNRITxApDS8
	U0PzSUquh1pMNgHjypq8bGriYrP3bXCy2w/ifdjINE6yYkeGjP6HVoKMIeUaL+A6/7U2MeqQ10o
	aIR+C/BJ5N3U0E/odzxJRdXIokrGDS0bFphhU8mPQjus7Gl6g6IERFy6anN7FKrkqFK8WElDy8e
	IuQAdM/qOWR5z6aJvUHl3Ke3sgR+C2F7CYgBc3y8RdzNuX9cWRcI2HTtWjiabQv/pr0ZhNEz6Zn
	YJClxNGJ9nXxBdTPOTseFdhDjS37Rfx6p5ruT3xoBKHzgOLuJMh8EqZslo2LfHXss06SdEI7kiB
	GL0xG0xkcuOiWBGrnH4TLxVBGp49mzRmXItyVte7dt3KjUA5E/jC3MbBznWb5itQ0pnETBt/fUT
	ATHQn37oKP09RW3XqUx0byyIDhSHoebf7yn367Oqfb3Lfvp+JrmmBRbjvrqn5jG4I66saUjDDbo
	gSrhkI6Y7wZOItQI50pYH5Xe1VihDA2C0RlDCq5439cGbdwZOIIP6DeBvq7tsJ9C+XnYhJF3tUq
	fbvdtK
X-Received: by 2002:a05:6808:1c0e:b0:594:fb09:8eaa with SMTP id 5614622812f47-594fb0997d4mr12868290b6e.20.1798833816820;
        Fri, 01 Jan 2027 12:03:36 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm30190160b6e.11.2027.01.01.12.03.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:36 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 09/10] io_uring/net: don't retry MSG_WAITALL receives with MSG_PEEK
Date: Fri,  1 Jan 2027 20:03:17 +0000
Message-ID: <20270101200318.2874063-10-axboe@kernel.dk>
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
index 4a6fbb085522..5df8d6d3b8fc 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -136,13 +136,21 @@ static bool io_net_retry(struct socket *sock, int flags)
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

