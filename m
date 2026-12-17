Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506556;
	b=nm+75mrrglJE+GXTzAY1L1cVJxtvx32IgzsxtdD4pNDW3SpdbVrd55i5oxe80xD3LWTJ
	 lOz/qfcLT85JTwjBGdt9mPLMYpmN7ZEESfsuAZu/GWpAcw5avdgudLVvEIVA96XTJw4Kw
	 08bw4kSKwrWEbeBfP7z+h/F7zkdUjUS26G+PAJO4swfSvi8PAw0Grk7hJJ8hJDX2TYEhZ
	 /Z6dZm92jwldBq8shwe09A44KSTCupmwSCB6O4Mn+ZSfvfEcgjMmLQDxAKn6xrIyx0hZx
	 zCTbP3F/mllRYgAKdqa8Fd9sr8XM3y+2TXpJ1mJOoXlJZM4UmpB5Et4TZW4D4he2Guw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506556;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mAH+Yeqvx4x//S0i48L2MYeQNGhcPrvkFosWAkuztYQ=;
	b=nuAaQcDDU1eX6dR2CKjtqMT2pibMMuEPSZ0sJJuMPVcIjE2gjcVOI+YBxT5OxEfbKTQm
	 pkXx8VUCMCsShDdRf4xFB/d89FfJpcVsOvYh8toLw8A119eOF4ykzhYPsoHdEBKZdarHu
	 e3ct/qqVoU2zMxnjb6zFPR8A/4AaK/cuQsZU2E+s6JGlNLdaoFkMS5QKsfIxsZreEfFta
	 RZ4PpPbd1YSLL5WBQhvk9vKpb7cFjvE/+g+Tx4h2amwf6LPJOvIoGGWAlbrZ0mHlZE8PP
	 qjcsEIWeWFEqR36ZE88yvkxgD7o+5A/xyDzm1JwNmMk74zr1vHkxDMlnne17Oj8TkTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jannau.net;
	spf=pass smtp.mailfrom=jannau.net;
	dkim=pass header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm3 header.b="BR2liO/Q";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=S9Jpavma;
	arc=none smtp.remote-ip=103.168.172.152
Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF660606A338
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF660606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jannau.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jannau.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm3 header.b=BR2liO/Q;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=S9Jpavma
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 1C8321400109
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 06:22:35 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Thu, 17 Dec 2026 06:22:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jannau.net; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797506555;
	 x=1797592955; bh=mAH+Yeqvx4x//S0i48L2MYeQNGhcPrvkFosWAkuztYQ=; b=
	BR2liO/Q9KtAgnoKUMzyT1uN0uETit3yPIBfONul9YjDvCKm2Z2UfF7u+mVAtQrK
	yLh+rxH9CA6J3njtp/3PmzM/xksetzOd/Pt+9EVqlmSYfK9R5NGZ46YFO54KMt+4
	Zf/kXY4/nGDiiAS56tFIRU6kjqPYdH6lGP6GlkMKZ80VR/oddDBkR/s9QJow60hf
	QdQfxPdIX3FKWXrdSMi/em+DNp5ZSDtWwQknm2/wVjP5hey4uQ83Gm/sVgU5+xp8
	Amoj0qmpmekKzSs2QrxNsGh6qg0umuB4O6IF4G9M+lFaYzK6UGocUWPuskpw19xU
	CuvAeAJsamDUywBJSHq/3A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797506555; x=
	1797592955; bh=mAH+Yeqvx4x//S0i48L2MYeQNGhcPrvkFosWAkuztYQ=; b=S
	9JpavmaYWRYyB+6FiW1ayUJ94LvnwZwaPwBPzNHKsATMZK1aVl6ao0D87m1j6sPx
	3CYPV1VDzGX3zcKfWCuanp/or5J0gA5x+41UdAWxKyG6WVREixWBu5BHyCR5hBPO
	b3ra8eGPdUvHDXbC7dCSTZj4ogNlDnycAlMAGLKYELEIzz5tLtfypr6VbX3CagC4
	fkU1ehZ4gbr57tt7LkY8Z0IcddZG5XC08VEx+xFfG1JnSY6X75S2/Sja5gzB9q5S
	loVuMwgLUM8xoVVe6UfiaZJZYLSLoIM5MGWPfhnumzpQnZtWjlc3EY8kfZ7oEvSO
	HvAZgRQTfYXWOc6MPLzXg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=jannau.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797506555; d=jannau.net;
	mf=PGpAamFubmF1Lm5ldD4=; rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:VNFYdwkmMi/vXEkmO+cIoQWwConRuKgh66z72aOB8g2Q2jQ
	saTElwabAICTETVYmhm2Ovw3XJ4H1Jsv/IWlS+aVOl0Oxx3AzrHQ77Xd+9XDN8oa
	1mFjAnoCDUarkp22QM3mdNC+koj5PpedVRhGhCD1E7oexsUIQsa9YRNqLHDL6bNI
	UZpbULqKG5ruro9LGY0FNSrJXPcQkPFAtZ1xkShMs2FDicF8fn1jUlgr4YoI7lyu
	g+iBiDt398Fv183mqWrNRv/JTmuia3S8fcicNYAYV27TZTyXrX75baumPqGwsxM5
	lmRkv3HsLFa9ljknGPPl6Xa2NAOrZG7ej1hqrxQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:JX09AffMy2Z9W00kpDdLtDqHQ8N1iJ9JL7VZkjSzkJQ=:cAQVA8hmYzLUAtV0VVG25Dn2JskjN2ivIYS5eY8qvbA=;
