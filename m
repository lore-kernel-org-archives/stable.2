Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506554;
	b=BMCOigs+GgwCX26sUNcbLWQ5An6UlHBRzb+/vff2otp1dLovxutlBkdHlYB1q/mycfXc
	 MeXEeHaQ2NihS66ag4zYArdWmro9F7a5xPtDJzaZ7Qo1i/CKJ9QaiWu2uUSR5JX4K8xoM
	 oWG3NNKwEa4SpBFL8N5c/3Ltq9eyBIpRH0hSVHXdfk5bcsPv5/pa8ZC6j4W5+EHKJ/WPA
	 03VVNib9XJlkJRPRGSSXmaEUch+YNpYsHevwUdiqqyxpYeYExHjyo3DwNOloiubYCebMP
	 aD44yG5BxP9Z7UeFAQqbbnQd5QC0EkvMXMANIrbRACHpvHlMpc92PSppYdCXesCbeKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506554;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=V/Gh1vtnhR6r5QbU+pX6OlErqZmnkKdtG793xb5MRf4=;
	b=M8nSfg4oaSy9hwruTSOsJ3aCPV9yU5jODSzueN4h2j7PbbPE/J4tPprHTPf8t7qsr2rA
	 Dn5wnl9WFLWE36tVMZ1bN0TTFitqGsr8zthwA9Z10IcIcyfX+94BDQgfkpA0U+FuOu2ry
	 NVvdsgGumijcWQCOPIEvLYA8mMPqPLlxQ3vjGx6EJhFQg7PTwvNGshBvCsoZ4R0af16pG
	 Ie4vDIVapEB4nS/VB7i03Kms4alS33s/12BLjS9u7iJTgX/cGs4fJCv3ZkLb6hVxG040q
	 S4OiSvcbzRClj45HlgiU8gFsPwLQjpIuN84/RqOw28Gk9ix9ga8sohbn0DnCO+iZ/Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jannau.net;
	spf=pass smtp.mailfrom=jannau.net;
	dkim=pass header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm3 header.b=ijbYiA5Z;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=VqHiwMgG;
	arc=none smtp.remote-ip=103.168.172.152
Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C49D6606A686
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:22:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C49D6606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jannau.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jannau.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm3 header.b=ijbYiA5Z;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=VqHiwMgG
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 3CF89140010C
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 06:22:33 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-09.internal (MEProxy); Thu, 17 Dec 2026 06:22:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jannau.net; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797506553;
	 x=1797592953; bh=V/Gh1vtnhR6r5QbU+pX6OlErqZmnkKdtG793xb5MRf4=; b=
	ijbYiA5ZC+0/mb64ewESACs1Hp6HeN8bNK4aKH/D2RPT9FzujlQ2tbuGegmfl52t
	UNOSmh4y23TtpJ6onh/6wOBlOAhDPkjLignAIdiviYMAiCaIzttWky9mMNWhLINW
	Y6ks4kbhluI0yBU7K7Njf2SoHLdKQx676ShQ1EjOrb2wLELOXtkDW064+OFWRj8d
	nfUwkKOjNZwahKhx1D+qDwVnnH3pms16AqBCTt0xt0Gn41FJLTN5vj/aJ87smKcn
	VVw02uxEbidDucEKfh+pENFHS26ZQmheHOjLTr3aZOHaFImacZa5DXyG+Y1jjM6h
	vnr1Y4d77Q8KLD+OnMdTrQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797506553; x=
	1797592953; bh=V/Gh1vtnhR6r5QbU+pX6OlErqZmnkKdtG793xb5MRf4=; b=V
	qHiwMgGUMwlV+pwRPhKk2bW8jDiRzjV4nF/a6X4wRSVNlSugAeIAyfctvz4/BO7N
	NTf1eVGJ25PmxDWUNeP+n4LWj3+4nOXlfwkjdSgiv4vLUWcTYeTQnKoZpZaRozI6
	6DtZq6Qqk7lT9idQP9HNJAM1MTQFQ/Mjddpm3JEZonnlz8pDbe1e3pKms3fHqfqU
	0fdjQMxjurDI3585aHsfurzo2PXajfij+PZjlZI6wkv1tJDABdgUbZReX9BpSqlL
	i4AI+X467x4OUJzYj802OB6AwgfhQl7cDvIMWyri/c2zYq4vsWnnLpBK6yzbwSAl
	065ORs0gNTE1EN/BLA9QQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=jannau.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797506553; d=jannau.net;
	mf=PGpAamFubmF1Lm5ldD4=; rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:LhknAdTrBGwZAW9lG5nN8htTorLmhsLuAZLHnk9Tje1jceK
	Xpj/w1Aak9fi7jBOWAV1NZZ/vzL2Uj2zdYMnRqvC52IJVUoFJaPW8lfeMbu8dJE6
	/Shk6tvLeiz5DQKGho+k8f3I/F30SjdZJJk0CrA+sVF7jqqQIwKRl/rdi7CErmxF
	FilelIZvIovGHH4J8HL2ayPoYg6VC/G+XVAmxYU8btCaUP1mtgfUQ60UcVwqhy0I
	I5C/Uy+7Sb5SPUkjcXvv2vqaA11cR2bRdbNKqR1dhqnsghEutivweOPSSuinq1D5
	M0yZvxQP3Fr8E5hQOf7fH6iWdbRe8Z6q55RX8lg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:qXq6+0TlEEPnJOwFGprD5KOi2SR6zANTEvEbYTHjfMw=:2L3JwPXh+pu0KWAQA5e6s7v3IKNzPjQRnt5SySt5R/Y=;
