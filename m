Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966602;
	b=1Mg8+kI8YYKGnnYF73AFbUmKNcPF5PNHSdY6uI/wBLL7q59UBTvwq+9euCzSWU2S83gB
	 8v9ee7ja8gWiOKNw5JkTxzGCOWYiyLEjBCys/YizDR5DGxBzToQUI1JXbrQzPAHNSv2/a
	 K86RATlvQN2S0Cm2OQM/yvzKq8PCEE9l9JTh9Ad9/PpHOQVBB5xgblNHCHAQHhUkakkRU
	 1lFD0O7kIEg9v2/TwO2fjU7NhkA6G+dl3GLavSNiBnXJ8ptGkxXWeE4d1Ppv+w2EnAkbG
	 oiPPqMHvWmBiWSagyeva8X5wsu+Bgzu4TMJDOC7wdSfSHFIcxdBdk3TX53SAoy8z26Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966602;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w4Z5l0LGDcpbw5X1gEFDUDcH+oM6hMzCl6OzPmq21G8=;
	b=2wMpFiJsoaOmgDfxHmwSu5F0vQF9h6gptuqOUiOyqLNQ62HgM3h/upwsKmJbjp+93bVb
	 xUCiNgFCW84yybz2QzUCW5BxFot1NYGm6C6B4ZaTmwlu0scqGKGWfAwTh47xvVpSVVLCz
	 JqCrm7Jmpm82puknmaH5gVZguWJP7S8LqOkvikCwuf7yWrdCrtfRh4vUVDYjIJxGDeUbG
	 ZzvFpNVQAA5NSg4beuVPrQ7O68AVn9lTUY/qnGmMKVyhEJHdGCwIVsIz6xJoi2tSjwJZ1
	 Gp/S7aU1hmSj5+qZyTLpoTNV3jXPwI9PPDjmQy9R6TlmAikWRkH43Hr0Jj0JNHF5vmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O6Oc5KvG;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D15606A333;
	Tue, 22 Dec 2026 19:10:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77D15606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O6Oc5KvG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797966603; x=1829502603;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=w4Z5l0LGDcpbw5X1gEFDUDcH+oM6hMzCl6OzPmq21G8=;
  b=O6Oc5KvGrx4/GmY0N26pbEseJ8ej78xHWfMTlEoVyuc9aTvSUroTYPTN
   fY9kh0RzrIAej9q8Dyb6F6hWQg/Fs0yMXVgGRXPDudGmBNnXLsjTkrrGE
   pQRC/deQNLqBNTY6xceiVJux3tZovbtzQQPM/AqkgpC7ma4PXFvRhH+ft
   nmxNVdWwyuHK1EXhrY9FdQvAg+pl8/qO67lg4rRUAO34fUnnyQU48c+Kd
   5VB2aVKxwsjMhKm/Tin4+NXkpnbvUDpp/KZ3cEffjDjQnT7q+8qOxcBkG
   BwQR/uojuv++ssV7PSIqGPwe90Y9ElgRsXyO4Q6vGX3EvU0/geSJrdv9c
   Q==;
X-CSE-ConnectionGUID: CMf9vE7FQb6lTVShG8ya2g==
X-CSE-MsgGUID: w4Oc/ZCDSHm8jEtAsUrH+Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7098722"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7098722"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 11:10:02 -0800
X-CSE-ConnectionGUID: Ta6qzGxRTdKgyfY0HfC0hQ==
X-CSE-MsgGUID: V+dfn56qQsmiMQ/E4HOgFQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19000266"
Received: from anguy11-upstream.jf.intel.com ([10.166.9.133])
  by orviesa003.jf.intel.com with ESMTP; 22 Dec 2026 11:10:01 -0800
From: Tony Nguyen <anthony.l.nguyen@intel.com>
To: davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	andrew+netdev@lunn.ch,
	willemb@google.com,
	netdev@vger.kernel.org
Cc: Matt Vollrath <tactii@gmail.com>,
	anthony.l.nguyen@intel.com,
	dima.ruinskiy@intel.com,
	andrebrait@gmail.com,
	ivan.fedyunin@gmail.com,
	greearb@candelatech.com,
	stable@vger.kernel.org,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Subject: [PATCH net 1/6] e1000e: fix NETIF_F_RXALL buffer overrun
Date: Tue, 22 Dec 2026 11:09:48 -0800
Message-ID: <20261222190954.3459950-2-anthony.l.nguyen@intel.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <20261222190954.3459950-1-anthony.l.nguyen@intel.com>
References: <20261222190954.3459950-1-anthony.l.nguyen@intel.com>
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

