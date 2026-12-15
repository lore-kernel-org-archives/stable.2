Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797303722;
	b=FSVnUbek2YxxK0CJ9ouO8Wf9NSh2h4OBVdUyQg+shRdIz1dsVV7JjexlxE/CfhBMZVbZ
	 V4BP+XjGyN1MXILf2GU0LzIufhkLjFxnSdiQ2+UEYp68VuZyU5a42J3cuCZ/RUwufjwSi
	 uMl20+9QgkVO6MuPEG1NxWK0Ato5jYgM5CpZwacNMLVrWuKjBtnypZ7cNV2rLl0ncij54
	 KEbe0Ep/kwkBP0dVfqfg6Q39E/RRC4RFD0YLAKuE3YNgZWagMsXe8fJzFMfcz0F5KazfK
	 K72KvPQpKFSL6x8vJNpPji5ki9uk985zqylgoKTtjh7KQ7eA8DVSKAQsRjO58W0yIxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303722;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NbeMOzb0InqrXpuvjmbEGgjNHOeQJCLKzH3cM7xEIP8=;
	b=gIUb/jpv1SXIF/js56J8Ac6XW6C+5qPDi9a9LrQE9Xv0BMXh3XLbd5dhHU0vOJrgPnBb
	 2kJlNJR2Olm8a+xT2earfHquMuFwN7ueDI2KejC6zN7DXo/G4DqhrGEUZzpigslHD5wG6
	 6PRsP9aNDDenmE2kvXKTasv5h2IMmOe56hmHYjs2ACp0MBwtkUnQicKKpPx9KhHa6vzJU
	 cs8oSRQmZKGMiOprLMcSuYWwMmyKmiVlwc63mUkF7VRGYk2POcrca+UJlz2gM/Qyr7dhj
	 Mn/nerVGumsAYKKlc1ooNA+7Q3zVC6PJ2R0CS4vfcyLaMQPshGFxe/e+uvXD0Kz9yEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=at1KdSDF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E6EA606A31F;
	Tue, 15 Dec 2026 03:02:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=at1KdSDF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797303722;
	b=p3JwT5jb3i0pAJL9EY5VswuhEGBVBjGxwTDZ7RWPiKzxs3P91+/gtzThzRaxCTcFJUyz
	 4uA9+og5mXPtjgj8fP+VDMfjtSgGJqRSfyKjrd6JgH+8woYi4HBT/ZLKYDXDixxiJBxcc
	 JSlTJH6F2JtgT8ya2t4qdZiHgraODLhBcXCGy7JvvpNxxcCIB62xU4QRXYvxjBLwWTQlH
	 32wd47BosWP+Q4WutrrYUZDHSYL0rafo8a95pu5VpKepGplDONOjddjPERDbYGoIllmR4
	 p/GroBEoKa+oI7cERVkr+BcjBsof/mljy4489V3HU564nhIvlk7qQpi1+v1iolD/+4A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797303722;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NbeMOzb0InqrXpuvjmbEGgjNHOeQJCLKzH3cM7xEIP8=;
	b=kSYyeV+1Zwxon4HUckSzXlLxj2KFBgiC+AxzeZxiz9CZ4KzIsAapcG473t2gNUd+EBCy
	 BkjNey9LEYzSbM/ujKllQbUPNjrdefhhhbn9Q2BThxIsA/s7wApxlDr/nVtCRCUbx3DPB
	 BqMxeGb8ZOs9NVeajAerkoh5Pp6jS1hRIFjxKu+5nDFv8JG3muORBFbm5pGyhGGjsoUZr
	 wab9yUNZ36BV7tBDzs/XOTaRslxbrzZySY1n6ScpGhqeO+MBycasC+8S5uINswzKrl6ex
	 9q/wHRrLWHStbCzgT6t/r/eIC0BQNRsDfba3ePCQwnaBeVf8CHpz+yY5Br9VqSJ0nHw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 744C51F01566;
	Tue, 15 Dec 2026 03:02:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303722;
	bh=NbeMOzb0InqrXpuvjmbEGgjNHOeQJCLKzH3cM7xEIP8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=at1KdSDFw+HqWCnqPEuzEE2mqE9PxoB01Csot/TGV4UoBHJn38MQ6IHhZbZGnPLMv
	 tkSBMFjnS6Fm2MDQO/q4Vbl6+M3QgxIjEr7BFSw9g221M1rrVQEe2lrfzJdB4CTXpN
	 K6F9WzP+aMEMJousFLOxLPolWZ/ElZZkwpJfqvhb+bfKrFqtuOd6Ffsgm0XnANqYxm
	 290LBaXFQ6JEtqvrzYKQROTJ4uIVM06jEj8FJgPxzgb9d4MDK3PB7Vu2XbWAgW1wod
	 J2PuCwvwoHR2aHjZN1SV99Df0JhXTF7wVidkVe99Vydw4aS58ONi2XkcTRluCi5ocJ
	 RKWhfgwGgmupA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C490853F43;
	Tue, 15 Dec 2026 03:02:00 +0000 (UTC)
