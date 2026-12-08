Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796706173;
	b=AkUkr1AcSYzPdSCvT76hgM+ifUX8OUOTswdMR5ZswvIA64TAL9QH6476QF7+Ja6fDyPG
	 wLdAz8Tpy2o0MI5mX1cawJTE2OlTbZTov2o0Yr+3Br3lAdd9IvjlGpoQj2vgqyDegp98I
	 1b0mykwWHH0aENQOyPu58I4JEHV1lVk+qsRHWcanyVX3XKY3dHDVWCB0220pV5QtyRgPq
	 akMQ7i+FS4cBJ4n0LlCYmMWY+Fjr7cKUCRd5Fnie+kg3H1FR9G7ZdR2Jm1sNSq17mLEWk
	 64DS0idBwB8fW7dJXhDACuoy0yE5Q1t5XiIt90a3/rWYC/ziu14fnxKsgL2bZQghUuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706173;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jaZsqxy60VukWzS64tEyQj3U8gqxL0Rr+6Yrc0QBXtM=;
	b=cQZEYF3WjbCeG8XzyQ2r8XCQOyUvHBzhlnZcj4p7xqH8qC1QHqbLdL8Wt8DgpPedBTop
	 /X9ivicbeqiuvISPPt/Cq392pahvkOvbFq9uk3zd7QH93DIjeB+/8CEiXH6FuNHnHEgzN
	 dUlT3Zh26sIVl7vu20wrQQjQuEpt0Vd7ZnYN9jqmE1Enqt3oDj6IGs6JEIpAGy1tldtYt
	 YUskBQeQE+H0F4QJbWSiHtvG9WstpvCJO8xhIKabTmmouIKHKaHP6uVdgfJXD+ZiGUjre
	 9EIXpvEL5g6BFtee5XbTTGCcmupFRY6oJRm6VgfnTTmrYr94lAg6BhswIap8sdkpPMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iwZNqE8W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0AE8606A31D;
	Tue,  8 Dec 2026 05:02:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iwZNqE8W
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796706173;
	b=mFAwi2Vaqli6xsru2+3OpWMg8COjjZRn/XMOG6IHOA+R+xxJ74M1JdkSswWfWecpUUVV
	 Fy7envbwEZQ7gEpAV3hVmdbU7uvXL9vJjfGnb6LlmMDbC2lomGhKY7Rf5AneXkD1i/ZM1
	 EIkA5K/Mxbkxwrk4CJ6n5aHEbvKyuAJuazq7uzh4n6R38WadLS/+AEzcqxb0+YJx8olUB
	 FQCCmuV8F+dyMDqTCy1EdCaqjGDPhhtxgdrHPsfcPLNFrIkxyImV+oZFrIfMQK1inv9T4
	 p6FypJ6xdNXkWX0OadYsMNUAWhPEYJ+bscHlkIZUe+ODQvuGbzmXhRkeaa+Q9Qy5D8A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796706173;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jaZsqxy60VukWzS64tEyQj3U8gqxL0Rr+6Yrc0QBXtM=;
	b=j4gxKUdyvqRIZdCToY5x67aWYHVUokkaiDI0s9xqBLGShqcIVGuyiTGNkhuxYh2ASu/H
	 ZXvQkyqugnEstJBbZ8umPkWhMwX22O/EH7TVlIUfaLJ9x8xBveQ3SxT5tVtrbJKge0lAC
	 5mvx2E2Q86tKslY7LAYXVOGA/OXH1urWF35+sI7eqG+4qgXK9IVh7xNsaDWZxnlj9jEEL
	 jFZ4u37akTOoKZS/k0ISSP4AkCBeGGajUVyvcGLhzAzBOUUh46VQHLDS1UcDUKO1fxikU
	 2CDQm+VVEh6gRq4hQUwXD0FRRosHc1ewkO96TfRoni8HzLOyNCXzyIwKS5h/6i21YEQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C158C1F0092B;
	Tue,  8 Dec 2026 05:02:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796706173;
	bh=jaZsqxy60VukWzS64tEyQj3U8gqxL0Rr+6Yrc0QBXtM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=iwZNqE8WhamiegISzr234DNmpEP6NCqAR59JuCgmb1PhfeBopxQ3v34AOhRroanlo
	 rpSbXCK/ZGa13Voy+OCteSH7mC5JdbCeVHhhvt+GQR6MZqobzN9FMyqwrNwCRiSDjT
	 UnLE+tVZ6XKhL91QC9k4Sth68GwpCBaLjH2jIjPqGVT9Mqi/wSm6JFRpjMMYjkXEwo
	 wCETzxF6/yW8u1mfKzSJAvvn5Vdns/tctGBcxNNi9wX5prVmsXuutNoicnnA+TL3Po
	 TVHJn9OiFtaVPquX7egsuQNJTNI9b7RyHObD6A47Won9yF05FMdlBgfpich1d4b56j
	 5/IR1Td7/t9nA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5627D51152;
	Tue,  8 Dec 2026 05:02:52 +0000 (UTC)
