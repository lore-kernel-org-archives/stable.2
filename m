Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796227064;
	b=aUDJCMlCAEvLQhL/3cOlI9+/nQ+yLFk4MiJSifXuirMUsQw0hW2/uO0HUF7gsbNJw+NN
	 FyK15moRLoU7UkglcDs1ms1wU5YZQD/TyVCjiEeiG0Vn6g83ISrBrwYA/Jg6YcdncsZvp
	 rHVBvlXuPkmdw0IUazmrGPHFswaaImHBcgglhZn4O21T2trdLIdAiBvgWo9Uq9ADgGvp7
	 wnrIGYHSGHoC2otIJQ7USRjTyduVvQMbiYs1i93ryMaaDsssT+fyBj9rSYCg2o6SnVBFX
	 7HYGXnTKStDyYx6uWntDNwjuo/H1Fr7dbGRpBDGoto7j5fQLqyfb3HWMmhTY7xPBEfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227064;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Zop05gMc0+qmHxpILkzFrt1KygU3SP48PN/xgETDv/w=;
	b=aJ8Yltf9zFp+iqy9ephDdhx7Oq0mDgZZ0kKFahx+mujTY49aXcroMqma3JXLeenUKiLL
	 Km+PwtchBkQBE9+BAfbY5RQ8J1rGVhkifj4ALnTsBN/X/rk/xdGikRdu8WqvfzG4jKZ/B
	 ++/OknsBVNiOuPAzYpMQbozLdKtES67n1thZcN3W3qlNuScbLM4sOhP7USLoP8PfBIpVQ
	 NcCD95CA5pey3aLkkc6NoSGHEIgaL/gyXMjB63jpyd+O5tysnYwcM/YIMuPcBcdMuEcmU
	 4OI2KCQpHXRuhbKsh4jToPjCEE+DR9FhMkMN65N7jiKsqOPTB36V5NjsZSwDzNHo6qg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MVIYvdW0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E283606A322
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 15:57:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MVIYvdW0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796227063;
	b=VNq4cd+msPoNG7ArDnMaP4iVXAB8oeucZIwU2XEdC98zeJLLsOeacTpQ4nDUDSPOIPXW
	 atR9kNc1NQUV5i2qNLdG+a/nGl/IvGoNIry7q3LGms4V9Kfzu75JiFzqAqi4nf45J5WD3
	 jkxNC3hEP0HDl9nYEk2gbNovHbQqyUN3d0S/sUQIQVkvv5DigoyODIGrJ0uoF+6qtYhg8
	 7uWppad1iMCaDy/k/fEwEY8AIbYjxFwHlGlqGemyPsjqLm2wMB0zet5oREXGh01mA1xEk
	 ZRyx7guuAdDyLS/8ttFZuDpOw6HMCs+AlSI5EbJOw0yevHSTHWvduSEQAYvXvN5fiZw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796227063;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Zop05gMc0+qmHxpILkzFrt1KygU3SP48PN/xgETDv/w=;
	b=Ak9jEQ98DVxAUvhL1ew2mM11Jx7NqLAEBODa5aAZNQpniGjFnppe/dG0eJcoix1pBd06
	 FsJj3miCJMHVvyWiV1EF7Sl03efxbnNruyoV/E1Vd1yF3LYitK+K7azZRIrRwoYlmc2Et
	 c966U7FXHo0Nhbm/orMa4KZ66sEKOCv9VFIf9g8W0+c48Q1AsZhA5iUMrfb1aP06QfueG
	 AMHNyg4GMREiP/JF5NZcKMY6a8sWVufOx6IDYuYESmKrMnxGJxtiKGgrzw5KRIfeW2V/9
	 ch9qm4f8ZVll+QMQ3Nvr6Ysa204K2caRWsqj4OSjz8P1BQ08MpvFls05Hr8AGUTyorg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6B7E01F00A1A;
	Wed,  2 Dec 2026 15:57:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796227063;
	bh=Zop05gMc0+qmHxpILkzFrt1KygU3SP48PN/xgETDv/w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MVIYvdW0CoFZRA9fU0M6ycEPMCScd4btbP9no5ivJegy9V+t9KtX8HQckNOuK9mJG
	 gJKyaBfWHzZ1MxI0d5EhHQiCy04NpeRIXPXbCLegtspRPo2CJnTNqvgSD29dBoW1nh
	 33E+56CmWJP468GhNh5Vr1oN1tSiJFs24G35l0IKMp7hvlL6HDVKzRAalHkT1+4t0A
	 p9S13wj2zJI9bFRp3qtY4ZF5F/Y+gFHJHvDBhDPzdCKEXcvUG6/DcdLIfZvVJZnXSm
	 QKgttzH6fdnlUytSG6sCe5AN/2jqcO5QwwxlVlaA+LF0JIr1TngaYOky8JaZzVtD/z
	 dW66Atj6Pq0tQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F03E84F4FC;
	Wed,  2 Dec 2026 15:57:30 +0000 (UTC)
