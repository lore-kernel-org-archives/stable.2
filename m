Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.68.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540824;
	b=m0vNXujBx/3suM22l4AvK/UBhN4fNUfkPj4TMxQYlzGQZ/FsB7dv9NLrBLgEenSWN2Hu
	 BNSbFXSr3sXP7PygFsJco1tmvPJzwFcsb7AlYT6LQ/HOTtbeW9mWOQNMiXD/6gFSDhwv6
	 vEQzHzM8xCp0b2HPxyJomJdnm9Z50qonv3UqMuVfZfhfKhIF8z0pN2TqOMY5eeGR7BF1E
	 xz9cTMidzxYliGAITvII24U3t/v5Lat9L7b4S9DafxpcDaO0xFEKoItgpscD/D+QM1JLb
	 jmx79FJ/0l6aZ8pkHYI1KCyieoCdVccepRQsz+/fsIJ8Pivb61dUf19sQE5rwy7sS/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540824;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=e5sPTNX0FkJk6L1pKoznZ3ug7w6iU+9gPWJu2iCPS3s=;
	b=a19NtSlkCosflrf8qDneAvT2bi3o/B+VTvQzQ/SsLtDMLDSI52aN+ZRmFqc02MJql8Ih
	 KBnKiAA18AU7T8t/t2rEI/a0n2f9UAwEKI+5Faw1hg8XN94fgjt0+RdndnwhOa5IaFD3e
	 3r3kbiqzXSbQkV6Z8X4EysH/tYR8966rx+iAh6xLjZJhH2J6eZKi3xtPU1r2f3JblD9hB
	 r8ZGl5ejRr/4JLW1rAYCzpnj4TSlB+6Ho9y7FhWHTBqXy3kUV4U/aPuvPFjfBWDOvlG+6
	 tKOYnyjz+zv68wGv+M0sd7oDzpP1SqmGNJaX8Vz6x5GU72BF9dkd/1LDBnAt1hMrMtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=eFaS80Zs;
	arc=none smtp.remote-ip=44.246.68.102
Received: from pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.68.102])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA1AA606A32F
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 20:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA1AA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=eFaS80Zs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797540822; x=1829076822;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=e5sPTNX0FkJk6L1pKoznZ3ug7w6iU+9gPWJu2iCPS3s=;
  b=eFaS80ZstL8ZPc2imLzSnmmheNIPVmK/1uHnDpn9AVItWX2FcRLusqLE
   hLJAfTqB0C+J7yeLR2cC4eZELnjWeJ6c5cCGt5HVCLVR1YS2Civ7YLNVy
   RxuDmuVIIqxKhFfKdzd+pqixLYR0224Bh92zJVRawGsKBA4yD4tOvrdW9
   Bmrci7KhueJxLu98j6Hvri/aZSN/gKwAxShnPOLZ0BR60HnW+lKPzXgBZ
   yvVzAgtf+Oce5pyTi+CR98tb09FfiCbp+hGrlbo8Q32jiEmafyNHrTeti
   pmpo3pJwbXig8+4OGnHgli8AtrBF+xL4L64XtilD3wRJFqELJHqF+jav/
   Q==;
X-CSE-ConnectionGUID: 1y7BeAxXR4OErmGVSB5TRA==
X-CSE-MsgGUID: iiStCqE/QIan+WVAQftAMQ==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37220802"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 20:53:42 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:31363]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.11.172:2525] with esmtp (Farcaster)
 id b4fb0216-b3c2-45ab-a5e5-94faeee1a98c; Thu, 17 Dec 2026 20:53:42 +0000 (UTC)
X-Farcaster-Flow-ID: b4fb0216-b3c2-45ab-a5e5-94faeee1a98c
Received: from EX19D001UWA002.ant.amazon.com (10.13.138.236) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 20:53:41 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA002.ant.amazon.com (10.13.138.236) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 20:53:41 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Pauli Virtanen <pav@iki.fi>, Eulgyu Kim <eulgyukim@snu.ac.kr>, "Jaeyoung
 Chung" <jjy600901@snu.ac.kr>, Luiz Augusto von Dentz
	<luiz.von.dentz@intel.com>, Mark Bundschuh <mkbund@amazon.com>
Subject: [PATCH 6.18.y 2/4] Bluetooth: L2CAP: fix race condition in l2cap_sock_shutdown()
Date: Thu, 17 Dec 2026 20:53:33 +0000
Message-ID: <20261217205317.907476-3-mkbund@amazon.com>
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
index 39580db38fec..98658e1d5d32 100644
--- a/net/bluetooth/l2cap_sock.c
+++ b/net/bluetooth/l2cap_sock.c
@@ -1387,7 +1387,6 @@ static int l2cap_sock_shutdown(struct socket *sock, int how)
 {
 	struct sock *sk = sock->sk;
 	struct l2cap_chan *chan;
-	struct l2cap_conn *conn;
 	int err = 0;
 
 	BT_DBG("sock %p, sk %p, how %d", sock, sk, how);
@@ -1444,23 +1443,7 @@ static int l2cap_sock_shutdown(struct socket *sock, int how)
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

