Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.1.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543786;
	b=yBfDFl1U/ISJju1zrmpJT22a/Yj4WuNgujBjB2pRXOv+KHDVlgMkxwvDOiuHMzRaA8su
	 Rigpzq2G+q/Zhc4jkjIfLDWPF60HAy/sN0MRVZFg5Ehk4C6+HUtv2Oimsa7FHDDi2MoLz
	 3isnL40YHJJqTJ6TCkC+MV8zHTpdMffJgwdp8Wv8PSKIb4p8UUxWLFD+CyC0dYM/489+u
	 InhIrQ4qej42SbbB/1nxumS53naSDmHpy4Ec3dK1HHy4xosSmW+Y+4latK5lGONIFWCra
	 f+Pii+0aKkyKTctOxV97qnHMJeq98bHsggs1hSQuhYHlO2UDy1kW6DNAB+Fu31sjsWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543786;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=NCPfFi82S6Tr1OPuCjChtJEOr4NnpxhoxkdckNKIF6g=;
	b=jXcP2Dz4JLQU+aKja9I1PX8a+SGMQmaiITjBIWgKNc8ySjp5LuXGiLsk+pzs0LDxO0uY
	 YMpRTPi6rc0MMLZtZlyQr/AnHDCsKpKKvzC1gpbD1aKM7Kam/qFRyZZ/p8ycXZ4Nf5HTs
	 Bx9NZJQZeRKG6rNg914aK0g8DTy2QX8x6JmeZSBZe8ACfeUodF2acZntYWvNLmm/y9ojH
	 a3674CDPpOA9WdCOdx3VPuY81PVCioI8LuOHYt4GjyF3m3H13M2jiY+93iGwWoOykA7xR
	 lxTjAMdRRINVNVXhMdAuGc7frgzQ9+k/tv5+Z+ns2IhO37N/LunKvRtAFN8zkFWZq/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=qYFNVfEO;
	arc=none smtp.remote-ip=44.246.1.125
Received: from pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.1.125])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 294BC606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 21:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 294BC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=qYFNVfEO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797543786; x=1829079786;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=NCPfFi82S6Tr1OPuCjChtJEOr4NnpxhoxkdckNKIF6g=;
  b=qYFNVfEO5L+JyNqiJhfGdZKAQXS+CEAjXW2XO2U3ybk5CMqXpYTPFTLq
   e+zZKVpp3fNvtWkscMiqEdQIamjlOf1saDp1JFT6e99MXRqrF7bbpL5FM
   XQhDWksvA+8Fo7pDuK4ik5Shhq8blelPU4nf2GXG8U7Ylbha7+Q5gkSAT
   PLrYqjSsHJI19jCvCfoxIuhkplSULTerAfbPWYZ6cNbE/aqn7OEzOJAkS
   ZwM6dLr2v/tNTWASr/WzVyKnxr71SK1L1o5uNwyt5r6r1KXtG4ZgABtBY
   c+KmsSE5eFnSn4V7cbEyYm3W6QZuNM8rugR2NaC1hH8kujsEe9iXkITrc
   w==;
X-CSE-ConnectionGUID: XgeuWdppQfmBuLpmyvk73A==
X-CSE-MsgGUID: L/xKNjEHQci49mOCtGXc5g==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37302438"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 21:43:05 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:19850]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.70:2525] with esmtp (Farcaster)
 id d13d9a62-8566-4392-8c83-9240e57af381; Thu, 17 Dec 2026 21:43:05 +0000 (UTC)
X-Farcaster-Flow-ID: d13d9a62-8566-4392-8c83-9240e57af381
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 21:42:43 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 21:42:43 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Pauli Virtanen <pav@iki.fi>, Luiz Augusto von Dentz
	<luiz.von.dentz@intel.com>, Mark Bundschuh <mkbund@amazon.com>
Subject: [PATCH 6.6.y 4/5] Bluetooth: 6lowpan: avoid concurrent peer_del() in bt_6lowpan_disconnect
Date: Thu, 17 Dec 2026 21:42:37 +0000
Message-ID: <20261217214155.754337-5-mkbund@amazon.com>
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
index 4225e04227d6..38d1b1f85598 100644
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

