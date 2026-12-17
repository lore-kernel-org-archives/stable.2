Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=50.112.246.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541905;
	b=FKhQu7h5CpW9yFiJQuLfNOIiTaMAT3pShnWybr3D4OeEKnBQHBniaKBcnDJPn/hQop3o
	 ZCXvcp53xVG1zpdATflEBVUJ0/bGxFcmnGiGatEB0CfX+68Q8BZO1W5scmRSxOS1WAorA
	 4Vy0f76V7kZBnlaqCrjkIhSod8SRy2GIaoK+WBA2bJns9wQK1BQtnHxIes9paz2aL7mFz
	 mYH4R20bUPQIfRp59oCAETIodqUzYciA7yrt9o1v3qbEL2m55VFV6RxjAFwHRn0/98m8s
	 HSM05INxKjhpYAySjEnaZEJMIPoO48Wlj4J+0pkir+pkS8fcnTcKqpICiz/suP6WgHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541905;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=1nLSduc2quduAzaYnvWod63c/uHCDKszkagDWFj+Iqs=;
	b=hjMaRUai6MNTmhEpgWYKLHgmhl7lIDbSfw/y1prYDqLrsQybdHDODhEYH+n1qmn4P1Na
	 iWpVhBRIC6/h0WHj47nb+6PjC2VxIJ+OyvCyCi5csSYITD3eFaYhLKBiVFw/82LRqOEly
	 A+Nqzr6gZkrxu6hI4nKtgiLXRz6wSZzhgleZSZ2/JK+JQ5Ct6h7ldTzwdHKw4H4w0kvH/
	 OWIfnluiAFEQx6fpt7/N/lX7X5/qbI5hJ2MxJbIX7cfY7mc0+TB2SCV6u/0ld3/ESa2nq
	 igFUsHDu/dk+nOdAKt2aQYOjDYzz+1DD9zfp1iyuk5ikm+DlPjWWmSpUxVLr3RfVk5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=QkhiRz68;
	arc=none smtp.remote-ip=50.112.246.219
Received: from pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com [50.112.246.219])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA4FD606A33F
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 21:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA4FD606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=QkhiRz68
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797541904; x=1829077904;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=1nLSduc2quduAzaYnvWod63c/uHCDKszkagDWFj+Iqs=;
  b=QkhiRz68xwdWqfurLhbmn7e67htOooWGG87IXMKv7XQiNV/jj8EDUqZ9
   ieh+e14EoRuOp0nB+ee80ltXlIJIebnNKnXZqwoF+J6pbcJ5aA9lzHS2p
   yINmJda6HE61nX94sHvO+jS0QvHFu2ybtuAf5RdjBv80yAf0xXf4OX51G
   Gl0+CWxrdcOLSL2Md3ncsy+yoL0zKn4mP/W5eX73VWfGTMvqwlbJE7yOY
   2P6dmbKzcO7wfRFIAavjniuPNipE0zsZTGacVRZ5xHViDrSPndkCRhke8
   iAZnXWaHeirnstm6iazG3QrkwL4lWcgT72XJOImtXQvk4w8EXkV9DoTGl
   A==;
X-CSE-ConnectionGUID: 9BBtNNJ1SwGQNRXC+6chnQ==
X-CSE-MsgGUID: r9BiVRa2Q9mu9i/q+WqBuQ==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37123329"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 21:11:44 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.105:6623]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.10.47:2525] with esmtp (Farcaster)
 id 61314035-dcfa-473a-984c-143e8bc78f6e; Thu, 17 Dec 2026 21:11:44 +0000 (UTC)
X-Farcaster-Flow-ID: 61314035-dcfa-473a-984c-143e8bc78f6e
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
Subject: [PATCH 6.12.y 4/5] Bluetooth: 6lowpan: avoid concurrent peer_del() in bt_6lowpan_disconnect
Date: Thu, 17 Dec 2026 21:11:36 +0000
Message-ID: <20261217210721.595193-5-mkbund@amazon.com>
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
index c65d865b144c..1101d142f928 100644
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

