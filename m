Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.59.206.189
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798632944;
	b=cfvT3PEBWsBtuEHYSkZ6MptqmXmjkmrdEKRLRiVRbaVpU9MbeYPEJrDCdCKvGtm6Vc4K
	 gWXVT7fR4ur3KyihhfCeuGFGbY3Rcu1cCM2aBs+yMZBNolRDIDyVHXGKRYfnMew0oZv6x
	 vkvpfBZJqvRsTc1BUW3qgu1UFRPGU8IdVdg0lEyCEv+fUUIUS+A+wexrvaldAruCG+4qu
	 Nk/6wkhn3t7cTG8dy4lJ+Jk8ktp57ESE9ZoLqYJymgifrR67JiZ+lSJeOOZAOwmD4jhXC
	 qnM6hay7X6t8/+4UhvxLDiOmf+B1NgsIwz7IZeqyGV4wz8FHAgkDSEeUd+iiOA6fTDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632944;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:Received:
	 Received-SPF:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-PPP-Message-ID:
	 X-Rspamd-Queue-Id:X-Rspamd-Server:X-Rspamd-Action:X-NC-CID;
	bh=85k89wT0+OI45QVDxLaQN0S0kxPL+/vGx8lORTeMIHM=;
	b=37YcfSuOQk+dr0l09cuL/8ZDHdo+kJefI/qELEtCTrXOcUuCjJnaAjvPgyyav+4u6IyH
	 fdOrd12OrmnkImQm3q2Vl+TE+r9R4lEjXOUl+dMjIWUWL8R5RyOozvpYfVLBCIgeirce/
	 GH/SL7VMbv+AL4USYGO8jBrVFx2rLa89PFyEyrSgxTTsuKq2Ktk4mswdDOet8pPzY70OB
	 0aGYEBQzCtxgMyLbD0HDSIoCrFFpJRHQo/KruwI8+exjp4VjwDGupMSzpOWG4E9rTmxkm
	 Ab2wGB4I7diZmk/DgN3X8+40lJ+8rk+Gn2M/wscvUeGZdYJ9ScpwzKmGBUdXoE8J3pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phwe.de;
	spf=pass smtp.mailfrom=phwe.de;
	dkim=pass header.d=phwe.de header.i=@phwe.de header.a=rsa-sha256 header.s=key2 header.b=S17+7cfq;
	arc=none smtp.remote-ip=194.59.206.189
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [194.59.206.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDE2C606A31F;
	Wed, 30 Dec 2026 12:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDE2C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phwe.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phwe.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=phwe.de header.i=@phwe.de header.a=rsa-sha256 header.s=key2 header.b=S17+7cfq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=phwe.de; s=key2;
	t=1798632926; bh=mvrOscOKavaqelBgKppORZpNy+v5p5DueEcCx/CjRck=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=S17+7cfqw++KDZ3hJq7hRw6gyUKPu60Au2IaxrVlqC1lyfHcsR4cgxAuJHZeJpDDv
	 CsezPZefMMnzqYKvLTqq8gxA77qF2x6X6A3tf9aJD/tGf3+QdrYr8hF9pZfBlAhFgN
	 3z1f4MwdDRCQM3ry7dWzdaDH03KiRyeQc5dZdK85Y7z3uFSQvQBC6APkyMFNM5lZ8N
	 Q6dKWp+8e2C5aPeYDRdIQrKaDLLz2I10bQiAMoxjXWtQieaCh9Em6QIWYAUuzaHyaJ
	 1YLppxfBu5TZSaBH8IYumhYQCMeURZgPjDyfbbhN83ithRbPU0QKVrZWVjynkQZcRG
	 HcAEkISe+0Wig==
Received: from relay02-mors.netcup.net (localhost [127.0.0.1])
	by relay02-mors.netcup.net (Postfix) with ESMTPS id 4jzptk4zP9z4NG2;
	Wed, 30 Dec 2026 13:15:26 +0100 (CET)
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by relay02-mors.netcup.net (Postfix) with ESMTPS id 4jzpsR14Hdz84LS;
	Wed, 30 Dec 2026 13:14:19 +0100 (CET)
Received: from mxe95c.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jzpsb1QL7z8sYN;
	Wed, 30 Dec 2026 13:14:27 +0100 (CET)
Received: from mandalore (p5dd25616.dip0.t-ipconnect.de [93.210.86.22])
	by mxe95c.netcup.net (Postfix) with ESMTPSA id 6E18080180;
	Wed, 30 Dec 2026 13:14:26 +0100 (CET)
Authentication-Results: mxe95c;
	spf=pass (sender IP is 93.210.86.22) smtp.mailfrom=kernel@phwe.de smtp.helo=mandalore
Received-SPF: pass (mxe95c: connection is authenticated)
From: Philipp Weber <kernel@phwe.de>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Sergey Ryazanov <ryazanov.s.a@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Johannes Berg <johannes@sipsolutions.net>,
	HW He <hw.he@mediatek.com>,
	Zhaoping Shu <zhaoping.shu@mediatek.com>,
	Daniele Palmas <dnlplm@gmail.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net 1/2] net: wwan: mhi_wwan_mbim: Use the session ID to look
 up a link
