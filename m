Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798255024;
	b=JvdlnQ/mcLrioR5ISdJP+NvHHauBNwQcim9kM6Ji7pCCwb8oeCi4qVx6n+ouSkgAEZNe
	 FdGyd/Bw20yGZPj4P82Uyz1/5Auso0ArH7tZUA6OURHr3Gp/B7D3Be16SHd/p4qH9uoNv
	 U1XW1JkFJc6u3QUwaUBVAWB83dgVClixQX5hLVFQW/2MI3F97YkwaN8jE5N9W2GYeQNRF
	 7IXq2yjQz6i+QuXFgKy/oDeSI2HZMB015SuF/OU7AwHr9eip6A/JIq4adQQx79VYuFX4U
	 S4tw+QxDzCjC7Lb7VXaWE2bf5rqqm2zEYN9Py2eaocwFnsEmHBZzSgQR6J0ySJst84Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798255024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m2DGJ61yueDL2T+9LksGIkh5tFKblqgv/1bJEkUVoa8=;
	b=Jr40/P0FhAM+DVuTiHmqfzkBTgiWGU3j8n/prMBfFlQINTmUVqA2u2UiUAa08lflmWZK
	 X1yq07nL3/sxA7M2vzsBdlbPZV5lyedZNidr1A1gxbo9MASAgL4ONdP5DhU6DttQb1m7M
	 n8yUlXdgAbsQO4JmJSmkbbSYIVZNBtQmvd8dDq3F0k+pjGta3vGkBOHOzvm6rjZxQ3Z/3
	 7MN7Pfjf9UDdbwIpxT8mlkqtz5j5B6EdCCYrRSAydKAkDKfgU0CtxPci9BChwrvD3GBvd
	 tV4XiRfPQhU7BgFKSskoGAGRnt+TLKi4MK+u+xo/pemNZV0vgoyzPramMguFCG9Naiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HuiyhQ7s;
	arc=none smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F62A606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:17:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F62A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HuiyhQ7s
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-53dbe9b8d6eso2609155b6e.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:17:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798255023; x=1798859823; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m2DGJ61yueDL2T+9LksGIkh5tFKblqgv/1bJEkUVoa8=;
        b=HuiyhQ7sqrLzCu/X/DmKxidY7iwVNrZHcmxIoCED0lmc1Ltj7YwLHWAEsm3bulDDaG
         vWc5RsQyxh8vSfxnINcrnm3Dt6UYcSBM7Lk4jpCB8LRbl2apFGUL8PppKGE2XFDZ3/X7
         3JXzdCgT9lWLMqn8gE5i3szDaOfNooJY1wJB7yelnkVzxsgVmiQUWcwwii/U8HhEqkIc
         9vJlmYiyxmJGWA6m5sfXUv2yTN0kwBr5XkhINQXWjQhRdtc9XsImZTyimgkWnEOkNqCe
         GYofrOfSHkoQNQEhgquLie9Z4tInoDibUsqdm+uzbMHiZbQnVCsn8YD9n8j0BnoKi7LR
         cgkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798255023; x=1798859823;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m2DGJ61yueDL2T+9LksGIkh5tFKblqgv/1bJEkUVoa8=;
        b=HvfkZrQhflbusL+ZnnblxTKZ791GiP3GpvhLOsUMkfR4AGgjzoSMH57FFWVY6hDJQN
         lEz9iWTGDHHi1Kc7VmMsxWneag6ilP3aYJ0DETpK+OSS8FkCRu8i5hpcIFGbLgbGv5ta
         KuYUgK33O9nKt0x5bST+pcduHgrugeHJv7pkh55YtPh+pj2sj8MHwnGFWJyiG/VBgjrB
         lTBKYT7JDpvJfctMsT/U9l81CLdRNB2ncxn409tQSGbnbhyTWh/BOfdWVOBdfBsKT8j3
         vVYqejFyfbPW6FI+Wwq5R7OclT6e+fN6895qpWZc+DDl27uGnXESPplomUoGx92t5YG+
         g2jA==
