Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798632880;
	b=YS7N4gse3+F+3zmfM38LaMuvoPYeSs82QecQBw76+JTm8pc29exL5cV2M1IVolEMKyAv
	 EEGS0uEjCqKTuQUlk6DjsLt4OuWiksSR1rtPx+4AmECBZEmeZ02WQJ1h4mRp2zF4fTetu
	 W0PsZo7MGMnJ324WhCeelHbTuz5AYEaoU2obQ+HFONPWG4nYzDAmUgRwyNR6wwH84sTVr
	 nKh2eK2Qk7xJNBCpXIojTpdB9tvxlhkxCbn0qQkOWVMLRmc6DxKIwhyDBX+6xCwfqb3HF
	 Zn0pPzpTlAA0H2cTibhAw/g6Mk709kimfdnfTehmBuycY+yf4gaw48wgfgNm9YZSkFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632880;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:Received:
	 Received-SPF:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-PPP-Message-ID:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Rspamd-Action:X-NC-CID;
	bh=OzQfSHWOPbmUUTlEhlXexnL/+R8/2IxBC0wWTqzHLkc=;
	b=hrw8c+rZJPxgkw+uagxviqvCIi/JBNTmUog1NzmS/ZI9STQV0aPcN5yuBXQvdhZViZ7a
	 kg0wviIscwV1OC789H2/IgaJ7Ck/0IG+QvltcmEeSNG50h50zqK9CDNJyBHi7RfvzZjaF
	 TIiMFf+K4SvUJYgYjZWLziT676MT0LirDMWid+wnYTDBhXAr/G4NLdaRsQ/ACDDT3Vf7p
	 bB1q107ey7IhAnS/RdVRqvKXd1wi8EMlEU9wuTpa1XJY9aRZxD9dVxRj3HSfC+pqYsqW4
	 NvUyd71o8a/lNt7MEftEQqIwS6HUyHHtuGDkaGhsghj5Vr62zHiSV3xU2abt0ew1JUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phwe.de;
	spf=pass smtp.mailfrom=phwe.de;
	dkim=pass header.d=phwe.de header.i=@phwe.de header.a=rsa-sha256 header.s=key2 header.b=jGSevcC2;
	arc=none smtp.remote-ip=188.68.63.166
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D069606A682;
	Wed, 30 Dec 2026 12:14:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D069606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phwe.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phwe.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=phwe.de header.i=@phwe.de header.a=rsa-sha256 header.s=key2 header.b=jGSevcC2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=phwe.de; s=key2;
	t=1798632872; bh=PBAgJB/wzY46hEBdhWlVlSsZNhdI+Dh6CburXorPb/E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=jGSevcC2WhlmZShhKBLA/3vEyTxweNkldFLAKXpF9rU2AeDb0QNlNQCy1xul0V9c8
	 kH3QWWQWuOw7QgedBHfXz0ltKy+B+Iulk+2UisF7tTbe69rBJbgyAsMxxQ6w+3NMLu
	 x9EPg72TU4yIZYrc9W8+u25z6b8F8wg3d5+bMuxb9IoEDSpKprmona4CwpMSGlAO5F
	 P4Og/7W3KCZHWcQyvn5vdwReGVbDDOcSowERYrLhp2d0igjqruzE6Mebi9cBBr+fVj
	 brV0KGJZDBlTZwQkmyVjq6DpyouJjdDrBihH5497wURP9dbWNx0CbolDVi2TYti+2r
	 6DjBgQbhB0bRg==
Received: from mors-relay-8202.netcup.net (localhost [127.0.0.1])
	by mors-relay-8202.netcup.net (Postfix) with ESMTPS id 4jzpsh2PX2z4NbC;
	Wed, 30 Dec 2026 13:14:32 +0100 (CET)
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8202.netcup.net (Postfix) with ESMTPS id 4jzpsh1cRFz4NVH;
	Wed, 30 Dec 2026 13:14:32 +0100 (CET)
Received: from mxe95c.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jzpsg6zs5z8sYN;
	Wed, 30 Dec 2026 13:14:31 +0100 (CET)
Received: from mandalore (p5dd25616.dip0.t-ipconnect.de [93.210.86.22])
	by mxe95c.netcup.net (Postfix) with ESMTPSA id 2DEBD8019D;
	Wed, 30 Dec 2026 13:14:27 +0100 (CET)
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
Subject: [PATCH net 2/2] net: wwan: mhi_wwan_mbim: Fix use-after-free in
 mhi_mbim_ul_callback()
Date: Wed, 30 Dec 2026 13:14:11 +0100
Message-ID: <20261230121416.623279-3-kernel@phwe.de>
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
X-PPP-Message-ID: <179863286756.3060438.103591679698024939@mxe95c.netcup.net>
X-Rspamd-Server: rspamd-worker-8402
X-Rspamd-Queue-Id: 2DEBD8019D
X-Rspamd-Action: no action
X-NC-CID: IDKm6aRwDL5S02ZA0HqKLWpT1HQq0neNcOj56pmo9Q==