From: Martin Belanger via B4 Relay <devnull+martin.nvme.dev.gmail.com@kernel.org>
Date: Wed, 02 Dec 2026 10:57:31 -0500
Subject: [PATCH 6.12.y 3/3] nvme-tcp: consume TLS records without
 application data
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-live-stable-6-12-v1-3-588eb088119f@gmail.com>
References: <20261202-live-stable-6-12-v1-0-588eb088119f@gmail.com>
In-Reply-To: <20261202-live-stable-6-12-v1-0-588eb088119f@gmail.com>
To: stable@vger.kernel.org
Cc: hare@kernel.org, martin.nvme.dev@gmail.com, sagi@grimberg.me, 
 axboe@kernel.dk, kbusch@kernel.org, linux-nvme@lists.infradead.org, 
 hch@lst.de
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796227050; l=7849;
 i=martin.nvme.dev@gmail.com; s=20261014; h=from:subject:message-id;
 bh=LNQ4O1l51w1aPeaHV2XRCdZHwUtZdXgckR+cF2m+rPA=;
 b=8P4hoDjNPY0muB8F5f0LblzsIXAbAb3lzx5f/zEEqWX443HPUony64smC1hxKP0JDdSfslGfP
 r0TjHNxrZ4nBBfNNa8KVGgzUyOSS3FQk2QQ4c8nOvEMNMOWinFJGz3s
X-Developer-Key: i=martin.nvme.dev@gmail.com; a=ed25519;
 pk=4K+XXetGK35w2LzRRddd/bbHawZU222BN+YZRuSpN+k=
X-Endpoint-Received: by B4 Relay for martin.nvme.dev@gmail.com/20261014
 with auth_id=1176
X-Original-From: Martin Belanger <martin.nvme.dev@gmail.com>
Reply-To: martin.nvme.dev@gmail.com

From: Martin Belanger <martin.belanger@dell.com>

commit 687e743e4089b2a854982b321cb2d681ae5d6136 upstream.

A peer may send a TLS record without application data at any time
after the handshake: a NewSessionTicket, a KeyUpdate or an alert.
tls_sw_read_sock() cannot pass such a record to nvme_tcp_recv_skb().
It returns -EINVAL and leaves the record at the head of the receive
queue. nvme_tcp_try_recv() then starts error recovery, and the
controller reconnects.

TLS 1.3 allows a server to send a NewSessionTicket at any time after
the handshake (RFC 8446, section 4.6.1). Alerts can also arrive at any
time.

On -EINVAL, read the record with recvmsg(), which reports the record
type. Discard handshake messages other than KeyUpdate. Log alerts, and
fail the queue on a fatal alert. Fail the queue on a KeyUpdate, which
nvme-tcp cannot answer, and on any other record type. recvmsg() takes
the socket lock, so release it around the read.

Handle these records in one helper, also for the records that arrive
ahead of the ICResp. A warning alert ahead of the ICResp no longer fails
the connection.

On a poll queue, nvme_tcp_poll() and nvme_tcp_io_work() can both see
the record while the socket lock is released. A queue flag makes sure
that only one of them reads it.

svc_tcp_recvfrom() in sunrpc handles -EINVAL from read_sock() the same
way.

