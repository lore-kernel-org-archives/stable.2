Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.245.243.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543787;
	b=huMbAR5qd03zh2eW9un0jPQ38ikpCQ5k7K0o7JRvRS5ks9Megic8dh+4eo4PjNCSY230
	 wyfWGnUKhxyQGl4g5n3P1wfzbc1TTISbVmeTpOeFcq6oRllu0GHcUyX8zi1VlglMvpb9T
	 52SDeFis+OOZykiP1xrqUxZjamVOZrLMlTehCfymPmWpxcgN++Kk7rA5GXLSZmxhHHtur
	 VK5SbjITw96E/INuWl+N66dDYOlfI0loLE8UmcSwX7EcPOBZryicvGNv1/Woh0LCVanFw
	 WFSv+uj2vrYa8IMT8UenFZatokbcq2U/YBlvizGlYzx1AZWeKHVbLWPnnzHNSa/Ax9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543787;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=YszGgOD0F//ljmFShRUeiB9zk7Ai+VfxSOpKPUOf5fY=;
	b=1DfaX0x4tccuLU6syYHKIyWTk/jfkIsTZkwM3eMPKq2uaQSDKuZ21+T2eWA+QGMTP+tD
	 xgnfqhBxO6RfNPyXjbcEDVcdVuh8YEsM5o4rIdwbWNjjFNcupJptZ0rwDwSLmUFF7wa8I
	 UeFB6iYqOhrQZN+3lgor+ok55L+DpgXr6Gj70ZtE+/6IdyTpetpVY2Qtn9XC1+mnHydib
	 vgq2Ib61xvg1kUQ9Drkc662YkufVCxB0LJl/3cBtvf/xFuAXZKGJBojXbdBtHpb/t6H/M
	 qttCEpiCo+pb3c+omChIIv3Q7JWaa1MnFJUHNV+phEwXQwq8YTjQRIGo7o6ExNc+CWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=nVOVJYQT;
	arc=none smtp.remote-ip=44.245.243.92
Received: from pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.245.243.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E0C9606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 21:43:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E0C9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=nVOVJYQT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797543787; x=1829079787;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=YszGgOD0F//ljmFShRUeiB9zk7Ai+VfxSOpKPUOf5fY=;
  b=nVOVJYQTKr4kqxHqMykkwAR4gplBGzGNTyOvEKaU/3R7O3Je06yIJL8q
   Ts/+FyXbLs8Ff9HyOPwiY9pG/3mrNQQyx6Zm0xGy/rLEN37oE3BGWh3Qb
   2Ih6dSGKKS1Lahj0r/07Vo6zMiF2zhS0VnlpFectF+zgEMVE/e+6KVXSH
   69bnZVXccYcVVsPJA6Oh64u5M0s8JqbniqMaloeTPuXyu9Vmr5Ed3nw/d
   q4Tl5Xhjh9nIuflrVyVxfux8ViWDIVm1/SZ+WOzoT7J8cU8b5ioL2jpQz
   5SeCdM6AFOszcEkvGfeY7be+F41gFhs79Fp2xVmBn+QE5Np6u5ynvbu1G
   Q==;
X-CSE-ConnectionGUID: Y/2WLEAIROGcCzACzrWjGA==
X-CSE-MsgGUID: +a8VouU4T0yMkhdn16ffDQ==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="36831509"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 21:43:06 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:19850]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.70:2525] with esmtp (Farcaster)
 id 144b274f-687c-4149-9a4e-14f5fa2f42ad; Thu, 17 Dec 2026 21:43:06 +0000 (UTC)
X-Farcaster-Flow-ID: 144b274f-687c-4149-9a4e-14f5fa2f42ad
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 21:43:03 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 21:42:48 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Pauli Virtanen <pav@iki.fi>, Luiz Augusto von Dentz
	<luiz.von.dentz@intel.com>, Mark Bundschuh <mkbund@amazon.com>
Subject: [PATCH 6.6.y 5/5] Bluetooth: L2CAP: hold conn->lock for __l2cap_ecred_conn_rsp_defer
Date: Thu, 17 Dec 2026 21:42:43 +0000
Message-ID: <20261217214155.754337-6-mkbund@amazon.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217214155.754337-1-mkbund@amazon.com>
References: <20261217214155.754337-1-mkbund@amazon.com>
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
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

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
[ 11770f41b8a7 ("Bluetooth: L2CAP: add TX timestamping") is not
  backported because it adds TX timestamping and the MSG_ERRQUEUE path
  in recvmsg, so l2cap_sock_recvmsg() has no sock_recv_errqueue() check. ]
Signed-off-by: Mark Bundschuh <mkbund@amazon.com>
---
 net/bluetooth/l2cap_sock.c | 62 +++++++++++++++++++++++++++-----------
 1 file changed, 45 insertions(+), 17 deletions(-)

diff --git a/net/bluetooth/l2cap_sock.c b/net/bluetooth/l2cap_sock.c
index 79e8f8f0c705..59ff188df1d4 100644
--- a/net/bluetooth/l2cap_sock.c
+++ b/net/bluetooth/l2cap_sock.c
@@ -1212,36 +1212,64 @@ static void l2cap_publish_rx_avail(struct l2cap_chan *chan)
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
 
+	/* Fast path check */
+	lock_sock(sk);
+	if (sk->sk_state != BT_CONNECT2) {
+		release_sock(sk);
+		return 0;
+	}
+	release_sock(sk);
+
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
+	err = l2cap_sock_defer(sk);
+	if (err)
+		return err < 0 ? err : 0;
 
 	if (sock->type == SOCK_STREAM)
 		err = bt_sock_stream_recvmsg(sock, msg, len, flags);
-- 
2.39.5

