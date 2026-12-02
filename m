Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796227063;
	b=ZyG7+T2jMyAXv+zeYy0PA8WMvFfLQgxpHxlfz/hFxqwVdnOxrJ79sa4ePF77O8ZIvabn
	 VYBA6IjVC1EOjjK+/0bqahALvgYd9bKkrugaj2mwpehLWzX+GFQjdtyevsttytbXRljZP
	 cYctrtALAPrL//9lj14+1B8zVfJqu9eekTFU6F2gpH/KH9XDLzazKEOrlfPOCSDfEaGgt
	 dXLglSE4vhsU/y8HpXev30Tni4qhKFulxq2xv9pd5RZLTbsdb4xYlTY4fAa9m8fjTblTd
	 E0zS+nfn4irQunLFCFK+dwckzQV3GHWoxk3HkbcENCelZ7iRzOf6vv0lueh/eXzJw9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227063;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=VL3o9dUU0vcIQ4jCeSt8g26adBceDu5LP3sMdgltnwk=;
	b=d/LbqX2Wvcf7+i7eYiJCU6Km3GX+IEXIXlY/en1PzJ7gEqKp9zth8lYcP2Hi06ojkUWa
	 j+UUu+lta6W7Rsy5UtDDYwwpcVDGqBB4GapN93hcWh8pZtchZ7bj9o1MlD/Lu84ch7LeO
	 kdcqFT97TR8/PL4isd+lGo4bo12T1Spvm21j43uBqrKgylmB8bCMGQuVKEcZNUPX5guFX
	 W3ls15N5iRfhJSaVT1K4/kH/hg+uEtJ0FrYjduP49uO7b16j4bD5pUS3aM/hr8rtyt0n4
	 Fc4ndHPAC3eZ4iDw1LZ2gw5eq++88t/0FdNbwcGrGp3M82srv1IxnNPlyb4PBRBH1fQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JbojOC5z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C17C5606A327
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 15:57:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JbojOC5z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796227063;
	b=IMyBIttoPJswE7HDMTOcOAbg2oXhNmZKEQgMWh/2zkdpiUISVcPxHk2TVhLiHO6Yw+CF
	 lhmoUKGrJv4N4wTZhGHdzmtXgW5lnjN9Jop/7Y55Yud85JrHxek8qfgzIJMGg1mi8ujhr
	 vR/PVWB8DEexFM7ouW+G7ciQA77hmm5SdvEHV6tnvzd8A5AXD6HMM9PvY/yffyBpQfz6Z
	 NODErgABofdopCv0n1NqkPYGeuj+EGMT2I12LdaSGvY4sozJqiaRSysnmdfYjmXdBt2Ol
	 OTicixxURuSLKDstuu/N5ADthGaO+cRrjMgYHmH9GZlgfChcnwPrRhxPQ7hlx+RUrFQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796227063;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=VL3o9dUU0vcIQ4jCeSt8g26adBceDu5LP3sMdgltnwk=;
	b=LmPu4F7t6JfKZMf7/Vi6AIU9uP8Wr3GfHnEiEkqJAe2GohGiVUz24CaIk31vTk76v3kE
	 LUQPv5cc5XgzXOYqnayg9GPv7BfAdh9E+sMsLiCSp5btiGwCOwGZy4qA51fZh0T5OIKIf
	 KayW0U18msinzULAZkz/PnljfC/GJ6WWZdQia02VhTS1kGtPHzO3E33yE/20POhMzSuoq
	 Z6n1yMwhmtCBUHadTFHYIZzqOHOfP7IkeBd66l8oVDvjueNQ59k0qU9caZfYxg0dhLyeT
	 5vbJrK0QNFFLDU73VxZcGynpC/sDVsQQ6slK9w8fzuxZ24AqxsOzM6rY6koqmJZSl9Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 46FD71F00A17;
	Wed,  2 Dec 2026 15:57:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796227063;
	bh=VL3o9dUU0vcIQ4jCeSt8g26adBceDu5LP3sMdgltnwk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JbojOC5zF6Z+dFdCrvSL9pbUohqoHQlm3B0sG7se3JyfMJfcKWZIiBhviTmRm+Gtt
	 9QQgWqMbs0h55FVtRwiy2xOqmz6MCbCoXcU7xXkgg39lQfBbViqkEXJxCYr7fOa+Nf
	 a5B3uU5iQsVwTPlY3/eM11X8NpebNGvIlgKWFdB34opsYvHdwoSh7cEO+NauCsh+QP
	 WKdxt3vK8gdZJ14W6VpdtmTSn2KXEUoElljWPEalQAyvvdAy3qIjbO5EwaXD7ctJB5
	 wHK2P2RK0ZlLtsfiIvV0IsuPoc0F4O9LMiE+WLq7PR2PpH12hvwrY9RJpj4mKLbapp
	 Lg+o0uqoi3HpQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CA9374F4F8;
	Wed,  2 Dec 2026 15:57:30 +0000 (UTC)