X-ME-Sender: <xms:-sUja8WD3jcElX8p0esn9bgrsarhj_XHzyb0p_hZDkGNTfNvMfg75Q>
    <xme:-sUja2mQv9z_KU4GH_P_2Lf65UjmSPyR8A4RqSee78EuYlQiEr-035Jov0AsA1TTl
    NYteBHr_QnPXftfeEF6AxLxvqMyQK7cQ86bPrBRq4tUL8qt86mqNzA>
X-ME-Received: <xmr:-sUja7M729uWTGDvh9I3xLiDDpecWUgJdnyqWmuf9BHKvNi2hIeTAVfQE7BI5k76W7fKKO6vXDiorMOHJu4nqeSqEqBpBuxBcv21>
X-ME-Proxy-Cause: dmFkZTEatkRFYpZ/whWGfDeMys1tXqiWYzcyrTroztNn9uduVSZrE14aBp47VDaPpvotuK
    /o8yfQP1ZmGSV6EsEEDJh/57+Sf3a0L742NIct3hxPqnRi4IRnSwpQiuG/HyDZ1oRllTwh
    Qpq8y4aPwaQjI2/buHUzFg9cDnoU8mIi4KGjb8ufQIoBjOBYSYT5nffKNiCsQ0W6K3+m5n
    elsKf3s7oC0TDhi8SvHOUAoNMBDoCxDwK3kMfHBvDTXNDACx8O4YkhOzAsqHeAPVVusxl7
    /XQ9Nk1/qVk6j+9xL03AV38HvsgSU/lnx4tmBgFEj8G15AqO1yISsHbCukqwDRLihpKfhr
    oKZEHAOZOoeGHjuNFWZ5LOx6ylkcrxQgAJdEK/ThhByR6AoUYCDZ7m9Z3btbhA3ZnAZ8dV
    ctmTjvdu3bkKfXCqf8CNPikNmMonhxk0T5eerUe4BhZOoqNhFBDdCFlS1oRjhjMVhv7N6Y
    XCmrm0Ds3MWpoUmOhjPMB/PJhr6yynRgXjUtwGpH0OdFUNj+Jg/cRfvrrWMduwHlylt+Ak
    0GMCAPci4NRCYDZV6wnt4Nn07aEeKeh8YvVY//4Ob/5/BL9JMTrIo/yDrau0SX6flZz3BS
    wmaMX+tZjm+DFxgdJweH5PLQbd3K1NgByT/ZadwUneG6C1mnv3Xjh4wjUGsQ
