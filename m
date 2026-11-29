Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795973584;
	b=ebLO6fKpCY4b2yWqxNzRMtQvFziHD2vigIZ1H1nuCql0Brfp3PC2NxwBxsfZufjzYrnH
	 WYN9nDGDDEKO38Qzjnm4j03j8vGfyb8ki8B6+vH4QDWvtrUiLbTiMrVrrpXOtlLXJc6Rq
	 pTJa88XVFfJpYFg3jSDyE0kTer3QX/JlQNlKzywpF5j6WZ3u+Uxexl7e1q37QiKKdM0Ui
	 l2xAAUh5DvEdl5IPYcD5CFW3iGMog5w8BXmG9mwSbHGsWEs0tGxVeDXz3MSTsvWbAZkzT
	 dBAFY05L3mF0AzRa2N2MFdYH+1xwcFHPIGDD9WAk4T/lzrbPJhKFiMeBHf2ihrGrsQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795973584;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=P86eJuMSPhGPrWoeVjBkplqTaHvHZCEl+aYjIBQUMnI=;
	b=vu/9pH3fRJEZ9HXMvKUmuj8LKhS5jszFQ5fw+ba/eqWUrnae3bZxhXdgXddhehvrcjTb
	 OEjl+p/JcoAd++wzgbwxVBuUcA/TFuDi0wWB3aSLJm5gvnSK/aWRRg7AgEAiOtGT9Qvod
	 WirdYx5HACXjKshZ3NdmnDjRGDMjiGXQ7FU9uR1kmFC9X4V5t/cDEyk0iYVWxJPJGo9Xt
	 MPo+22qZcJ1j43vp8qGUr2FgY0pUZ3Vbso37mbPXmpmNYL7z6LsS9raOFJfSNEuFfM3Eq
	 Mh75LkXGn26xeboGvXWz8/QQC+i0R/rXYmQyrlNUs37Yi44eq/xYogjzshGiDmeJs4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jannau.net;
	spf=pass smtp.mailfrom=jannau.net;
	dkim=pass header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=K5gFmC++;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=R90IxQMT;
	arc=none smtp.remote-ip=202.12.124.145