X-Gm-Message-State: AB4q+uGGtDUX7lwRhGTzszzICzLrrD15/fb/0/w67kSHtfalFydG+dev
	/ytVGV9fA0DEscEkiOWGY/GX49Fcvk04uSLaMW5wURpqpRdrov1T4zu7ICULwB0y0JBTi60S5c2
	2Byhol2A=
X-Gm-Gg: AZFdTZfWpJQQhpwlBXh4DXUcKlz0GKyu5CQsIzZPy2OZZZjTjdGDXrIsnvvUlnGeSES
	6ynLGEA7+Xwv/13gr0HvBluPzYCZiEufCUA/qNK6bO0pN6skfmicrHZEmLxDCcMKrRWwM0gA5YY
	j6Me3rUsrL7ispzjWBTLu3Q1q2MhGzqbhu5oyGSfx9rA+BIJxRsNC4A+PMgnxa0wvvbz1VObEO8
	eMnMY9Wo0+dWT2jayCR3ZIFCD3gpaToLDvMT44qI39iJZaAKYeIhBfQsxQMG0DiTT87yJFmgJbH
	9YYSF6h+qFnn33xUYnqCQ7Qfgzy7EaTQ0d+fcpAd3bkr+mAL6bIkFjuTT4u7a2xxnzTrJVQmf45
	/nQGbhAwdxGvq07EZW1jr3an6DvRjVdcXG0kZf/LK1AMccPdUtN1hUo/wReAwvBdEiGgCGUwrJf
	nJ16mgXsyzDytlpT7pg3JhtWU9PI4hVQKNRiilTDo2tOTmt8cQkg1Of4LbXYvoVBDzK3XajrPLR
	priIZb4GVCAJe7vV7Wi7BTuGds68mCLcBJaFCHn915JUbTgj/6Rf3SAuwIRJXeXD94l4mbE4XKw
	7BSJ+D9g9KKdu9xULMbqdbt/5hy0JzMJUeEUQ31Bz3yuZT8+arm+6Z6SeXgGpZBBpCeIwWmFY5L
	ivR6X+e0VH5HVRijiJnnVuR8EHw/p9Sn3IEzzywJh7HtMdYwh5jDIcOstXlzu95lAvw4smpRNMs
	YViWw=
X-Received: by 2002:a05:6808:1522:b0:4b8:46e3:e220 with SMTP id 5614622812f47-589a2d29541mr7721787b6e.12.1798255023231;
        Fri, 25 Dec 2026 19:17:03 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58565cacf9dsm15522647b6e.4.2026.12.25.19.17.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:17:02 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.1.y 3/3] io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET
Date: Sat, 26 Dec 2026 03:16:50 +0000
Message-ID: <20261226031650.3147419-4-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031650.3147419-1-axboe@kernel.dk>
References: <20261226031650.3147419-1-axboe@kernel.dk>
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
[axboe: 6.1 has no io_net_kbuf_can_retry() in the retry conditions of
io_recvmsg() and io_recv(), only the io_net_retry() call changes]
---
 io_uring/net.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/io_uring/net.c b/io_uring/net.c
index 8af35aaf2114..39e82ce75d51 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -107,6 +107,18 @@ static bool io_net_retry(struct socket *sock, int flags)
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
@@ -862,7 +874,7 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 			}
 			return ret;
 		}
-		if (ret > 0 && io_net_retry(sock, flags)) {
+		if (ret > 0 && io_net_recv_retry(sock, flags)) {
 			sr->done_io += ret;
 			/* msg_name and msg_namelen are filled in, leave them */
 			kmsg->uaddr = NULL;
@@ -963,7 +975,7 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 
 			return -EAGAIN;
 		}
-		if (ret > 0 && io_net_retry(sock, flags)) {
+		if (ret > 0 && io_net_recv_retry(sock, flags)) {
 			sr->len -= ret;
 			sr->buf += ret;
 			sr->done_io += ret;
-- 
2.55.0

