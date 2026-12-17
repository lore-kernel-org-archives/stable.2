Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.68.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540824;
	b=ECSunrgXM/PqPPFoHBwDUpHgFyU6/SJMM0Roc0Rf+9mBAap7t2R2rAyxSYDku44EtVWm
	 9O+Q9jzntqat3iSxI4ZsXUB4jWuGgPrzzhh9dl/9PTlPcepWT1DjhEkTcNC8OkX+mnRPh
	 EM16WQwz3Pri1niUTKk5os9VytFrDbQiGF8ST5OU40YchVUYgbVp7Qh7hb4RHBZw2Kn2M
	 Dxf9VKHhRklNPbyPhL6Ht8cDTR/6ax7JeiIb5JjhY5GAEo8mBOzWvb2Xb4IZ7tNRlx7BW
	 8HGPAlzQXOsqnUCHTbpjn0T/7F2/l0cI6C9hQuCB0YUko0dUYCsZsehHIRy6hn9kQ/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540824;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=Qb7yI6rt0PMiDbOJmZyQeIaJPdxPsw1cDVKXa/7JJ40=;
	b=n3Jko5SbtqNlL9MJP1mnWdZdxBPKiAvn6Bxq8d6mXDU9rrfNtVevqL4aEJIX/PMZEnLw
	 oR/sJZr3PyVYBjhiyhbudxm2tlp52agVH4Zpz5zh/mwCVWN3VgJztJppeMkxYq1wxTXki
	 O7sbPquywuj4r7o4rs6+dolKsV44KCQf8oaXlmgYTsHaZ/UCligkdBuPLo3HhhnMKeyaV
	 07CIIoY58WFgW+cd5dUuoVpDyTWFEP27j7ZglHM9m8FGRTKQsJLVr04i4a0Y/9Nd9kA/3
	 FeINP+3dKA//0n8KcO48pSSZhawUj54zD/RYI8nbvsCB9rHE9D7MMzL8h7AtyXpG/PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b="KGG/kQcm";
	arc=none smtp.remote-ip=44.246.68.102
Received: from pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.68.102])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12308606A32C
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 20:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12308606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=KGG/kQcm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797540824; x=1829076824;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Qb7yI6rt0PMiDbOJmZyQeIaJPdxPsw1cDVKXa/7JJ40=;
  b=KGG/kQcmaKXZvFujXV8oxIHFOi/l1dNr9AjzVh2hlZfVeC7kVz7a+HP2
   H9oe/Vf7gTcFmgjIjNgQXWu0pj6c1H4j2X6AmGsu67oONDJIBxtYrnYd+
   SNtccgncsbX+cngL9knOz6+hSARudFkcS8+T5UMuqd0soY7v9EmKtPM9S
   49/F4iY7QjxXXtxlUBR00p8Itu42TpxWl9LmHLetBykFggZ4+acgv5Oks
   SaL3iPa8FZnjSegdRZjjX+F+C7PEs7/XvKChUv3Z/mNtWo//ZchPArrKW
   EFY536HIF056BXAPjt1F0t11OmzzlVbS6qBvhN0dnP/nWce3xZs7nkhi6
   g==;
X-CSE-ConnectionGUID: oaQvFO4BQfaKb4ni5JI99w==
X-CSE-MsgGUID: XhqZfndCTS+/lWIoJktDEQ==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37220803"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 20:53:42 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:13975]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.51.75:2525] with esmtp (Farcaster)
 id ab87c5fd-741e-4f08-b7f5-2a5c20718c95; Thu, 17 Dec 2026 20:53:42 +0000 (UTC)
X-Farcaster-Flow-ID: ab87c5fd-741e-4f08-b7f5-2a5c20718c95
Received: from EX19D001UWA002.ant.amazon.com (10.13.138.236) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 20:53:42 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA002.ant.amazon.com (10.13.138.236) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 20:53:42 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Pauli Virtanen <pav@iki.fi>, Luiz Augusto von Dentz
	<luiz.von.dentz@intel.com>, Mark Bundschuh <mkbund@amazon.com>
Subject: [PATCH 6.18.y 4/4] Bluetooth: L2CAP: hold conn->lock for __l2cap_ecred_conn_rsp_defer
Date: Thu, 17 Dec 2026 20:53:35 +0000
Message-ID: <20261217205317.907476-5-mkbund@amazon.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217205317.907476-1-mkbund@amazon.com>
References: <20261217205317.907476-1-mkbund@amazon.com>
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA004.ant.amazon.com (10.13.139.19) To
 EX19D001UWA002.ant.amazon.com (10.13.138.236)

From: Pauli Virtanen <pav@iki.fi>

[ Upstream commit 32d86e048d8efedb7aa6cbbd3c36c3c435401c92 ]