Received: from fout-b2-smtp.messagingengine.com (fout-b2-smtp.messagingengine.com [202.12.124.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE72B606A325
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 17:33:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE72B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jannau.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jannau.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=K5gFmC++;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=R90IxQMT
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id 0E3651D00365
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 12:33:03 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Sun, 29 Nov 2026 12:33:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jannau.net; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1795973581;
	 x=1796059981; bh=P86eJuMSPhGPrWoeVjBkplqTaHvHZCEl+aYjIBQUMnI=; b=
	K5gFmC++z0vEy8cl6lImygrYx2bv24/9NFpIEUym6QE1arB6WbbY+QgrYiZqCdap
	MvJPuQKyo+YxZ3B2+C2mF/K/szkDd2ZZ1se1oPscmlHI2Ae9N4206f3Se2LUltwk
	x5oG1L7pCcSx2MSWwWOJ8/qR+2N0f9fo3+b8UBfs4/z/KYCfZIZgdWln8nhTgSd7
	UtcyGa4CVxnbGwwwFBfTGaRbKHnGQVyNE869cGA+nsrDQDHcNQJEGdowT0VvIRdK
	NvJ2PFR2Aki4clyMRTZKLr1kYX3XmpBVORI1vLUx1mr219QRbnRwh6OoUVjRMmZ3
	FJABdgdhVlFl0wfMXHP9og==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1795973581; x=
	1796059981; bh=P86eJuMSPhGPrWoeVjBkplqTaHvHZCEl+aYjIBQUMnI=; b=R
	90IxQMTt9AQ17lGdxPRo1jPGNTUACOFG3fOeHwiiWJ6i/pSZ2C5ZpnoXnm9Z4K+z
	TAKSUZKhhxudIZLvRTEMa8003Vtd63rZNaqIUXM9d4HFWDFJR2a0B4ckSEhAX0kr
	tkGtUYE0Oqr7104Jqfdv/K/g6wZTDQDDPh8gY6dhWee/v9HLtMzzqyQhRMrSngSU
	JXFOplPKzKqaB781kQBgTNc9oCN365GvK39x7HT40a7yWbSHCLEkmQxggbdhDvsi
	raNwOftJ44JvI11ARRr+K5VR6OM84M4ueDy/F3dOcY6ExqOovd0J/bognZTihswa
	IyFFR2BVguAVKmuPZENuw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=jannau.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1795973581; d=jannau.net;
	mf=PGpAamFubmF1Lm5ldD4=; rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:vXIb7Lg81wv62Hp9TJkcLH1L3JCF890lsfBLSMWb+hBWhm5
	F9VF0SpXXGNfFN7E437U9mNl+TenkafUqouiMbC+AghCnl57VLWTrkojmHKvqaIl
	2LoALUSSphPBbkOZuRf1oDKccjQkbAdMLIkUxBVmAE9w/wGE+ywjZcl3GjrT/Bu1
	MvTO6peUSEBODRIQbJpasmShUxws+DGRVdbJFhst+AHyfK63xchY+3qLGuKUkQKi
	8n1MKqzG0Cq07s4DNzqmeoYmx8CT4vP6U7W5jklj0YEo+tBB1FlYZkd3XkZmzCUt
	M9trVPaOTUj2sc//0ztid5gL4iEOOhcZLHhvHIA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:KqZ77l9DKNaFrMDMeY+K6wChHyxHIp++JnRNvdmV+MI=:uijJRyXN4Yxi0PE1cUuJcA6jfx0b2qb9NPekBjyJYkQ=;
X-ME-Sender: <xms:zWEMa-qH2ZsUlWD6iXHYLdVlZ2_BW62I3hTb1s03S6p3Z5MNgAreyg>
    <xme:zWEMayqSddwyWL9n0i7_eQO15gcyh_VsHkdZhVQj1WZaLufPYGibAw97KqMNylCZf
    5Nf-jV0FP1-r4CufXI_exf4zv1-Vwd7vnVZxtmiy-IAMlxbBUqeyCQ>
X-ME-Received: <xmr:zWEMa-Bg2T0nbm6UW8oH0SkIvoeA4xZc1w2HzwjHm7nGLdIh0K56xRhkfxixLkFGqs1f4pAopE8K4tXWnYgHOjl_q8rto60V3yYf1g>
X-ME-Proxy-Cause: dmFkZTFQbORf59bO7VqlMjTjx9zIGzr9HPoBlRQTwUBLctL2ouEzB9iQBc2ahpqgI0Yskz
    vtypaogV66ZexqZbpRYA1zCVcMjYBrkAYTMeSAzV3AYtVZLqUC9eXMyHpDVADU8dw0xHVx
    Cnc9u1GHXCe4uc3cKLEqTKjJ39UUIl6X1+eyoMNJ9fTOcoHYGX87sPi+oetcGCHQ6C4Kis
    onCn/+P1IkL8WwEnADcIpe9CPxpHprilLjRokX6JjYAbkay2E1dVrUcZif6e7s8x967Fy3
    bdMkwJKFTbIX52DBaOwYc0ur0S72SZergwvhQiBYaO7tyQXhwIGBS/OJCGStkIHB2IIoHZ
    oxZtUi5BO42LcH5d0H4ApeVFq1hstF9MhqJlIourJdblugh0PaEtWoJBXtzpbCNSc7QF5L
    gJ2kVLk3xAeiylfCANfWuA7kdyV3d1jQoCaZe0xqEXzScI5L8mDRIGgGR++4bLclDKrCsy
    AX0NC8NBwZ4c2EQIiiO12dVmJOkVPnJKT4pP3hYAPGq8cn7VZj6/OO0aRZPYUMFtL2FVMD
    zzhukTM3c2Gyh/+aK0cVU+vX6P9zExJSrWqo6O3b3mFtq0rN5+bh8mf1wSxstNmUf6KB2W
    ZmIi7YUHpL4P37B1ZSPwZer69/JTUVUIm7yKm/HakApplmuQgQ90q2AyO63Q
X-ME-Proxy: <xmx:zWEMawuQifNmo3gDbhGCKwQl6KQQYDcpreOe1LY-PyexpQxBAfhptA>
    <xmx:zWEMa9L4miZWli2YK04ytzcsPk76RDa9A5B2oSmL82iPWJHVEEnS4Q>
    <xmx:zWEMa3YjmYtZ3vfApNBw5JUS9BM0jGnEnJm1hZbyos1G4BHLJgfMeA>
    <xmx:zWEMa_BgJgJTB_uFMY1kqE_rsT7RSgwtU8le7cL8t1NtmobZ0GRdkQ>
    <xmx:zWEMayn_rB_HQgc8s_OcPpRhwh3aRGGHWh_HX1I0BoJKo-3UPA4I8xAm>
Feedback-ID: i47b949f6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 29 Nov 2026 12:33:00 -0500 (EST)
From: Janne Grunau <j@jannau.net>
Date: Sun, 29 Nov 2026 18:32:48 +0100
Subject: [PATCH v4 2/3] net: atlantic: AQC113: Limit multicast filters to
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
Message-Id: <20261129-net-atlantic-aq113-apple-l2-filter-slots-v4-2-a3dcbe04967d@jannau.net>
References: <20261129-net-atlantic-aq113-apple-l2-filter-slots-v4-0-a3dcbe04967d@jannau.net>
In-Reply-To: <20261129-net-atlantic-aq113-apple-l2-filter-slots-v4-0-a3dcbe04967d@jannau.net>
To: Sukhdeep Singh <sukhdeeps@marvell.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Janne Grunau <j@jannau.net>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=6889; i=j@jannau.net;
 s=yk2025; h=from:subject:message-id;
 bh=uijJRyXN4Yxi0PE1cUuJcA6jfx0b2qb9NPekBjyJYkQ=;
 b=owGbwMvMwCW2UNrmdq9+ahrjabUkhmyexMOFH4T8g++IuGpf/p93502+1r5gFc3P5413V24oi
 xd/EXO7o5SFQYyLQVZMkSVJ+2UHw+oaxZjaB2Ewc1iZQIYwcHEKwEQWZzL80z80c2vKNp+O4rVB
 bw4VCtxq+fno1Okrma83C59fwDx3ojIjw7GuKXHVa97cOLVm8SOfuYdsrE9vYc+//3THuq4VK0/
 ZbeQHAA==
X-Developer-Key: i=j@jannau.net; a=openpgp;
 fpr=8B336A6BE4E5695E89B8532B81E806F586338419

Since commit 6c1ca112a6e4 ("net: atlantic: fix AQC113 HW init: ART,
L2 filter slot, MAC address") hw_atl2_hw_multicast_list_set() uses L2
filter slots based on the firmware-assigned L2 filter base index.
On Apple silicon systems with AQC113 the firmware returns
`l2_filters_base_index = 9` and `l2_filter_count = 29` which is
less than AQ_HW_MULTICAST_ADDRESS_MAX (32).
Add a new `struct aq_hw_ops` function pointer
hw_get_multicast_address_max to query the number of available L2 filter
slots. hw_atl_a0 and hw_atl_b0 will return AQ_HW_MULTICAST_ADDRESS_MAX
and hw_atl2 may return a smaller value based on l2_filter_count..
aq_nic_set_multicast_list() uses the number of available L2 filter slots
to configure the packet filter to IFF_PROMISC and/or IFF_ALLMULTI based
on the number of unicast and multicast addresses.

Fixes: 6c1ca112a6e4 ("net: atlantic: fix AQC113 HW init: ART, L2 filter slot, MAC address")
Cc: stable@vger.kernel.org
Signed-off-by: Janne Grunau <j@jannau.net>
---
 drivers/net/ethernet/aquantia/atlantic/aq_hw.h            |  2 ++
 drivers/net/ethernet/aquantia/atlantic/aq_nic.c           |  9 ++++++---
 drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_a0.c |  7 +++++++
 drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c |  7 +++++++
 drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c  | 11 ++++++++++-
 5 files changed, 32 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/aquantia/atlantic/aq_hw.h b/drivers/net/ethernet/aquantia/atlantic/aq_hw.h
index 338c956ad1f7..98b37d025e67 100644
--- a/drivers/net/ethernet/aquantia/atlantic/aq_hw.h
+++ b/drivers/net/ethernet/aquantia/atlantic/aq_hw.h
@@ -374,6 +374,8 @@ struct aq_hw_ops {
 
 	int (*hw_read_module_eeprom)(struct aq_hw_s *self, u8 dev_addr,
 				     u8 reg_start_addr, int len, u8 *data);
+
+	unsigned int (*hw_get_multicast_address_max)(struct aq_hw_s *self);
 };
 
 struct aq_fw_ops {
diff --git a/drivers/net/ethernet/aquantia/atlantic/aq_nic.c b/drivers/net/ethernet/aquantia/atlantic/aq_nic.c
index 42e0fe9248f2..8ef54be36037 100644
--- a/drivers/net/ethernet/aquantia/atlantic/aq_nic.c
+++ b/drivers/net/ethernet/aquantia/atlantic/aq_nic.c
@@ -976,11 +976,14 @@ int aq_nic_set_multicast_list(struct aq_nic_s *self, struct net_device *ndev)
 	struct aq_nic_cfg_s *cfg = &self->aq_nic_cfg;
 	unsigned int packet_filter = ndev->flags;
 	struct netdev_hw_addr *ha = NULL;
+	unsigned int mc_address_max;
 	unsigned int i = 0U;
 	int err = 0;
 
+	mc_address_max = hw_ops->hw_get_multicast_address_max(self->aq_hw);
+
 	self->mc_list.count = 0;
-	if (netdev_uc_count(ndev) > AQ_HW_MULTICAST_ADDRESS_MAX) {
+	if (netdev_uc_count(ndev) > mc_address_max) {
 		packet_filter |= IFF_PROMISC;
 	} else {
 		netdev_for_each_uc_addr(ha, ndev) {
@@ -990,7 +993,7 @@ int aq_nic_set_multicast_list(struct aq_nic_s *self, struct net_device *ndev)
 
 	cfg->is_mc_list_enabled = !!(packet_filter & IFF_MULTICAST);
 	if (cfg->is_mc_list_enabled) {
-		if (i + netdev_mc_count(ndev) > AQ_HW_MULTICAST_ADDRESS_MAX) {
+		if (i + netdev_mc_count(ndev) > mc_address_max) {
 			packet_filter |= IFF_ALLMULTI;
 		} else {
 			netdev_for_each_mc_addr(ha, ndev) {
@@ -1000,7 +1003,7 @@ int aq_nic_set_multicast_list(struct aq_nic_s *self, struct net_device *ndev)
 		}
 	}
 
-	if (i > 0 && i <= AQ_HW_MULTICAST_ADDRESS_MAX) {
+	if (i > 0 && i <= mc_address_max) {
 		self->mc_list.count = i;
 		err = hw_ops->hw_multicast_list_set(self->aq_hw,
 						    self->mc_list.ar,
diff --git a/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_a0.c b/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_a0.c
index 8de2cdd09213..6bc187153a9c 100644
--- a/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_a0.c
+++ b/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_a0.c
@@ -944,6 +944,11 @@ static int hw_atl_a0_hw_fl3l4_set(struct aq_hw_s *self,
 	return aq_hw_err_from_flags(self);
 }
 
+static unsigned int hw_atl_a0_get_multicast_address_max(struct aq_hw_s *self)
+{
+	return AQ_HW_MULTICAST_ADDRESS_MAX;
+}
+
 const struct aq_hw_ops hw_atl_ops_a0 = {
 	.hw_soft_reset        = hw_atl_utils_soft_reset,
 	.hw_prepare           = hw_atl_utils_initfw,
@@ -978,4 +983,6 @@ const struct aq_hw_ops hw_atl_ops_a0 = {
 	.hw_get_regs                 = hw_atl_utils_hw_get_regs,
 	.hw_get_hw_stats             = hw_atl_utils_get_hw_stats,
 	.hw_get_fw_version           = hw_atl_utils_get_fw_version,
+
+	.hw_get_multicast_address_max = hw_atl_a0_get_multicast_address_max,
 };
diff --git a/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c b/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c
index 6c25ad264b19..639ec472aa0d 100644
--- a/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c
+++ b/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c
@@ -1777,6 +1777,11 @@ static int hw_atl_b0_read_module_eeprom(struct aq_hw_s *self, u8 dev_addr,
 	return err;
 }
 
+static unsigned int hw_atl_b0_get_multicast_address_max(struct aq_hw_s *self)
+{
+	return AQ_HW_MULTICAST_ADDRESS_MAX;
+}
+
 const struct aq_hw_ops hw_atl_ops_b0 = {
 	.hw_soft_reset        = hw_atl_utils_soft_reset,
 	.hw_prepare           = hw_atl_utils_initfw,
@@ -1836,4 +1841,6 @@ const struct aq_hw_ops hw_atl_ops_b0 = {
 
 	.hw_get_mac_temp         = hw_atl_b0_get_mac_temp,
 	.hw_read_module_eeprom   = hw_atl_b0_read_module_eeprom,
+
+	.hw_get_multicast_address_max = hw_atl_b0_get_multicast_address_max,
 };
diff --git a/drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c b/drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c
index 25dd7150aaaf..b6d16ea1e670 100644
--- a/drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c
+++ b/drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c
@@ -777,7 +777,7 @@ static int hw_atl2_hw_multicast_list_set(struct aq_hw_s *self,
 	struct aq_nic_cfg_s *cfg = self->aq_nic_cfg;
 	int err = 0;
 
-	if (count > (HW_ATL2_MAC_MAX - HW_ATL2_MAC_MIN)) {
+	if (count > (priv->l2_filter_count - 1)) {
 		err = -EBADRQC;
 		goto err_exit;
 	}
@@ -1602,6 +1602,13 @@ static int hw_atl2_hw_vlan_ctrl(struct aq_hw_s *self, bool enable)
 	return aq_hw_err_from_flags(self);
 }
 
+static unsigned int hw_atl2_get_multicast_address_max(struct aq_hw_s *self)
+{
+	struct hw_atl2_priv *priv = self->priv;
+
+	return min(priv->l2_filter_count - 1, AQ_HW_MULTICAST_ADDRESS_MAX);
+}
+
 const struct aq_hw_ops hw_atl2_ops = {
 	.hw_soft_reset        = hw_atl2_utils_soft_reset,
 	.hw_prepare           = hw_atl2_utils_initfw,
@@ -1661,4 +1668,6 @@ const struct aq_hw_ops hw_atl2_ops = {
 	.hw_get_clk_sel          = hw_atl2_hw_get_clk_sel,
 	.extract_hwts            = NULL,
 	.hw_extts_gpio_enable    = NULL,
+
+	.hw_get_multicast_address_max  = hw_atl2_get_multicast_address_max,
 };

-- 
2.56.1

