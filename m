Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.218.115.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540824;
	b=MasOLc+FouaoeuVUqPRPtcq/6euAewYSz0oIdN4Am8EOO++HC3yW/Arn6pxh77FeD7Ct
	 zgkF6iMj4SlLZ1tVrAMssxQ/IVQ5VZ/x/mEAVdW18d3PCEJDOglqI1xLzNXYQI/Kyvw47
	 Hgr0uueaTgBiVGvoSc1t5nCUntsa4ZSrNxc+EhXwCK3GNVTl2AdJdx9TgjXX5VKVAIsJW
	 JQVLo6tAVBDxDyi6gmU4m6Rw2HdysZvD8a806wtKkwFHd/nI9RxatcOwGC+7zm/kXcFer
	 +2ghWRm6n3Q5EHWOPQcEAwaFgeL2NRzgEG+94M9zknDB5SNgD0xieMpMnsC9zX1VxyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540824;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=N7TbcsB4or8IsssU6+4/kqlEV/+lyLilTICE16HjpCU=;
	b=AA295dn1vcH6J2gL4Bmw421X6QlYy48QW+sAOWU91h98STABNqBpRkqrOtTn/XLYKNUJ
	 4J2UD4GsW7sf/gKLTpFxFPH/GYb1RkyhyFQyWZCzTckhegymWltt7SJdCsma9VsRiJS8f
	 4VvFjfyYlUxGhFDWNla5liqVdia2YCwH5kBGm10ntFWW7F64KS0lsbIwr+PLkymIa5CqN
	 asghz3yju/7y0oSNIv6XY62UUevLM5THVpkgqp8uIfQ5LEI6wS1kZ+YphGvUeqmGLKp5A
	 iVI38rsxsVNCexT3iweDHELlw2CD+Rt6q+z5XFvNrX/2JDY5WPOCqulj8YzMWhcADkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=iRinPhdV;
	arc=none smtp.remote-ip=34.218.115.239
Received: from pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com [34.218.115.239])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D77DB606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 20:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D77DB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=iRinPhdV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797540822; x=1829076822;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=N7TbcsB4or8IsssU6+4/kqlEV/+lyLilTICE16HjpCU=;
  b=iRinPhdVEeNSm7OJNL2OzHBEka/hvtvjzqF/G8HCnDvtehCxY3UnYNix
   1z+8ZRWX6PK3d7eyl2RrL2vJhmOE45wNEhkmdgYnUCjRZNuV8FIrNhSiP
   cTisIuUv3teJkiDHa7mSvss9Oun/Xb8yofL7IqPAaNMNx/UpfHngIsRcg
   5y1BM8z7VqCZUo4gBT8tb6brVqhyEebja3C/Hi1I2MaMXY7gL8h8Nl+eY
   MdYJr8pg6OSR5DNJ6V1O1C5xbrO8lSDE6Nh10Ccgcl7APQjzWiC078VRQ
   v4ilgmHpyDONzjvy3/q/OyvTIIoalbNqt6eVvpkY6mdeIyqdxGdqbd+vc
   A==;
X-CSE-ConnectionGUID: JOqlEft0TGKkwC2LaKbghA==
X-CSE-MsgGUID: 4jZQsE3SSGSCeVVM1T3evg==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37129790"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 20:53:42 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:13975]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.51.75:2525] with esmtp (Farcaster)
 id 38043816-f6aa-4ac7-8759-54ec851a32be; Thu, 17 Dec 2026 20:53:42 +0000 (UTC)
X-Farcaster-Flow-ID: 38043816-f6aa-4ac7-8759-54ec851a32be
Received: from EX19D001UWA002.ant.amazon.com (10.13.138.236) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 20:53:42 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA002.ant.amazon.com (10.13.138.236) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 20:53:41 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Pauli Virtanen <pav@iki.fi>, Luiz Augusto von Dentz
	<luiz.von.dentz@intel.com>, Mark Bundschuh <mkbund@amazon.com>
Subject: [PATCH 6.18.y 3/4] Bluetooth: 6lowpan: use l2cap_chan_close_unlocked()
Date: Thu, 17 Dec 2026 20:53:34 +0000
Message-ID: <20261217205317.907476-4-mkbund@amazon.com>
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

