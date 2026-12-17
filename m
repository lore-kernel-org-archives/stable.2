Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.218.115.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797544247;
	b=XWJFHuI3sZTXnNrsz4jZ503mspW9GmVOqD9YaZQfWZ1d+7RzvL3V/5AMCjfUix55nrA8
	 52hs8wNYvSX9ekew9UlKmrDN3Os5ePLSgiC2sqERcK9e/CpX6ODxJ3kAYPip96shFzEq6
	 mCxTXlFT6JWxIdhFasLaUGjlu3feitXUtC06XIVj4vL6spgVBR7c+XRN+K4Ms4IKjevif
	 i6WgaGJ3ywtyT8d3rXhb7NASzqA2IBH/P1TVm3/QppUR4TzAtzNgkpm+ySOl9jLTgAa4t
	 7qf1vpcraBskHH4jd0wDih5kLmeXK87TnL0gQf8V0H5XV5nMEV5iHmBuIsLp0t9cgyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544247;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=Zjlak4R+EjBOROW8IIFieqtS5IpBm0l6R/ms6yBy0r4=;
	b=WVvBXjwjlfSCcEiLZx3CQxyCv2n6h4l/KxaxBuviHiiBPGLrE63rgkWek0jf9+f5EZUD
	 X1v0xjY9GpREPwMdMs4Kyt6T6+M/6h0zU1p+jSrPNmW/SmYtIXrSHGawOWOc+1aKxy3Pe
	 OO+M4Jr4nn9KkD3JA4mSXDhQyV82EpOSGtOe5aqF3UvqBreFAy0ep0rj9Z302HlyHai2A
	 LPk8qZYH8IF70Ce0JM5SxCYxY2qsep0yjJ8Orks6tlTdMjISeRv9l2dnRQ8c781vxRblA
	 N3JVL7Ta1a7U24LHUeVkPgLYDjNbyYLAscpQNWrd3LiW7fkFHHW/TzdiOIPVZeZeTLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=ZfPja7oh;
	arc=none smtp.remote-ip=34.218.115.239
Received: from pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com [34.218.115.239])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FAFC606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 21:50:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FAFC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=ZfPja7oh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797544247; x=1829080247;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Zjlak4R+EjBOROW8IIFieqtS5IpBm0l6R/ms6yBy0r4=;
  b=ZfPja7ohizhcvqsPdxcn+S7+q4e5A8Z/CzNIomeIsPN59MeTPyPTlwnU
   tfvHqIehDd15oXuEzozQPJCntnNT17v5pUW21g++Up0g5PpO11JmCrJIc
   4IRFl6HFgieLm27LJbkggMBwEcF1phvYtX1yRYLdnY2LznMcL6qd4YLm4
   BEDqRTqNE509YGgHGfw45Xmgzfep3HYVyOcVT5NYEtHE5/NugGJKaLsCa
   aKAI8rWQTvG8zlpREN8Im65XSKtMwM2iFepvK+PlTjJbGRNcrxPsaE3CF
   zN8ShoDo6t3pjcOaSAb7DAsmzTggMrRlK796KcDyknOo1ckAGsMKbICiw
   g==;
X-CSE-ConnectionGUID: EHT/9wT+QC+GXuoCoga3cQ==
X-CSE-MsgGUID: YMGgusvtRPWRqCrN5L276A==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37134158"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 21:50:47 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:23372]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.4.99:2525] with esmtp (Farcaster)
 id 462eb5c5-8113-4734-97ce-1b14218c010a; Thu, 17 Dec 2026 21:50:46 +0000 (UTC)
X-Farcaster-Flow-ID: 462eb5c5-8113-4734-97ce-1b14218c010a
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 21:50:46 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 21:50:46 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Pauli Virtanen <pav@iki.fi>, Luiz Augusto von Dentz
	<luiz.von.dentz@intel.com>, Mark Bundschuh <mkbund@amazon.com>
Subject: [PATCH 6.1.y 3/5] Bluetooth: 6lowpan: use l2cap_chan_close_unlocked()
Date: Thu, 17 Dec 2026 21:50:40 +0000
Message-ID: <20261217214957.907332-4-mkbund@amazon.com>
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
X-ClientProxiedBy: EX19D031UWC003.ant.amazon.com (10.13.139.252) To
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
index 74fd4ca682df..d0b121c112c5 100644
--- a/net/bluetooth/6lowpan.c
+++ b/net/bluetooth/6lowpan.c
@@ -921,7 +921,7 @@ static int bt_6lowpan_disconnect(struct l2cap_conn *conn, u8 dst_type)
 
 	BT_DBG("peer %p chan %p", peer, peer->chan);
 
-	l2cap_chan_close(peer->chan, ENOENT);
+	l2cap_chan_close_unlocked(peer->chan, ENOENT);
 
 	return 0;
 }
@@ -1022,9 +1022,9 @@ static void disconnect_all_peers(void)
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
@@ -1059,9 +1059,7 @@ static void disconnect_all_peers(void)
 		spin_unlock(&devices_lock);
 
 		for (i = 0; i < nchans; ++i) {
-			l2cap_chan_lock(chans[i]);
-			l2cap_chan_close(chans[i], ENOENT);
-			l2cap_chan_unlock(chans[i]);
+			l2cap_chan_close_unlocked(chans[i], ENOENT);
 			l2cap_chan_put(chans[i]);
 		}
 	} while (nchans);
@@ -1079,7 +1077,7 @@ static void do_enable_set(bool flag)
 
 	mutex_lock(&set_lock);
 	if (listen_chan) {
-		l2cap_chan_close(listen_chan, 0);
+		l2cap_chan_close_unlocked(listen_chan, 0);
 		l2cap_chan_put(listen_chan);
 	}
 
@@ -1127,7 +1125,7 @@ static ssize_t lowpan_control_write(struct file *fp,
 
 		mutex_lock(&set_lock);
 		if (listen_chan) {
-			l2cap_chan_close(listen_chan, 0);
+			l2cap_chan_close_unlocked(listen_chan, 0);
 			l2cap_chan_put(listen_chan);
 			listen_chan = NULL;
 		}
@@ -1297,8 +1295,9 @@ static void __exit bt_6lowpan_exit(void)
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

