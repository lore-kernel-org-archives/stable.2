Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340957;
	b=lNVqsmHXYsNMkWD/ROTIRcUPxuHWI3YGmMJK4jr5FzN+xg9T5+OOF2umU1owtbt2ohEv
	 e481EZZL0VTayRajbITvh4WPZ/nAZ88cPvngsxKbv4KfYTvQ13jdKH//ONGDiJeEZ3bmB
	 ahd6iqpiI17DEU59E1ZvYJfsRRzoydajXwqyoUxyt4BRgXIf5+Gs1sLiNhczbgi1kHusi
	 1SsrkTBKuOYGRqK76+q+JzQR8xAKOssD+VELEQ0yH21fjlivWuefRreU85VWCiHLVGm4l
	 CogbP4nGMMrhXUaA0xh6vPi+A2k6d9FXWdS4m3F5Hpyj+0tGwRwoBJVtt6BlAL6n52Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340957;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=AO7ixoFtVWCyczOqFj6nCJ28eGQ4Y34jf+2kCtbcxt4=;
	b=KgZhGu/3dHtvOrMagcNhX/JGpDiDLzYh0mmF6GiPcZBCuAHzisyC8SM8DsUJ0pJqk+Yx
	 4w9tWbuCJ8HE4qosE2FkuLeD0OOtOYeuP4pAX1G2pNLp4FyMs/S/1hdkC5x+wU/EZRXdH
	 V3zaKmUR/9aUiJq+fPu2KfnYFEfgL55kosh6SUE4mQbd1y7n3EjOE+q3HJio0/y5MpGlL
	 rXCwn3xKkYJHl1khKppnXX2OkCmupq2X+nAZih3frm7kX36vUdO5pUH1Nf62UkvstTiKT
	 cltRP+WRjQWMWbeGB3vKahbKn4KhSKyzfEgsE4+vPSRB4r1Dov2PB/6D7LdVMOYT6bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EC+cf6Vu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C536606A32E
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:22:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EC+cf6Vu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E19C91F01569;
	Tue, 15 Dec 2026 13:22:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340957;
	bh=AO7ixoFtVWCyczOqFj6nCJ28eGQ4Y34jf+2kCtbcxt4=;
	h=Subject:To:Cc:From:Date;
	b=EC+cf6Vuf2cqj3VAcWf3RRYxpu2tNP6L2vPG01mvC6yA1E8C4Uk7tmyQL04iGhhTh
	 jtfB/+RjFuEYadaPRsw1x7eSP1FLOozKhZa1AAUJXQpMJJfAmpgj0ADrnPxYZbCfEX
	 e0fJgCXo/FsnbsHcIcWj48PYNDpx/TJtGFTlM7rI=
Subject: FAILED: patch "[PATCH] ionic: limit TSO segments to the minimum Tx ring size" failed to apply to 6.12-stable tree
To: nikhil.rao@amd.com,brett.creeley@amd.com,kuba@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:16:42 +0100
Message-ID: <2026121542-reverb-probable-83f2@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x 0778833b9602b2f1b331e2a2d69243847aea95d0
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121542-reverb-probable-83f2@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 0778833b9602b2f1b331e2a2d69243847aea95d0 Mon Sep 17 00:00:00 2001
From: "Nikhil P. Rao" <nikhil.rao@amd.com>
Date: Tue, 17 Nov 2026 19:18:55 +0000
Subject: [PATCH] ionic: limit TSO segments to the minimum Tx ring size

ionic uses one Tx descriptor per TSO segment, and a Tx ring holds at
most num_descs - 1 of them. The driver does not set tso_max_segs, so
the stack can hand it GSO skbs with more segments than the Tx ring
can hold. ionic_tx() then stops the queue waiting for descriptors
that can never become free, and the netdev watchdog fires repeatedly.

This was hit in production: guest TCP traffic with an MSS below 64
produced 64 KB GSO skbs on the default 1024-entry ring.

Raise the minimum Tx ring size to IONIC_MIN_TX_DESC (128), for the
hwstamp and kdump Tx rings as well, and set tso_max_segs to
IONIC_MIN_TX_DESC - 1 so that every Tx ring can hold the largest TSO
skb. Larger GSO skbs are segmented in software. 127 segments still
covers a 64 KB skb at the 536 byte default MSS.

IONIC_MIN_TXRX_DESC now only applies to Rx, so rename it to
IONIC_MIN_RX_DESC.

Tested on an AMD Pensando NIC with GSO frames of about 1500 segments,
injected through a tap with a virtio-net header and redirected to the
ionic netdev with tc mirred: without this patch the Tx queue stalls and
the watchdog fires, and with it they are sent.

