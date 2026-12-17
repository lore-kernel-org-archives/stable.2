Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.218.115.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797544253;
	b=xQS8LzNeF519RbdDngV9V08wNEmmvjnK4XjGT5cnY20n45v8SkkYb9fYiaig65tgv3Ja
	 LfU284KuNAg4JSQbmArodtv+TrVn8hBMXiQ7aXLGH/KMWp5xwZsna4zsW5zq6JACN397y
	 tYLM0Qv7tRSZ1AwI68+T1CblM3J51ut4oouCZcPF1Gx4gf9UCs4sVN1vsD1UI0C9zy3fW
	 lahOrbmIZM2A7KnfpYxIuWhRUFF6KC8YVx9MAQjf+ZYuHVlo9AolPQRDeouwwg2v4iklr
	 ZQlbqx+B4c0oTK5bTiBLD4q4KU+3vI42+z/wa8TiGX9NYz3ihj3qKEIkkMai4XqjHwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544253;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=95PN+KL+wOJYOLVFz84oMZpoK6DFRTnlrnQ92pA8cUY=;
	b=gJ/pFONKaJ7IdKOYuTC7RXWTQ64PJE79HH5+NMaBYdTEp9NTrn+zYFP4o7EDqXsRGsH2
	 1QahHgda7m288FzXt0Su9cSIEqVM/vS5nfvA4c+ZrSDgXSMM5yKJyqlpc1l87No6Qw8pc
	 5ieLkOhFbllvpJfuiT8rLj8rlwrjn34C/q2KTiXYbe1C8WmpeIi9QiWRL03u75C1CWO/5
	 VsDpmfOEMUZMk0NPR5lGxnd32b8sw9Jrkhak5pJrAXZizoutTXkQh2O2iUp0Av/tMIzqk
	 tTLF7EomcWT8R8OqCdpViedsuIejrdb5LsnwucwKySPwpUbobiUKXgWHdknKKcqF0EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=Cb4BXh6I;
	arc=none smtp.remote-ip=34.218.115.239
Received: from pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com [34.218.115.239])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E6BE606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 21:50:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E6BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=Cb4BXh6I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797544252; x=1829080252;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=95PN+KL+wOJYOLVFz84oMZpoK6DFRTnlrnQ92pA8cUY=;
  b=Cb4BXh6Iv63g0ge9fWUc01r35mHDhKT2K65+lZtKBCj8NPri+alVJzhW
   EhpAikm6hYF0JIbvB5c+vhGG3w4yyzcm4avqjvz9UUUjSQh9czwLKKHPf
   4pAo1sDkobjLKsgE3g2fh8A8QvoX1Jh6TUJ2l1BhnvtHs+wB4a+yRjT86
   LzNYt+ZpB3itfpZWv5a9B5GsqHIJI3tv+3W/wQLuFUmz7h0MWy2X9G4QE
   er13xpGNuK7b23kS+Eqpk8xSa2y8FvOAD98sL+e+NgIa+ZdbaPT7qs/oj
   G+QF75nCfQqTlZ+HM8crJAeyrAMkSrLaBb5AVz9Dx3wru0kWrzSAjuUgv
   Q==;
X-CSE-ConnectionGUID: 8Lrz2QwnRDSLe+JJd3lAog==
X-CSE-MsgGUID: mSBGZ1QjQDmYlqcZKs2l9A==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37134166"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 21:50:52 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:2302]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.47.108:2525] with esmtp (Farcaster)
 id 5d070a74-480c-4798-a9d0-8cad971fae64; Thu, 17 Dec 2026 21:50:52 +0000 (UTC)
X-Farcaster-Flow-ID: 5d070a74-480c-4798-a9d0-8cad971fae64
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 21:50:52 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 21:50:51 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Pauli Virtanen <pav@iki.fi>, Luiz Augusto von Dentz
	<luiz.von.dentz@intel.com>, Mark Bundschuh <mkbund@amazon.com>
Subject: [PATCH 6.1.y 4/5] Bluetooth: 6lowpan: avoid concurrent peer_del() in bt_6lowpan_disconnect
Date: Thu, 17 Dec 2026 21:50:46 +0000
Message-ID: <20261217214957.907332-5-mkbund@amazon.com>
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
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

From: Pauli Virtanen <pav@iki.fi>

[ Upstream commit df5175dfcf4879f6bcdadee614ac089e5627b721 ]

bt_6lowpan_disconnect() looks up and accesses peer->chan, without
holding locks guaranteeing peer_del() cannot free the peer concurrently.

Take devices_lock to ensure peer can be dereferenced safely.

Fixes: 15f32cabf426 ("Bluetooth: 6lowpan: add missing l2cap_chan_lock()")
Signed-off-by: Pauli Virtanen <pav@iki.fi>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Mark Bundschuh <mkbund@amazon.com>
---
 net/bluetooth/6lowpan.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/net/bluetooth/6lowpan.c b/net/bluetooth/6lowpan.c
index d0b121c112c5..3b87f92ae71c 100644
--- a/net/bluetooth/6lowpan.c
+++ b/net/bluetooth/6lowpan.c
@@ -912,16 +912,27 @@ static int bt_6lowpan_connect(bdaddr_t *addr, u8 dst_type)
 static int bt_6lowpan_disconnect(struct l2cap_conn *conn, u8 dst_type)
 {
 	struct lowpan_peer *peer;
+	struct l2cap_chan *chan;
 
 	BT_DBG("conn %p dst type %u", conn, dst_type);
 
+	spin_lock(&devices_lock);
+
 	peer = lookup_peer(conn);
-	if (!peer)
+	if (!peer) {
+		spin_unlock(&devices_lock);
 		return -ENOENT;
+	}
+
+	chan = peer->chan;
+	l2cap_chan_hold(chan);
+
+	spin_unlock(&devices_lock);
 
-	BT_DBG("peer %p chan %p", peer, peer->chan);
+	BT_DBG("peer %p chan %p", peer, chan);
 
-	l2cap_chan_close_unlocked(peer->chan, ENOENT);
+	l2cap_chan_close_unlocked(chan, ENOENT);
+	l2cap_chan_put(chan);
 
 	return 0;
 }
-- 
2.39.5