X-ME-Sender: <xms:-MUjaxmjygdkGwBa6GUYebbbinEowkwveFo_9KBcCJ4cWg3IPgbkBg>
    <xme:-MUjay1f3kH3aNtOPfsZEZqhYoRUo8w80PlfqlGCvhP-VjhpCJ3z9joJophURaErJ
    7ur8qK_dY37X31D_8k0aY8Hr0Mr8X70gn87i3C8ilJMGR4j09HtnN0U>
X-ME-Received: <xmr:-MUjayddbSx0LwFq5YlSHn7TzLS2BMLUgQg5gE8hf_YLLV_rTytZ3hgcvPIuS1JrXm1g8vombg4dMyZDnxcT51KZnZQ12qm3Puhh>
X-ME-Proxy-Cause: dmFkZTEatkRFYpZ/whWGfDeMys1tXqiWYzcyrTroztNn9uduVSZrE14aBp47VDaPpvotuK
    /o8yfQP1ZmGSV6EsEEDJh/57+Sf3a0L742NIct3hxPqnRi4IRnSwpQiuG/HyDZ1oRllTwh
    Qpq8y4aPwaQjI2/buHUzFg9cDnoU8mIi4KGjb8ufQIoBjOBYSYT5nffKNiCsQ0W6K3+m5n
    elsKf3s7oC0TDhi8SvHOUAoNMBDoCxDwK3kMfHBvDTXNDACx8O4YkhOzAsqHeAPVVusxl7
    /XQ9Nk1/qVk6j+9xL03AV38HvsgSU/lnx4tmBgFEj8G15AqO1yISsHbCukqwDRLihpKffe
    WKJDaeJ0ydkZ1Xa1Swt78Xp1pP9AIQWIcww6FMelhx/mCeimqy4P3Y79LwuH7AoBYLtBAX
    1BkqRSW2LuumPb++X2jnpic9l2lRPMPJaWCfzyJhDU7GvUv8d7ct6MTjc6gV45c2iPLzbs
    Gc4T7FmEbPxfrFJoBCpNlFA2rWGj1P8LZ5yRDkigeTC7b4AtSZeju35xUDvqvqVoOO9wST
    pRSb8BrjvMixE3jXttKdfUDKG8lmDAN9miSYpazmmwLUw5M+o1/Qb+isDC/qt+XdW4SbTK
    nLqWjcN1qQpHfyxnAk/B/EnYl40cpJs+7xoDB3aq3RjgSAzhFnmc7HbqkAhg
X-ME-Proxy: <xmx:-MUja0bEp6AnHFA-FPMnQpF6Dyzm2p7pfmREgzZaPEVy_SGfwKeZ4g>
    <xmx:-MUja_E3yE833vbgZ7fEA2VOT-gmpD2p1Qkx0rqSXSMH9ZeI_sAMjQ>
    <xmx:-MUja6ndJs33chSX_J56PeWCQxy4KQWyKYjfv4l_C9eAUQnt3KVEtg>
    <xmx:-MUja6d6zCFObhiMvz43_hV4DvjJhkr3cJRjSuutVB-q_b6wBDlyPA>
    <xmx:-cUja4gWNJR9DMG93uUwj5qn5ouHyLH4xKrMksWXFqPItNz_7aDaur5H>