From: Martin Belanger via B4 Relay <devnull+martin.nvme.dev.gmail.com@kernel.org>
Date: Wed, 02 Dec 2026 10:57:30 -0500
Subject: [PATCH 6.12.y 2/3] nvme-tcp: move the TLS record read loop into a
 helper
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
Message-Id: <20261202-live-stable-6-12-v1-2-588eb088119f@gmail.com>
References: <20261202-live-stable-6-12-v1-0-588eb088119f@gmail.com>
In-Reply-To: <20261202-live-stable-6-12-v1-0-588eb088119f@gmail.com>
To: stable@vger.kernel.org
Cc: hare@kernel.org, martin.nvme.dev@gmail.com, sagi@grimberg.me, 
 axboe@kernel.dk, kbusch@kernel.org, linux-nvme@lists.infradead.org, 
 hch@lst.de
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796227050; l=3478;
 i=martin.nvme.dev@gmail.com; s=20261014; h=from:subject:message-id;
 bh=x46bs4zJwASaORxF5Ad6Wge2/Z21Npd1aAx1aVvRMeQ=;
 b=yCFdye+EEAPeH+uDujVIAiaascjz1FqksEkdDmwwtxuDA9nxqtl5kDm2tWvlD/RB8w0qgLHEa
 GXnQQjrCXAhDWu/XTlXEeKckPsF9P06+W4DzplxXZXMOqWXUQOZl6tH
X-Developer-Key: i=martin.nvme.dev@gmail.com; a=ed25519;
 pk=4K+XXetGK35w2LzRRddd/bbHawZU222BN+YZRuSpN+k=
X-Endpoint-Received: by B4 Relay for martin.nvme.dev@gmail.com/20261014
 with auth_id=1176
X-Original-From: Martin Belanger <martin.nvme.dev@gmail.com>
Reply-To: martin.nvme.dev@gmail.com

From: Martin Belanger <martin.belanger@dell.com>

commit 76afef5e29221e68f9a19df767f94b092c31e974 upstream.

Move the read loop out of nvme_tcp_skip_tls_record() into a new
helper, nvme_tcp_drain_tls_record(). The next patch uses the helper
to read TLS records that arrive on a live queue.

No functional change.

Cc: stable@vger.kernel.org
Signed-off-by: Martin Belanger <martin.belanger@dell.com>
Reviewed-by: Hannes Reinecke <hare@kernel.org>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Martin Belanger <martin.belanger@dell.com>
---
 drivers/nvme/host/tcp.c | 60 +++++++++++++++++++++++++++++++------------------
 1 file changed, 38 insertions(+), 22 deletions(-)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index a2e71d7164d7..e76d450620f9 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -1648,31 +1648,16 @@ static int nvme_tcp_recv_tls_alert(struct nvme_tcp_queue *queue,
 }
 
 /*
- * Discard a TLS record that arrived in place of the ICResp. A peer may send
- * a NewSessionTicket as soon as the handshake completes.
+ * Read the rest of a TLS record whose first part was read into @msg.
  *
- * Returns 0 when the record was discarded and the ICResp can be read, or a
- * negative errno if the connection cannot continue.
+ * Returns the bytes read, or a negative errno.
  */
-static int nvme_tcp_skip_tls_record(struct nvme_tcp_queue *queue,
-				    struct msghdr *msg, u8 ctype, int len)
+static int nvme_tcp_drain_tls_record(struct nvme_tcp_queue *queue,
+				     struct msghdr *msg, int flags)
 {
 	u8 buf[NVME_TCP_TLS_REC_CHUNK];
-	int ret;
+	int ret, drained = 0;
 
-	switch (ctype) {
-	case TLS_RECORD_TYPE_HANDSHAKE:
-		break;
-	case TLS_RECORD_TYPE_ALERT:
-		ret = nvme_tcp_recv_tls_alert(queue, msg, len);
-		return ret ? : -ENOTCONN;
-	default:
-		pr_err("queue %d: unhandled TLS record %u\n",
-		       nvme_tcp_queue_id(queue), ctype);
-		return -ENOTCONN;
-	}
-
-	/* the ICResp is in a later record, drain this one first */
 	while (!(msg->msg_flags & MSG_EOR)) {
 		struct kvec iov = {
 			.iov_base = buf,
@@ -1686,16 +1671,47 @@ static int nvme_tcp_skip_tls_record(struct nvme_tcp_queue *queue,
 		};
 
 		ret = kernel_recvmsg(queue->sock, &drain, &iov, 1, sizeof(buf),
-				     0);
+				     flags);
 		if (ret <= 0) {
 			pr_warn("queue %d: failed to drain TLS record: %d\n",
 				nvme_tcp_queue_id(queue), ret);
 			return ret ? : -ECONNRESET;
 		}
+		drained += ret;
 		msg->msg_flags = drain.msg_flags;
 	}
 
-	return 0;
+	return drained;
+}
+
+/*
+ * Discard a TLS record that arrived in place of the ICResp. A peer may send
+ * a NewSessionTicket as soon as the handshake completes.
+ *
+ * Returns 0 when the record was discarded and the ICResp can be read, or a
+ * negative errno if the connection cannot continue.
+ */
+static int nvme_tcp_skip_tls_record(struct nvme_tcp_queue *queue,
+				    struct msghdr *msg, u8 ctype, int len)
+{
+	int ret;
+
+	switch (ctype) {
+	case TLS_RECORD_TYPE_HANDSHAKE:
+		break;
+	case TLS_RECORD_TYPE_ALERT:
+		ret = nvme_tcp_recv_tls_alert(queue, msg, len);
+		return ret ? : -ENOTCONN;
+	default:
+		pr_err("queue %d: unhandled TLS record %u\n",
+		       nvme_tcp_queue_id(queue), ctype);
+		return -ENOTCONN;
+	}
+
+	/* the ICResp is in a later record, drain this one first */
+	ret = nvme_tcp_drain_tls_record(queue, msg, 0);
+
+	return ret < 0 ? ret : 0;
 }
 
 /*

-- 
2.55.0


