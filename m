Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.68.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797544242;
	b=gRQZWOj1vCfAvgGsv6dWIu/jh4bz3/EOf2yJ+/B4A19UN/sOfdpZetYQgFQes48GJr8q
	 fi1gXOJaXiHwE03daHlKeyqWSq8ku4SW8kGebe2h4h6Dajgxah96zjfFJMTZP7oIbXwHv
	 vdfKFW1UZ/yp8FqmN4lxfjtmw+lK4o7IgqypDm0yCpmAKvDo4+iXIK+7bWieJgYm9L/DA
	 +GEL/phV+oXJpTngu+haa+j2K8Ts1+HiPKVG5LL6XfGGp7LmE/zFs7VE3iOzEpOUph1At
	 ICYehMLruAwWJFrTCOZg8z7mBuSWR9MtCrAfovXNC/o79Sjbn4ZZFbj5saE3o22ahNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544242;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=RHNEdUYOQF/Q/hJcXJ4XKyJgSbVRK/VYNMXiR0VQGSE=;
	b=OZvaU0Mc48+Ik1K8VldILpJvucrTzd/U/H1HVvkAnvbE9kqNePnUTffzYKPAHtyPUidt
	 ZPyXkIkzOwTaF6ANX+hFwmWf39F7dpp1TZPP3NuuY1r1Ont7wfNEyHl8uh398x8b8vTkl
	 X4JjBGjuntpS5PI1ttz/OJzu0BePSAreB2RlDqZLF6NTe5tKw0OFtbFFNovQTyP65tS+M
	 GKFzwVj5SVYrMnndQhYoK+JPyJWw0C2/kRuQdE27syq0K172pmEwVnC4tsgyD6cSVZ4tU
	 egyPdUqUVmgS98A1HcNsiM+rotY96et0qtgJYZFgKmkzwSclhh8GFpLfDaxgXRw350A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=gXVZQhfA;
	arc=none smtp.remote-ip=44.246.68.102
Received: from pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.68.102])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFCA4606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 21:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFCA4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=gXVZQhfA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797544241; x=1829080241;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=RHNEdUYOQF/Q/hJcXJ4XKyJgSbVRK/VYNMXiR0VQGSE=;
  b=gXVZQhfAfZz7oRJl3dOhvXNE9P22IjnJRiVgQGKdV1+9aree2p5EzHhg
   X4MTznYZNe3Ck8biXDDPDZH6CLS/icG3NfS55e+rbGeedsxBuBar8M1fc
   K5oOps/KFmSJCIQfck+gkKo9jzifoCCKHVssFEPr495lXnad3GbXcekB6
   5JZ8l+4S3W7ybdQ5uVOXJaTqJqFacickBPueC0mm/aJZV2NS7T/ig17E6
   qoHnpkYFMrh7ZLueqk0aZKlY64kpWoTwGYEkrRMfL401iW1OeqOPvNnjh
   9NTKTs0LJIxE1qCMErcLzNUqd3duDjG8E3dJx6dPYqh94T8D7/f7DnGFT
   g==;
X-CSE-ConnectionGUID: LOhLAyLESFCRzLsvm/lWWA==
X-CSE-MsgGUID: iecU1L9JRX64lRB1iqBVbQ==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37224990"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 21:50:41 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:11128]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.11.172:2525] with esmtp (Farcaster)
 id 268b7965-0f59-49c9-a848-8e66668e6289; Thu, 17 Dec 2026 21:50:41 +0000 (UTC)
X-Farcaster-Flow-ID: 268b7965-0f59-49c9-a848-8e66668e6289
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 21:50:40 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 21:50:40 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Pauli Virtanen <pav@iki.fi>, Eulgyu Kim <eulgyukim@snu.ac.kr>, "Jaeyoung
 Chung" <jjy600901@snu.ac.kr>, Luiz Augusto von Dentz
	<luiz.von.dentz@intel.com>, Mark Bundschuh <mkbund@amazon.com>
Subject: [PATCH 6.1.y 2/5] Bluetooth: L2CAP: fix race condition in l2cap_sock_shutdown()
Date: Thu, 17 Dec 2026 21:50:35 +0000
Message-ID: <20261217214957.907332-3-mkbund@amazon.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217214957.907332-1-mkbund@amazon.com>
References: <20261217214957.907332-1-mkbund@amazon.com>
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
X-ClientProxiedBy: EX19D031UWA001.ant.amazon.com (10.13.139.88) To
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

