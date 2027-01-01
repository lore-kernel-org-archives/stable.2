Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833775;
	b=ONiKGirnJ6hMkF1cT+XpL1g0y2R1gZDyEDzDxCsno6A/vR+4XChyiuar0SUpAygaapFt
	 9dwFc+MAgNxPVw64YxDgXbT4kHXXfc8zSJ213gZB/CcD2CtXkqqXienuH+P6NX2kIt1Iz
	 +ubehUR4+4xwqXLYJeMZQXgUtQE9E++DlQGwbut0+XqhHyhhGgRdP2n9qkbSc/Z94tHBC
	 uHpnTyZL1dFnqS1Z4f+2PLbLmHoT0Wd8zVKFtK1QQCMThedHHmGKWFEmONGM6GXQ9B2yY
	 0UkFb3IXEtD+pDDdlmQUFxGPYjOCK/otzgmWDzixGbppVzH987n2jAEEmvKF3fKwJJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YYH+NRiUvHGk/rUxVUqmxAoYxuY1PX8yQmmQ0+SHnNc=;
	b=QofRXfJDsJwlDASLfzMP3W5SPmdVDJrTfQfFBFPw7C0xcu+NsQnzHKgWbmOtJ4DovaLz
	 sU1zaqth8Z4nWH3xIfyHRxkGU0Uew6v/sqKHc9u2gfxkDn0FRCKxpihhTazUp5Tm44E5+
	 jP3hQ3VgcceX6HS62Kl4Q86uUqKRy7auFq9s6ht5/Xl9XdvmM03UfJbOkfE7KvBkl7IUc
	 myem1A/zkoud0/9V3rIP4wkDdtRxXHJ9KYr5hE5aBOPus9zBEMPkBHtg6CyLLqfepIABZ
	 WeTVf8OakmZRZucy4hE+UZENyFjDMaazZN1YaIRuh0/fg94bWd8jpU8MZqJKFMzx45g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=PjaRgmB7;
	arc=none smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 116D7606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:02:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 116D7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=PjaRgmB7
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-5248f2df372so3782616fac.2
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:02:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833774; x=1799438574; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YYH+NRiUvHGk/rUxVUqmxAoYxuY1PX8yQmmQ0+SHnNc=;
        b=PjaRgmB70R4/J454M6UnUFbM1tTLgWMR2X02+ZJKl2WUiWkUTnrG1xfUiLN9thBD9G
         d6XvSqUiXsNp+Lw0zffFe9qxQ3uPsaTrJ4taBvoa7lf53yooGsdvTGXFr1oAJiIXyDvj
         3EQeEb3me3fAqiXV8rZUUuy4gAfsLWS9++TZHec6xclSMueSUwgijypRT5s8NTdse2Mf
         AsyUOUVexlMfW5sF9biRH32fLDqCfGwlG4GiHqgw0Eabx7bR+NSkiw4/fH1Yq6aE2VkV
         fUNCuNiYGydxT3r4FmtsfQ5baBYtK8bXMof8uEkZVww7PdR939KysgxPP57/bcecK4RQ
         tZ8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833774; x=1799438574;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YYH+NRiUvHGk/rUxVUqmxAoYxuY1PX8yQmmQ0+SHnNc=;
        b=0hzsOwJNT/ZjJsyotrzu9dqLuRGDCj2TW4K2Km+NSU1K7gjA+OgnBddeo3JMXHdD3f
         Nx2aKH4PIrISX+++D1fbWnlMvOn0vAHC7W6GK6nAvIFB/a7UJydT9UZpiwSDfS84GvbN
         U0zEatOKwCmvLWCuymNssYa4kgHrDpi3W4yB2wXf1ZPGALYOA/fx3YtXV8AmelqgrVbk
         7dXQeuHLFUQhLWuVmdyMOvoOIHA5gcEEPBm4gEV28dNGuugQVv831SjEw7cCuWPtAeRn
         R9QYOlKlMSZIQa2pobHnWqJKlIboooLtgX41LhrWgk7fblTu3hgbdeGmN7fsArx1e7YC
         u0NA==
X-Gm-Message-State: AB4q+uEZoee6NXnaCvLh3Mrrx/x7AhF0EVJdjWFgnjdHbJnDWgR7JZ1v
	eSem9X8iaUZKYa4royu3KlSprTy95K2FJrAY4bM+q/NeIkthahL8d1/cBDELuaAFQlR8ZXc7BKj
	WtYb1lqU=
X-Gm-Gg: AZFdTZevLLbooEJGnMQ9DOYdi6HqvLZ3Ng7CnO6KwPccO0fB1WsIRKXyCFnVZ6T+0OK
	Mq78Nxwgl5qNv0k9GDfBpyKAkBqYLn7idXE4JMllKzIMwL4cGeYwbiaTLdrRSyGZ9xPj8ntIwjo
	Q5h69KFm3nF1MHEfaHjyLLhiNGp2nrLzTknuOX7cy/v4DTItcou0yXqHr3JOfZ07Dlc61DmjYkB
	rp4LBv/TupFbMaG1v1tHuxQRDnq3u01rB2L/BVtkwXjwSnIEOchev4wcBrtIjR6RVvFC2saDYjt
	9UjEYAnF/oE0GbiC2qTaobMlV3A9EM6gg73FfGqKHx60eVwmo3Lq9GTCPOi+42bZgKf7oMaR4pm
	OSsRvixClsU86rqNBrTb3iaYDCV1hSNSaYp1MIOHo47i2fRXsMA336pGNTgDiM3TjFLKHQsLUeV
	jQ+eQy5pXT9VfhjruUu7DHt2wVhnRNTnusAUORpgfC4Xnu+VV5C7eJVFhS59kYZc130bvjYWDjc
	3dlMqe7o5SNF4fHvqtdVbuH1gtEhU5r/X2Z+p1BswIRKq9ki1/h3yzVh4Zpdgk3ui87LbdfL8GT
	uybUBDaN/HFE0zGQUZykpP6+DGunLAmbmLB3tLUusN/V6O1CJDxcOygXM7KiQUf44Nyb6FOEbNv
	MqqMR0wKMkwEtwWb8XCs5s0PkzxD+KHPIS7OgI/TVn65ARH4zPBBaL+Oa+A==
X-Received: by 2002:a05:6870:9e4a:b0:514:ed1c:2884 with SMTP id 586e51a60fabf-51a76637b2bmr28342354fac.12.1798833774012;
        Fri, 01 Jan 2027 12:02:54 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120a18a2dcsm34373783fac.9.2027.01.01.12.02.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:02:53 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.1.y 8/9] io_uring/net: don't retry MSG_WAITALL receives with MSG_PEEK
Date: Fri,  1 Jan 2027 20:02:34 +0000
Message-ID: <20270101200235.2868480-9-axboe@kernel.dk>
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
index 0d66703b7433..4125d7c87971 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -110,13 +110,21 @@ static bool io_net_retry(struct socket *sock, int flags)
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
 
 static void io_netmsg_recycle(struct io_kiocb *req, unsigned int issue_flags)
-- 
2.55.0