Feedback-ID: i47b949f6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 06:22:32 -0500 (EST)
From: Janne Grunau <j@jannau.net>
Date: Thu, 17 Dec 2026 12:22:23 +0100
Subject: [PATCH v6 2/3] net: atlantic: AQC113: Limit multicast filters to
 available slots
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
Message-Id: <20261217-net-atlantic-aq113-apple-l2-filter-slots-v6-2-5bbdd0c695f1@jannau.net>
References: <20261217-net-atlantic-aq113-apple-l2-filter-slots-v6-0-5bbdd0c695f1@jannau.net>
In-Reply-To: <20261217-net-atlantic-aq113-apple-l2-filter-slots-v6-0-5bbdd0c695f1@jannau.net>
To: Sukhdeep Singh <sukhdeeps@marvell.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Janne Grunau <j@jannau.net>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5701; i=j@jannau.net;
 s=yk2025; h=from:subject:message-id;
 bh=2L3JwPXh+pu0KWAQA5e6s7v3IKNzPjQRnt5SySt5R/Y=;
 b=owGbwMvMwCW2UNrmdq9+ahrjabUkhmzlo5/25pf/41KvC5B8tuGZruCFbh2FKY0dPK0Jd2w/y
 AcFOB3uKGVhEONikBVTZEnSftnBsLpGMab2QRjMHFYmkCEMXJwCMJFPaxgZ/qh9sys7eFks6cDl
 wMiHxs+Zn4aGPS39vn6mgnfAlon+uYwMtxbuYslaZfxxleKcqEOLDFwL2J+d3WjFxjK342L7xVg
 xRgA=
X-Developer-Key: i=j@jannau.net; a=openpgp;
 fpr=8B336A6BE4E5695E89B8532B81E806F586338419

