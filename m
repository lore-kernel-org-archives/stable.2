Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254916;
	b=AEQySdxYipXBn/8XGPNV8U7iI6SQ8I9FmI12U+Wavw2hiSwEPLE+U8vdZm1c4Yld+bof
	 wLiFZFUwJePWmXMOcyXNWg3AoPi0NuOGj9BSIexzNzUuH+DLbP1afJgZvBoQ64m9AyW0U
	 7e9oLoS9Z9tcl15n0KB5kOFVIGpEEWu3oeg6YqRuizHTxGnfI9I8ojk5e8crEzTdyiaR0
	 Bu6t1p0M90LuWhTGUWqxtruzXuVirweE0gzIVTBWkfvSLJZY/FTod3KX1u05S/G202u95
	 hxchBobHeFcX8rWdATi066w7ygChEM5KZTL03Ooahx/msRWmmW+7Xyd7gaohwyjzSTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hqtSaBql3jb9AcQDPyRp9Lw1hNFRo+6jrdIfokmAw/w=;
	b=YLtxq1DHSmZJEWzBjz4Ukk2Donb3hxC3YGyDFhTAp0AyXFS5vOsgzB301xFVwa/CtxVp
	 rJRATCVJqHFibfG1YVb2gtJZ9485hG+jJHgFiCtfVgbcTWP3RAG3W6PY2YLUc64QIB/XY
	 EnCKUumzwcbHM3fhBK4mSNXxKvJWByC8yyYR4IYLU/MbXENC0YT/6xWKBbo3mmvbPfRJb
	 BBckUaqYIOhQC6b0GrwCgW1Z7h354H4nCVYAKge74jUI7cx5fW0T2klfJwK0MhOD3uepf
	 ZdTr9omN4q+c68BzjNuabcX6CkDhxpWxP7JJsUWbUz4qnvz1R12+KOdgXvPdtpezXsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eTTbu8RI;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC9A3606A321
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC9A3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eTTbu8RI
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-732d3364b75so2140144eaf.3
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:15:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254915; x=1798859715; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hqtSaBql3jb9AcQDPyRp9Lw1hNFRo+6jrdIfokmAw/w=;
        b=eTTbu8RISZ9rHMMFg1DAkq92xCKvq83gxmGs2mojPJ1M792ieMRpqZHobi542bEPPY
         NE/a0ekXmqMIVHwqk7rAwKO9xSphNDSx3T9E3ORDC7uL0nB48nn0Ku960f5RnDUk27b+
         W3uD6pC5vf+VjTrC+8HNqMGj+gr/s+7vKTQIOGuBp+47mhym68PTwR1RnMqZWNf8PJX2
         0zO/w30HX5PwDlB8pardcInaPSJP8EwCMI3ireyjPhYYb5z3isMUs/a4Hccerc52zNht
         at6MgPqJd6j+mJjxognSdCpLr+m2vaZb2F9SaVaqCqGhHGlFsc6qNbKClf2YxWr9stp1
         Yk4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254915; x=1798859715;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hqtSaBql3jb9AcQDPyRp9Lw1hNFRo+6jrdIfokmAw/w=;
        b=sUYI8K/qqdo094OX//7Ljl6GA4S9EytWPK5gNhEhaljX0sf2zdzIeqiaRJXdf3/Zpp
         rn8XpKTiAqNzjOh2Ra9XjDckMLUP7m1UxiK+dy052PdVDsdHVrv2ecWgmsIejerf0Rkx
         N8QqkfWet9xioTDJL1E8LhKSMXCWPe3wsIziM0E2zlo8QyZHO2mVG3NBwshR/qITm3sq
         YmQkEedMF9xtoAc9bxq8qoXJRxoPfvRwuSzxmVy0lnNC92hIf/CyIPK5qxzvP1MPj6iI
         J4Er1OCyO3GB/RvwxmtRYj3oz8P4e3M3nRz2g24N8c9WtKNWvJLyDQRFVCif1rp00NI7
         r1Yg==