X-ME-Proxy: <xmx:-8Uja-JNcZkBv8FIZdEBeZ2bYdJPZSoc6V5coZFgqNm07W0Cp2ql5w>
    <xmx:-8Uja133CXMuv0OYZs3c44QDiejpGm5xKkoqAhEVNZef3PFsTdndFw>
    <xmx:-8Uja6VmsAFrNoAmqvWAC52xcptELvRC6Vly1i3cUbO5NDWBE4-gaQ>
    <xmx:-8Uja_M1vuEvayNBXygwXNspTc3fXFHaV4PmLDh1eS7R8QXzzsXFog>
    <xmx:-8Uja_R6ptzyb4SffHp0zjWB3wq5f_LzVs9H1SvBl0gs3NkLj6J3trZX>
Feedback-ID: i47b949f6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 06:22:34 -0500 (EST)
From: Janne Grunau <j@jannau.net>
Date: Thu, 17 Dec 2026 12:22:24 +0100
Subject: [PATCH v6 3/3] net: atlantic: AQC113: Fix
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
Message-Id: <20261217-net-atlantic-aq113-apple-l2-filter-slots-v6-3-5bbdd0c695f1@jannau.net>
References: <20261217-net-atlantic-aq113-apple-l2-filter-slots-v6-0-5bbdd0c695f1@jannau.net>
In-Reply-To: <20261217-net-atlantic-aq113-apple-l2-filter-slots-v6-0-5bbdd0c695f1@jannau.net>
To: Sukhdeep Singh <sukhdeeps@marvell.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Janne Grunau <j@jannau.net>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4965; i=j@jannau.net;
 s=yk2025; h=from:subject:message-id;
 bh=cAQVA8hmYzLUAtV0VVG25Dn2JskjN2ivIYS5eY8qvbA=;
 b=owGbwMvMwCW2UNrmdq9+ahrjabUkhmzlo58OHL++5crvgonTQyImL/x+vMtWQca+tmKmVPvCl
 fcuZ2jM7ChlYRDjYpAVU2RJ0n7ZwbC6RjGm9kEYzBxWJpAhDFycAjCRLkuGv1IxeZP7fsqFXFj1
 OfNq4j+e8KXfCrrVUnx3V8dYREyTmsHI8O3pQk+9v5HHV/a8XulzeOHMdhfj8mP3EyMf3jojJrH
 nEBsA
X-Developer-Key: i=j@jannau.net; a=openpgp;
 fpr=8B336A6BE4E5695E89B8532B81E806F586338419