__l2cap_ecred_conn_rsp_defer() > __l2cap_chan_list_id() accesses
conn->chan_l which is guarded by conn->lock. The lock fails to be held
when calling from l2cap_sock.c.

Fix by using l2cap_chan_conn_lock(), and taking the locks in required
order l2cap_conn::lock > l2cap_chan::lock > sk.  Leave fast path with
sk->sk_state precheck.  Move the L2CAP defer handling to
l2cap_sock_defer().

The code should also take l2cap_chan_lock() for sibling channels, but
that needs separate fix due to lock nesting.

Fixes: ab4eedb790ca ("Bluetooth: L2CAP: Fix corrupted list in hci_chan_del")
Signed-off-by: Pauli Virtanen <pav@iki.fi>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Mark Bundschuh <mkbund@amazon.com>
---
 net/bluetooth/l2cap_sock.c | 68 +++++++++++++++++++++++++++-----------
 1 file changed, 48 insertions(+), 20 deletions(-)

diff --git a/net/bluetooth/l2cap_sock.c b/net/bluetooth/l2cap_sock.c
index 98658e1d5d32..5aea76c95231 100644
--- a/net/bluetooth/l2cap_sock.c
+++ b/net/bluetooth/l2cap_sock.c
@@ -1224,40 +1224,68 @@ static void l2cap_publish_rx_avail(struct l2cap_chan *chan)
 		l2cap_chan_rx_avail(chan, -1);
 }
 
-static int l2cap_sock_recvmsg(struct socket *sock, struct msghdr *msg,
-			      size_t len, int flags)
+static int l2cap_sock_defer(struct sock *sk)
 {
-	struct sock *sk = sock->sk;
-	struct l2cap_pinfo *pi = l2cap_pi(sk);
-	int err;
+	struct l2cap_chan *chan = l2cap_pi(sk)->chan;
+	bool have_conn;
+	int err = 0;
 
-	if (unlikely(flags & MSG_ERRQUEUE))
-		return sock_recv_errqueue(sk, msg, len, SOL_BLUETOOTH,
-					  BT_SCM_ERROR);
+	/* Fast path check */
+	lock_sock(sk);
+	if (sk->sk_state != BT_CONNECT2) {
+		release_sock(sk);
+		return 0;
+	}
+	release_sock(sk);
 
+	have_conn = l2cap_chan_lock_conn(chan);
 	lock_sock(sk);
 
 	if (sk->sk_state == BT_CONNECT2 && test_bit(BT_SK_DEFER_SETUP,
 						    &bt_sk(sk)->flags)) {
-		if (pi->chan->mode == L2CAP_MODE_EXT_FLOWCTL) {
+		err = 1;
+
+		if (!have_conn) {
+			release_sock(sk);
+			err = -ENOTCONN;
+		} else if (chan->mode == L2CAP_MODE_EXT_FLOWCTL) {
 			sk->sk_state = BT_CONNECTED;
-			pi->chan->state = BT_CONNECTED;
-			__l2cap_ecred_conn_rsp_defer(pi->chan);
-		} else if (bdaddr_type_is_le(pi->chan->src_type)) {
+			chan->state = BT_CONNECTED;
+			release_sock(sk);
+			__l2cap_ecred_conn_rsp_defer(chan);
+		} else if (bdaddr_type_is_le(chan->src_type)) {
 			sk->sk_state = BT_CONNECTED;
-			pi->chan->state = BT_CONNECTED;
-			__l2cap_le_connect_rsp_defer(pi->chan);
+			chan->state = BT_CONNECTED;
+			release_sock(sk);
+			__l2cap_le_connect_rsp_defer(chan);
 		} else {
 			sk->sk_state = BT_CONFIG;
-			pi->chan->state = BT_CONFIG;
-			__l2cap_connect_rsp_defer(pi->chan);
+			chan->state = BT_CONFIG;
+			release_sock(sk);
+			__l2cap_connect_rsp_defer(chan);
 		}
-
-		err = 0;
-		goto done;
+	} else {
+		release_sock(sk);
 	}
 
-	release_sock(sk);
+	l2cap_chan_unlock_conn(chan, have_conn);
+	return err;
+}
+
+static int l2cap_sock_recvmsg(struct socket *sock, struct msghdr *msg,
+			      size_t len, int flags)
+{
+	struct sock *sk = sock->sk;
+	struct l2cap_pinfo *pi = l2cap_pi(sk);
+	int err;
+
+	if (unlikely(flags & MSG_ERRQUEUE))
+		return sock_recv_errqueue(sk, msg, len, SOL_BLUETOOTH,
+					  BT_SCM_ERROR);
+
+	err = l2cap_sock_defer(sk);
+	if (err)
+		return err < 0 ? err : 0;
 
 	if (sock->type == SOCK_STREAM)
 		err = bt_sock_stream_recvmsg(sock, msg, len, flags);
-- 
2.39.5