From: =?utf-8?q?Tom=C3=A1s_Senart_via_B4_Relay?= <devnull+ts.perfloop.ai@kernel.org>
Date: Tue, 15 Dec 2026 04:02:00 +0100
Subject: [PATCH] io_uring/net: don't append bundle recv after dropping ring
 lock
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
Message-Id: <20261215-gx7q-bundle-recv-contig-v1-1-cfd479eecfe6@perfloop.ai>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMUQ6CMBAFr0L221ULCuJVjDFtWcoas9UtEBLC3
 QX9nJc3M0MiZUpwzWZQGjlxlBXMLgPfWQmE3KwM+TEvTW7OGKbqg26Q5kWo5Ef0UXoOWDtzaV1
 JRVt4WO23UsvTr3y7/zkN7km+33Lbw9lE6NSK77YpKgeWA8fHoCwBq/0JluULV3q4IKEAAAA=
X-Change-ID: 20261215-gx7q-bundle-recv-contig-9b18fb6e3f3c
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, =?utf-8?q?Tom=C3=A1s_Senart?= <ts@perfloop.ai>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797303720; l=5357;
 i=ts@perfloop.ai; s=linux-zswap-send; h=from:subject:message-id;
 bh=jZurMg2CEkW/RZFM6WY/LattpGVBCokXOk5t/EWsQF8=;
 b=xyq5DS5zrM3Tx2tFj0f7Kk9qWTbBOCNIRAT8XtqhnjJtmbJim6Dmthp9AcuwDU2/eA2r3+2Qi
 wPAPJlVuwEVDcSCFrveZ7nYAeiXDwaBxGiyt+qNp6qk3uOKk/5u5Hwt
X-Developer-Key: i=ts@perfloop.ai; a=ed25519;
 pk=b+DBayzsW8pO9vRMlsrjlegfP4eogiqFEXM4mEKusH8=
X-Endpoint-Received: by B4 Relay for ts@perfloop.ai/linux-zswap-send with
 auth_id=1492
X-Original-From: =?utf-8?q?Tom=C3=A1s_Senart?= <ts@perfloop.ai>
Reply-To: ts@perfloop.ai
Content-Transfer-Encoding: 8bit

From: Tomás Senart <ts@perfloop.ai>

A bundled receive completion reports a single starting buffer ID and
total byte count, so every buffer appended onto that completion must be
contiguous in the provided buffer ring.

In io_recv_finish(), the IORING_RECV_RETRY append path does not check
whether the ring buffer list is still held under the current uring_lock
(sel->buf_list != NULL). After a partial MSG_WAITALL receive commits its
initial buffer in io_net_kbuf_recyle() and suspends, or after an
unlocked io-wq selection commits its buffer and drops uring_lock,
another request sharing the same buffer group can consume the next ring
slot. When the first receive finishes its buffer with msg_inq > 1,
io_recv_finish() loops to select a later, non-contiguous buffer and
emits one combined CQE starting at the first buffer ID. Callers walking
contiguous buffers from that ID read another socket's buffer and never
see the appended buffer, leaking it.

The same break in contiguity occurs in io_recv() if the follow-up pass
of an active IORING_RECV_RETRY receives -EAGAIN: recycling the unused
second buffer and returning IOU_RETRY drops uring_lock while the first
buffer is already committed, allowing a non-contiguous selection on
resume.

Require sel->buf_list to be non-NULL before starting a bundle-append
retry in io_recv_finish(). When an active IORING_RECV_RETRY pass
recycles its uncommitted buffer on -EAGAIN, complete immediately with
sr->done_io instead of suspending (leaving multishot requests armed for
poll), and preserve the first pass's IORING_CQE_F_BUF_MORE flag when
the retry pass consumes no bytes.

Single-pass contiguous bundle aggregation and ordinary non-bundled
MSG_WAITALL receives are unchanged. IOSQE_ASYNC and legacy
IORING_OP_PROVIDE_BUFFERS bundle receives now complete with one buffer
per CQE, which is required to keep buffer IDs contiguous.

