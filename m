Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798525569;
	b=XRYwdGDhAAingZE6BGAW4vbqqDKj8CREDGi3sO58cAP7u49Cwho/Yc3xDZQUGa7SBL+h
	 5HwjTSo2i8GZkJ9zbGou2kllmxvI9XXoo4/IAafwYAknkOGPFYjkBy+yeldvXFt2/0bRs
	 n68PCY5bbUy1iFmGNsuL7jb+DxkmgAZXYx7aivVlC8/R+gWVujDT5uvFOGqN2GIZbz/JQ
	 rdVsA2hjW7XOCGIbQaDpDt/HYKYgO76AuQShDq27OaSD1+98W4RFXoqgShnv/k4LJFYNq
	 mJn5sfoG6MpgwE41gDNgChDLtYRwKw3J+gQBLFI7Pp4HulOgdYMjyUWR0mhlw567Rig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798525569;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=87szzXF06KobXpQKMVkVcwo9bCb/diKKTfhqjrgddEA=;
	b=2DxNoLOWUTGqrN+Z9A1VqCSyyqDKZbLZIf61wdg23dS7e/j2SsMJSVO9hhdktNE9GakQ
	 3WsDZJKgABglkscOEoFIV25PmdHOjZjcSiyX/MuFCbVXxGPzO0mbnU/LrIwHhxhVY6/f4
	 VPRCnamnwMIFIJNF0aX3HMKhwhMJDlp6QxSb0YT/Hq0sMvDcS2EsCToAvDJMnFJsAAGGP
	 1SK6SOwWZllEqSly4Rfm9AjLkAhph+6iDhtuRxaLtt2hBJh3Zg5qGlIMCdUXZ+JOCAybd
	 nTZ/u+8eNnKBdRCLv7xi9YjJkafbcpQHZmJ37gndEBgmIuDK57JnYNaRnz7LwaD02rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eL8so739;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F055606A683;
	Tue, 29 Dec 2026 06:26:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eL8so739
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798525568;
	b=h+BM1A5Y6Zw50cSpJcBtWtwNxkjezTIdrhktbgS3PJtwD51+7oddTUE+Jl6My6isb0az
	 +vAT5qHWv4UauID49UpP0xq0sgkRLIGgXKctgzKCjefedk1Uh2peMDzeKX8EAAEC20mHh
	 Y4iD3L66RTQMhAaAZoYymO0+zBLwNdhS2fSQkLjTVrHFRSBKD+fuqYgQwDCXheWh1NoMU
	 0T4wjofG+IPhAn1gfEB0VU9k4KfmUbsHXHeDTnUxGyl/2eipqmJ8z7MnmjBF1JWlgZGZJ
	 cthWg4XeQG3BMftJcIjplyd3JplJAvrvLlEM8XJ1Jq4LLkWBhghlLC3mXDb8Dsdx9nw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798525568;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=87szzXF06KobXpQKMVkVcwo9bCb/diKKTfhqjrgddEA=;
	b=j+dvWcREOrFDaQhu2MX5AtGoRshZfZfJSTkXEldx25rRybKUKu9NOz4SlRyp5M2DhqiY
	 bXOQ+LLDqz0l6/sPZk7XXpEG7nu3eJEv7QeOm4/c7/74xYHIBiE0a/rOxvhrDftF1oErm
	 MYgFRC/Dr/J1SBihSGr7kzzwLsx5A5cr0ZdkJ0/cFoZFuWZTEn4RPIrHTb0KdA5nLk7hp
	 RCLKRGHrk+YqBMWc2Qrl4oaoHGSNeRuAvKMR+7YZyPnL1aHMdDYPHVf4A9T+06YrEbh1n
	 MASfPiSg7mCuQtJ4ADtPHVe//D0ij3j+kBL4SLyUy+esEz6QV1HmEhgaD9u8uwB0mJQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A0ECD1F000DC;
	Tue, 29 Dec 2026 06:26:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798525568;
	bh=87szzXF06KobXpQKMVkVcwo9bCb/diKKTfhqjrgddEA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eL8so739GJ3nQWmdAMYi9yHg5SpYOuFDfJgnj9LovKV82s1/QDlfKvQ1lMBr8yRJ+
	 RV2/jQm+pEZRwVmVw7l89au7V7gCZlRPOHcjsCBs9C+k2ZDfqd4+sN++50Sn8dDcYS
	 XJKqAJBaqhb0KG07p+EPsi5txrm0U22hn7qCqY7ccEvog81v1cduDNDrN9npI8+H3o
	 D2GBvxcYaa4xIFgM3RWasfVUYUXYLoU7RprZPV0via3GerDEEV7REn27KCfT+U0uVl
	 Szcj5syjvG7xiVWx+7YV+GuDpqzKdWNbSxFN7Dk05JxHodXIS340DaMWIVi4uIyIyT
	 3IRhKGs1CzhjQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 353E658581;
	Tue, 29 Dec 2026 06:26:07 +0000 (UTC)