mhi_mbim_ul_callback() gets the link from skb->dev, but the netdev may
already be freed. Deleting a link doesn't wait for queued transfers, and
mhi_mbim_dellink() can't cancel them, because all links share the channel:

  BUG: KASAN: slab-use-after-free in mhi_mbim_ul_callback+0xfa/0x190
  Read of size 8 at addr ffff8880066d0018 by task init/1
  [...]
  Oops: general protection fault [...]
  RIP: 0010:__netif_schedule+0x35/0x160

Store the session ID in the skb and look up the link in the callback, as is
done for received packets. mhi_mbim_dellink() removes the link from the
hash and waits for a grace period before it unregisters the netdev, so the
link can be used under rcu_read_lock().

If a session ID is reused while transfers are still pending, their
completions are counted on the new link. This matches the receive path,
which also looks up the link by its session ID.

A reference to the netdev would also work, but deleting a link would then
have to wait for all pending transfers to complete.

This was discovered by manual code inspection. It was reproduced in QEMU
with KASAN and a simulated modem that still has three packets of a link
when the link is deleted. With the fix, KASAN reports nothing, even if
links are created, used and deleted in a loop. Transfers that complete
before the link is deleted are still counted. Not tested with a real modem.
The kernel selftests don't cover this driver.

Fixes: 668205b9c9f9 ("net: wwan: mhi: fix memory leak in mhi_mbim_dellink")
Cc: stable@vger.kernel.org
Signed-off-by: Philipp Weber <kernel@phwe.de>
---
 drivers/net/wwan/mhi_wwan_mbim.c | 35 +++++++++++++++++++++++++++-----
 1 file changed, 30 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wwan/mhi_wwan_mbim.c b/drivers/net/wwan/mhi_wwan_mbim.c
index 030428912746..60b89c751fed 100644
--- a/drivers/net/wwan/mhi_wwan_mbim.c
+++ b/drivers/net/wwan/mhi_wwan_mbim.c
@@ -81,6 +81,18 @@ struct mbim_tx_hdr {
 	struct usb_cdc_ncm_dpe16 dpe16[2];
 } __packed;
 
+/* The link may be gone when the transfer completes, so don't use skb->dev */
+struct mhi_mbim_skb_cb {
+	unsigned int session;
+};
+
+static struct mhi_mbim_skb_cb *mhi_mbim_skb_cb(struct sk_buff *skb)
+{
+	BUILD_BUG_ON(sizeof(struct mhi_mbim_skb_cb) > sizeof(skb->cb));
+
+	return (struct mhi_mbim_skb_cb *)skb->cb;
+}
+
 static struct mhi_mbim_link *mhi_mbim_get_link_rcu(struct mhi_mbim_context *mbim,
 						   unsigned int session)
 {
@@ -162,6 +174,8 @@ static netdev_tx_t mhi_mbim_ndo_xmit(struct sk_buff *skb, struct net_device *nde
 	if (unlikely(!skb))
 		goto exit_unlock;
 
+	mhi_mbim_skb_cb(skb)->session = link->session;
+
 	err = mhi_queue_skb(mbim->mdev, DMA_TO_DEVICE, skb, skb->len, MHI_EOT);
 
 	if (mhi_queue_is_full(mbim->mdev, DMA_TO_DEVICE))
@@ -499,20 +513,27 @@ static void mhi_mbim_ul_callback(struct mhi_device *mhi_dev,
 {
 	struct mhi_mbim_context *mbim = dev_get_drvdata(&mhi_dev->dev);
 	struct sk_buff *skb = mhi_res->buf_addr;
-	struct net_device *ndev = skb->dev;
-	struct mhi_mbim_link *link = wwan_netdev_drvpriv(ndev);
+	unsigned int session = mhi_mbim_skb_cb(skb)->session;
+	struct mhi_mbim_link *link;
 
 	/* Hardware has consumed the buffer, so free the skb (which is not
 	 * freed by the MHI stack) and perform accounting.
 	 */
 	dev_consume_skb_any(skb);
 
+	rcu_read_lock();
+
+	/* The link may have been deleted while this transfer was queued. */
+	link = mhi_mbim_get_link_rcu(mbim, session);
+	if (!link)
+		goto unlock;
+
 	u64_stats_update_begin(&link->tx_syncp);
 	if (unlikely(mhi_res->transaction_status)) {
 		/* MHI layer stopping/resetting the UL channel */
 		if (mhi_res->transaction_status == -ENOTCONN) {
 			u64_stats_update_end(&link->tx_syncp);
-			return;
+			goto unlock;
 		}
 
 		u64_stats_inc(&link->tx_errors);
@@ -522,8 +543,12 @@ static void mhi_mbim_ul_callback(struct mhi_device *mhi_dev,
 	}
 	u64_stats_update_end(&link->tx_syncp);
 
-	if (netif_queue_stopped(ndev) && !mhi_queue_is_full(mbim->mdev, DMA_TO_DEVICE))
-		netif_wake_queue(ndev);
+	if (netif_queue_stopped(link->ndev) &&
+	    !mhi_queue_is_full(mbim->mdev, DMA_TO_DEVICE))
+		netif_wake_queue(link->ndev);
+
+unlock:
+	rcu_read_unlock();
 }
 
 static int mhi_mbim_ndo_open(struct net_device *ndev)
-- 
2.53.0

