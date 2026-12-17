Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=50.112.246.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543758;
	b=2qnfrpKAQb4gEeTVpmX2S7yaNiD+xAo5s6BOvwYUorHyzgRz5qs7GhhFBl8p0KeUysWe
	 nf+L3y4qcUL/otbiO6wAXhypyNkIQHsGpFJYFQgbiYopeHSOhA8aa0hjuqBe3bH1Fd+Q5
	 knLyBcLVXtC+ta+SmIIat6X+o4r+t+TbsXf28xmAkUMcPbJdyhZ9RMbUkNcMM/q4K6ZQU
	 1ciQlBdEOjXq8KzFc9Rx+gQoYsd1OKn/FiftiGFxuNRqNEtUZu6xknndR+P61I7nibqIV
	 kMREZJ9/VGvuoWSuxfIKKPlx9/yjHqx0MNKETwUUp00fgqVtdkxfD/tQxRqyX81hGvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543758;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=svpjh9L+s28hVtrt2TJMTd+25+s9m0DIwi8agtFV3fw=;
	b=dXhIw0nHNHrZ3BTKT+XZEox2+TqQ/ax0YbqI3jn8vId1ckYuC/qHRtu/UjU59BEDU52V
	 odIGfukE2I1+46JT4tcLCNhEiMadXlqM6h5NPE8fhtsvQPJmgvsocLFAtZlSvyEltphXa
	 74W3I+i5NWiD+GluvzA1WdiME8e+m9nTgplSwUrvD/YUUCDBbfdjk7inmhPk2zBTNHHd5
	 b0VfrZQ+gxHQQftvTa938fi+sXOpE1b3GHVpdGjLG/N0LtIXdtV3mcg3DXW2dkXYI0RsP
	 N4AVSvn1t6BvsYLxqOxJiMAb2gi2YLj2/Oa9dCjLwRd0qsiCqcV0msRVdBZ0jlG3uog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=cBkMmARd;
	arc=none smtp.remote-ip=50.112.246.219
Received: from pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com [50.112.246.219])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E67B606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 21:42:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E67B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=cBkMmARd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797543758; x=1829079758;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=svpjh9L+s28hVtrt2TJMTd+25+s9m0DIwi8agtFV3fw=;
  b=cBkMmARdaDf+qV6GoSJLzNvxHKmHPALH71wxNgeQlfEeeFtRjX9OsruX
   I8RtmqpdjqGo9zj8JO9vkH52iLVyh84hdYEMmaZRgW9JOMuRmygjT5Rvs
   0nvFEtq5dVNeroVMnbg5LRRqJwRaH5YfQrIAlP+mlVh2YjwHPE5X2cTH0
   8jeva7vI+cpTq0x/YiWwdUt4T6ERQ7wOkajmdGERcN4OY/LF3wIdugisi
   axxeIYnSQcgi/p4viinEToWso5kLing2sstoJeHF6i6qaHSoKsyXKSs2+
   l+daBksLjhV5Wd2fxNsS6mg7XSzIBHuhPQ+ADZMPRo/ZAhpAE5f0Imdzu
   w==;
X-CSE-ConnectionGUID: KwY5IqvtSS6BkZj8sPx9kg==
X-CSE-MsgGUID: HyTlz4nqQ8WuBteLIqsySQ==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37125798"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 21:42:38 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:5981]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.47.108:2525] with esmtp (Farcaster)
 id a8694faf-ec34-4168-b127-ca5ce83d31a2; Thu, 17 Dec 2026 21:42:37 +0000 (UTC)
X-Farcaster-Flow-ID: a8694faf-ec34-4168-b127-ca5ce83d31a2
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 21:42:37 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 21:42:37 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Pauli Virtanen <pav@iki.fi>, Luiz Augusto von Dentz
	<luiz.von.dentz@intel.com>, Mark Bundschuh <mkbund@amazon.com>
Subject: [PATCH 6.6.y 3/5] Bluetooth: 6lowpan: use l2cap_chan_close_unlocked()
Date: Thu, 17 Dec 2026 21:42:32 +0000
Message-ID: <20261217214155.754337-4-mkbund@amazon.com>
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
X-ClientProxiedBy: EX19D031UWA004.ant.amazon.com (10.13.139.19) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

