Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833883;
	b=rOCPwy6gRaeh8sU71AhkrkomO+BhEyWOn40G1rX49jH3bx2TnpFTptHvbHlrGoojrOhc
	 t9xQE+ah/SLSyDEK+0X3NOq7aD0fwOd4e0T3qj77LVtqVTI4K88c3j+zBgY1Xx4nS31Wt
	 KXVynbssE9Uip6keHDkpRDBNG7Qqhw9LFy+aLYMDaMrivzRu8/ilQwi/t/A9m9Tt/5yFS
	 d2/Pb6soZFgLBh1Q7vCKudCVcD8XfHEb3hjqkwQwo6iyR+wlTILOHA5VumlGI2P8+hBEo
	 UgM7qjqLT7NjEvrg78kn1INEHeC/89MvLi1LGfy4CRlouTE0YBcTzKiw3SAIY5lXpCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fmaL+VjGzB3jZzFDCA9ugDFo+P0Row+5LoZpgMf+vxM=;
	b=i3Vpeax0fNjtzGQQKQ5EZPeKYZ4hr9fRzTvY43L24RXO8UuAN9s6EPO7Hdmc75jfPDTj
	 k8YYI7d3cUr7uY63vCiOODFSR2Vk3Wnan84MnPcA7rOYKhSk+bB+ycK2GTkjfdkvXV3vC
	 RZ4xbOgY5QsMYj9mKq2a9P80HZ5Eab8d2QSLVT8z9tOwA06JWdmaACC0Z3BEbt0HtMWjy
	 zDtJaa5+d55Dmdc6hhVaw5M00/oz4FfOSk7yudv3D7ZU0qKNI7Jx0JLzOxhQsBMKfQO/1
	 3H64bVskCkcCBz+TZuNixPUOYQJaxkMibcljTgtry71+OUQ2UBihLCw364zzh+GHKDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=jZkQi6EC;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF1E9606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:04:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF1E9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=jZkQi6EC
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-8661bde0190so6330724a34.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:04:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833882; x=1799438682; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fmaL+VjGzB3jZzFDCA9ugDFo+P0Row+5LoZpgMf+vxM=;
        b=jZkQi6EC2P8Qb8cqYQutoGcG7Omk5dZQ4m1lq/2HV2Zf5WKENzvK4xMra3J79Q5LFU
         yErAjK+rrKYzO6yY0RalnHcD+e26Vh6hH+xDcWwMw4zLNeQazRkQkjUIL7h98STmLSCY
         ebfLtdIeUjZbKt65mYJqIjADVppPoWaSooLDwUNgCnWXEwf96YNDF2VSB5DxsQo65SkQ
         uTcT8vJh2dygGur/CsgCYoR/+CNZeZovjnzGoi2rZ0sdh0fMx3J/Z03uvqWqKzH600AV
         5Fz+FRJLXQ1OJSGrZF6ViGEgrSz37C9hIk4QGDJGnDmNWd2A0DEiCMbaQSAZwAzmV765
         sXLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833882; x=1799438682;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fmaL+VjGzB3jZzFDCA9ugDFo+P0Row+5LoZpgMf+vxM=;
        b=rPWJrcze+iGb1nauWHTLcl+9fhO758rt4k+yV8IBpPw3UwTq5MHqGTpKtzrOakktks
         YliXlFj7fP9u7XhP+rAvu88MC9cA/yoeM2X5etzVUbJFWqcbfa911z5OMBCbGBGMzETR
         0SOh/HkbHYhvJHKOFoU1G/u0y5iA3r0MHYwqu8isjqYDHKe2GUyy4RaGOFiaEluIhCHy
         TzsxOr9va6+PBe+Ffdt/nXXNGYWJDiV/RKOWJwygzqc4L6FVncuxrH7f4VAR2t3WOPe5
         tEgcDPJR3dh9u9KkVT8jgUecNf3DKVwbYepUx/9IuN+RvFHyeq2rfVjVyKliGkcP0MsM
         2SwQ==
X-Gm-Message-State: AB4q+uFxMDj/R2Eak8T2YWyJs717HokqnluXr/FSTohcwENe2/EA7RDv
	WSJTXswEPshfuoh7vqKysmy1qC0BybCdyyZ6kERNURvf1BnGHgdysT19lfLoreGSr0qAaHEK6jU
	ai8eW3UI=
X-Gm-Gg: AZFdTZeK3JSxrcKofZh9iBE2X0Q3pYODJTm3qJII4xo0hJ68uSWmZMyLsDNAELT4bgv
	NN5O/W4ZnoFIzohxNzf9/8Wj2QE00Z4jT3x+A9hbb/HxbkksBs31OT9pOqLg6THtTYkqrWwsxWO
	KIpYhH0pFDar57jAT0U4EIFQHp/0Nz39ki+v6stodkmvgav5kmbFARVsXkT6DvDQD4D3tINWxSb
	86bLOcqqhjKNtnxvCPFciVva+I+3bx/qMMYycR8fNIdiNEMsA3Q0SeigI1cIV0ueSLczPYGt5TK
	Be1WRCQ4JQqiueAspuZBqZcTYC4RarZbmxHczF8OzwU/49FUoLd8EEyNQmOxwwZXdzHLZC0rBNg
	i6T1xK5berZ+d/jOwc4JhSUwVLjH2rGRDaTdMm0Jxi4ZGTMkLtaNAmSArH80f/daSV/8RhdfVDh
	WQWTrABxo1HtUb2FUrbaG3DaOiouHsvX8z0+g3lGokqvCD7XL4W0ZDhywzxGin9vQ1Hebg6yejl
	qU94tg55MSbc5zXNoyhaW4Pe8F/qFCMs88R4/xhi3J86qXRXevCvxcBGy9obTdXqfOqzEXA+8si
	4jWf8DrVB22mtwozp3pTyqyMpKVNA7YiA8mfOkL7Ww2vQqS5o1fKDDrwcJVfDW5RLlvynzLKCIU
	V4OY5eBhqYuS0HXIg+zdgvp3PeKnm1/heDxyUodVCPDG4SzG6E9iWuAqsgw==
X-Received: by 2002:a05:6830:4c0a:b0:866:70d1:b944 with SMTP id 46e09a7af769-86683ffd20fmr28919097a34.14.1798833881715;
        Fri, 01 Jan 2027 12:04:41 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm35251263a34.18.2027.01.01.12.04.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:40 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 17/18] io_uring/net: don't retry MSG_WAITALL receives with MSG_PEEK
Date: Fri,  1 Jan 2027 20:04:09 +0000
Message-ID: <20270101200410.2880912-18-axboe@kernel.dk>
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
index 6007400e04a7..577fe7921ab7 100644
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

