Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221491;
	b=xXowFNFhE+iPLAl57sNLpNn5f3/723OejIVbIZzFfUYhgdTcb6oO3J4gFQ8LPMUYFvFe
	 qOpW+Xvl1BQz0pC1CZeR9bEnjvm8zzGrPxcYUoBnuDkj2kQE1agHUelOakrzZtZnm4Q5U
	 W6LeMb5UZwevT3WfzVdjkG2CJ8pJaiSO3VmRWHpmysmIkBGppIT/0+PDdmB+uN2DjOL9s
	 dXOi4PqV4oTg+RxlXGwk9Qzq0awojs9VwQBGMCaEvv7Ghem7QBkB5bupE27Y17epZd6gJ
	 NUNRnua6Nw9zCxJtvetNmac/nRlDAoJ3W9BHIE2t8+cTg6Bhrac5ouUW6SwL1cIWfHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221491;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lPTsCfPH7fPQSKr+NFI1cl9uLuZOYoqamf1se+WVlXE=;
	b=tt5F+VVjypNLlydnuxYOe4Dv2JRdzZgnntTTBSK2M0EuuDROgIpUneMC5VjcJFkigYm/
	 FCam9grSYy1OFvllnbLmue7AAV0Yn1FF2E497q5MJFq5p08abwI/lbIKj7V92H0b8BKhv
	 sAIeMcd8Q1iedK+qEqyVsKY8+zLfN960PpR1pzta59yJrq2xOmAoeW52QlUfPlDhGQHnv
	 6OsKT8XBV80Q1d6Si0DeigAtXGmcrom5modoJ2CqTJPKvOn0Ib9Vn2WO3uqVxQmwCP1Ej
	 SkJM3tS0jaVtssvm/ED4m7J7LL+gV5q4gWMqlUKozIhwUZj8UIJEb7wmrTCqqSlJ9Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2SaJI6Pj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8F1A606A32F
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:24:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2SaJI6Pj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4066B1F0089F;
	Wed,  2 Dec 2026 14:24:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796221490;
	bh=lPTsCfPH7fPQSKr+NFI1cl9uLuZOYoqamf1se+WVlXE=;
	h=Subject:To:Cc:From:Date;
	b=2SaJI6PjFl1nK4tQtxoMnNPJ5v0yN5wD/jr+Tkq1XfbPYwqu8YsbF/T/XrGcpmeFI
	 4YeANfHgj6ut3bhFWPumvpQ+3OdxHOggXfFjqJvzZy+0PtrlBvPLNAxnl+K0nNPI3r
	 mdQDWWJNGU0D5UZAMH+2J6/eAQuxbBhVBHz1z7nI=
Subject: FAILED: patch "[PATCH] nvme-tcp: move the TLS record read loop into a helper" failed to apply to 7.3-stable tree
To: martin.belanger@dell.com,hare@kernel.org,kbusch@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 02 Dec 2026 14:53:08 +0100
Message-ID: <2026120208-curling-unloving-c5f0@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 7.3-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-7.3.y
git checkout FETCH_HEAD
git cherry-pick -x 76afef5e29221e68f9a19df767f94b092c31e974
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120208-curling-unloving-c5f0@gregkh' --subject-prefix 'PATCH 7.3.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 76afef5e29221e68f9a19df767f94b092c31e974 Mon Sep 17 00:00:00 2001
From: Martin Belanger <martin.belanger@dell.com>
Date: Thu, 12 Nov 2026 16:13:35 -0500
Subject: [PATCH] nvme-tcp: move the TLS record read loop into a helper

Move the read loop out of nvme_tcp_skip_tls_record() into a new
helper, nvme_tcp_drain_tls_record(). The next patch uses the helper
to read TLS records that arrive on a live queue.

No functional change.

Cc: stable@vger.kernel.org
Signed-off-by: Martin Belanger <martin.belanger@dell.com>
Reviewed-by: Hannes Reinecke <hare@kernel.org>
Signed-off-by: Keith Busch <kbusch@kernel.org>

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 2be355315df2..7ccb234b296a 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -1628,6 +1628,43 @@ static int nvme_tcp_recv_tls_alert(struct nvme_tcp_queue *queue,
 	return 0;
 }
 
+/*
+ * Read the rest of a TLS record whose first part was read into @msg.
+ *
+ * Returns the bytes read, or a negative errno.
+ */
+static int nvme_tcp_drain_tls_record(struct nvme_tcp_queue *queue,
+				     struct msghdr *msg, int flags)
+{
+	u8 buf[NVME_TCP_TLS_REC_CHUNK];
+	int ret, drained = 0;
+
+	while (!(msg->msg_flags & MSG_EOR)) {
+		struct kvec iov = {
+			.iov_base = buf,
+			.iov_len = sizeof(buf),
+		};
+		union nvme_tcp_tls_cmsg u = {};
+		/* kTLS fails a control record read without a cmsg buffer */
+		struct msghdr drain = {
+			.msg_control = &u,
+			.msg_controllen = sizeof(u),
+		};
+
+		ret = kernel_recvmsg(queue->sock, &drain, &iov, 1, sizeof(buf),
+				     flags);
+		if (ret <= 0) {
+			pr_warn("queue %d: failed to drain TLS record: %d\n",
+				nvme_tcp_queue_id(queue), ret);
+			return ret ? : -ECONNRESET;
+		}
+		drained += ret;
+		msg->msg_flags = drain.msg_flags;
+	}
+
+	return drained;
+}
+
 /*
  * Discard a TLS record that arrived in place of the ICResp. A peer may send
  * a NewSessionTicket as soon as the handshake completes.
@@ -1638,7 +1675,6 @@ static int nvme_tcp_recv_tls_alert(struct nvme_tcp_queue *queue,
 static int nvme_tcp_skip_tls_record(struct nvme_tcp_queue *queue,
 				    struct msghdr *msg, u8 ctype, int len)
 {
-	u8 buf[NVME_TCP_TLS_REC_CHUNK];
 	int ret;
 
 	switch (ctype) {
@@ -1654,29 +1690,9 @@ static int nvme_tcp_skip_tls_record(struct nvme_tcp_queue *queue,
 	}
 
 	/* the ICResp is in a later record, drain this one first */
-	while (!(msg->msg_flags & MSG_EOR)) {
-		struct kvec iov = {
-			.iov_base = buf,
-			.iov_len = sizeof(buf),
-		};
-		union nvme_tcp_tls_cmsg u = {};
-		/* kTLS fails a control record read without a cmsg buffer */
-		struct msghdr drain = {
-			.msg_control = &u,
-			.msg_controllen = sizeof(u),
-		};
+	ret = nvme_tcp_drain_tls_record(queue, msg, 0);
 
-		ret = kernel_recvmsg(queue->sock, &drain, &iov, 1, sizeof(buf),
-				     0);
-		if (ret <= 0) {
-			pr_warn("queue %d: failed to drain TLS record: %d\n",
-				nvme_tcp_queue_id(queue), ret);
-			return ret ? : -ECONNRESET;
-		}
-		msg->msg_flags = drain.msg_flags;
-	}
-
-	return 0;
+	return ret < 0 ? ret : 0;
 }
 
 /*

