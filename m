Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797568634;
	b=kjViCYmFbpiY+iSP1o5ayu16FDtISPt/2D3pDQaqvf7l59kHJqIKjWv7vvbQswcHrXkg
	 PWWVcc3AC561d6QFdqkHss0zUfxtHV7k1D1CIUo/soiepuVUP5VREw2P//Jxzk1WGgUvO
	 KtzuMbJW4CtqQsn5QPZ4B9sOSOX6LsQYyRd51ZJj3NEiwK1l6GhZyEk/O47sVd67rl1eW
	 SH8IPt5Xdb8zdFo6Ytn5ZvB9NcovHvca/ePQUf6QD7dJ/7k6IsTJBKn7vHJezAiv58GL5
	 rLpMwVDweRtXwDWVgSkggLpb2BcMf94Mq+s/ushMmQLcRDp1hdhgSOKL170SxN1FuzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568634;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=l+xztBrHaMWJUiOJjuB918DuILh8fqtPmP4Gn57TS9I=;
	b=aKDoPhYngmSemYP36dxypx89toYh4kr/B6yt0F938VDr/vcwm7fyDqJV5tMDw2iY9upM
	 IGUWoKQFx3tMV6iscPRFITueMMwqA9JbYxw79LV3IbHPw3MKzCO52OAqd9emQuAw0te6L
	 3+GvFfxLnrnFSvcDP/FNc2fdqhptkbQksoL5Gs337IqVUcB7Ztc9byzbcZeLXk20A/fDg
	 f8Bq1TVlcOBe2Es9Is1iG6Y8xkzT34fjdTcVT+wIl5OvVuCVN99O9qaNCGa4wokO5sPTi
	 nQbluQWfiFNxW7c0E5zKBOcTJ4msX6xlYFcuVRxb6oPQ3fNqnjHNpt7hOXqifnA2CTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBVCFHvq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39D7B606A31D;
	Fri, 18 Dec 2026 04:37:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBVCFHvq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797568634;
	b=MlV1X41mfVdMYhQQmhnneKCiIy+lRrbOCm5pcVE0mguSUGonUEjArNzx23IIHq9nf3K/
	 SRxHJEy/g46hZvlJDu0t+6i0SL3CmAKMjk+PSBX64T9PWy5Q1sz2I4kgxLYB2Ge3+Fm3m
	 AqdN6CkkRy58VpCVr6LIp3ehIbQa32U049h6+WbLCRUwfxLjGsgak0Pj0o8uF22OA1e1k
	 fKQ4lguRmyFrRSsKwh3bOJJlq4xidsFRsyozdtvUapSUIQmfHO3uR4mqcAmwi/Un2g/6x
	 +zyEBv/fVfdDgDSCccTxid+j5J4qH0MUAeRUB5cCIaMflOJoBLD1z7S2uPr1lqC1XAw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797568634;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=l+xztBrHaMWJUiOJjuB918DuILh8fqtPmP4Gn57TS9I=;
	b=WlO7LSlfNpBB871Ds3PQembVZ2nk+RFaNiuxO7PXZ80veDJWXT/TbZcZzEYXBPb8iLa9
	 NdRClcTzMu6LbMtWQnx9ELch0qqkr81W6r+7U1u8Sp/CxPJcpdH6GMvROo2tQBoTs1H3L
	 LpOExkGHgi4KX0gZ90gzOfMYr+uBeix37Ok2lhDzTV1rZyttDtOcUOcVzuDuGM98ji7a3
	 Fp8BOh61VxRT1EuaTqQHp9E/AjiugWqOF6ph2BfwWlzaHBsyeHN7M7SbgDmtLoTPKF+wT
	 QDZVjriGW4ypb+JwgMxtBC0+5iH/UkLFzdM4tVK9BCgP2R9pfXfX8oCySHz72xZn9ig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6258E1F000D9;
	Fri, 18 Dec 2026 04:37:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797568633;
	bh=l+xztBrHaMWJUiOJjuB918DuILh8fqtPmP4Gn57TS9I=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=nBVCFHvqgZNkyGWrY7wm2tgcHMsOlzpqbwpvCgLsW/zoV8G4gxaREbhPOynQ9wOl5
	 3YQrKKAtiRg9svLJrd7wSdjlg//QzNRAwtmTJ7qDGrQg36S/zoAgor+qOs6WJ3J9YO
	 UYeidM1b2ywkPaB8BT4GGdTr8DeFQY4ZlQVYHeDMl20GfA42hdF6s9Hr6WG391zqqJ
	 hfensTIjkOFlApf5RNjm5VCzhF37kVGImJJf2L4tlCE3DzszZEf8YlMQvAsxQBCWSx
	 u3gPHLbmCjCY0w/v6MGWsrXWkQUy7lLf3mdCUC+VmqqoirW9PJF2rzyLy08nyRgdtP
	 PHCHpvPpUsQMQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B7B5F4743D;
	Fri, 18 Dec 2026 04:37:12 +0000 (UTC)
