Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796895845;
	b=XLNe/V0CRXwgo0dQowcYWZrlp5Yr8fx92P0tsTW4mWdvCpDYebLlQQ1VVGNcJvp8NUXs
	 inzeu7VTTA5lOlpm0thdFaO64E81r+Nzg+JxSox8qXDNjh6AN1M2/atu385vfN12fL0N+
	 4ylVw9xNhu6YnhW55cKSh4+6rXWiKzsK3BVPJ7ng16Ja6jWNJPL67+kFT6S65fcXAkCCo
	 K5SajEgwvgHojlcbW+fzqgriCB3hSWYQUiV7z1fus5HRsd1B2wTfYkc353FmSasENnmk0
	 WYvGssTFWjihWa1rSwukCWn5VqvxDWe2MPYu8Y6wGjxQsLyKciKbYH2kbUM8oJuCf4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895845;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QQhsdcymTlocWs5xo09szDfwqApWBOow9oHicg6AOtY=;
	b=t3F7yRSfyPlIvkVf66oTkDEN0PcH97uzY1jjOpp1rSx+T69UeDLaEvgx3uKhGrrFxDY0
	 FDUMnqgQTCtNfsD7+LWN9xpmlnTAr1GaXD9Cpr1novTk0UhmH3nR/qsLqMygdAP77d0s1
	 piOvaDQ3oJpRJp16Q2zLKRLhvix45nqEE8msIusFId+BhfqdTjs4WVi1MgUJiXRoUKnFk
	 URsdDyM9eHdhNglRHdtY/gZRtMYg9XfYG61OFCLQfIsBVvwleAHPoVLfKuUSmz5y1XYli
	 5RZLGCBUHnGanLj2Z1/fswoDbO29jB4TzUawqXGUbgB/3GAk7m5jL9qmAurMWHovK1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDVq7Oqm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C4A2606A31A;
	Thu, 10 Dec 2026 09:44:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDVq7Oqm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796895845;
	b=BHaML5PmAsOuISr40RDRyDPcUkQB3fPvPPPhb0UA9Q7unM3LXJhcfNmkiRcDizsq5IHv
	 NMAfsoply+MWOcLSuXgSWCHWIW/f2dJaff5FyrlTbDijguVKFutsjK7W07sW0NNF9Gr9V
	 Rs/agojWqA9x+RZu+O/+UF4E39XNfjqvCWx1PsRCUpaCoMt3zdpW/4VFTD926r/np2Mqj
	 2hKb0FGuMIlK4yCn8nCUqaxJFsmc30YdnzIhK83SAlY+YTMMwju15dREYUILlSmiH0qRS
	 Mot1+jALZWs5DZsviBLi7LCrE6xL8pGzmLvAUpWTKRCsX+ZKTV6VXcr13dvUwRCGsAw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796895845;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QQhsdcymTlocWs5xo09szDfwqApWBOow9oHicg6AOtY=;
	b=fR0N6W1Iil3SC7m2QephUVc/FLX7uXB4Z9eKFqutNeP7jROZ3IXlzQvMMVbb+yYDxcDT
	 r5XtkNdWKV7tkTnRkmKzqcYr2HjWrMjpduXXScxsYV0XHlYke4Zx72I2PFxEywXlxuWjI
	 r+errME7BWEQaA/E/EJYU5f7jGBy8zJ4S7bzbOgtam548anQsR95y/zuUZgkuzn/uJddQ
	 ozMfmWI9L5l/CEVyARynHHrRSSHzscBW2OK32/9GonSS7E6B8NlNJeU/oUHR2I7Bqi0X+
	 eViA8vHVeH78rcAKr7v5kaqqkO0eUc3GctqZvUjWFJK0lu1YLHVs1jsmC1p8fuCChgQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5B7001F00A04;
	Thu, 10 Dec 2026 09:44:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895844;
	bh=QQhsdcymTlocWs5xo09szDfwqApWBOow9oHicg6AOtY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=gDVq7OqmSXP/8hHW1fIj18G0QIDwLl9s+IAUeud/MXh3UameeUNZMxl1CIHgpAc1g
	 lr2iP35/hSF0uUIiqYPB1IsglbY/LHN06ZAb2PQC36qsiGR2NLkMwzn8WidiEOxZxd
	 T+ei0LdFLLFR+sAqt1rZV++MATkD8vpeMNVBDxVrvzWAnayyRTvLxAqelQvEbSpsZI
	 XC2QLpgIH7ca9ef9K9D7xScCqAVa0hDsR08cGW/q1SjGCyYW7ufLurwrPr1bZ9dvZs
	 0Yrkx9cD+YY/AoeSpE8F9jUN3Q0O0F9XKcsQQ5F57L1vtedhX9Pzgkn0nXZty7KDgp
	 H9mXSVlQyKOIg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C9E0751EE6;
	Thu, 10 Dec 2026 09:44:03 +0000 (UTC)
