Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.35.192.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542823;
	b=ikFVaZv+v7LBG+DdEn4MOrinupg45uDhG6U0KV6WfwkU11VtDO+XBpYSmaKmAZEJWwpX
	 yJfzVMvGeCXLjMFHUMmsO0LWu+/6KDe9UK1g/XCk+ZMw6AXlMcZJ36R+wwy6Xy5qDjtCa
	 8dmT7RA8QH1qEFHzTQvW24U47n2t2c+2Tb+KxW6iGNtMzQbF5W36XHijvuL/mSLcFRKvi
	 D3SshU5CXikFUsu+posVBc7MeHNj/VzpzYuHWRuDyenN4hF+dVeunE8qYWTNMslMaAfKb
	 z7VAvFLXnfRs/tHzi5AKRLZ0l4lUa6/kchpmbTHtB7TDMx82aDRVUS5D80KGC2bjERQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542823;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=oA1X9M46wgfY/Go/XV7NxREVpPY1I6ZHrHOGDE0PQTo=;
	b=uaoW9h1n7nio1ay9BspSdN4yjhnE2F5cMGJ8t5ox1uP231WZiLSXFEhnT/0VxAm0Ugjq
	 YREEGsySFpg3yTGOuZUIm54w3gZH+Hy2e16u14TIEOtgkhffbB9Gm5kWllpydh22wGUAF
	 4MekwMhz6LyLDAOWZexaBTVx8JtdV6D3F6JS6QqhDVeCDKHXzayynRmPkuG5+fYEk5xfo
	 obzwwrsBm+o+t2IlnrIG71p/n0UFsrhmqVt66jh+BJzayyzGjcVarCSVJwB4mt6DduTiR
	 QWSjQ8JJkFMQiCj91/uE9Z3YsD7YOAtcWyUan8Uf5cLw4wDQTGjpBkYGKi9vj6fz4aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b="TNiJAvE/";
	arc=none smtp.remote-ip=52.35.192.45
Received: from pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.35.192.45])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ECE760A263A
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 21:27:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ECE760A263A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=TNiJAvE/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797542823; x=1829078823;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=oA1X9M46wgfY/Go/XV7NxREVpPY1I6ZHrHOGDE0PQTo=;
  b=TNiJAvE/jgex9AH6ryI5FGKZ6hm38atqKSIKhqx70mAyBDGtiA57Nqo7
   BAPJweDJvQbDkaKWKrE88wbROty4bkCCPfAEtEMY7mpHOo0M1J2DiN7Um
   a+nKS1Ht8bPw8O/dL4VYSAEC3smEcUafh81YYYgu823yx7ARd5r+yj+ZA
   BOHQ1aDBeAWI0FJZClM55rfVnRuLgSGuwelfPoHl3feW4vHUQJk070Neq
   AlZOzGZGKQxkBscpH1EQKvcM86LnryBw/THtsPbX+WTh13nA768Carz7S
   1G8tyKxESZIvKPoGpeQ0Hh8D6Zbe4Drt+WBZopGWicYLR/U15YsWMgqkq
   Q==;
X-CSE-ConnectionGUID: blGpeqP/QiiUQ3Dpz+6sEQ==
X-CSE-MsgGUID: WAlMXcOLQ1GJK2gtB2f+lg==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37035985"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 21:27:03 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:11208]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.33.65:2525] with esmtp (Farcaster)
 id 00578027-8836-4ca7-b478-c269bfd8000e; Thu, 17 Dec 2026 21:27:02 +0000 (UTC)
X-Farcaster-Flow-ID: 00578027-8836-4ca7-b478-c269bfd8000e
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 21:27:02 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 21:27:02 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Pauli Virtanen <pav@iki.fi>, Luiz Augusto von Dentz
	<luiz.von.dentz@intel.com>, Mark Bundschuh <mkbund@amazon.com>
Subject: [PATCH 6.12.y 5/5] Bluetooth: L2CAP: hold conn->lock for __l2cap_ecred_conn_rsp_defer
Date: Thu, 17 Dec 2026 21:26:57 +0000
Message-ID: <20261217212640.484098-6-mkbund@amazon.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217210721.595193-1-mkbund@amazon.com>
References: <20261217210721.595193-1-mkbund@amazon.com>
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
X-ClientProxiedBy: EX19D031UWC002.ant.amazon.com (10.13.139.212) To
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
[ - 11770f41b8a7 ("Bluetooth: L2CAP: add TX timestamping") is not
    backported because it adds TX timestamping and the MSG_ERRQUEUE path
    in recvmsg, so l2cap_sock_recvmsg() has no sock_recv_errqueue()
    check.
  - 6.12 1aab252c97b5 ("Bluetooth: L2CAP: return LE credits from recvmsg
    under the conn lock") on this branch adds a struct l2cap_conn *conn
    local to l2cap_sock_recvmsg() for its rx_avail locking, kept as
    context in the new recvmsg. ]
Signed-off-by: Mark Bundschuh <mkbund@amazon.com>
---
 net/bluetooth/l2cap_sock.c | 64 +++++++++++++++++++++++++++-----------
 1 file changed, 46 insertions(+), 18 deletions(-)

diff --git a/net/bluetooth/l2cap_sock.c b/net/bluetooth/l2cap_sock.c
index ed4df090e20e..62e8c89d4ba2 100644
--- a/net/bluetooth/l2cap_sock.c
+++ b/net/bluetooth/l2cap_sock.c
@@ -1228,37 +1228,65 @@ static void l2cap_publish_rx_avail(struct l2cap_chan *chan)
 		l2cap_chan_rx_avail(chan, -1);
 }
 
-static int l2cap_sock_recvmsg(struct socket *sock, struct msghdr *msg,
-			      size_t len, int flags)
+static int l2cap_sock_defer(struct sock *sk)
 {
-	struct sock *sk = sock->sk;
-	struct l2cap_pinfo *pi = l2cap_pi(sk);
-	struct l2cap_conn *conn;
-	int err;
+	struct l2cap_chan *chan = l2cap_pi(sk)->chan;
+	bool have_conn;
+	int err = 0;
+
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
+	struct l2cap_conn *conn;
+	int err;
+
+	err = l2cap_sock_defer(sk);
+	if (err)
+		return err < 0 ? err : 0;
 
 	if (sock->type == SOCK_STREAM)
 		err = bt_sock_stream_recvmsg(sock, msg, len, flags);
-- 
2.39.5