From: Samridh via B4 Relay <devnull+samridh.modal.com@kernel.org>
Date: Thu, 17 Dec 2026 23:37:05 -0500
Subject: [PATCH v2] io_uring/net: don't retry MSG_WAITALL receives on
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
Message-Id: <20261217-samridh-seqpacket-waitall-v2-1-8b677b928ef8@modal.com>
X-B4-Tracking: v=1; b=H4sIAHC4JGsC/32NwQ6CMBBEf4X0bA3tAYon/8NwWLaLrILFtqKG8
 O8WjFfn9pKZebMI5JmCOGSz8DRxYHdLoHeZwA5uZ5JsEwud60LpvJQBBs+2k4HuI+CVonwCR+h
 7qWzVGESNiEak/eip5df2faq/HB7NhTCuh2uj4xCdf2/ySa29n8f88UxKKlm0JZgqT7HFcXAW+
 j26QdTLsnwAV2qL19QAAAA=
X-Change-ID: 20261207-samridh-seqpacket-waitall-1d9b8cc2ccc8
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org, Pavel Begunkov <asml.silence@gmail.com>, 
 Gabriel Krisman Bertazi <krisman@suse.de>, 
 Stefan Metzmacher <metze@samba.org>, stable@vger.kernel.org, 
 Samridh <samridh@modal.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797568632; l=3639;
 i=samridh@modal.com; s=20261208; h=from:subject:message-id;
 bh=hi2X/PmTOkPcSRlwqX+0gx4vcK3j+rRudur6V+nygGI=;
 b=Xas5lTP/s8YsCmq1YjBOyBNj5BiZubifIj8sRnCzUE/NztuEQFGt3lrhYjV9Sjyhuc0Unr6ES
 im5RAVsTHoKAzwksf1mKrGK0QHmhRAIcKTCGtx3CbVr/gice5MuREVs
X-Developer-Key: i=samridh@modal.com; a=ed25519;
 pk=I3ItLRmIPxYynrapgTe5NRG+jJC28D50c6S+4At2r4I=
X-Endpoint-Received: by B4 Relay for samridh@modal.com/20261208 with
 auth_id=1789
X-Original-From: Samridh <samridh@modal.com>
Reply-To: samridh@modal.com
Content-Transfer-Encoding: 7bit

From: Samridh <samridh@modal.com>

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
---
Changes in v2:
- Keep the retry for AF_ALG. Its sockets are SOCK_SEQPACKET but have no
  records (from the review of v1).
- The commit message and comment no longer say that every SOCK_SEQPACKET
  receive is one record.
- Link to v1: https://patch.msgid.link/20261208-samridh-seqpacket-waitall-v1-1-6f7a890000d6@modal.com

Tested on arm64 and x86_64 with KASAN and lockdep. With v2 AF_ALG
skcipher and aead receives return the same as recv(2).
---
 io_uring/net.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/io_uring/net.c b/io_uring/net.c
index b0d508b772ce..64bc3505ae04 100644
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
@@ -1121,7 +1133,7 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 			io_kbuf_recycle(req, sel.buf_list, issue_flags);
 			return IOU_RETRY;
 		}
-		if (ret > 0 && io_net_retry(sock, flags) &&
+		if (ret > 0 && io_net_recv_retry(sock, flags) &&
 		    io_net_kbuf_can_retry(req, sel.buf_list, kmsg)) {
 			sr->done_io += ret;
 			/* msg_name and msg_namelen are filled in, leave them */
@@ -1287,7 +1299,7 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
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