[ Upstream commit a69dd52612ea6c763f76553e355ee03b981b4ed4 ]

6lowpan.c is using l2cap_chan_close() without taking chan->conn->lock,
so it may modify conn->chan_l without holding the guarding lock.

Fix the locking by using the l2cap_chan_close_unlocked() helper that
acquires the necessary locks.

Fixes: 15f32cabf426 ("Bluetooth: 6lowpan: add missing l2cap_chan_lock()")
Link: https://syzkaller.appspot.com/bug?extid=0e4ebcc970728e056324
Signed-off-by: Pauli Virtanen <pav@iki.fi>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
[ 6.18 0a76b130866b ("Bluetooth: 6lowpan: avoid concurrent peer_del() in
  bt_6lowpan_disconnect") on this branch holds a local chan reference,
  so l2cap_chan_close_unlocked() closes that chan before its
  l2cap_chan_put(). ]
Signed-off-by: Mark Bundschuh <mkbund@amazon.com>
---
 net/bluetooth/6lowpan.c | 27 +++++++++------------------
 1 file changed, 9 insertions(+), 18 deletions(-)

diff --git a/net/bluetooth/6lowpan.c b/net/bluetooth/6lowpan.c
index 9515b82cda68..88d4bb7cfd62 100644
--- a/net/bluetooth/6lowpan.c
+++ b/net/bluetooth/6lowpan.c
@@ -932,9 +932,7 @@ static int bt_6lowpan_disconnect(struct l2cap_conn *conn, u8 dst_type)
 
 	BT_DBG("peer %p chan %p", peer, chan);
 
-	l2cap_chan_lock(chan);
-	l2cap_chan_close(chan, ENOENT);
-	l2cap_chan_unlock(chan);
+	l2cap_chan_close_unlocked(chan, ENOENT);
 	l2cap_chan_put(chan);
 
 	return 0;
@@ -1035,9 +1033,9 @@ static void disconnect_all_peers(void)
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
@@ -1072,9 +1070,7 @@ static void disconnect_all_peers(void)
 		spin_unlock(&devices_lock);
 
 		for (i = 0; i < nchans; ++i) {
-			l2cap_chan_lock(chans[i]);
-			l2cap_chan_close(chans[i], ENOENT);
-			l2cap_chan_unlock(chans[i]);
+			l2cap_chan_close_unlocked(chans[i], ENOENT);
 			l2cap_chan_put(chans[i]);
 		}
 	} while (nchans);
@@ -1092,9 +1088,7 @@ static void do_enable_set(bool flag)
 
 	mutex_lock(&set_lock);
 	if (listen_chan) {
-		l2cap_chan_lock(listen_chan);
-		l2cap_chan_close(listen_chan, 0);
-		l2cap_chan_unlock(listen_chan);
+		l2cap_chan_close_unlocked(listen_chan, 0);
 		l2cap_chan_put(listen_chan);
 	}
 
@@ -1142,9 +1136,7 @@ static ssize_t lowpan_control_write(struct file *fp,
 
 		mutex_lock(&set_lock);
 		if (listen_chan) {
-			l2cap_chan_lock(listen_chan);
-			l2cap_chan_close(listen_chan, 0);
-			l2cap_chan_unlock(listen_chan);
+			l2cap_chan_close_unlocked(listen_chan, 0);
 			l2cap_chan_put(listen_chan);
 			listen_chan = NULL;
 		}
@@ -1314,10 +1306,9 @@ static void __exit bt_6lowpan_exit(void)
 	debugfs_remove(lowpan_control_debugfs);
 
 	if (listen_chan) {
-		l2cap_chan_lock(listen_chan);
-		l2cap_chan_close(listen_chan, 0);
-		l2cap_chan_unlock(listen_chan);
+		l2cap_chan_close_unlocked(listen_chan, 0);
 		l2cap_chan_put(listen_chan);
+		listen_chan = NULL;
 	}
 
 	disconnect_devices();
-- 
2.39.5