hw_atl2_hw_packet_filter_set() wraps hw_atl_b0_hw_packet_filter_set()
which has no concept of `l2_filters_base_index` and enables/disables
filters from `HW_ATL_B0_MAC_MIN` (1) to `HW_ATL_B0_MAC_MAX` (33). After
commit 6c1ca112a6e4 ("net: atlantic: fix AQC113 HW init: ART, L2 filter
slot, MAC address") this may result in disabling filters set in
hw_atl2.c including the l2 filter for the MAC address.
When `l2_filters_base_index` is much larger than 0 (like 9 on AQC113s
used in Apple silicon Macs) this results in all network traffic filtered
out.

Factor the multicast filter and promiscuous mode config out of
hw_atl_b0_hw_packet_filter_set() and call it from both atl_b0 and atl2
hw_packet_filter_set ops. hw_atl2_hw_packet_filter_set() handles the
non-zero and limited number of L2 filters complexity on its own.

Fixes: 6c1ca112a6e4 ("net: atlantic: fix AQC113 HW init: ART, L2 filter slot, MAC address")
Cc: stable@vger.kernel.org
Signed-off-by: Janne Grunau <j@jannau.net>
---
 .../ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c    | 17 ++++++++++++-----
 .../ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.h    |  4 ++--
 .../net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c | 20 +++++++++++++++++++-
 3 files changed, 33 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c b/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c
index 3d47fc4d928f..6729502004f3 100644
--- a/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c
+++ b/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c
@@ -1039,11 +1039,10 @@ int hw_atl_b0_hw_irq_read(struct aq_hw_s *self, u64 *mask)
 
 #define IS_FILTER_ENABLED(_F_) ((packet_filter & (_F_)) ? 1U : 0U)
 
-int hw_atl_b0_hw_packet_filter_set(struct aq_hw_s *self,
-				   unsigned int packet_filter)
+void hw_atl_b0_hw_packet_filter_set_mc(struct aq_hw_s *self,
+				       unsigned int packet_filter)
 {
 	struct aq_nic_cfg_s *cfg = self->aq_nic_cfg;
-	unsigned int i = 0U;
 	u32 vlan_promisc;
 	u32 l2_promisc;
 
@@ -1064,7 +1063,17 @@ int hw_atl_b0_hw_packet_filter_set(struct aq_hw_s *self,
 					      IS_FILTER_ENABLED(IFF_MULTICAST));
 
 	hw_atl_rpfl2broadcast_en_set(self, IS_FILTER_ENABLED(IFF_BROADCAST));
+}
 
+#undef IS_FILTER_ENABLED
+
+static int hw_atl_b0_hw_packet_filter_set(struct aq_hw_s *self,
+					  unsigned int packet_filter)
+{
+	struct aq_nic_cfg_s *cfg = self->aq_nic_cfg;
+	unsigned int i;
+
+	hw_atl_b0_hw_packet_filter_set_mc(self, packet_filter);
 
 	for (i = HW_ATL_B0_MAC_MIN; i < HW_ATL_B0_MAC_MAX; ++i)
 		hw_atl_rpfl2_uc_flr_en_set(self,
@@ -1075,8 +1084,6 @@ int hw_atl_b0_hw_packet_filter_set(struct aq_hw_s *self,
 	return aq_hw_err_from_flags(self);
 }
 
-#undef IS_FILTER_ENABLED
-
 static int hw_atl_b0_hw_multicast_list_set(struct aq_hw_s *self,
 					   u8 ar_mac
 					   [AQ_HW_MULTICAST_ADDRESS_MAX]
diff --git a/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.h b/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.h
index 5298846dd9f7..ef53c4026ba4 100644
--- a/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.h
+++ b/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.h
@@ -69,7 +69,7 @@ int hw_atl_b0_hw_irq_enable(struct aq_hw_s *self, u64 mask);
 int hw_atl_b0_hw_irq_disable(struct aq_hw_s *self, u64 mask);
 int hw_atl_b0_hw_irq_read(struct aq_hw_s *self, u64 *mask);
 
-int hw_atl_b0_hw_packet_filter_set(struct aq_hw_s *self,
-				   unsigned int packet_filter);
+void hw_atl_b0_hw_packet_filter_set_mc(struct aq_hw_s *self,
+				       unsigned int packet_filter);
 
 #endif /* HW_ATL_B0_H */
diff --git a/drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c b/drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c
index 16cac2be0a67..836e036116fb 100644
--- a/drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c
+++ b/drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c
@@ -761,9 +761,27 @@ static int hw_atl2_hw_ring_tx_init(struct aq_hw_s *self,
 static int hw_atl2_hw_packet_filter_set(struct aq_hw_s *self,
 					unsigned int packet_filter)
 {
+	struct aq_nic_cfg_s *cfg = self->aq_nic_cfg;
+	struct hw_atl2_priv *priv = self->priv;
+	unsigned int num_l2_filters, i;
+	u32 base_location;
+
 	hw_atl2_hw_new_rx_filter_promisc(self, IS_FILTER_ENABLED(IFF_PROMISC));
 
-	return hw_atl_b0_hw_packet_filter_set(self, packet_filter);
+	hw_atl_b0_hw_packet_filter_set_mc(self, packet_filter);
+
+	base_location = priv->l2_filters_base_index + 1;
+	num_l2_filters = min_t(unsigned int,
+			       HW_ATL2_MAC_MAX - base_location,
+			       priv->l2_filter_count - 1);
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

