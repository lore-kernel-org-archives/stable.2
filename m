Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.34.181.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541905;
	b=1N6A4AzW5oH2pQ8C5FDIZMN9/H9ln0KPkfwHOMXhG5Z0SE04QzjSaS7lOaSEciwvgZ1U
	 DIsl85R3CL9JNeAI1kd2VZ/g7dFaRuDB/2+wmwLfZI9hoxjVOw/Ji6r0s/nyGSARRI10L
	 LxdPfi5v9oeG7zIJUAvNuLcLxG5mkl6D5u237HOYiKxr37xk95OoaNsmg1wBk9+E5WOhQ
	 Fn0qV6LrBgTEbXvYUjp9ilPG0STqJWW/zBHrvMrLxMG7LRQmcUJDMESLknVpCa0tXIABf
	 o3v2H1Q9ocibCOOUVx4MJSkPl1P1FLOAEIKxXPNR1MjhZcru4cJL2kvMhhAaw1vcxnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541905;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=RbtPCCWXdlHzBXWEAkmYEvfVDwlKFTwjejl5IMHlhLc=;
	b=mJv6hiqAq6HzR7UdDmLpc4xd66KoBRCCj+QH9B1pANP+KQlM8SEwD08ZAWW1TU6vZMyZ
	 6Ln+mD0Nux5Xgfk5D7pIlgxEykYyJ8/BZw1s8L4CFDOC5AYb4BAosIHbg5/lB2AFUEvHK
	 QwWAPrElGezd8d5jp8DiJ6t/Jk41t3jYwmACfavZYIg+t6F3RbUEJThaGnTnqB3Mq5mua
	 We2pgrJ/c4IQdSgb+n+6PWp/p98cD8K0k/TTx6wtJc6DXVLZGQx5nEAF7OruWyfXe0cuW
	 0LaU2WzmHSbiAylp8TvgLmbp7UrxF96UTwcYch3+yj6o/fuI3oSxLewusu2eybiUcBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=JbBsCCVU;
	arc=none smtp.remote-ip=52.34.181.151
Received: from pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.34.181.151])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 926B0606A333
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 21:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 926B0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=JbBsCCVU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797541904; x=1829077904;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=RbtPCCWXdlHzBXWEAkmYEvfVDwlKFTwjejl5IMHlhLc=;
  b=JbBsCCVUQYdaVgKQlTjX0dXB2mz5n2J+HJTC5XoCnYgnMTVkU/G7Q6lF
   9pE6VfSYvLMeL4AZtBZImAM+gSsvFLbYv4E7I4VAH1+7dIacZRLYNNDq3
   nFyKB/MPkw5uU6Ncx1cFrG926j1knzbTiAHHdWJtQwkJPLUdg5ozNB4Ir
   QsM860SNwAgvjuQpvvZBYu6A17ZRe3HXZGVC7DozvRstU2FSHZ6epp2Hr
   MgvN3d81Lj+IpTyUnMXiDLDYJGXtIpvgGikwJQ2kxFk1/5egzQO4W39Ek
   +gGy/G3txfxpT0wjZ87MumBQYPexy94mVKwSrbm1kJtcYy7KegLZoIgIp
   Q==;
X-CSE-ConnectionGUID: kAKNZzxgSo+tJJ4QEZI95A==
X-CSE-MsgGUID: q5dqMc5rT52NIM01QwOKvQ==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37310980"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 21:11:44 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.105:6623]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.10.47:2525] with esmtp (Farcaster)
 id b6db048f-76c6-4ecb-950e-3e44dd3ba86d; Thu, 17 Dec 2026 21:11:43 +0000 (UTC)
X-Farcaster-Flow-ID: b6db048f-76c6-4ecb-950e-3e44dd3ba86d
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 21:11:43 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 21:11:42 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Pauli Virtanen <pav@iki.fi>, Eulgyu Kim <eulgyukim@snu.ac.kr>, "Jaeyoung
 Chung" <jjy600901@snu.ac.kr>, Luiz Augusto von Dentz
	<luiz.von.dentz@intel.com>, Mark Bundschuh <mkbund@amazon.com>
Subject: [PATCH 6.12.y 2/5] Bluetooth: L2CAP: fix race condition in l2cap_sock_shutdown()
Date: Thu, 17 Dec 2026 21:11:34 +0000
Message-ID: <20261217210721.595193-3-mkbund@amazon.com>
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
index 70c16a0136ea..ed4df090e20e 100644
--- a/net/bluetooth/l2cap_sock.c
+++ b/net/bluetooth/l2cap_sock.c
@@ -1401,7 +1401,6 @@ static int l2cap_sock_shutdown(struct socket *sock, int how)
 {
 	struct sock *sk = sock->sk;
 	struct l2cap_chan *chan;
-	struct l2cap_conn *conn;
 	int err = 0;
 
 	BT_DBG("sock %p, sk %p, how %d", sock, sk, how);
@@ -1458,23 +1457,7 @@ static int l2cap_sock_shutdown(struct socket *sock, int how)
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