Date: Wed, 30 Dec 2026 13:14:10 +0100
Message-ID: <20261230121416.623279-2-kernel@phwe.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230121416.623279-1-kernel@phwe.de>
References: <20261230121416.623279-1-kernel@phwe.de>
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
X-PPP-Message-ID: 
 <179863286680.3060049.14060156913371942139@mxe95c.netcup.net>
X-Rspamd-Queue-Id: 6E18080180
X-Rspamd-Server: rspamd-worker-8401
X-Rspamd-Action: no action
X-NC-CID: hKvRo251xOOvvyzdnvINniU4MUCL7Z94qaaGdwDpxg==

mhi_mbim_newlink() checks whether a link with the same ID already exists.
Since commit 501fe52aa908 ("net: wwan: mhi_wwan_mbim: use correct mux_id
for multiplexing"), this doesn't work anymore on the Foxconn modems with a
non-zero mux ID. The link now stores its session ID, which is the mux ID
plus the link ID, but the check still looks for the link ID alone. The same
link can be created twice, and then only the newer one receives packets.

Use the session ID for the check and for the hash.

This was discovered by manual code inspection. It was reproduced in QEMU
with a simulated modem with mux ID 112. With the fix, creating a link again
fails with -EEXIST, as it did before that commit. Not tested with a real
modem. The kernel selftests don't cover this driver.

Fixes: 501fe52aa908 ("net: wwan: mhi_wwan_mbim: use correct mux_id for multiplexing")
Cc: stable@vger.kernel.org
Signed-off-by: Philipp Weber <kernel@phwe.de>
---
 drivers/net/wwan/mhi_wwan_mbim.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wwan/mhi_wwan_mbim.c b/drivers/net/wwan/mhi_wwan_mbim.c
index 12744535a216..030428912746 100644
--- a/drivers/net/wwan/mhi_wwan_mbim.c
+++ b/drivers/net/wwan/mhi_wwan_mbim.c
@@ -561,16 +561,19 @@ static int mhi_mbim_newlink(void *ctxt, struct net_device *ndev, u32 if_id,
 {
 	struct mhi_mbim_link *link = wwan_netdev_drvpriv(ndev);
 	struct mhi_mbim_context *mbim = ctxt;
+	unsigned int session;
 	int ret;
 
+	session = mhi_mbim_get_link_mux_id(mbim->mdev->mhi_cntrl) + if_id;
+
 	link->mbim = mbim;
-	link->session = mhi_mbim_get_link_mux_id(link->mbim->mdev->mhi_cntrl) + if_id;
+	link->session = session;
 	link->ndev = ndev;
 	u64_stats_init(&link->rx_syncp);
 	u64_stats_init(&link->tx_syncp);
 
 	rcu_read_lock();
-	if (mhi_mbim_get_link_rcu(mbim, if_id)) {
+	if (mhi_mbim_get_link_rcu(mbim, session)) {
 		rcu_read_unlock();
 		return -EEXIST;
 	}
@@ -581,7 +584,7 @@ static int mhi_mbim_newlink(void *ctxt, struct net_device *ndev, u32 if_id,
 		return ret;
 
 	/* Already protected by RTNL lock */
-	hlist_add_head_rcu(&link->hlnode, &mbim->link_list[LINK_HASH(if_id)]);
+	hlist_add_head_rcu(&link->hlnode, &mbim->link_list[LINK_HASH(session)]);
 
 	return 0;
 }
-- 
2.53.0