From: Matt Vollrath <tactii@gmail.com>

When SBP is set, the card may deliver frames which would otherwise be
filtered out by LPE being unset. This would allow the device to write
up to 526 bytes beyond the skb's data allocation: over its own shinfo,
and beyond. This bug is reachable only when MTU <= 1500 and
NETIF_F_RXALL is set by ethtool.

To reproduce, build a kernel with CONFIG_SLUB_DEBUG=y and boot with
slub_debug=FZP. Enable RXALL with 'ethtool -K <iface> rx-all on'. Leave
MTU at 1500. Directly link with a remote machine and set the remote
link to MTU 9000. Send oversized frames from the remote machine with
'ping -f -M do -s 8972 -p 00'. Unload e1000e on the machine under test.
Observe slub_debug faults in 'dmesg'. If IOMMU is enabled, you may also
see IOMMU faults during pings.

Fix this by ensuring that buffers are large enough for an entire 2048
byte chunk when NETIF_F_RXALL is set. Do this by moving final
rx_buffer_len determination to one place, right before RCTL.BSIZE is
determined. This will correctly re-evaluate every time the adapter is
configured, not just on MTU change.

Signed-off-by: Matt Vollrath <tactii@gmail.com>
Suggested-by: Jakub Kicinski <kuba@kernel.org>
Fixes: cf955e6c96cb ("e1000e: Support RXALL feature flag.")
Cc: stable@vger.kernel.org
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
---
 drivers/net/ethernet/intel/e1000e/netdev.c | 41 +++++++++++-----------
 1 file changed, 20 insertions(+), 21 deletions(-)

diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
index 6f85dab5c55c..65d35b784f8d 100644
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -3106,6 +3106,23 @@ static void e1000_setup_rctl(struct e1000_adapter *adapter)
 		e1e_wphy(hw, 22, phy_data);
 	}
 
+	/* NOTE: netdev_alloc_skb reserves 16 bytes, and typically NET_IP_ALIGN
+	 * means we reserve 2 more, this pushes us to allocate from the next
+	 * larger slab size.
+	 * i.e. RXBUFFER_2048 --> size-4096 slab
+	 * However with the new *_jumbo_rx* routines, jumbo receives will use
+	 * fragmented skbs
+	 */
+	if (adapter->max_frame_size <= 2048)
+		adapter->rx_buffer_len = 2048;
+	else
+		adapter->rx_buffer_len = 4096;
+
+	/* adjust allocation if LPE protects us, and we aren't using SBP */
+	if (adapter->max_frame_size <= (VLAN_ETH_FRAME_LEN + ETH_FCS_LEN) &&
+	    !(adapter->netdev->features & NETIF_F_RXALL))
+		adapter->rx_buffer_len = VLAN_ETH_FRAME_LEN + ETH_FCS_LEN;
+
 	/* Setup buffer sizes */
 	rctl &= ~E1000_RCTL_SZ_4096;
 	rctl |= E1000_RCTL_BSEX;
@@ -6091,30 +6108,12 @@ static int e1000_change_mtu(struct net_device *netdev, int new_mtu)
 
 	pm_runtime_get_sync(netdev->dev.parent);
 
-	if (netif_running(netdev))
+	if (netif_running(netdev)) {
 		e1000e_down(adapter, true);
-
-	/* NOTE: netdev_alloc_skb reserves 16 bytes, and typically NET_IP_ALIGN
-	 * means we reserve 2 more, this pushes us to allocate from the next
-	 * larger slab size.
-	 * i.e. RXBUFFER_2048 --> size-4096 slab
-	 * However with the new *_jumbo_rx* routines, jumbo receives will use
-	 * fragmented skbs
-	 */
-
-	if (max_frame <= 2048)
-		adapter->rx_buffer_len = 2048;
-	else
-		adapter->rx_buffer_len = 4096;
-
-	/* adjust allocation if LPE protects us, and we aren't using SBP */
-	if (max_frame <= (VLAN_ETH_FRAME_LEN + ETH_FCS_LEN))
-		adapter->rx_buffer_len = VLAN_ETH_FRAME_LEN + ETH_FCS_LEN;
-
-	if (netif_running(netdev))
 		e1000e_up(adapter);
-	else
+	} else {
 		e1000e_reset(adapter);
+	}
 
 	pm_runtime_put_sync(netdev->dev.parent);
 
-- 
2.47.1

