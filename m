Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796344302;
	b=2GeUGsrWp2WdNTFCtyOHrCtPLL9W7ac3SUeFYT4f8yYTV1ACVk2N/4yKSd5cBLjOGjeS
	 wChFGVU5aC8hTNfvnQgeldbclQ7I/DlNgMoBq9DXILTy0RVcEEkf4/TfgAZhAIHzlKSnc
	 Y331f9C6uJlzhkRPbItsLBT+WTWuXjHbBd3prWh5JA/zcV4oxfAq4MhPBeuLaKpt2WFJg
	 D+LtOz/DHFF9W80O5gxrnbpx4Zl/+K2yMMZtFe2joYK79lVE4UADZR7e25hyL5bpzPRtA
	 p//vvKNr46f+kLguxjGd4wTWfDLkOHlBy7CR/IYi8zNJRkpxKAd1pt4KKPv6f8ljTKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344302;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9JRfHJlh8Oe0sdwyuyoCvR47VCgClO0D2IE2fcemyBo=;
	b=WZ2+VWl2RFMfW2s1to8LPYoh8atKbI6yIOW9vTvlR/+pLqJkCusrwoRxJV5ky0I2gnOQ
	 a4+OkpG/a6OaV0l5DtOb0hFVSQZgHiJhkenLKtDfHBI3JNYes7/1jwOs6qcBW71z4wiAS
	 lb0EclgtwaJEFqTXKyqWu04OWA5wdDJVRl1ODQHiUQT3MQAiCM4XmrePgx/M/Z5pmjkvI
	 ciVYM3pHm5lQonbJunrcRlzV7k1NEkxZ9vHy5WBBo9VYZofju6e3PzTGt3g3WD3l3sKof
	 KB4EEipybwhgM83G5gUN6l1/s4hNrW3RpaOvEo9t3YRqMT5AKixVt3wejoZrvi4Zlqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BlcOdirr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A17606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 00:31:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BlcOdirr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 590091F000CE;
	Fri,  4 Dec 2026 00:31:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796344302;
	bh=9JRfHJlh8Oe0sdwyuyoCvR47VCgClO0D2IE2fcemyBo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BlcOdirrHNpWLWLO9P8+ce7YCE6BOBeHdvJ50eIIvYoQximS0k9a0DfA2wvtSsqZn
	 NasSQ6ehTd1phRbDJtYEicWQw5hVyq2Zf0X6jpF18YSyhfmMZlXaZfbkBPS0RNgaKo
	 sd39d1lpmTx30L9vkBXX5P8D1pP+DxZacPIto0OegHCiROPfe4k0CGrW68Hc4IMvxk
	 99fljDexouT4cHzLZrErLNfqHWSUMDcsHeq/W4FPrOg2433mWNM6qmziZoV7M++pNC
	 kqBt2yVg3Pf0hynuLgYPklAvlZ1uRkyEVvjbEIKhQqyJlXZnFWFoTchXy8/Hn2LNJe
	 vdHRfDR57iorA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Imre Deak <imre.deak@intel.com>,
	Suraj Kandpal <suraj.kandpal@intel.com>,
	Mika Kahola <mika.kahola@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/2] drm/i915/tc: Add separate intel_tc_phy_port_to_tc() for TC DDI/PHY ports
Date: Thu,  3 Dec 2026 19:31:38 -0500
Message-ID: <20261204003011.1451981-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120219-reusable-stonewall-4356@gregkh>
References: <2026120219-reusable-stonewall-4356@gregkh>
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

From: Imre Deak <imre.deak@intel.com>

[ Upstream commit 8aa2945f049d7cfc7b3c9195a7341e8eb0d9c961 ]

intel_port_to_tc() returns the PORT_TC1..6 -> TC_PORT_1..6 mapping only
for DDI ports that are connected to a TypeC PHY. In some cases this
mapping is also required for TypeC DDI ports which are not connected to
a TypeC PHY. Such DDI ports are the PORT_TC1..4 ports on RKL/ADLS/BMG.

Add a separate intel_tc_phy_to_tc() helper to return the mapping for
ports connected to a TypeC PHY, and make all the current users - which
expect this semantic - call this helper. A follow-up change will need to
get the same mapping for TypeC DDI ports not connected to a TypeC PHY,
leave intel_port_to_tc() exported for that.

Cc: Suraj Kandpal <suraj.kandpal@intel.com>
Cc: Mika Kahola <mika.kahola@intel.com>
Reviewed-by: Suraj Kandpal <suraj.kandpal@intel.com>
Signed-off-by: Imre Deak <imre.deak@intel.com>
Link: https://patch.msgid.link/20251120172358.1282765-2-imre.deak@intel.com
Stable-dep-of: b8c29d1e64a7 ("drm/i915/ptl+: Fix TypeC detection for eDP on port B")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/i915/display/intel_ddi.c     |  4 ++--
 drivers/gpu/drm/i915/display/intel_display.c | 23 ++++++++++++++++----
 drivers/gpu/drm/i915/display/intel_display.h |  1 +
 3 files changed, 22 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i915/display/intel_ddi.c
