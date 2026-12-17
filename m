Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.83.148.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543753;
	b=KkAOm3T8T8wHem7cpx6pLNXBn1ro/nlLjvXp/up50FegTlGEwbFnoqg8+ZtK13imB4hO
	 zrVzlSOPFN9QSCN4hZOaLMH+EZOLDb4709Xq/W32On3BpiXov4fVYz83gq1i8/lOYteYF
	 8DOfrludc2bvFu+jEbbfzpicWi5361maCfX50MOFWSqRNefsveWiAx0aAy8MDwYs0XAeo
	 C3jdkBEpCGIRvU1gUjaLffHLM0SaQsN7Cj293V/AH6G4/NBInqV+nv5Gh+BUhUmyN50oQ
	 Esi0yd/4IfCR2zJTrmy3PfmVQ3hEhcu3+E6ugM8ZyV02BiJcx5l9r/wHH36cirGJpEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543753;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=RHNEdUYOQF/Q/hJcXJ4XKyJgSbVRK/VYNMXiR0VQGSE=;
	b=M1pQpgo83wZz4xW2d3vXpCX9XZ0aKjxZ9V0cJn83KHwQ2xXIzVfp9kybYXB8w+Uw09yf
	 tjra9X98ThsVpreaL0JAm7LkwPqE+orViyCr1Fbd4CHjV2MWzOQTxqT9e+bah66+EB455
	 g+EtWgCkV6dj23PXHBCByZp9VDoqKWgmnJoCtl4teqJrECgLw+QZJp8Wa6EG70lYcbEpp
	 H5vYCilf7u/Nmnr6sG36JgofqV9D6veOIOnwRsDkyx4Plf1zgUIag59UbBQB8CrOUacfT
	 ETSN7oOdElDCRkqsXORnxICEDFmpU11NeLSh8WdiDXq/877ybdYqOIdjeVWhgNNzF+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=g5yfHdyT;
	arc=none smtp.remote-ip=35.83.148.184
Received: from pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.83.148.184])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12AA8606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 21:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12AA8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=g5yfHdyT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797543753; x=1829079753;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=RHNEdUYOQF/Q/hJcXJ4XKyJgSbVRK/VYNMXiR0VQGSE=;
  b=g5yfHdyTkepR8P9Q6CO+6NcktT9eqUtG1bnqpM4XH5CN3zMGqF4w9hdm
   f/wAKA/f/xcYpMrlVzFcpWu/llNjhXtQsFc1hDUi7lrwtJrY4NyCJQv2j
   dCKXF0oa9oyzsOKlYEwAMbfDke96UTHkXB3ujFmlEHckB0WL5PvWy/hop
   RpolpLXUW9C+ypxw3oxFNgsjtUbPG3YEY/lrBSZN2tY4bAnoR1uZO+smD
   xxeJW2FJ30ayuuT7FsrSnRNih7Wd43LnXIBVloXciVF90+7bwNPsD+W4N
   nOW9Q2ODbiSAhCO2atUQqE/GD1jBJl8hbHt8x0NfCfgCHiWviaIxWJENX
   Q==;
X-CSE-ConnectionGUID: LTpal/KyQQ2Tpc7Vbj3Fkg==
X-CSE-MsgGUID: IqFyEUl5QnSTkQ5gy6FNJw==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37111185"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 21:42:32 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.105:26630]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.51.75:2525] with esmtp (Farcaster)
 id e261a0ca-49e1-4053-b477-7f6e48e537b1; Thu, 17 Dec 2026 21:42:32 +0000 (UTC)
X-Farcaster-Flow-ID: e261a0ca-49e1-4053-b477-7f6e48e537b1
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 21:42:32 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 21:42:31 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Pauli Virtanen <pav@iki.fi>, Eulgyu Kim <eulgyukim@snu.ac.kr>, "Jaeyoung
 Chung" <jjy600901@snu.ac.kr>, Luiz Augusto von Dentz
	<luiz.von.dentz@intel.com>, Mark Bundschuh <mkbund@amazon.com>
Subject: [PATCH 6.6.y 2/5] Bluetooth: L2CAP: fix race condition in l2cap_sock_shutdown()
Date: Thu, 17 Dec 2026 21:42:26 +0000
Message-ID: <20261217214155.754337-3-mkbund@amazon.com>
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
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

From: Pauli Virtanen <pav@iki.fi>

[ Upstream commit 79ff49a72c06abdf76872dccc687e2a83c4f407f ]

l2cap_sock_shutdown() has the race condition

    [Task 1]                      [Task 2]
    l2cap_sock_shutdown           l2cap_sock_connect
      l2cap_chan_lock               l2cap_chan_connect
      conn = ... /* == NULL*/
      l2cap_chan_unlock ------------> l2cap_chan_lock
      if (conn) /* false */
                                      __l2cap_chan_add(conn, chan)
      l2cap_chan_lock <-------------- l2cap_chan_unlock
      l2cap_chan_close /* chan->conn->lock not held! */

conn->lock protects conn->chan_l and is not properly held here.

Use the l2cap_chan_close_unlocked() helper that ensures conn->lock is
held for l2cap_chan_close().

Fixes: ab4eedb790ca ("Bluetooth: L2CAP: Fix corrupted list in hci_chan_del")
Reported-by: Eulgyu Kim <eulgyukim@snu.ac.kr>
Reported-by: Jaeyoung Chung <jjy600901@snu.ac.kr>
Link: https://lore.kernel.org/linux-bluetooth/20260824153908.2327306-1-jjy600901@snu.ac.kr/
Link: https://syzkaller.appspot.com/bug?extid=0e4ebcc970728e056324
Signed-off-by: Pauli Virtanen <pav@iki.fi>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Mark Bundschuh <mkbund@amazon.com>
---
 net/bluetooth/l2cap_sock.c | 19 +------------------
 1 file changed, 1 insertion(+), 18 deletions(-)

diff --git a/net/bluetooth/l2cap_sock.c b/net/bluetooth/l2cap_sock.c
index 8a3c949d981c..79e8f8f0c705 100644
--- a/net/bluetooth/l2cap_sock.c
+++ b/net/bluetooth/l2cap_sock.c
@@ -1371,7 +1371,6 @@ static int l2cap_sock_shutdown(struct socket *sock, int how)
 {
 	struct sock *sk = sock->sk;
 	struct l2cap_chan *chan;
-	struct l2cap_conn *conn;
 	int err = 0;
 
 	BT_DBG("sock %p, sk %p, how %d", sock, sk, how);
@@ -1428,23 +1427,7 @@ static int l2cap_sock_shutdown(struct socket *sock, int how)
 	sk->sk_shutdown |= SEND_SHUTDOWN;
 	release_sock(sk);
 
-	l2cap_chan_lock(chan);
-	/* prevent conn structure from being freed */
-	conn = l2cap_conn_hold_unless_zero(chan->conn);
-	l2cap_chan_unlock(chan);
-
-	if (conn)
-		/* mutex lock must be taken before l2cap_chan_lock() */
-		mutex_lock(&conn->lock);
-
-	l2cap_chan_lock(chan);
-	l2cap_chan_close(chan, 0);
-	l2cap_chan_unlock(chan);
-
-	if (conn) {
-		mutex_unlock(&conn->lock);
-		l2cap_conn_put(conn);
-	}
+	l2cap_chan_close_unlocked(chan, 0);
 
 	lock_sock(sk);
 
-- 
2.39.5

