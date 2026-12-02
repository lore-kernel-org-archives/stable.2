Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796227015;
	b=yZYkLBR1WbvtDaBvncHzaJH4Up6EmAeqACMoyQoBQmIRZNtKxRn4Sh4VgW2Gh6gRg1y8
	 ET7X+UMA3wfWdIug062ZkX8OFyOX6Z0r1caXbwxTi3I2pPyXpdhzpK4kwK9dsmjtH0PXa
	 DMMxkpYPSvl7+74Ln7EIuDFqjr+S4KWh3iBVLoKd7S86ust6N9QVTK2EdsiwjpPf6a7av
	 c7xOpDGaNyr1rR9P9tJFj6UCIEYbJ8MHmcrfUB9pC6SQgXigjWFZwCj8P0gIG6CYHl2Fa
	 Ituoo9NaySkXF2wUEdpOupsb57vYZD5q922ujXL7GBXOnaWBTv5Q/NovzV7bfef4aSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227015;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=7nfsfHWtuf/z93IHPSDKSCa3Sj5aOTRoBGQa+um0eTk=;
	b=pbRYSTCVEMcMwTn8tuZm/puqnaB/iogVgBYijDCSCY6YUtT1Alj4Wlfg2EklW8oUcLRm
	 UB0ShxA73OJIXSypUhfenw/pYONJXI0waMUFbQx2JRbu3Ch4qOPL7+Zol2+JRZMolsDOJ
	 M3CcibsUT5+73aFiKsPvRp8jVyj3UeSa0MJ5QBF8cjnacivzAD1jQaiuVzm6/71NgWTTe
	 U1hL1LHJ6AzolKwzwd5P83/XZdy/SmqDxq345VCWQtVLPky3q+nx6Z9qGQ3bZIg913mV/
	 /vi4fOkV8MNUfNnhUObvPpPpDS05sgUcaNo92syUrJa8kAgVYdHKnzISEcYw6uDID9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AltFPXVh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EF25606A31A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 15:56:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AltFPXVh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796227014;
	b=lQEy4+7cVgjGKfJVl59UTLT3L81D3OEKa039fwQt59rcCEMPrSU5/C5MHnUoTQz2tHHV
	 CAfLoqLDWA3IedW61EiD0du1Tg+R2ZTDWZMDwMjsCopDFoZl+2jVi2yZECkB8Gmq7W39G
	 ryzqG6d/4ZjZaw4DMxrQnMIwoeecSW/wSCmaZWgB41c/Hv0LUsWvjimwOZVxDp4PBACIH
	 jEqsk4qGDCy4Qgquwe5W4cX3M1F6APutGBfl75HzmQ3XjjmVxag+q0Fx5Tdpgij+NPen/
	 D9uh0HP6SAMQPXQj5jcd8V0RwI1lG+4Eu1NszNvfAcoG7GxdmvhVJSeiJ6Sh2JDZ+pA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796227014;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=7nfsfHWtuf/z93IHPSDKSCa3Sj5aOTRoBGQa+um0eTk=;
	b=bB4uMhMY/rh4F/vgQJY70OD63BiVBpa4md2Zm2VfPNxCHhPfBOV8aTMkqpjRxfWnNTHh
	 nkLKxXt5wGhDbgCVGQs/c8PTCb3pfKwh1sWJ4a8icTVY/EV705RXPDwpytHF7i1ASPSQ8
	 CZI/QHv/CCgJayJeRWTHJNdnko0dehZle/9JNdoW6qM/f1kQFNES6dbk4Z9IpEdhuH5+h
	 jS4zXNWY6IdcTqIJC/9xBMmNtk53rLXHrdxKw/F4cnQMzViTfpgNMHYGYH+lcus4Svm3m
	 XCe4sKDFneNbVcsnyx4LedvJlnoU5ni+1MsGGuBffUFRrP99mQ22Y0ZC85178pfhlKw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8B1F71F00897;
	Wed,  2 Dec 2026 15:56:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796227014;
	bh=7nfsfHWtuf/z93IHPSDKSCa3Sj5aOTRoBGQa+um0eTk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AltFPXVhTzMHE+015HcLOwwy7zl8V9W6udW33iZXZkP0PD8z3UlX+cirblVRI57+H
	 gwVfjYLuq9RSRPcRje18W0bY1yjUETHh+/LYeTuTaaCgarYL3J5P9BlH8nggCOM43L
	 jajL2As4hjiE20IF83JVYyhkyHwXK8TLJrPE1BSCLW0Cu1DkhMcM3vjYt/s9H8RlD+
	 Jf5fezPunu7Zv0x5IUQmi3MBoYO9jJO/ndatBki3FG5g0+nQWb5lnSGaVIZiqSqoqY
	 xnFOZC5wik/YLRdM9e1yiQXh/B9IUKlsonkxZH5rxbLGyKHdSCAiS/ioEvjn5IuiRa
	 N8gXIlJPo17Gg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 16A644F4D5;
	Wed,  2 Dec 2026 15:56:51 +0000 (UTC)