From: Samridh via B4 Relay <devnull+samridh.modal.com@kernel.org>
Date: Tue, 08 Dec 2026 00:02:49 -0500
Subject: [PATCH] io_uring/net: don't retry MSG_WAITALL receives on
 SOCK_SEQPACKET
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
Message-Id: <20261208-samridh-seqpacket-waitall-v1-1-6f7a890000d6@modal.com>
X-B4-Tracking: v=1; b=H4sIAHiPF2sC/yXMQQ6CQAxA0auQrm3CzELAqxgXpVOliIjTUUkId
 2eU5Vv8v4BJVDE4FQtE+ajpc8xwhwK4o/EmqCEbfOmPzpcVGj2ihg5NXhPxXRJ+SRMNA7rQtDW
 zZ+Yacj9Fuer8f58vu+3d9sLpN4R13QABshIifQAAAA==
X-Change-ID: 20261207-samridh-seqpacket-waitall-1d9b8cc2ccc8
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org, Pavel Begunkov <asml.silence@gmail.com>, 
 Gabriel Krisman Bertazi <krisman@suse.de>, 
 Stefan Metzmacher <metze@samba.org>, stable@vger.kernel.org, 
 Samridh <samridh@modal.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796706172; l=4126;
 i=samridh@modal.com; s=20261208; h=from:subject:message-id;
 bh=IJmyogYvQqsLdvOsTAmZ3dNWq+rB1SPUzorZM60TsFI=;
 b=RAO2nMo5lh+hL+fFS1sXNzyWEoHvU2GBYJciAq91oNIGDUJXGvl9yeiWsubFiODxuyK11dA/6
 UH6JxKxrKM/BBrQQgLf7yRUw5No4SB8T5FTBFPiNZpoAsQxuCLZ/0j+
X-Developer-Key: i=samridh@modal.com; a=ed25519;
 pk=I3ItLRmIPxYynrapgTe5NRG+jJC28D50c6S+4At2r4I=
X-Endpoint-Received: by B4 Relay for samridh@modal.com/20261208 with
 auth_id=1789
X-Original-From: Samridh <samridh@modal.com>
Reply-To: samridh@modal.com
Content-Transfer-Encoding: 7bit

From: Samridh <samridh@modal.com>

io_net_retry() lets io_recv() and io_recvmsg() retry a short MSG_WAITALL
receive on SOCK_SEQPACKET as well as SOCK_STREAM. But a SOCK_SEQPACKET
receive returns at most one record, as recvmsg(2) does even with
MSG_WAITALL, so the retry appends the next record to the buffer.

With records of 50 and 100 bytes queued on an AF_UNIX SOCK_SEQPACKET
socket and a 120 byte buffer, recvmsg(2) returns 50, while
IORING_OP_RECVMSG returns 120 and drops the last 30 bytes of the second
record. If the second record is 70 bytes it fills the buffer, and a
linked request runs although a short MSG_WAITALL receive fails links.
With one record queued, the request waits for another record or EOF.