index e6ddc52ac02db..4a45ad6f878b4 100644
--- a/drivers/gpu/drm/i915/display/intel_ddi.c
+++ b/drivers/gpu/drm/i915/display/intel_ddi.c
@@ -5082,7 +5082,7 @@ static const char *intel_ddi_encoder_name(struct intel_display *display,
 			       port_name(port - PORT_D_XELPD + PORT_D),
 			       phy_name(phy));
 	} else if (DISPLAY_VER(display) >= 12) {
-		enum tc_port tc_port = intel_port_to_tc(display, port);
+		enum tc_port tc_port = intel_tc_phy_port_to_tc(display, port);
 
 		seq_buf_printf(s, "DDI %s%c/PHY %s%c",
 			       port >= PORT_TC1 ? "TC" : "",
@@ -5090,7 +5090,7 @@ static const char *intel_ddi_encoder_name(struct intel_display *display,
 			       tc_port != TC_PORT_NONE ? "TC" : "",
 			       tc_port != TC_PORT_NONE ? tc_port_name(tc_port) : phy_name(phy));
 	} else if (DISPLAY_VER(display) >= 11) {
-		enum tc_port tc_port = intel_port_to_tc(display, port);
+		enum tc_port tc_port = intel_tc_phy_port_to_tc(display, port);
 
 		seq_buf_printf(s, "DDI %c%s/PHY %s%c",
 			       port_name(port),
diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
index 3f40028e79cfc..95bca3473ffa8 100644
--- a/drivers/gpu/drm/i915/display/intel_display.c
+++ b/drivers/gpu/drm/i915/display/intel_display.c
@@ -1886,17 +1886,32 @@ enum phy intel_port_to_phy(struct intel_display *display, enum port port)
 }
 
 /* Prefer intel_encoder_to_tc() */
+/*
+ * Return TC_PORT_1..I915_MAX_TC_PORTS for any TypeC DDI port. The function
+ * can be also called for TypeC DDI ports not connected to a TypeC PHY such as
+ * the PORT_TC1..4 ports on RKL/ADLS/BMG.
+ */
 enum tc_port intel_port_to_tc(struct intel_display *display, enum port port)
 {
-	if (!intel_phy_is_tc(display, intel_port_to_phy(display, port)))
-		return TC_PORT_NONE;
-
 	if (DISPLAY_VER(display) >= 12)
 		return TC_PORT_1 + port - PORT_TC1;
 	else
 		return TC_PORT_1 + port - PORT_C;
 }
 
+/*
+ * Return TC_PORT_1..I915_MAX_TC_PORTS for TypeC DDI ports connected to a TypeC PHY.
+ * Note that on RKL, ADLS, BMG the PORT_TC1..4 ports are connected to a non-TypeC
+ * PHY, so on those platforms the function returns TC_PORT_NONE.
+ */
+enum tc_port intel_tc_phy_port_to_tc(struct intel_display *display, enum port port)
+{
+	if (!intel_phy_is_tc(display, intel_port_to_phy(display, port)))
+		return TC_PORT_NONE;
+
+	return intel_port_to_tc(display, port);
+}
+
 enum phy intel_encoder_to_phy(struct intel_encoder *encoder)
 {
 	struct intel_display *display = to_intel_display(encoder);
@@ -1929,7 +1944,7 @@ enum tc_port intel_encoder_to_tc(struct intel_encoder *encoder)
 {
 	struct intel_display *display = to_intel_display(encoder);
 
-	return intel_port_to_tc(display, encoder->port);
+	return intel_tc_phy_port_to_tc(display, encoder->port);
 }
 
 enum intel_display_power_domain
diff --git a/drivers/gpu/drm/i915/display/intel_display.h b/drivers/gpu/drm/i915/display/intel_display.h
index 37e2ab301a80e..1d3c362cbe3fe 100644
--- a/drivers/gpu/drm/i915/display/intel_display.h
+++ b/drivers/gpu/drm/i915/display/intel_display.h
@@ -450,6 +450,7 @@ bool intel_phy_is_combo(struct intel_display *display, enum phy phy);
 bool intel_phy_is_tc(struct intel_display *display, enum phy phy);
 bool intel_phy_is_snps(struct intel_display *display, enum phy phy);
 enum tc_port intel_port_to_tc(struct intel_display *display, enum port port);
+enum tc_port intel_tc_phy_port_to_tc(struct intel_display *display, enum port port);
 
 enum phy intel_encoder_to_phy(struct intel_encoder *encoder);
 bool intel_encoder_is_combo(struct intel_encoder *encoder);
-- 
2.53.0