From: Martin Belanger via B4 Relay <devnull+martin.nvme.dev.gmail.com@kernel.org>
Date: Wed, 02 Dec 2026 10:56:01 -0500
Subject: [PATCH 7.3.y 1/3] nvme-tcp: use an aligned buffer for the TLS
 record type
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
Message-Id: <20261202-live-stable-7-3-v1-1-a1c81558f118@gmail.com>
References: <20261202-live-stable-7-3-v1-0-a1c81558f118@gmail.com>
In-Reply-To: <20261202-live-stable-7-3-v1-0-a1c81558f118@gmail.com>
To: stable@vger.kernel.org
Cc: kbusch@kernel.org, sagi@grimberg.me, hch@lst.de, 
 martin.nvme.dev@gmail.com, hare@kernel.org, linux-nvme@lists.infradead.org, 
 axboe@kernel.dk
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796227010; l=3232;
 i=martin.nvme.dev@gmail.com; s=20261014; h=from:subject:message-id;
 bh=Gu2/PUh9XuChRqxM9KlwE7GUONalga1dnizo0C5RQH0=;
 b=ke8eDaG9M4FiNGKod6XYG0YyyVeNwO1F0GDbssPc209hLuuLbeK1It7q8/Vp3F4hCFIv9fOMf
 wusTO+detEyBZFqihdxin6qLtykHp/BICzu9WA1chEknZ5gaPt/RrkC
X-Developer-Key: i=martin.nvme.dev@gmail.com; a=ed25519;
 pk=4K+XXetGK35w2LzRRddd/bbHawZU222BN+YZRuSpN+k=
X-Endpoint-Received: by B4 Relay for martin.nvme.dev@gmail.com/20261014
 with auth_id=1176
X-Original-From: Martin Belanger <martin.nvme.dev@gmail.com>
Reply-To: martin.nvme.dev@gmail.com

From: Martin Belanger <martin.belanger@dell.com>

commit 1193566c35ead643e954ff8356bb54b1cd78378a upstream.

The buffers that receive the TLS record type are char arrays.
put_cmsg() and tls_get_record_type() access them as struct cmsghdr,
which needs a stricter alignment than a char array has.

Use a union with struct cmsghdr, sized with CMSG_SPACE(), as
svc_tcp_recv_cmsg() and xs_tls_read_record() in sunrpc do.

Fixes: 2837966ab2a8 ("nvme-tcp: control message handling for recvmsg()")
Cc: stable@vger.kernel.org
Signed-off-by: Martin Belanger <martin.belanger@dell.com>
Reviewed-by: Hannes Reinecke <hare@kernel.org>
Signed-off-by: Keith Busch <kbusch@kernel.org>
[ Martin: resolved a context conflict next to nvme_tcp_cpu_queues ]
Signed-off-by: Martin Belanger <martin.belanger@dell.com>
---
 drivers/nvme/host/tcp.c | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 6204943ea404..61be80df51ae 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -76,6 +76,12 @@ MODULE_PARM_DESC(tls_handshake_timeout,
 /* TLS records read while waiting for the ICResp, the ICResp included */
 #define NVME_TCP_ICRESP_MAX_RECORDS 8
 
+/* control message buffer for the TLS record type */
+union nvme_tcp_tls_cmsg {
+	struct cmsghdr	cmsg;
+	u8		buf[CMSG_SPACE(sizeof(u8))];
+};
+
 static atomic_t nvme_tcp_cpu_queues[NR_CPUS];
 
 enum nvme_tcp_send_state {
@@ -1646,11 +1652,11 @@ static int nvme_tcp_skip_tls_record(struct nvme_tcp_queue *queue,
 			.iov_base = buf,
 			.iov_len = sizeof(buf),
 		};
-		char cbuf[CMSG_LEN(sizeof(char))] = {};
+		union nvme_tcp_tls_cmsg u = {};
 		/* kTLS fails a control record read without a cmsg buffer */
 		struct msghdr drain = {
-			.msg_control = cbuf,
-			.msg_controllen = sizeof(cbuf),
+			.msg_control = &u,
+			.msg_controllen = sizeof(u),
 		};
 
 		ret = kernel_recvmsg(queue->sock, &drain, &iov, 1, sizeof(buf),
@@ -1675,7 +1681,7 @@ static int nvme_tcp_skip_tls_record(struct nvme_tcp_queue *queue,
 static int nvme_tcp_recv_icresp(struct nvme_tcp_queue *queue,
 				struct nvme_tcp_icresp_pdu *icresp)
 {
-	char cbuf[CMSG_LEN(sizeof(char))];
+	union nvme_tcp_tls_cmsg u;
 	struct msghdr msg;
 	struct kvec iov;
 	u8 ctype;
@@ -1683,12 +1689,12 @@ static int nvme_tcp_recv_icresp(struct nvme_tcp_queue *queue,
 
 	for (i = 0; i < NVME_TCP_ICRESP_MAX_RECORDS; i++) {
 		memset(&msg, 0, sizeof(msg));
-		memset(cbuf, 0, sizeof(cbuf));
+		memset(&u, 0, sizeof(u));
 		iov.iov_base = icresp;
 		iov.iov_len = sizeof(*icresp);
 		if (nvme_tcp_queue_tls(queue)) {
-			msg.msg_control = cbuf;
-			msg.msg_controllen = sizeof(cbuf);
+			msg.msg_control = &u;
+			msg.msg_controllen = sizeof(u);
 		}
 		msg.msg_flags = MSG_WAITALL;
 		ret = kernel_recvmsg(queue->sock, &msg, &iov, 1,
@@ -1696,8 +1702,7 @@ static int nvme_tcp_recv_icresp(struct nvme_tcp_queue *queue,
 		if (ret <= 0 || !nvme_tcp_queue_tls(queue))
 			return ret;
 
-		ctype = tls_get_record_type(queue->sock->sk,
-					    (struct cmsghdr *)cbuf);
+		ctype = tls_get_record_type(queue->sock->sk, &u.cmsg);
 		if (ctype == TLS_RECORD_TYPE_DATA)
 			return ret;
 

-- 
2.55.0