Only retry short receives on SOCK_STREAM. Sends keep using
io_net_retry(): kcm_sendmsg() can return a short count for a
SOCK_SEQPACKET message and continue it on the next call.

I wrote this patch with help from an AI coding assistant (Claude Code),
then reviewed and tested it.

Fixes: 7ba89d2af17a ("io_uring: ensure recv and recvmsg handle MSG_WAITALL correctly")
Cc: stable@vger.kernel.org
Signed-off-by: Samridh <samridh@modal.com>
---
The 2022 review of 7ba89d2af17a touched on this: Pavel noted the retry
could consume two packets, and Jens said it shouldn't apply to
datagrams [1]. SOCK_SEQPACKET stayed in.

Tested on d14d00a5fea1 with and without this patch, on arm64 (KASAN,
lockdep) and x86_64 (KASAN, lockdep), with AF_UNIX, AF_VSOCK and SCTP
SOCK_SEQPACKET: inline, IOSQE_ASYNC, poll-armed, SQPOLL, DEFER_TASKRUN
and provided buffers. Before, records are joined as described above;
after, every case matches recvmsg(2) in length, data and msg_flags, and
a short record fails a linked NOP. TCP and AF_UNIX/AF_VSOCK stream
MSG_WAITALL still collect across sends. The changed check only runs
after a short receive, so full receives take the same path as before.
The liburing tests (arm64) give the same results before and after. KCM
isn't tested. I have a liburing test for this
(test/recv-msgall-seqpacket.c) and can send it.

SCTP SOCK_STREAM sockets have the same problem: recvmsg(2) returns 50
with MSG_EOR, io_uring returns 120. I'll send a separate patch for it.

Does anything rely on SEQPACKET records being joined? recvmsg(2) never
does that.

[1] https://lore.kernel.org/io-uring/fe48b17e-380f-7159-8c0c-d7c5208e61b2@gmail.com/
---
 io_uring/net.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/io_uring/net.c b/io_uring/net.c
index b0d508b772ce..0721fe845bdc 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -159,6 +159,17 @@ static bool io_net_retry(struct socket *sock, int flags)
 	return sock->type == SOCK_STREAM || sock->type == SOCK_SEQPACKET;
 }
 
+/*
+ * A SOCK_SEQPACKET receive returns at most one record, even with
+ * MSG_WAITALL. Don't retry a short one, or the next record gets appended.
+ */
+static bool io_net_recv_retry(struct socket *sock, int flags)
+{
+	if (!(flags & MSG_WAITALL))
+		return false;
+	return sock->type == SOCK_STREAM;
+}
+
 static void io_netmsg_iovec_free(struct io_async_msghdr *kmsg)
 {
 	if (kmsg->vec.iovec)
@@ -1121,7 +1132,7 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 			io_kbuf_recycle(req, sel.buf_list, issue_flags);
 			return IOU_RETRY;
 		}
-		if (ret > 0 && io_net_retry(sock, flags) &&
+		if (ret > 0 && io_net_recv_retry(sock, flags) &&
 		    io_net_kbuf_can_retry(req, sel.buf_list, kmsg)) {
 			sr->done_io += ret;
 			/* msg_name and msg_namelen are filled in, leave them */
@@ -1287,7 +1298,7 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 			io_kbuf_recycle(req, sel.buf_list, issue_flags);
 			return IOU_RETRY;
 		}
-		if (ret > 0 && io_net_retry(sock, flags) &&
+		if (ret > 0 && io_net_recv_retry(sock, flags) &&
 		    io_net_kbuf_can_retry(req, sel.buf_list, kmsg)) {
 			sr->len -= ret;
 			sr->buf += ret;

---
base-commit: d14d00a5fea1ee2540be6a2238314b7ba1e41f86
change-id: 20261207-samridh-seqpacket-waitall-1d9b8cc2ccc8

Best regards,
--  
Samridh <samridh@modal.com>