From: Anh Nguyen Hoang via B4 Relay <devnull+anhnh.4work.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 16:44:03 +0700
Subject: [PATCH net] vlan: Inherit rx_uses_md_dst in the MACsec offload ops
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-kbug-l1985-v1-1-b68ee72a9b00@gmail.com>
X-B4-Tracking: v=1; b=H4sIAGJ0GmsC/yWMwQqDMBAFf0XeuYHsiqL9ldKD0VVXS1oSLQXx3
 431OAMzG6IElYh7tiHIV6O+fQK6ZWjHxg9itEsMtlwSkzWzWwfzoroqTMOSk3Ul1zkjBZ8gvf7
 +swe8LHheMq5uknY5N9j3A0BcUjFzAAAA
X-Change-ID: 20261210-kbug-l1985-a2e310b62932
To: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Sabrina Dubroca <sd@queasysnail.net>, 
 Rahul Rameshbabu <rrameshbabu@nvidia.com>, 
 Benjamin Poirier <bpoirier@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>, 
 netdev@vger.kernel.org, stable@vger.kernel.org, 
 Anh Nguyen Hoang <anhnh.4work@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796895842; l=3768;
 i=anhnh.4work@gmail.com; s=20261210; h=from:subject:message-id;
 bh=CuKelGmixiDnFzvS89L9wVJyu41cJtGUTXbwvfQNxQE=;
 b=GuMK7hW+Ai9QOikcqt561412DtcjGgWealHUprzHuoFcIQpXJ0Z44M+oUhw2P1yIurP+dxOu7
 qJXKQEjhd3NDty7Hkmu8Pkxeso4POtTycnHKh2GZNlVVVWRVfSYO3//
X-Developer-Key: i=anhnh.4work@gmail.com; a=ed25519;
 pk=qep3A1lIz9kbrRbJzMKJBUqwrN9O7QoQUSno6aVko3g=
X-Endpoint-Received: by B4 Relay for anhnh.4work@gmail.com/20261210 with
 auth_id=1820
X-Original-From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Reply-To: anhnh.4work@gmail.com
Content-Transfer-Encoding: 7bit

From: Anh Nguyen Hoang <anhnh.4work@gmail.com>

For an offloaded MACsec device on top of a VLAN, handle_not_macsec()
reads rx_uses_md_dst from the VLAN's macsec_ops, which forward to the
real device but leave the flag unset. Frames the hardware did not
decrypt are then not skipped and reach the MACsec device through the
destination address, multicast and promiscuous fallback, although the
real device marks decrypted frames with a MACsec metadata dst.

Add a second set of VLAN ops with the flag set and use it when the real
device's ops have it set. The flag cannot be set for all VLANs:
octeontx2 also offloads MACsec on VLANs and does not use a metadata
dst, so its frames must keep using the fallback.

The issue was confirmed by reading the code. It was not triggered, as
that needs an mlx5 NIC with MACsec offload and a MACsec device on a
VLAN. The fix was compile-tested only, not runtime tested and not
tested on hardware.

