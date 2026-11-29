Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795973588;
	b=FHvV6UyuO1rG/xsurmlnjP/fnNqUqaWUaHVEpmfRMcrPhq1Fj+uRTBuiEzD7yDQ+CEZB
	 ldHzbuzkHQyaa/u78BNG6dc6G7q8ZTHUANq7CR8BjGfbJRBREbO1MCiRTZ4yEiq3aunKY
	 1g44M9BF3Hka3Q6biKwPHsyqIZzpt2EcdKMhm8Po7pKcqeqw8NQlToca6jNfP7cENsL/M
	 dLrtKSHYaU4pjv/MFWY4qkxhpafkpDYC7fywEJ8+tmgQgX4wUF8rnO40+pWMP3STC/vI/
	 dhkhfCGhsDyGj8GmJH/bkXJgJOTvkVRWw+1ZYqSnMMjD3YSuC+l0I01FRiFVVbEabAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795973588;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=U9Eao83M2MmQdClKBZHlRRRX8MS44q73QrbkNsOgmWk=;
	b=o8BWUXKTchKzOeZwbVkZqXJ7s+gXq2atXOIx8ocX3zMk84qzlOeu51u9jG9etQxvEA3O
	 6kvxcgtntBQwYMp6rEvLHaNij8/bpOJUhEnxTRDnYmW2fI4soBF6F0oIBka84NaNF8on9
	 uSh9U+qKP3ktSsch2GwXlGwuGLxujnSpTviOs1x0tLP+Z1F5U98Y3dqfVDeIk+kJmT2AD
	 l+vU4S7JTB9OalTTieV36UBLBqqGNrdfRdEAlTCaWIMyaHQPRvQdsxnQDnnHrCLEFy96i
	 hc7TF2umEVReiXZzL+B3s8Vx0Z9ed7MgJK9a434L0xokD5/aGJn3ydX+wWRZDlvLbQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jannau.net;
	spf=pass smtp.mailfrom=jannau.net;
	dkim=pass header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=cb1tZhrV;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Cm32tz+I;
	arc=none smtp.remote-ip=202.12.124.145
