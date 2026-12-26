Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254966;
	b=HxYFNB19w8D6GPoZCIBxlMhhS1bSE5XYZF/sBGWNj99BaS4EylskNT+Bm4Y2sEt/xYI7
	 XxVqgf2jqO6W7ycL6LHpJNKytZQvccL/4/khrxG6nt/HpH7TR/LZK6G8929MQ++LFf/zL
	 B6fEt4loiKlEtL0/bbU+5b460iZk/tX24yJgqcgZYc+Ze8+J6NxZRNLjXfQXkMCTOcJu/
	 nveePMqb+lYQ0vWU4e8L3FBUlmHY5QBfrnLcWa40AUaywh4c5QTJ4HeiKU4Du9NU+6L2G
	 B1XQkKicZdpqJMF5EAugMWjp5wDSpaiqMqamI+tSJzNMdfBatWMq8ofIGHNryB0SqIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DNyJ9KIqj7miohkNXuc8F/WUO3VenefSu7cedD5xrtM=;
	b=kcZvoUAnbSmITKWCrvLJGGm3C27U+9RSj9GwYWqHvYYWwc52bNkgrIStGMET+Vr+eqhm
	 WsPudC1yQ5Z8yqS1blDv+V1b6ldyhF7WBxs4D5DTkum/Ax8DdpvtIg/Yudpsm2RVTJI6j
	 PuID3WJvNj6hCXXomNGPRhsJ28pBYCuJG2ov0DCS67UWYgY3TGBq2T3bVU+gDy7lhKorf
	 I0jLyuFnVZYRUbx2Mf8EpypFHQV9IHTaJ9oqdopTEyF6h/fJNmLhgqBGpnNnFUxbfUtUp
	 FSUkFA3e9q0Txq+obWVuI9z8sPzdM+QfCw8WVoZeY/Gbw/nsvkoJRcu42ODqBiMjFxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=sWfIFaSE;
	arc=none smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F579606A321
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:16:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F579606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=sWfIFaSE
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-52255c64a19so1429515fac.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:16:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254964; x=1798859764; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DNyJ9KIqj7miohkNXuc8F/WUO3VenefSu7cedD5xrtM=;
        b=sWfIFaSE+wnod+CgQpLcFyzqFBEh2AB8G3sqzIpO0lsbGRH5IkHJIWR95MgkFLI8zV
         VCt1sfow/aZimdMwVruxP9Iv5ljEEaVIdV2bSA68+peE7BTEmOip6DCQf8/sbnG4mh5m
         HZDnYoesCzgh44DrtaP6mIr2Enahivwhx8iJZdCRD5Dq59+l89rHd6J+5YBkKhIf+fMI
         RfIjlp1fA1IfszRiHP3gxoJRdp4WES6S9/6js85Qmn/d0JLQOcfy8QHXNHuuCP9/4vHW
         lupJxNLW9b4JMXEdcYPwfhfyxwJsB8J9N8MaBcViIWZaO5mXeS+8sVY2AlT1JGnEEq7J
         aYiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254964; x=1798859764;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DNyJ9KIqj7miohkNXuc8F/WUO3VenefSu7cedD5xrtM=;
        b=BD6VLg7+YqlXkVNvAXYU/oM69Ox0QBlzqvuBd96HAp760KTWDivxM+xH2L1Ry0SxzS
         TUvzVWfastaPlb7lOKtPFkBQYmi7AXldxLJbmYVAiLaU+u8G8N5RcBftRXDxodu4qLsC
         HXcHnq35c/ZAM2ZsaWXlfOvQbgFbmLZiUmbdnqdFRvUB+Qt3kBxBETuRbwujurT9m8CX
         TSgCGHSyB8Xpg7wqQBGVpINjs650JYqwi+DdEN0kYxdxgsxtzpx31o8KcCMnGUE3vHgn
         4I9sJ1BXPpeY4sRGHq4ymHrSHTG+X5b9vmP6SvAtvbsXA43mGSjPHM0/y+ZQkN8GAYhr
         ZHNA==
X-Gm-Message-State: AB4q+uGA4t06fw1tyQURD3asVWfAIYfaY8z2qMnD5o4S9CUTZOB+t5rT
	GBv/QlgoTCV1AsIorkugJT/1WfAUceoS/jfA19IpGCCXUXuzv9kDmve61cV513FdVrFlwuKpChP
	DbIerqHk=
X-Gm-Gg: AZFdTZfbTeskpSqzcNanJ+t04vSRT+gcbfCIoO3Ykgo9YbyzPCSPezB1MS+f2qfc3LS
	aEqgaloFBQt4EBZrxHUaxzDbL7v+BRquf1iOuv6/FsC2IEIlgDNMZKHkIHOW2wzy09H5+66F0V3
	rZamGwzggXwcrxXF+xSNPCJDkoQz2KiOcvLpdIjmNgx4BrtEKHIEk/bgp+/a1y+ft66x7zL4SxJ
	smMIzP4TN0uSiaLqUtUrTZPtwUJ+dli77znd0rDQFjSMyXDw+P/4n53wMgx0KTNB/TZMkZq/Huh
	6chmFvaVgIQpotMm0u1deUbP50Xo/pXm3Ymu4QpaOC3WPlr53Y6eT1WprOV6xdasGotcfAbg9xx
	pn6qM8p3uty7x1DLMi5cLNxE+w2DgTZamTueGRWNsAaNe6x1MFvomd/dhUQb2zZ1CB5qnG9mv/9
	zKsLklSZjJHf760tNp8W73Tx3k9ZbYWzhDPWCtutp3lFY03wpUuRIyhsOYToJUVcP/Uv9v6hUxr
	2WUTXa7pVeDDfeh4vAf9o9Cp84Szu/IdEF1TuirCThVlVq1nzpiQc5ZIzbVmK8NDhVYbV3TMbWu
	O1F16BWiP7nuuOqof6leT4YdDgzSFAzjznmasTwGGyHByeUHyGfRstjNKczJJDypg8Z4XYtRhd+
	kFaBVzKve++TEfWLvKJrzSA1ckb6at4Lm5iPSWDPdTqC+HkHgJoUEb7QcSQQBHvDmsCkdeTygUg
	z+3a8=
X-Received: by 2002:a05:6870:5cce:b0:494:a340:b2b5 with SMTP id 586e51a60fabf-51a76637b5amr12247075fac.15.1798254964428;
        Fri, 25 Dec 2026 19:16:04 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-528f7acbbb8sm770588fac.1.2026.12.25.19.16.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:03 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 17/17] io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET
Date: Sat, 26 Dec 2026 03:15:19 +0000
Message-ID: <20261226031519.3145372-18-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031519.3145372-1-axboe@kernel.dk>
References: <20261226031519.3145372-1-axboe@kernel.dk>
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
index 8dd38bdf331b..090b9d52fcda 100644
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
@@ -1124,7 +1136,7 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 			io_kbuf_recycle(req, sel.buf_list, issue_flags);
 			return IOU_RETRY;
 		}
-		if (ret > 0 && io_net_retry(sock, flags) &&
+		if (ret > 0 && io_net_recv_retry(sock, flags) &&
 		    io_net_kbuf_can_retry(req, sel.buf_list, kmsg)) {
 			sr->done_io += ret;
 			/* msg_name and msg_namelen are filled in, leave them */
@@ -1285,7 +1297,7 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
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