This patch was drafted and tested in QEMU with Perfloop.

Fixes: 7c71a0af81ba ("io_uring/net: improve recv bundles")
Fixes: 41b70df5b38b ("io_uring/net: commit partial buffers on retry")
Fixes: ed46f39c47eb ("io_uring/net: inherit IORING_CQE_F_BUF_MORE across bundle recv retries")
Cc: stable@vger.kernel.org
Assisted-by: Perfloop
Signed-off-by: Tomás Senart <ts@perfloop.ai>
---
 io_uring/net.c | 30 ++++++++++++++++++++++--------
 1 file changed, 22 insertions(+), 8 deletions(-)

diff --git a/io_uring/net.c b/io_uring/net.c
index 1da762f68..562098d1f 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -858,8 +858,7 @@ int io_recvmsg_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
 }
 
 /* bits to clear in old and inherit in new cflags on bundle retry */
-#define CQE_F_MASK	(IORING_CQE_F_SOCK_NONEMPTY|IORING_CQE_F_MORE|\
-			 IORING_CQE_F_BUF_MORE)
+#define CQE_F_MASK	(IORING_CQE_F_SOCK_NONEMPTY | IORING_CQE_F_MORE)
 
 /*
  * Finishes io_recv and io_recvmsg.
@@ -898,8 +897,13 @@ static inline bool io_recv_finish(struct io_kiocb *req,
 		size_t this_ret = sel->val - sr->done_io;
 
 		cflags |= io_put_kbufs(req, consumed, sel->buf_list, io_bundle_nbufs(kmsg, consumed));
-		if (sr->flags & IORING_RECV_RETRY)
-			cflags = req->cqe.flags | (cflags & CQE_F_MASK);
+		if (sr->flags & IORING_RECV_RETRY) {
+			if (consumed > 0)
+				cflags = (req->cqe.flags & ~IORING_CQE_F_BUF_MORE) |
+					 (cflags & (CQE_F_MASK | IORING_CQE_F_BUF_MORE));
+			else
+				cflags = req->cqe.flags | (cflags & CQE_F_MASK);
+		}
 		if (sr->mshot_len && sel->val >= sr->mshot_len)
 			sr->flags |= IORING_RECV_MSHOT_CAP;
 		/* bundle with no more immediate buffers, we're done */
@@ -907,9 +911,12 @@ static inline bool io_recv_finish(struct io_kiocb *req,
 			goto finish;
 		/*
 		 * If more is available AND it was a full transfer, retry and
-		 * append to this one
+		 * append to this one. Only do so while the ring buffer list is
+		 * still held under the current uring_lock; after a partial
+		 * retry or unlocked selection, a new selection may not be
+		 * contiguous.
 		 */
-		if (!(sr->flags & IORING_RECV_NO_RETRY) &&
+		if (sel->buf_list && !(sr->flags & IORING_RECV_NO_RETRY) &&
 		    kmsg->msg.msg_inq > 1 && this_ret > 0 &&
 		    !iov_iter_count(&kmsg->msg.msg_iter)) {
 			req->cqe.flags = cflags & ~CQE_F_MASK;
@@ -1284,8 +1291,14 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 	ret = sock_recvmsg(sock, &kmsg->msg, flags);
 	if (ret < min_ret) {
 		if (ret == -EAGAIN && force_nonblock) {
-			io_kbuf_recycle(req, sel.buf_list, issue_flags);
-			return IOU_RETRY;
+			if (!io_kbuf_recycle(req, sel.buf_list, issue_flags) ||
+			    !(sr->flags & IORING_RECV_RETRY))
+				return IOU_RETRY;
+			kmsg->msg.msg_inq = 0;
+			mshot_finished = false;
+			consumed = 0;
+			sel.val = sr->done_io;
+			goto finish;
 		}
 		if (ret > 0 && io_net_retry(sock, flags) &&
 		    io_net_kbuf_can_retry(req, sel.buf_list, kmsg)) {
@@ -1322,6 +1335,7 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 		io_kbuf_recycle(req, sel.buf_list, issue_flags);
 
 	sel.val = ret;
+finish:
 	if (!io_recv_finish(req, kmsg, &sel, mshot_finished, issue_flags, consumed))
 		goto retry_multishot;
 

---
base-commit: b24e8943f90105a06677ab3c187ee8f93a4f2183
change-id: 20261215-gx7q-bundle-recv-contig-9b18fb6e3f3c

Best regards,
--  
Tomás Senart <ts@perfloop.ai>


