Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750897;
	b=hK95/oH6PeUoq/1P4POJCBLXstO70WYd1LIKqNFKvPX3tboFzFLjt8hgy04dTdC3J8mx
	 O1A/aclU+3ttodkpPwpN5UubClD3aCFtWpQSDTAkSs8eo1XBePedRP7Q3o3Ws8KqRoQsX
	 701wLYJusajxI+8ZW9GJs+uQFRpIuNbqA+ISvrbaYhruFfGl5cp6b3lj/DObvsA7v7qLr
	 IscbSitH/dW5cv/YJaBbgoR0PGH873pWhYVIzX2E/csapRmpNPIqAGUldo/yCx3wa33n3
	 KKTpBL+eJl2xOJg9rKOZ3Rk18eu6+4QQzMb0hH1VQjftmXWT3Gstfw6hggoezCLPMHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750897;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=P86eJuMSPhGPrWoeVjBkplqTaHvHZCEl+aYjIBQUMnI=;
	b=fwYsZdwuoQlqVcvSuaCcQUx6atWEh6P0Kk2Zr8nD4e4Q5l6Hb0plmvkkp9kIyFGTTzlV
	 htjPZ6xA0T6G7l6lwe6bEaOTOFAimyApPpKHrhG/4SnaJr/reYZ10Wu51qFKOZa4Me+3i
	 UK7CINV19tKPpwZN/57Fe+Aq+VNPl94JG9bqbbv7KXNgf1QZZ/7PAEYihuExaq0vKqkrw
	 eR7L1laj0z6jM3Usaz++rQK1T4wVorU1oXMaEDw5ECZf34oJyrx5ktR/Dm+rXoXD9V5Sh
	 fYJk4xP+Qk4O5PRSJNwyhFdCV/YSnJUTrDQ1atD/V7Tf8lRWml26ljoItoNOYc3hCfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jannau.net;
	spf=pass smtp.mailfrom=jannau.net;
	dkim=pass header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=dYgGBZHn;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=B+BYb5zY;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C43606A32F
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32C43606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jannau.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jannau.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=dYgGBZHn;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=B+BYb5zY
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 81FC77A018C
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 12:28:16 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Tue, 08 Dec 2026 12:28:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jannau.net; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796750895;
	 x=1796837295; bh=P86eJuMSPhGPrWoeVjBkplqTaHvHZCEl+aYjIBQUMnI=; b=
	dYgGBZHn5U4MkktGQBonVZoflaDQ59JaAi870zSs4uorAYf8OQI7seFfkwZcjbSU
	hKnSleR1ywU5ZOXGNbUwCdHJZMEjpk2nu9cwheeE4rQO3XkghRQyq9kIvUEjmgnO
	4MwGMfFz8zOjix1sLYRWXodGpioVZg0cXw0G6xA/KwL5dRBKvWAvM3UjUztBecUM
	5jiGN8dKy3FSeYFj/ut6CtX+Oskrve/FHVbUNlzzC2m+7z4H7rAXjTcvb6JEzPkA
	T4sEv3ym3DlBciePmfjNjSr6BUHkGXcGnzII9pLv3LLbF427Ai2BBOdIgL9h5/h3
	/GoIFgCZ7t1MtzqKpLPRDw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796750895; x=
	1796837295; bh=P86eJuMSPhGPrWoeVjBkplqTaHvHZCEl+aYjIBQUMnI=; b=B
	+BYb5zYW+gMGVNDWaQSQ29gqICkSiTaIMTykTkenhrP6edG6Gxs6SGbZRHBWbjhD
	0dtdVUF2hgYr+eotGspIHXi8c0ZH5FHkizRzfimovwXHyy2+V8oblq5gGvLA+BDN
	OUVjbs0tj7kPgASU/4DJ6va2FGYQZWHdlmzQ/FnSr5STS/WWzaUlKiEvfvALuDo+
	90ay/7PjxGvAZlR13CQWRvLPkDYsKLJNSj+I0k9HhhOQZ/t0vn4CWFBZKWwLeb4n
	a1TM1gRjtS/U0sk9JhPXn1ojnpwgGbDERF3dzuxBvlstYRF6XRIagA60gpYI7q4S
	rtJNt/lQ6CLe5vAVCE/VQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=jannau.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796750895; d=jannau.net;
	mf=PGpAamFubmF1Lm5ldD4=; rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:o9Ee9PXeAVE36OWJTRen3x8t2MkgBREwKx/Fthzwnh57pZX
	V+q2BSOGnXG+7r/nCnj0Znl2TEcN+fWVr+DxZxKhnCaQhJRyX/+7oGCa0NldZZ14
	Mkpjqv3zb05Di4sMLqjZwY+umRa21OtmtWUNGR6mwKTkzh7vkUtZwVNLdIl6c5Aq
	xJVjAeRRVcw8bwv5FK0XMOQN/oZFoJ3t0J7P8lNqyNKZwrvchefnl7kaWcHsTcnB
	741GrtGc9Mx73OPwSM3cV/psCC62DS+zuG6PV4Jqyf/0KRykjYGNChem7PU70Vwg
	gzSgZ8JRKD8DUZ3IDaksrnNEiYcLaXOTQ6CTQgA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:7p3ujRKfYktSMoCyLQz+fwBtl8FZrnG0iEZem9rwxtM=:uijJRyXN4Yxi0PE1cUuJcA6jfx0b2qb9NPekBjyJYkQ=;