Found by a static analysis tool.

Fixes: 475747a19316 ("macsec: Enable devices to advertise whether they update sk_buff md_dst during offloads")
Cc: stable@vger.kernel.org
Signed-off-by: Anh Nguyen Hoang <anhnh.4work@gmail.com>
---
This patch was drafted with AI assistance (Claude, claude-fable-5-2).

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1): net/8021q/vlan_dev.o; no
  new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 net/8021q/vlan_dev.c | 36 ++++++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/net/8021q/vlan_dev.c b/net/8021q/vlan_dev.c
index 401ae08f16f4..e5e4011f15f2 100644
--- a/net/8021q/vlan_dev.c
+++ b/net/8021q/vlan_dev.c
@@ -552,6 +552,9 @@ static const struct device_type vlan_type = {
 };
 
 static const struct net_device_ops vlan_netdev_ops;
+#if IS_ENABLED(CONFIG_MACSEC)
+static const struct macsec_ops macsec_offload_md_dst_ops;
+#endif
 
 static int vlan_dev_init(struct net_device *dev)
 {
@@ -579,6 +582,11 @@ static int vlan_dev_init(struct net_device *dev)
 	if (real_dev->vlan_features & NETIF_F_HW_MACSEC)
 		dev->hw_features |= NETIF_F_HW_MACSEC;
 
+#if IS_ENABLED(CONFIG_MACSEC)
+	if (real_dev->macsec_ops && real_dev->macsec_ops->rx_uses_md_dst)
+		dev->macsec_ops = &macsec_offload_md_dst_ops;
+#endif
+
 	dev->features |= dev->hw_features;
 	dev->lltx = true;
 	dev->fcoe_mtu = true;
@@ -1042,6 +1050,34 @@ static const struct macsec_ops macsec_offload_ops = {
 	.mdo_get_rx_sa_stats = vlan_macsec_get_rx_sa_stats,
 };
 
+static const struct macsec_ops macsec_offload_md_dst_ops = {
+	/* Device wide */
+	.mdo_dev_open = vlan_macsec_dev_open,
+	.mdo_dev_stop = vlan_macsec_dev_stop,
+	/* SecY */
+	.mdo_add_secy = vlan_macsec_add_secy,
+	.mdo_upd_secy = vlan_macsec_upd_secy,
+	.mdo_del_secy = vlan_macsec_del_secy,
+	/* Security channels */
+	.mdo_add_rxsc = vlan_macsec_add_rxsc,
+	.mdo_upd_rxsc = vlan_macsec_upd_rxsc,
+	.mdo_del_rxsc = vlan_macsec_del_rxsc,
+	/* Security associations */
+	.mdo_add_rxsa = vlan_macsec_add_rxsa,
+	.mdo_upd_rxsa = vlan_macsec_upd_rxsa,
+	.mdo_del_rxsa = vlan_macsec_del_rxsa,
+	.mdo_add_txsa = vlan_macsec_add_txsa,
+	.mdo_upd_txsa = vlan_macsec_upd_txsa,
+	.mdo_del_txsa = vlan_macsec_del_txsa,
+	/* Statistics */
+	.mdo_get_dev_stats = vlan_macsec_get_dev_stats,
+	.mdo_get_tx_sc_stats = vlan_macsec_get_tx_sc_stats,
+	.mdo_get_tx_sa_stats = vlan_macsec_get_tx_sa_stats,
+	.mdo_get_rx_sc_stats = vlan_macsec_get_rx_sc_stats,
+	.mdo_get_rx_sa_stats = vlan_macsec_get_rx_sa_stats,
+	.rx_uses_md_dst = true,
+};
+
 #endif
 
 static const struct ethtool_ops vlan_ethtool_ops = {

---
base-commit: f19082084d60cac532a1be84a9a1d95fadc5416f
change-id: 20261210-kbug-l1985-a2e310b62932

Best regards,
--  
Anh Nguyen Hoang <anhnh.4work@gmail.com>