From: Pauli Virtanen <pav@iki.fi>

[ Upstream commit a69dd52612ea6c763f76553e355ee03b981b4ed4 ]

6lowpan.c is using l2cap_chan_close() without taking chan->conn->lock,
so it may modify conn->chan_l without holding the guarding lock.

Fix the locking by using the l2cap_chan_close_unlocked() helper that
acquires the necessary locks.

Fixes: 15f32cabf426 ("Bluetooth: 6lowpan: add missing l2cap_chan_lock()")
Link: https://syzkaller.appspot.com/bug?extid=0e4ebcc970728e056324
Signed-off-by: Pauli Virtanen <pav@iki.fi>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
[ 15f32cabf426 ("Bluetooth: 6lowpan: add missing l2cap_chan_lock()") is
  not backported because it only adds the l2cap_chan_lock/unlock pairs
  this fix removes, so the bare l2cap_chan_close() calls become
  l2cap_chan_close_unlocked(). ]
Signed-off-by: Mark Bundschuh <mkbund@amazon.com>
---
 net/bluetooth/6lowpan.c | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/net/bluetooth/6lowpan.c b/net/bluetooth/6lowpan.c
index bdd6bc2d169b..4225e04227d6 100644
--- a/net/bluetooth/6lowpan.c
+++ b/net/bluetooth/6lowpan.c
@@ -921,7 +921,7 @@ static int bt_6lowpan_disconnect(struct l2cap_conn *conn, u8 dst_type)
 
 	BT_DBG("peer %p chan %p", peer, peer->chan);
 
-	l2cap_chan_close(peer->chan, ENOENT);
+	l2cap_chan_close_unlocked(peer->chan, ENOENT);
 
 	return 0;
 }
@@ -1021,9 +1021,9 @@ static void disconnect_all_peers(void)
 	struct lowpan_peer *peer;
 	int nchans;
 
-	/* l2cap_chan_close() cannot be called from RCU, and lock ordering
-	 * chan->lock > devices_lock prevents taking write side lock, so copy
-	 * then close.
+	/* l2cap_chan_close_unlocked() cannot be called from RCU, and lock
+	 * ordering chan->lock > devices_lock prevents taking write side lock,
+	 * so copy then close.
 	 */
 
 	rcu_read_lock();
@@ -1058,9 +1058,7 @@ static void disconnect_all_peers(void)
 		spin_unlock(&devices_lock);
 
 		for (i = 0; i < nchans; ++i) {
-			l2cap_chan_lock(chans[i]);
-			l2cap_chan_close(chans[i], ENOENT);
-			l2cap_chan_unlock(chans[i]);
+			l2cap_chan_close_unlocked(chans[i], ENOENT);
 			l2cap_chan_put(chans[i]);
 		}
 	} while (nchans);
@@ -1078,7 +1076,7 @@ static void do_enable_set(bool flag)
 
 	mutex_lock(&set_lock);
 	if (listen_chan) {
-		l2cap_chan_close(listen_chan, 0);
+		l2cap_chan_close_unlocked(listen_chan, 0);
 		l2cap_chan_put(listen_chan);
 	}
 
@@ -1126,7 +1124,7 @@ static ssize_t lowpan_control_write(struct file *fp,
 
 		mutex_lock(&set_lock);
 		if (listen_chan) {
-			l2cap_chan_close(listen_chan, 0);
+			l2cap_chan_close_unlocked(listen_chan, 0);
 			l2cap_chan_put(listen_chan);
 			listen_chan = NULL;
 		}
@@ -1296,8 +1294,9 @@ static void __exit bt_6lowpan_exit(void)
 	debugfs_remove(lowpan_control_debugfs);
 
 	if (listen_chan) {
-		l2cap_chan_close(listen_chan, 0);
+		l2cap_chan_close_unlocked(listen_chan, 0);
 		l2cap_chan_put(listen_chan);
+		listen_chan = NULL;
 	}
 
 	disconnect_devices();
-- 
2.39.5