Cc: stable@vger.kernel.org # 6.18.x and older: be1b70ab21cb: net: init
Fixes: 0f3154e6bcb3 ("ionic: Add Tx and Rx handling")
Cc: stable@vger.kernel.org
Suggested-by: Jakub Kicinski <kuba@kernel.org>
Link: https://lore.kernel.org/all/20261112082753.6ee90fc8@kernel.org/
Signed-off-by: Nikhil P. Rao <nikhil.rao@amd.com>
Reviewed-by: Brett Creeley <brett.creeley@amd.com>
Link: https://patch.msgid.link/20261117-b4-ionic-tso-max-segs-v2-2-f9792566c5d5@amd.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>

diff --git a/drivers/net/ethernet/pensando/ionic/ionic_dev.h b/drivers/net/ethernet/pensando/ionic/ionic_dev.h
index db90e39a1442..4b3e244e6bbb 100644
--- a/drivers/net/ethernet/pensando/ionic/ionic_dev.h
+++ b/drivers/net/ethernet/pensando/ionic/ionic_dev.h
@@ -16,7 +16,8 @@
 
 #define IONIC_MAX_TX_DESC		8192
 #define IONIC_MAX_RX_DESC		16384
-#define IONIC_MIN_TXRX_DESC		64
+#define IONIC_MIN_RX_DESC		64
+#define IONIC_MIN_TX_DESC		128
 #define IONIC_DEF_TXRX_DESC		1024
 #define IONIC_RX_FILL_THRESHOLD		16
 #define IONIC_RX_FILL_DIV		8
diff --git a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
index 3518fbf5882d..24fd34b4cfcc 100644
--- a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
+++ b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
@@ -708,10 +708,10 @@ static int ionic_set_ringparam(struct net_device *netdev,
 		return -EINVAL;
 	}
 
-	if (ring->tx_pending < IONIC_MIN_TXRX_DESC) {
+	if (ring->tx_pending < IONIC_MIN_TX_DESC) {
 		NL_SET_ERR_MSG_FMT_MOD(extack,
 				       "Tx descriptor count must be at least %d",
-				       IONIC_MIN_TXRX_DESC);
+				       IONIC_MIN_TX_DESC);
 		return -EINVAL;
 	}
 
diff --git a/drivers/net/ethernet/pensando/ionic/ionic_lif.c b/drivers/net/ethernet/pensando/ionic/ionic_lif.c
index 22d1e4b6d61b..339a3c4c5b43 100644
--- a/drivers/net/ethernet/pensando/ionic/ionic_lif.c
+++ b/drivers/net/ethernet/pensando/ionic/ionic_lif.c
@@ -997,7 +997,7 @@ int ionic_lif_create_hwstamp_txq(struct ionic_lif *lif)
 
 	features = IONIC_Q_F_2X_CQ_DESC | IONIC_TXQ_F_HWSTAMP;
 
-	num_desc = IONIC_MIN_TXRX_DESC;
+	num_desc = IONIC_MIN_TX_DESC;
 	desc_sz = sizeof(struct ionic_txq_desc);
 	comp_sz = 2 * sizeof(struct ionic_txq_comp);
 
@@ -1062,7 +1062,7 @@ int ionic_lif_create_hwstamp_rxq(struct ionic_lif *lif)
 
 	features = IONIC_Q_F_2X_CQ_DESC | IONIC_RXQ_F_HWSTAMP;
 
-	num_desc = IONIC_MIN_TXRX_DESC;
+	num_desc = IONIC_MIN_RX_DESC;
 	desc_sz = sizeof(struct ionic_rxq_desc);
 	comp_sz = 2 * sizeof(struct ionic_rxq_comp);
 	sg_desc_sz = sizeof(struct ionic_rxq_sg_desc);
@@ -1642,6 +1642,8 @@ static int ionic_init_nic_features(struct ionic_lif *lif)
 	netdev->features |= netdev->hw_features;
 	netdev->vlan_features |= netdev->features & ~NETIF_F_VLAN_FEATURES;
 
+	netif_set_tso_max_segs(netdev, IONIC_MIN_TX_DESC - 1);
+
 	netdev->priv_flags |= IFF_UNICAST_FLT |
 			      IFF_LIVE_ADDR_CHANGE;
 
@@ -3284,8 +3286,8 @@ int ionic_lif_alloc(struct ionic *ionic)
 	lif->index = 0;
 
 	if (is_kdump_kernel()) {
-		lif->ntxq_descs = IONIC_MIN_TXRX_DESC;
-		lif->nrxq_descs = IONIC_MIN_TXRX_DESC;
+		lif->ntxq_descs = IONIC_MIN_TX_DESC;
+		lif->nrxq_descs = IONIC_MIN_RX_DESC;
 	} else {
 		lif->ntxq_descs = IONIC_DEF_TXRX_DESC;
 		lif->nrxq_descs = IONIC_DEF_TXRX_DESC;