Fixes: be8e82caa685 ("nvme-tcp: enable TLS handshake upcall")
Cc: stable@vger.kernel.org
Signed-off-by: Martin Belanger <martin.belanger@dell.com>
Reviewed-by: Hannes Reinecke <hare@kernel.org>
Signed-off-by: Keith Busch <kbusch@kernel.org>
[ Martin: added the TLS_HANDSHAKE_KEYUPDATE define from 0471b1093e3a
  ("tls: block decryption when a rekey is pending"), which is not in 6.12 ]
Signed-off-by: Martin Belanger <martin.belanger@dell.com>
---
 drivers/nvme/host/tcp.c | 113 +++++++++++++++++++++++++++++++++++++++++-------
 include/net/tls.h       |   2 +
 2 files changed, 99 insertions(+), 16 deletions(-)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index e76d450620f9..b6e70c20d8a5 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -159,6 +159,7 @@ enum nvme_tcp_queue_flags {
 	NVME_TCP_Q_LIVE		= 1,
 	NVME_TCP_Q_POLLING	= 2,
 	NVME_TCP_Q_IO_CPU_SET	= 3,
+	NVME_TCP_Q_TLS_RECORD	= 4,
 };
 
 #define NVME_TCP_OPT_NR_QUEUES(opts) ((opts)->nr_io_queues + \
@@ -1442,6 +1443,8 @@ static int nvme_tcp_try_send(struct nvme_tcp_queue *queue)
 	return ret;
 }
 