From: David Zhuang via B4 Relay <devnull+i.dz.ax@kernel.org>
Date: Mon, 28 Dec 2026 23:25:53 -0700
Subject: [PATCH 2/2] io_uring/net: fix MSG_WAITALL retry of receives with
 MSG_TRUNC
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261228-iouring-waitall-v1-2-102f3c6ab40c@dz.ax>
References: <20261228-iouring-waitall-v1-0-102f3c6ab40c@dz.ax>
In-Reply-To: <20261228-iouring-waitall-v1-0-102f3c6ab40c@dz.ax>
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org, David Zhuang <i@dz.ax>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798525566; l=3043;
 i=i@dz.ax; s=20261229; h=from:subject:message-id;
 bh=c5lXiMTQkzOhW25LUu7Q67Ruwry8RDsifF+v+hbzYdc=;
 b=2lfrSYWJNAVDEIR43hHBgPoJiuLdytUmDTjqPzAwwxYMgxdWFoEhapU1HpK72klIRadeV6i+R
 ndF20u/Ts4TDsBMfMUyi0EyKLeU1KRejo8/G1AmQoneRGLVziAuB8WU
X-Developer-Key: i=i@dz.ax; a=ed25519;
 pk=TtanTREq5cWOG+6e8sZXtulzH2BkVckrxTxQ7i9Wna4=
X-Endpoint-Received: by B4 Relay for i@dz.ax/20261229 with auth_id=2033
X-Original-From: David Zhuang <i@dz.ax>
Reply-To: i@dz.ax
Content-Transfer-Encoding: 7bit

From: David Zhuang <i@dz.ax>

With MSG_TRUNC, TCP and MPTCP discard the data instead of copying it and
don't advance the iterator. If such a receive also has MSG_WAITALL set and
comes up short, the retry uses the iterator as it is and asks for the full
length again, not just for the missing bytes. It discards data beyond the
requested length, and if there isn't enough of that, the request doesn't
complete.

With 4 bytes queued, 6 more sent 50 ms later and a length of 8:

  recv(2)               returns 8, 2 bytes left in the socket
  IORING_OP_RECV        doesn't complete, 0 bytes left in the socket

Advance the iterator before the retry if the protocol didn't. This doesn't
change receives that copy the data, as the iterator is then already where
it should be. AF_UNIX and AF_VSOCK stream sockets do that even with
MSG_TRUNC.

IORING_OP_RECVMSG has had this problem since the retry was added.
IORING_OP_RECV got it when it began to keep the iterator across retries.
Before that, each retry set it up again with the remaining length.

No application is known to be affected.

The problem was found with the help of AI coding assistants (Claude Code
among them), which also wrote the reproducer, this patch and the
changelog, and tested it.

Fixes: 7ba89d2af17a ("io_uring: ensure recv and recvmsg handle MSG_WAITALL correctly")
Fixes: 4a3223f7bfda ("io_uring/net: switch io_recv() to using io_async_msghdr")
Cc: stable@vger.kernel.org
Signed-off-by: David Zhuang <i@dz.ax>
---
 io_uring/net.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index f3a72b635..0474471bf 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -176,6 +176,19 @@ static bool io_net_recv_retry(struct socket *sock, int flags)
 	return sock->type == SOCK_STREAM || sock->sk->sk_family == AF_ALG;
 }
 
+/*
+ * With MSG_TRUNC, protocols like TCP discard the data rather than copy it, and
+ * leave the iter where it was. Advance it for them, so that a retry asks only
+ * for the bytes that are still missing.
+ */
+static void io_net_recv_advance(struct io_async_msghdr *kmsg, size_t missing)
+{
+	size_t count = iov_iter_count(&kmsg->msg.msg_iter);
+
+	if (count > missing)
+		iov_iter_advance(&kmsg->msg.msg_iter, count - missing);
+}
+
 static void io_netmsg_iovec_free(struct io_async_msghdr *kmsg)
 {
 	if (kmsg->vec.iovec)
@@ -1192,6 +1205,7 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 			sr->done_io += ret;
 			/* msg_name and msg_namelen are filled in, leave them */
 			kmsg->uaddr = NULL;
+			io_net_recv_advance(kmsg, min_ret - ret);
 			return io_net_kbuf_recyle(req, sel.buf_list, kmsg, ret);
 		}
 		if (ret == -ERESTARTSYS)
@@ -1365,6 +1379,7 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 			sr->len -= ret;
 			sr->buf += ret;
 			sr->done_io += ret;
+			io_net_recv_advance(kmsg, min_ret - ret);
 			return io_net_kbuf_recyle(req, sel.buf_list, kmsg, ret);
 		}
 		if (ret == -ERESTARTSYS)

-- 
2.47.3


