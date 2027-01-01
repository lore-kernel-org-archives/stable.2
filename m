Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833796;
	b=yLCtOGbmlrAyWiTlkHlsg/YOPI+nXyIdWFAJ1jE7EconioXuzEvUAGJ1U8cEIxtEQqhA
	 ISsUg86lurJfu8E5/vlb+lEruhlcgc961c26k3tvRC5v8+3kFC8Ex33NPJ/4WzSIeDUN0
	 2jmBGfhRdTu1TC5Tpjokl39+YZTqMSFLsJUlhhzNgX/A5wF9SWXzMTYj6qME9OEUt38Ly
	 +QulemekW4uZomHOksUt5MxMpgbXjbQ1imWgPwjTVa0CeNN7D3sGAD7at/QVjlmPsB1wW
	 9yghV94y1nqq0EL02HqIbeNPigCdDl9vnyXGX1eCbunkW+3VssqCZoym1VaDU3GwqJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mbFI/bD9MWhEX70QrtqgaCxuueExaxTAC7CQOVC6oyU=;
	b=s2A2mIFlcaCrMXwmg+cPo2WA6wT3SRFqrt1iTUh1xSsr2Sqo8ZDA2bRhbpHfAmwoWJzm
	 40el06CfEeNFjY5iuh5awm6dmtEWZyP+U6on3ULyrYB0DUSpLV/+xadpgqOv10T3rba+8
	 37TpbgHx9vToJqGG4ig+QxSb4ukR4JbaFRM78lljr5Lw8EUCkUv124L9Xp10kXlMMC1Yx
	 /KXRQfm7Z8suVUvY+cGEo3yKGEfSdeFCWQWYmuR3G+5G+GwFRPnp5XoITiVk0olmqgUvV
	 Svr9n4GZqlro2bdznRSGobTJvj96SxffT0cezdQ/jAPHqycoCKO5anv4fypmECfayJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=g3rX0xut;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58798606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:03:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58798606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=g3rX0xut
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-865d82bfaecso5659211a34.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:03:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833795; x=1799438595; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mbFI/bD9MWhEX70QrtqgaCxuueExaxTAC7CQOVC6oyU=;
        b=g3rX0xutaMKiesPtTIn/Fkx/33328N/1xdhbqIUWyR8E8zsu/EP+udLmahcWlW5jcw
         fQPluTU7PCIdc87EdpFAWSfE94vqk5TU0HvH2cyRO0aILxogFlxKyZfpcp+P6Oe19Xvz
         9uGPz8KkP+eLGI+avKn9jbwwdE7VEpMvhHOisJPuCJiEaZ88lOgOAld+Mmd1lM0OjFGy
         BmGzcQUHMXboI8T5Co1wlsucdZs6t6fDzuVDCaKwAgQb+mbS25va/AUKV8VkXgLj/KpX
         QneNs9dxlNVZ+SJ6LiZ9lVcBGSEfLRt3V28B4ps1d17p4v8NaUvpUSiWWzT2uWirs+Fd
         iHSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833795; x=1799438595;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mbFI/bD9MWhEX70QrtqgaCxuueExaxTAC7CQOVC6oyU=;
        b=FJI9MX6JUXf1H9WINbvy89OjeDTiIIF6GPyxLv0u1SunIIRezwfmFUgydN5qiwWsZu
         CnESrztecwJfz0IlFUgmDQyP0/Kur6UMjsqYkjI6PvcVW0ijIH59Ekw2axG3Nq79l88P
         swXlkub8yw8tqGbJd2G2k1mJXdckaFxMtrahBglwmMm9x2amvU6m6AIA2csTFgqyh2SN
         bJXyWQOdKiExuWBMhL9slmwcM5PZxr7nwlHDyQvnWjpygg/yg1nK2CtD8ElhSHDWE0jV
         ZM2haX7TNpCMzfomZTP5SWNemdace9ApiwLVtEswnA7IYwYY0bQu1AllSG60+wZHaRhA
         iCGw==
X-Gm-Message-State: AB4q+uHbWyWj10m4YeF1HEgneGinBSWpTbM8lyUu20gkS4Rv7QZONk0D
	IP6jHbHRX1JDdgmHmSEvUqk2gWOQzbobTDcORBqj9FjCiu4Wllof0OUzIRLA0ejgl2IDQnZuOMO
	5HjVI+jg=
X-Gm-Gg: AZFdTZfD62XWAjUZ5stIrHFyZ6P8TOrRzlJtbMDe1MvrPM3tt8QJUPMfXyj0HIYe2Fu
	ousr7IFVKP+enjrw+otIuVUHtGsJe2WD3RKftA+6j/vDfN0/2Q2EFrl5ED0nEkVNx5disgEwg4I
	t/6IUEPXuUJfySwVdLzxb9Em6A/+JQl5c75cW8EitnI9o+InffeVl2G9jGtjGzo1aA/AEfjeZD0
	0Q/aks731CUzFd9VI39ASh37WgA4nmLZBU/FIa2UZoDzmFeqeJwIZLPskMkbTI18//qlOJhXajo
	p5tUaRhrTa9kGUDmsWX/3cdXpCVESfeSWsTjfd1PTIih5Ond9TmuEHPbeji35Ht7XDuCE7FHpOO
	I2Xz6lG+5m9jbn6m3gsx2fqiJ+VmyLyuj0RPstTZG3N3qdCESk9IoETvAd/3jO/ajlqL5EC/k+c
	scHygimu9iMUJnn7QqWOoPCOofPwDNsD3pU0+sctaNZqqpWjCiw1v8qIrzy9n+SVAaNKlMbEQEq
	NIBpRsqyfQ9oAXlthPQ/SzpvYsHX0MBwVq+5S4ZzOtn47oaofpaPnKkHB0XOd6i/ufbgyQMeD5/
	t2KPLtiXMfgXalceMW7sm6NEyW2tsDot3LWj3z0qPrVnRnaToWiAQ2nFH3y5MyM3Iydbo6QjoJX
	3ZKWvzZROjc/GfcLJLgbjtWic68XwCvDQ7sItksB1eTmggDDzGWjD/3p4cg==
X-Received: by 2002:a05:6830:901:b0:868:6f31:dd04 with SMTP id 46e09a7af769-8686f31e4bemr12346535a34.3.1798833795326;
        Fri, 01 Jan 2027 12:03:15 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm36188620a34.10.2027.01.01.12.03.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:14 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 09/10] io_uring/net: don't retry MSG_WAITALL receives with MSG_PEEK
Date: Fri,  1 Jan 2027 20:02:56 +0000
Message-ID: <20270101200257.2871077-10-axboe@kernel.dk>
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
index fdf388035301..9dfda4745428 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -131,13 +131,21 @@ static bool io_net_retry(struct socket *sock, int flags)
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