+static int nvme_tcp_recv_tls_record(struct nvme_tcp_queue *queue);
+
 static int nvme_tcp_try_recv(struct nvme_tcp_queue *queue)
 {
 	struct socket *sock = queue->sock;
@@ -1454,10 +1457,31 @@ static int nvme_tcp_try_recv(struct nvme_tcp_queue *queue)
 	lock_sock(sk);
 	queue->nr_cqe = 0;
 	consumed = sock->ops->read_sock(sk, &rd_desc, nvme_tcp_recv_skb);
+	/*
+	 * kTLS cannot pass a TLS record without application data to
+	 * nvme_tcp_recv_skb(). It returns -EINVAL and leaves the record at
+	 * the head of the receive queue. recvmsg() takes the socket lock,
+	 * so read the record without it.
+	 */
+	if (unlikely(consumed == -EINVAL && nvme_tcp_queue_tls(queue) &&
+		     queue->rd_enabled)) {
+		/*
+		 * On a poll queue, nvme_tcp_poll() and nvme_tcp_io_work() can
+		 * both get here for the same record. Only one of them reads it.
+		 */
+		if (test_and_set_bit(NVME_TCP_Q_TLS_RECORD, &queue->flags)) {
+			consumed = 0;
+		} else {
+			release_sock(sk);
+			consumed = nvme_tcp_recv_tls_record(queue);
+			lock_sock(sk);
+			clear_bit(NVME_TCP_Q_TLS_RECORD, &queue->flags);
+		}
+	}
 	/*
 	 * nvme_tcp_recv_skb() handles its own errors, so a queue that is
-	 * still enabled failed inside read_sock(). Handle it before
-	 * release_sock() processes the backlog.
+	 * still enabled failed inside read_sock() or while reading a TLS
+	 * record. Handle it before release_sock() processes the backlog.
 	 */
 	if (unlikely(consumed < 0 && consumed != -EAGAIN &&
 		     queue->rd_enabled)) {
@@ -1685,33 +1709,88 @@ static int nvme_tcp_drain_tls_record(struct nvme_tcp_queue *queue,
 }
 
 /*
- * Discard a TLS record that arrived in place of the ICResp. A peer may send
- * a NewSessionTicket as soon as the handshake completes.
+ * Consume a TLS record without application data. The first @len bytes of
+ * the record were read into @msg and @data.
  *
- * Returns 0 when the record was discarded and the ICResp can be read, or a
- * negative errno if the connection cannot continue.
+ * A KeyUpdate needs new keys that nothing here can supply. Other handshake
+ * messages, such as a NewSessionTicket, are discarded.
+ *
+ * Returns the bytes read after the first @len, or a negative errno if the
+ * connection cannot continue.
  */
-static int nvme_tcp_skip_tls_record(struct nvme_tcp_queue *queue,
-				    struct msghdr *msg, u8 ctype, int len)
+static int nvme_tcp_consume_tls_record(struct nvme_tcp_queue *queue,
+				       struct msghdr *msg, u8 ctype,
+				       const u8 *data, int len, int flags)
 {
 	int ret;
 
 	switch (ctype) {
 	case TLS_RECORD_TYPE_HANDSHAKE:
+		if (data[0] == TLS_HANDSHAKE_KEYUPDATE) {
+			dev_err(queue->ctrl->ctrl.device,
+				"queue %d: TLS KeyUpdate is not supported\n",
+				nvme_tcp_queue_id(queue));
+			return -EKEYEXPIRED;
+		}
 		break;
 	case TLS_RECORD_TYPE_ALERT:
 		ret = nvme_tcp_recv_tls_alert(queue, msg, len);
-		return ret ? : -ENOTCONN;
+		if (ret)
+			return ret;
+		break;
 	default:
-		pr_err("queue %d: unhandled TLS record %u\n",
-		       nvme_tcp_queue_id(queue), ctype);
-		return -ENOTCONN;
+		dev_err(queue->ctrl->ctrl.device,
+			"queue %d: unexpected TLS record %u\n",
+			nvme_tcp_queue_id(queue), ctype);
+		return -EPROTO;
 	}
 
-	/* the ICResp is in a later record, drain this one first */
-	ret = nvme_tcp_drain_tls_record(queue, msg, 0);
+	return nvme_tcp_drain_tls_record(queue, msg, flags);
+}
+
+/*
+ * Read the TLS record that read_sock() could not pass to
+ * nvme_tcp_recv_skb(). The caller must not hold the socket lock.
+ *
+ * Returns the bytes consumed, or a negative errno if the connection cannot
+ * continue.
+ */
+static int nvme_tcp_recv_tls_record(struct nvme_tcp_queue *queue)
+{
+	u8 buf[NVME_TCP_TLS_REC_CHUNK];
+	union nvme_tcp_tls_cmsg u = {};
+	struct kvec iov = {
+		.iov_base = buf,
+		.iov_len = sizeof(buf),
+	};
+	struct msghdr msg = {
+		.msg_control = &u,
+		.msg_controllen = sizeof(u),
+	};
+	int len, ret;
+	u8 ctype;
+
+	len = kernel_recvmsg(queue->sock, &msg, &iov, 1, sizeof(buf),
+			     MSG_DONTWAIT);
+	if (len <= 0)
+		goto fail;
+
+	ctype = tls_get_record_type(queue->sock->sk, &u.cmsg);
+	ret = nvme_tcp_consume_tls_record(queue, &msg, ctype, buf, len,
+					  MSG_DONTWAIT);
+	if (ret < 0) {
+		len = ret;
+		goto fail;
+	}
+
+	return len + ret;
+
+fail:
+	/* read_sock() left a whole record, so none of it can be missing */
+	if (len == -EAGAIN)
+		return -EPROTO;
 
-	return ret < 0 ? ret : 0;
+	return len ? : -ECONNRESET;
 }
 
 /*
@@ -1748,7 +1827,9 @@ static int nvme_tcp_recv_icresp(struct nvme_tcp_queue *queue,
 		if (ctype == TLS_RECORD_TYPE_DATA)
 			return ret;
 
-		ret = nvme_tcp_skip_tls_record(queue, &msg, ctype, ret);
+		/* the ICResp is in a later record */
+		ret = nvme_tcp_consume_tls_record(queue, &msg, ctype,
+						  (const u8 *)icresp, ret, 0);
 		if (ret < 0)
 			return ret;
 	}
diff --git a/include/net/tls.h b/include/net/tls.h
index 3f4235cc0207..8c3a2699e8aa 100644
--- a/include/net/tls.h
+++ b/include/net/tls.h
@@ -59,6 +59,8 @@ struct tls_rec;
 
 #define TLS_CRYPTO_INFO_READY(info)	((info)->cipher_type)
 
+#define TLS_HANDSHAKE_KEYUPDATE		24	/* rfc8446 B.3: Key update */
+
 #define TLS_AAD_SPACE_SIZE		13
 
 #define TLS_MAX_IV_SIZE			16

-- 
2.55.0