X-ME-Sender: <xms:Lz4Ya9RvnZKyYQHl4jjkcDluXwCeN5AK6Nd0R9-e0F3LMxaOr5Ghvg>
    <xme:Lz4Ya8yM86czbQiEYGZF2C9ZfNz2Gq3yPTxU9H-3Isf6c48Cn04Iq-hhxMnl6HvxW
    tpktXFavUptyZvFv-Sy05ydxJTeg8vYqofUVTyqwjSUu2jwFEOoEjI>
X-ME-Received: <xmr:Lz4Ya9qjAptz-zgb-p_UINgIiJO2GDVpTonGEm1qKK2LsjDw38Bw3bdd8OSfEcAJETlV8lh9c11s4mxjrnDVOcvZjCL_EGizyAXC>
X-ME-Proxy-Cause: dmFkZTGjjQMBcxG1+ftBUNBrhrwfRKrv8LfH3gtUpyWhj13dVj3AOHMVEeEF9h1QN9UaOI
    r/S5mi1GBG9TP9SOL3XuIGg5OdvHCp9j1lE07VpDnJVOZ2evlh4d7zmfX9a5G4AeM2F0HS
    neaqbRZ0BT+TDsCCExrsRSuQt/f0vGEZtB/GPLKNJF6Mz+/EiEZxEYmOaxHcysihOH4I/K
    oRvppnk5NQh8qPJyyXVh+LFgzj8Fq/T2kVL5YaVl7lsIuZOIzCo9BkVy8/OciDY58fx1fx
    ngphOF1hs88mr2nS+7e6Q8J4pH8EkLLCwdy21PApSuggo0NR48l0o2QSdiHoihFz905poD
    QKxeO/CbkAJCt8vOQh+TdgWCdA5dO9UcmlbpxikaDExwHw1C8Q8QfflqE/n/4CWnvIxSQD
    82FbG5BovxXoRPMIhXFDO8u/gjqz3g0zUQD77u9a3DbFBayy6MFcW020OBiYQg1oVH0CFV
    x/s6nhv5tbJgYMXpa1WWAg+8NqECtt/XtEnY9LQlBkWtbH9qvF9UtUpV35iVvSt+JkTl/o
    DYFlQH2PLTysgCZn2YruUqQurqQ0XuaiI5VZNcXw7ar6hGRhrKXYAwLYnrO45fL0hyJUBK
    4/1UWxHNBXEjocE4TqfiSUR1I4A+hphHmyzQQdMCzHTaSB5fulvHHRmWOG0w
X-ME-Proxy: <xmx:Lz4Ya32wvzoxbgyp0y0TMCh1SGzDr6H27VLW6GsSPtSgbjs7M-WSFg>
    <xmx:Lz4Ya1w15d4NodOjRc7vpgH2WuNlHN8AYjOL77ust97lBoI39ghkBg>
    <xmx:Lz4Yazjm0DAGxWtYYvx-zQ7BwAM1FNfu8T4GGLHWHnb9HFGOBP6E4g>
    <xmx:Lz4Ya4qZtjpXY0QjiixL-YvSQo5MgYeKtbKuadQFWPa_345g5FQyBg>
    <xmx:Lz4YazPZr_1FgehFedogAxAmCutb1f_grJquXOLkPZeVeoaDqrcGnHe1>
Feedback-ID: i47b949f6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 12:28:15 -0500 (EST)
From: Janne Grunau <j@jannau.net>
Date: Tue, 08 Dec 2026 18:27:59 +0100
Subject: [PATCH v5 2/3] net: atlantic: AQC113: Limit multicast filters to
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
Message-Id: <20261208-net-atlantic-aq113-apple-l2-filter-slots-v5-2-0eba42c741ed@jannau.net>
References: <20261208-net-atlantic-aq113-apple-l2-filter-slots-v5-0-0eba42c741ed@jannau.net>
In-Reply-To: <20261208-net-atlantic-aq113-apple-l2-filter-slots-v5-0-0eba42c741ed@jannau.net>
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
 b=owGbwMvMwCW2UNrmdq9+ahrjabUkhmwJO9XdghHR11UeWXXM05twNDbl+wPHvapZ0QcVDI2Fp
 2XbTQ7qKGVhEONikBVTZEnSftnBsLpGMab2QRjMHFYmkCEMXJwCMBGeXkaG13ciZn7ufeX+9OSk
 o2nOHrn3pPm/rHr8wvjlz91S6V2+yxn+p0mKT1y74oO7+N81EzJD9rw1OLPmROo5wSzTEyqzTu3
 OYQQA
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