X-Gm-Message-State: AB4q+uEaTyFjNWvTU2FRDJcy6qHZc75b38gzOv6mi1ERCYmwTsBEq8Ir
	Bsl173M1BNnFwr+h2GgAgOJCPBL2y1Wf7W3rfZyYm4j/A0ILFNuBUv7hefptQlKY5LeLaOOXV7j
	z5c4Owyg=
X-Gm-Gg: AZFdTZfpy1JAcfyM0sgs9/+4aPwoBwsAt0xIV8zKZKjiKjlLolDQ2x5K40POe86lXvP
	fxpaNR74KTRCJQceVDSHrRnHnlkIco/07zhFFh5AVkjeXgZEp7SyoIkb8oUaxkcU9/qNY65A8bh
	SqfbLmZ+JX4+0Q4AcSyKJbLyd7O0bDAM8/t2pF2v0xyOmkPV86azH15QuM5ZSrB6bNq/s/55Yhz
	GE1GjDCHiVqsGhNdCfB6Tv6Aar0p3WAPB+UmqE0LNurA6GS4geTf141MCf+rERawPuyti88VHkw
	fgO2lwdEgzkbvaQ1c+0bnGRy3clPyaPb8sZs4geI4XrdH0mH3YKr+WjWS+lftcmlHxaGAg22zJs
	pCn8eQUjKc7o/hExKTzVaTQicIuhGAPAgbxL5HEIyFHHAvDuqJ68ByFnwQu9u45w9PveuHbp5cR
	XDSFk/lxfRlrFgASxN/m6ZYVdjvgo2z9Sy38eKKdSNu3tJWyRY0ah9Ljxt2ROwHxGNWEIDkkHHI
	ZcwCPki7qlzo2HGnOvrlQ8fOB6f2K1wXAjQtTaSfNDtx1bbl5xtI9ThsvNzWADT7lqcjZ0Q5HK6
	9G0JABCm++b8wKmKz1ajfbtgUFqNMILzv/BZXKskRBCXuCEjdglUtuomknV9SNLpV2m3TUNicfu
	jZ07e0Co93JpQDKvxWzSdmhtrJB5XiCfw7EhXirK7B4Z2Xc4xVi4W13kxB3A=
X-Received: by 2002:a05:6820:1509:b0:73c:4ac4:7f05 with SMTP id 006d021491bc7-73c4ac48017mr8544022eaf.27.1798254914758;
        Fri, 25 Dec 2026 19:15:14 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.15.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:14 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 21/21] io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET
Date: Sat, 26 Dec 2026 03:14:33 +0000
Message-ID: <20261226031434.3144574-22-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031434.3144574-1-axboe@kernel.dk>
References: <20261226031434.3144574-1-axboe@kernel.dk>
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
---
 io_uring/net.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/io_uring/net.c b/io_uring/net.c
index a418e47e93e9..33622554b1a7 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -159,6 +159,18 @@ static bool io_net_retry(struct socket *sock, int flags)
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
 static void io_netmsg_iovec_free(struct io_async_msghdr *kmsg)
 {
 	if (kmsg->vec.iovec)
@@ -1126,7 +1138,7 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 			io_kbuf_recycle(req, sel.buf_list, issue_flags);
 			return IOU_RETRY;
 		}
-		if (ret > 0 && io_net_retry(sock, flags) &&
+		if (ret > 0 && io_net_recv_retry(sock, flags) &&
 		    io_net_kbuf_can_retry(req, sel.buf_list, kmsg)) {
 			sr->done_io += ret;
 			/* msg_name and msg_namelen are filled in, leave them */
@@ -1299,7 +1311,7 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 			io_kbuf_recycle(req, sel.buf_list, issue_flags);
 			return IOU_RETRY;
 		}
-		if (ret > 0 && io_net_retry(sock, flags) &&
+		if (ret > 0 && io_net_recv_retry(sock, flags) &&
 		    io_net_kbuf_can_retry(req, sel.buf_list, kmsg)) {
 			sr->len -= ret;
 			sr->buf += ret;
-- 
2.55.0