Received: from fout-b2-smtp.messagingengine.com (fout-b2-smtp.messagingengine.com [202.12.124.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3DAE606A32F
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 17:33:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3DAE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jannau.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jannau.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=cb1tZhrV;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Cm32tz+I
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id 326A61D002DE
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 12:33:07 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Sun, 29 Nov 2026 12:33:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jannau.net; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1795973585;
	 x=1796059985; bh=U9Eao83M2MmQdClKBZHlRRRX8MS44q73QrbkNsOgmWk=; b=
	cb1tZhrVq/00L8Mk3CQz10ArcykkM48VlnSJET9jyNSR4FRgMkkPJj5oHA+vREbs
	K0x8G77u95//94vCYtNyB5SlMwhiTaz+ocbxi67zVhvgq/gBR6IELQF9zrYjggwC
	oJnuLnnO8ikQj/zqqhdWXgKtqgK5eJx+/g0rBT5am1rdCbdDf5VC7wEVIfU6CeHE
	bA3Sm8rKIujA/NE8b6oNWmM+/36a9/pwNHndCDgqXzhH7Fosu9AKCPFUKbBqbrf6
	OvKd+1Smi8DW3mQ0p2h0ZNojhgjpcKLDItYnfRfmWuWaRALDp5CM90Fqx9G0g0Bz
	y6vVMw+ZkC34HQO5f8MyOw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1795973585; x=
	1796059985; bh=U9Eao83M2MmQdClKBZHlRRRX8MS44q73QrbkNsOgmWk=; b=C
	m32tz+IMWuCL5w+PC+lBQeL/vaIdAhlxtE6PdHdtxwUHyZvAclCn7smq9HlzEqL6
	eNLfPgUqGshvEOgYx5FFipSIL22s1H78l7M8Ke488iwZXqVuRYrX2cL7h8dJX4Jv
	pXKtfNXby4L113bgQZ6OHI/J9VkSEw8Xb65YSzQj74bsRHjnM39MeMUV03H+d+pd
	2NJDV+I9DVfnCzDNwMuNkjEAXuOvv2jcrby84CadCj0RQDCUTH7yifC7MhlOYyf3
	a6Z0PiNPAp/e+gbOPhOYPnj1PnrTUdd5eo9bNUWV3EfroZ1NAYqUIlmPYkfnTZPu
	iZPzjwmsCxxDwd+Mr2hIA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=jannau.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1795973585; d=jannau.net;
	mf=PGpAamFubmF1Lm5ldD4=; rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:hNJetSurH2W30jqwkiCa4+4qkApm04J3C4gxiYQbgK1jPFg
	iyOYQ+rwNXkrkyivjYHkky2T5kvdetfZt6/CzAXQyFaUgBw3FoaKUer32hnGRfYM
	umUV7y+HNFWFmQFzhx5MioN6hzwqKErrQKS1t1eI+eIhYEMOYoFWEo87A6wDC4Ia
	EJagY2DlilWpHKFAABnYTDh2vDTw113Akyu4FDPTdJfeJYLnxSxWQCBypj2uCfSn
	Mag1GIXAGtgI1jl6HkfMfF9AYBrvIl6mLxG7KZ61b3xcKfoV45bbejZvGVWPT7kW
	Z8zBTLFxeVBAbBHjgN9LXVcQihTicOGR0VrVfQA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Em72HE4Pd9V0a5d9MNX5nMsGY2Rn1jY9Aw0Quuo1CAI=:2EUJrEEwgEPp/vttYWinJPD+t3Ktv8vcgcedSbeN/NI=;
X-ME-Sender: <xms:0WEMa4VplEKHqrETIbpLl9sqywyYVtY9Bp40uPsLa9DDngC_xiz3Nw>
    <xme:0WEMaynjnCUSwMWi3Uvt1Hzs4R7I3iB8xbb1xebtIJ0QxrarPd0B_MxOLtiNMAw5y
    WZMnEAOjx20M6WMceS3Z7jLQ-yrL6tMzvJ77JTU_aAb7-Iyka9NqNbE>
X-ME-Received: <xmr:0WEMa3P3b4MmZLITWKBnnlhJ-h0GBRbbj1-gpHHhCESw7wjV5Cf3Zs3D63Od7XPVdbM4nN4zzHhLfEMg5_gOO7-uYl0avre7etWNiA>
X-ME-Proxy-Cause: dmFkZTFQbORf59bO7VqlMjTjx9zIGzr9HPoBlRQTwUBLctL2ouEzB9iQBc2ahpqgI0Yskz
    vtypaogV66ZexqZbpRYA1zCVcMjYBrkAYTMeSAzV3AYtVZLqUC9eXMyHpDVADU8dw0xHVx
    Cnc9u1GHXCe4uc3cKLEqTKjJ39UUIl6X1+eyoMNJ9fTOcoHYGX87sPi+oetcGCHQ6C4Kis
    onCn/+P1IkL8WwEnADcIpe9CPxpHprilLjRokX6JjYAbkay2E1dVrUcZif6e7s8x967Fy3
    bdMkwJKFTbIX52DBaOwYc0ur0S72SZergwvhQiBYaO7tyQXhwIGBS/OJCGStkIHB2IIokh
    Q9IviilYT0aJAZgL/KEuXKuePiEVBFvuQSvpoK+qH2OMMrpq1FjPTdT+/w131JL485YdXM
    QP7seGqjxVim+04HybL4gzqHsDpe6aKQWCQCGQDdepY6/LHrRnflNKAx8cLcnHYnR/0dyQ
    tyWYYOvNSGTbe5xG+BsUQNwyuwQ7uR0mLyuOH1ZWuXqiYUIWzlVxq9Dc3buTOpTP64S4Rh
    8bUsGusFaNbJy+tzR9SMjIFe/2lW9JkcPQgQvuWwIwSfDWSVEM9Cby81xP4ANZktLCYm9Q
    N209q+OA+k5fWjxkzF+RH/spzcyktuA4GBQIsVJDCTup38G+/LP5FGiJ+oqg
X-ME-Proxy: <xmx:0WEMa6K-cykM_cSdZRfBsUJYArpRhX5iT9-WHFSqFHqAA5YtE47Umg>
    <xmx:0WEMax15YGY__Ewp1ggHCJlr35Tf57t0U3BRKRGM0rb4r5l129quJQ>
    <xmx:0WEMa2UlGHOG_VDeT4rjhtwsfsPRCS0npElSWP039zfXA0mRDl8uzg>
    <xmx:0WEMa7PtSrkQs_WYhVXx0h5X72FfBZiuDXolj9WYaca7QJGSqQLGQg>
    <xmx:0WEMa7SMhB7mQilfuzoZUkJ5h-pjNEwo_iV5nELNtgMaWLni9OHuxSgT>
Feedback-ID: i47b949f6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 29 Nov 2026 12:33:04 -0500 (EST)
From: Janne Grunau <j@jannau.net>
Date: Sun, 29 Nov 2026 18:32:49 +0100
Subject: [PATCH v4 3/3] net: atlantic: AQC113: Fix
 hw_atl2_hw_packet_filter_set for L2 filter base index > 0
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-net-atlantic-aq113-apple-l2-filter-slots-v4-3-a3dcbe04967d@jannau.net>
References: <20261129-net-atlantic-aq113-apple-l2-filter-slots-v4-0-a3dcbe04967d@jannau.net>
In-Reply-To: <20261129-net-atlantic-aq113-apple-l2-filter-slots-v4-0-a3dcbe04967d@jannau.net>
To: Sukhdeep Singh <sukhdeeps@marvell.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Janne Grunau <j@jannau.net>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4391; i=j@jannau.net;
 s=yk2025; h=from:subject:message-id;
 bh=2EUJrEEwgEPp/vttYWinJPD+t3Ktv8vcgcedSbeN/NI=;
 b=owGbwMvMwCW2UNrmdq9+ahrjabUkhmyexMPZ2ziZhVVObVmqbyDMO9Exa4pB5dy507/byV1yV
 0/s1JHtKGVhEONikBVTZEnSftnBsLpGMab2QRjMHFYmkCEMXJwCMJHWZkaGzadK7qwtybNz+Of8
 3YmhRPtDHJv3mZXC9YseX5Xe/m6DKMP/usQLNzaJXtV3sL13avp3z+bsgFqenmXb7Xxetph0um1
 nBQA=
X-Developer-Key: i=j@jannau.net; a=openpgp;
 fpr=8B336A6BE4E5695E89B8532B81E806F586338419

hw_atl2_hw_packet_filter_set() wraps hw_atl_b0_hw_packet_filter_set()
which has no concept of `l2_filters_base_index` and enables/disables
filters from `HW_ATL_B0_MAC_MIN` (1) to `HW_ATL_B0_MAC_MAX` (33). After
commit 6c1ca112a6e4 ("net: atlantic: fix AQC113 HW init: ART, L2 filter
slot, MAC address") this may result in disabling filters set in
hw_atl2.c including the l2 filter for the MAC address. This results in
broken networking on Apple silicon systems with AQC113. The firmware in
this systems report `l2_filters_base_index = 9`.
Copy the formerly wrapped `hw_atl_b0_hw_packet_filter_set()` and modify
it to handle this additional complexity on atl2 hardware.

Fixes: 6c1ca112a6e4 ("net: atlantic: fix AQC113 HW init: ART, L2 filter slot, MAC address")
Cc: stable@vger.kernel.org
Signed-off-by: Janne Grunau <j@jannau.net>
---
 .../ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c  |  4 +--
 .../ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.h  |  3 --
 .../ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c   | 36 +++++++++++++++++++++-
 3 files changed, 37 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c b/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c
index 639ec472aa0d..608ebad669c5 100644
--- a/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c
+++ b/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c
@@ -1038,8 +1038,8 @@ int hw_atl_b0_hw_irq_read(struct aq_hw_s *self, u64 *mask)
 
 #define IS_FILTER_ENABLED(_F_) ((packet_filter & (_F_)) ? 1U : 0U)
 
-int hw_atl_b0_hw_packet_filter_set(struct aq_hw_s *self,
-				   unsigned int packet_filter)
+static int hw_atl_b0_hw_packet_filter_set(struct aq_hw_s *self,
+					  unsigned int packet_filter)
 {
 	struct aq_nic_cfg_s *cfg = self->aq_nic_cfg;
 	unsigned int i = 0U;
diff --git a/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.h b/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.h
index 5298846dd9f7..35c43762c35a 100644
--- a/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.h
+++ b/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.h
@@ -69,7 +69,4 @@ int hw_atl_b0_hw_irq_enable(struct aq_hw_s *self, u64 mask);
 int hw_atl_b0_hw_irq_disable(struct aq_hw_s *self, u64 mask);
 int hw_atl_b0_hw_irq_read(struct aq_hw_s *self, u64 *mask);
 
-int hw_atl_b0_hw_packet_filter_set(struct aq_hw_s *self,
-				   unsigned int packet_filter);
-
 #endif /* HW_ATL_B0_H */
diff --git a/drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c b/drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c
index b6d16ea1e670..ddfec0fc9306 100644
--- a/drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c
+++ b/drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c
@@ -759,9 +759,43 @@ static int hw_atl2_hw_ring_tx_init(struct aq_hw_s *self,
 static int hw_atl2_hw_packet_filter_set(struct aq_hw_s *self,
 					unsigned int packet_filter)
 {
+	struct aq_nic_cfg_s *cfg = self->aq_nic_cfg;
+	struct hw_atl2_priv *priv = self->priv;
+	u32 base_location = priv->l2_filters_base_index + 1;
+	unsigned int num_l2_filters = min_t(unsigned int,
+					    HW_ATL2_MAC_MAX - base_location,
+					    priv->l2_filter_count - 1);
+	unsigned int i = 0U;
+	u32 vlan_promisc;
+	u32 l2_promisc;
+
 	hw_atl2_hw_new_rx_filter_promisc(self, IS_FILTER_ENABLED(IFF_PROMISC));
 
-	return hw_atl_b0_hw_packet_filter_set(self, packet_filter);
+	l2_promisc = IS_FILTER_ENABLED(IFF_PROMISC) ||
+		     !!(cfg->priv_flags & BIT(AQ_HW_LOOPBACK_DMA_NET));
+	vlan_promisc = l2_promisc || cfg->is_vlan_force_promisc;
+
+	hw_atl_rpfl2promiscuous_mode_en_set(self, l2_promisc);
+
+	hw_atl_rpf_vlan_prom_mode_en_set(self, vlan_promisc);
+
+	hw_atl_rpfl2multicast_flr_en_set(self,
+					 IS_FILTER_ENABLED(IFF_ALLMULTI) &&
+					 IS_FILTER_ENABLED(IFF_MULTICAST), 0);
+
+	hw_atl_rpfl2_accept_all_mc_packets_set(self,
+					       IS_FILTER_ENABLED(IFF_ALLMULTI) &&
+					       IS_FILTER_ENABLED(IFF_MULTICAST));
+
+	hw_atl_rpfl2broadcast_en_set(self, IS_FILTER_ENABLED(IFF_BROADCAST));
+
+	for (i = 0; i < num_l2_filters; ++i)
+		hw_atl_rpfl2_uc_flr_en_set(self,
+					   (cfg->is_mc_list_enabled &&
+					    (i < cfg->mc_list_count)) ?
+					   1U : 0U, base_location + i);
+
+	return aq_hw_err_from_flags(self);
 }
 
 #undef IS_FILTER_ENABLED

-- 
2.56.1