Since commit 6c1ca112a6e4 ("net: atlantic: fix AQC113 HW init: ART,
L2 filter slot, MAC address") hw_atl2_hw_multicast_list_set() uses L2
filter slots based on the firmware-assigned L2 filter base index.
On Apple silicon systems with AQC113 the firmware returns
`l2_filters_base_index = 9` and `l2_filter_count = 29` which is
less than AQ_HW_MULTICAST_ADDRESS_MAX (32).
Add multicast_address_max to struct aq_hw_s and initialize it in
aq_hw_ops.hw_reset(). hw_atl_a0 and hw_atl_b0 set it to
AQ_HW_MULTICAST_ADDRESS_MAX and hw_atl2 derives it from the number of
available L2 filter slots limited to the same
AQ_HW_MULTICAST_ADDRESS_MAX.
If the number of unicast and/or multicast addresses exceeds the
available L2 filter slots the packet filter is configured to IFF_PROMISC
and/or IFF_ALLMULTI.
Update count check in hw_atl2_hw_multicast_list_set() to
l2_filter_count as well.

Fixes: 6c1ca112a6e4 ("net: atlantic: fix AQC113 HW init: ART, L2 filter slot, MAC address")
Cc: stable@vger.kernel.org
Signed-off-by: Janne Grunau <j@jannau.net>
---
 drivers/net/ethernet/aquantia/atlantic/aq_hw.h            | 1 +
 drivers/net/ethernet/aquantia/atlantic/aq_nic.c           | 7 ++++---
 drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_a0.c | 1 +
 drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c | 1 +
 drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c  | 4 +++-
 5 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/aquantia/atlantic/aq_hw.h b/drivers/net/ethernet/aquantia/atlantic/aq_hw.h
index 338c956ad1f7..2b1b659bd417 100644
--- a/drivers/net/ethernet/aquantia/atlantic/aq_hw.h
+++ b/drivers/net/ethernet/aquantia/atlantic/aq_hw.h
@@ -215,6 +215,7 @@ struct aq_hw_s {
 	struct hw_atl_utils_fw_rpc rpc;
 	s64 ptp_clk_offset;
 	s8 clk_select;
+	u8 multicast_address_max;
 	u16 phy_id;
 	void *priv;
 };
diff --git a/drivers/net/ethernet/aquantia/atlantic/aq_nic.c b/drivers/net/ethernet/aquantia/atlantic/aq_nic.c
index 42e0fe9248f2..94f289c906d3 100644
--- a/drivers/net/ethernet/aquantia/atlantic/aq_nic.c
+++ b/drivers/net/ethernet/aquantia/atlantic/aq_nic.c
@@ -972,6 +972,7 @@ int aq_nic_set_packet_filter(struct aq_nic_s *self, unsigned int flags)
 
 int aq_nic_set_multicast_list(struct aq_nic_s *self, struct net_device *ndev)
 {
+	unsigned int mc_address_max = self->aq_hw->multicast_address_max;
 	const struct aq_hw_ops *hw_ops = self->aq_hw_ops;
 	struct aq_nic_cfg_s *cfg = &self->aq_nic_cfg;
 	unsigned int packet_filter = ndev->flags;
@@ -980,7 +981,7 @@ int aq_nic_set_multicast_list(struct aq_nic_s *self, struct net_device *ndev)
 	int err = 0;
 
 	self->mc_list.count = 0;
-	if (netdev_uc_count(ndev) > AQ_HW_MULTICAST_ADDRESS_MAX) {
+	if (netdev_uc_count(ndev) > mc_address_max) {
 		packet_filter |= IFF_PROMISC;
 	} else {
 		netdev_for_each_uc_addr(ha, ndev) {
@@ -990,7 +991,7 @@ int aq_nic_set_multicast_list(struct aq_nic_s *self, struct net_device *ndev)
 
 	cfg->is_mc_list_enabled = !!(packet_filter & IFF_MULTICAST);
 	if (cfg->is_mc_list_enabled) {
-		if (i + netdev_mc_count(ndev) > AQ_HW_MULTICAST_ADDRESS_MAX) {
+		if (i + netdev_mc_count(ndev) > mc_address_max) {
 			packet_filter |= IFF_ALLMULTI;
 		} else {
 			netdev_for_each_mc_addr(ha, ndev) {
@@ -1000,7 +1001,7 @@ int aq_nic_set_multicast_list(struct aq_nic_s *self, struct net_device *ndev)
 		}
 	}
 
-	if (i > 0 && i <= AQ_HW_MULTICAST_ADDRESS_MAX) {
+	if (i > 0 && i <= mc_address_max) {
 		self->mc_list.count = i;
 		err = hw_ops->hw_multicast_list_set(self->aq_hw,
 						    self->mc_list.ar,
diff --git a/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_a0.c b/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_a0.c
index 8de2cdd09213..b1370d73ae31 100644
--- a/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_a0.c
+++ b/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_a0.c
@@ -113,6 +113,7 @@ static int hw_atl_a0_hw_reset(struct aq_hw_s *self)
 	if (err < 0)
 		goto err_exit;
 
+	self->multicast_address_max = AQ_HW_MULTICAST_ADDRESS_MAX;
 	self->aq_fw_ops->set_state(self, MPI_RESET);
 
 	err = aq_hw_err_from_flags(self);
diff --git a/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c b/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c
index 6c25ad264b19..3d47fc4d928f 100644
--- a/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c
+++ b/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c
@@ -120,6 +120,7 @@ static int hw_atl_b0_hw_reset(struct aq_hw_s *self)
 	if (err)
 		return err;
 
+	self->multicast_address_max = AQ_HW_MULTICAST_ADDRESS_MAX;
 	self->aq_fw_ops->set_state(self, MPI_RESET);
 
 	err = aq_hw_err_from_flags(self);
diff --git a/drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c b/drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c
index 25dd7150aaaf..16cac2be0a67 100644
--- a/drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c
+++ b/drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c
@@ -162,6 +162,8 @@ static int hw_atl2_hw_reset(struct aq_hw_s *self)
 				   aq_utils_obj_test(&self->flags, AQ_HW_PTP_AVAILABLE) ?
 				   1 : 0);
 
+	self->multicast_address_max = min(priv->l2_filter_count - 1,
+					  AQ_HW_MULTICAST_ADDRESS_MAX);
 	self->aq_fw_ops->set_state(self, MPI_RESET);
 
 	err = aq_hw_err_from_flags(self);
@@ -777,7 +779,7 @@ static int hw_atl2_hw_multicast_list_set(struct aq_hw_s *self,
 	struct aq_nic_cfg_s *cfg = self->aq_nic_cfg;
 	int err = 0;
 
-	if (count > (HW_ATL2_MAC_MAX - HW_ATL2_MAC_MIN)) {
+	if (count > (priv->l2_filter_count - 1)) {
 		err = -EBADRQC;
 		goto err_exit;
 	}

-- 
2.56.1

