Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.42.203.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541905;
	b=JQSGmFxgRXwKAVXzN6f7EnAb+VZz+kRXHNOhSsWNaPufUweyVzFiO9A4X7xAEYkeZSiA
	 J2qkM7K37Tf+DX5ct5WKM7Sdv5W46BzI9I8s8JUXDiOnqqkVOz/khFTorQhXpNNpYBCMt
	 9B3AttNOqBdwk7WUrotWdM42rv55D8HXeMdmjvbtuL6G5a0eijJ1HzpJl/2KVWgmsAEeE
	 5j6RNXbWMNMEsMHUSgooe1pHpm49zHWrALR8a1ok3h7kTO70CQmzSXeAgC3r/oUyYlvoq
	 /PR5Ys/m5JxtpKFzH1c5pk4qOZJ8RXlRakEjRJxQth7jfh29WACEUXE0Vc9IkW+KY/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541905;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=cmm5P6zGwzrl3wW4obRlMOEixE0znnTNcaVnjbSvrKU=;
	b=MhSpgxbsTWao4fFLBuMbs289cMAvJmhjc+7r4goIrDq3jNUQzjIImVPpqy8FL4MncMsk
	 P+6BP+ye0Q4kZWKfz+o58LT3ep1+XcrnzoAbv3m3e1j+Fvx4MXEx7f2NRqoXwJz/uElx1
	 QHP0oXhH4MqLTfwKdkh+wzEbwncF3/UPk3klF6bxSfV3sDtB/oaOWtIEZ9NlyqMVUrOzI
	 cnsynBsrx1IOHd6VKq0Si1SFYalmaR1yb/JtOYIa3vMaFKJTFB2BGf2yzl3f8u600R7Hv
	 n6elWS9c9tJGAPd6PMvd+sZzImvjqXoK9b0WIayAEdp4EVuF2742j7inWLwqTPays5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=jUo790QN;
	arc=none smtp.remote-ip=52.42.203.116
Received: from pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.42.203.116])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD104606A33C
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 21:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD104606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=jUo790QN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797541904; x=1829077904;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=cmm5P6zGwzrl3wW4obRlMOEixE0znnTNcaVnjbSvrKU=;
  b=jUo790QN+QPDXIIQ668grDzJ5MeK6IH5N/TjobKq8UXemcKa+vTsJXnE
   B8d0uX+e2JSs9pyChUGrRPri6VMgp96rRuNQsggP5Yt6lEpofX2gWhXlo
   TBFeSo5DBn5SjtAJPYbzpMBTEQn/UzaHIStSUWKS+F+X5FWHFEoV9awD4
   GIEVj9vyeofo+QXmoSY2+e5CCJ2PoAYjz8+hd0jizNAIuhxDWb7yGrTjG
   0qiujQpFcqkUMkGsXt+ZeZke34wc8i/WC9XrIAf/q16RrnQitfXhkIdqT
   mhwEzcRYLKUjisE7N6ef1gCY4FHBUt25kcKuwx1lyNrOeVopI4UYPIdER
   Q==;
X-CSE-ConnectionGUID: S68qICq4QIuAvBPqjBYAIQ==
X-CSE-MsgGUID: 9wCvmBP+QoCvf4A2wBA8pg==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37342425"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 21:11:44 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.105:6623]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.10.47:2525] with esmtp (Farcaster)
 id 035735db-ecbc-4cc0-a4d1-5207449e4095; Thu, 17 Dec 2026 21:11:44 +0000 (UTC)
X-Farcaster-Flow-ID: 035735db-ecbc-4cc0-a4d1-5207449e4095
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 21:11:43 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 21:11:43 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Pauli Virtanen <pav@iki.fi>, Luiz Augusto von Dentz
	<luiz.von.dentz@intel.com>, Mark Bundschuh <mkbund@amazon.com>
Subject: [PATCH 6.12.y 3/5] Bluetooth: 6lowpan: use l2cap_chan_close_unlocked()
Date: Thu, 17 Dec 2026 21:11:35 +0000
Message-ID: <20261217210721.595193-4-mkbund@amazon.com>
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
index ab8efe35761e..c65d865b144c 100644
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

