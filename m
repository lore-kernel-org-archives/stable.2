Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430699;
	b=tNLuz8j6TBIOcJuBLz29sb5wvjZlPCpUWrrBZGj85IGg3JWias3i7J6mU0d51mFOxIh0
	 3ERd1TIvtkN5Ov0i7BbZOMsjy7cxLVqJP/uwcBT/e9DCyZ2zYo7VZxrDzMXz6GsVdM31Y
	 XwQWrn+6xs/8VZOp83IHP9VNc9uAejNSgfiDOKgG9ZU3KnEelln9q2hiETqQtU9C3L2Cu
	 NXbHhLte1V0yPnReB/SjM/hKpD4C4NzyV3momeNYqH3ZFMYi6vLKxUr5CnmNEs90VedOf
	 FnwJmSLe9r4Ol7Ie9i034Vgrg758I2Sek0DDiqXE5sH3lxR4JHCr+XvOnm3J6zfdENw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PEzbQ48++gG21a/FdCzTygF0e9dm6t5lVC8Xdd992/0=;
	b=Fj4oGIywoUOr38VJyoTOQs/zMuMf0dL6b+NoeQkUInfIOICO6QdpXNB4Mof/RFz4urpA
	 n1MsRIC8+JirCq0sZUgpoZVjkd6TewFjJfAaFYqdJv3qXvknjjkr9Ai0XMUShDq8Fx4iI
	 vPL9mZ8D/goODxh8qYp2oEtUBm6zkjkbPGPXBcOnSIay8TKrga8kysyxyROM7Lz5SK+K9
	 xksKT8ZfA4uYpebfVbqadGxSvE/ungcrJhzFu3EQEqylcGQpEfldyzVSRxJXrMVFjsWAa
	 8WqHiqgbyZlj+xId3k0NyejRiMNjZWHSkiOqNX/i/tXeHM5OrCpMt1tB+gqr7GcEXJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uvp2ZAjz;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2A86606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 14:18:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2A86606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uvp2ZAjz
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a358881793so1266028f8f.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 06:18:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797430697; x=1798035497; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PEzbQ48++gG21a/FdCzTygF0e9dm6t5lVC8Xdd992/0=;
        b=uvp2ZAjzJlF2A277zXWu0DKJePNMdmY74BAWqsM+chO8toUNNnglACAvBS6rsg7x36
         VbFeuzCsynwNQoJjfDH+kKoOw63a4hG01v17YeSanuAz77/zpNZjGxf88Dvf5MjFWPkn
         c+4ddxUnWAhMYfR86n5dQLpycbeIJML1YuY0piV4JaVTVMiLi6yQCbvy2uhr6UXhg9Ts
         3UIIJOVG1dSCyIZL08YNCH1FrpzMZJv/NrpGPLCVqmEGV93th6sO5fVrkOT2CLals2z+
         GYEsOfux/JErKGahRe4roREcXmJTileOpo7gTDjHljFnx6udV5i9kqS0+lSyV7T3rFrR
         G/ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430697; x=1798035497;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PEzbQ48++gG21a/FdCzTygF0e9dm6t5lVC8Xdd992/0=;
        b=aKfg50muFWHWRDvqU84t9yxs9gWfPgM3pOTRfUsvOHy3beNW+iN8GZV2VoTTiTChkT
         f0yE/TH26MhMK6Owg2eIVkxOPnV/lK/Ucp/C5IT9pObETfnj8UI9o945bDittL2OPYoF
         h4/LAipnrsEjqgouSvelzvv9jboHPlnpZsZmP7UmJfNpIliFuBbF8IYsbNOVHZOl7dCX
         nX/Rz9OG5duImYkDRnKB5E40nNI/kFkrZQw8wsvkXI/AwzfsUJ3v+5Fl39XAQfsRpKj8
         nkjhL2GWE6eUkf0HSWN37kwdHJrBjmXhokdfA3IhOHyPSNVuriwKuH3B6cZdlvWtsd9z
         RHlg==
X-Forwarded-Encrypted: i=1; AL+hErGS7ztx/GrplkdI/+hbbi0r77RxCGqJg8kUlL53ghEgN4UCE+97YPF71sOBKgejm+kdfaT/9gA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAQGfpClAmX8bO81M5RPJeFar16yCnnhHnRl9h1TflenoArrbo
	XcHPhN+ze31V/aQriZvc96rxTRai5iYvMrxwdTPI5TK8l6xYF6t2VaHC
X-Gm-Gg: AZFdTZctGglinDUNZ8W+qa0YhdN6UFiFoVqz+wWK5xyBBz4ikdXtyJpD25jgxACKISF
	tHlnQ91EWYxGp3mrp6eaCFWclL2RTLsUSnLcsGGX2ug6NsWYBgPLOSGclreZ8LkbTI+1lR+EFjl
	NQbynKKmGgVz6P1eECB3xoS+vTednrHb5G52tQzbXKqgD2i5T1jRqlyEeZazdzguH1HkVOrwxnr
	oWsPt6IeTVNach3e+21+HaST6C26EgI9hmeVB0juWjETfETaYDWcKTn99geFx0YPEarXvsPrUN0
	kpH+i4jEiF/tcFcC2gvlQksw0z9ytd84aqa0SwkuEBlbADX2lJarJYQ1wFuZgcAW0Ce9B3CaWej
	NtCbQqYppYJiMGW6ZxpZ1AXRTcfQ8ac1hvcy3tr9yAUwq3PIQ+/A0LySNCBl7U1PJLF+McLayZk
	AgRldjgLU33O11RW2rMls1ASrhQcC5qnoTat0KJQssHgQohcXZa9tFpZawUEX3leHDAJjim50x/
	yN+a71ogs+6VV+oWIFFPUCYm12uMtxP7/LZpMjE3BgwW/XvLRV76aWf9uOf7dPqyc1HE+x3yOzV
	2Uk2XM9rdGMGwxagNlo1Pgy2FZtnqn7wb6HaBay61fbIShvKjMDjqQdS
X-Received: by 2002:a05:6000:29cd:b0:48d:f470:6b3e with SMTP id ffacd0b85a97d-4ea5bb7e0fdmr3903740f8f.13.1797430696782;
        Wed, 16 Dec 2026 06:18:16 -0800 (PST)
Received: from vitor-21h1cto1ww ([2001:8a0:c4c6:f00:35f3:e36b:1495:eb04])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm6821509f8f.4.2026.12.16.06.18.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:18:15 -0800 (PST)
From: Vitor Soares <ivitro@gmail.com>
To: Liu Ying <victor.liu@nxp.com>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: Vitor Soares <vitor.soares@toradex.com>,
	dri-devel@lists.freedesktop.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/bridge: imx93-mipi-dsi: Fix D-PHY PLL VCO divider
Date: Wed, 16 Dec 2026 14:18:06 +0000
Message-ID: <20261216141806.987056-2-ivitro@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Vitor Soares <vitor.soares@toradex.com>

On a Toradex Lino iMX93 with the Toradex Capacitive Touch Display 7" DSI
(1024x600, 54 MHz pixel clock, 4 lanes), the panel shows no image and the
TI SN65DSI83 bridge on the display reports DSI sync errors:

  sn65dsi83 2-002c: Unexpected link status 0x80
  sn65dsi83 2-002c: reset the pipe
  sn65dsi83 2-002c: reset the pipe
  ...

The bridge error status stays at 0x81 (CHA_SYNCH_ERR, PLL_UNLOCK) and the
driver resets the pipe every second.

The driver computes M and N with Fvco_div = 8 / DIV_ROUND_UP(Fout, 80 MHz),
but the hardware divides by the Fvco_div that vco_cntl[5:4] selects from
vco_prop_map[]. The two disagree for lane rates of 160 < rate < 166,
320 < rate < 332 and 640 < rate < 662 Mbps, where the PLL then runs at
half the requested rate.

This mode requires a lane rate of 324 Mbps (54 MHz x 24 bpp / 4 lanes).
The driver programs M = 81, N = 6 for Fvco_div = 2, but vco_cntl = 0x27
selects Fvco_div = 4, so the lanes run at 162 Mbps.

Derive Fvco_div from the vco_cntl value that is programmed, so that M and
N always match the hardware divider. The Renesas R-Car DSI driver derives
the divider for R-Car V3U from vco_cntrl[5:4] in the same way. Lane rates
where the two dividers agree get the same M, N and divider as before.

Fixes: ce62f8ea7e3f ("drm/bridge: imx: Add i.MX93 MIPI DSI support")
Cc: stable@vger.kernel.org
Signed-off-by: Vitor Soares <vitor.soares@toradex.com>
---
NXP fixed the same mismatch in their downstream i.MX93 D-PHY driver,
commit 473155e2a5ad ("LF-15978 phy: imx93-mipi-dphy: Fix MIPI DPHY Fout
for some frequencies"), which also takes the divider from vco_cntrl[5:4].
---
 drivers/gpu/drm/bridge/imx/imx93-mipi-dsi.c | 33 +++++++++++----------
 1 file changed, 18 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/bridge/imx/imx93-mipi-dsi.c b/drivers/gpu/drm/bridge/imx/imx93-mipi-dsi.c
index 6453ea779606..82534fd25b86 100644
--- a/drivers/gpu/drm/bridge/imx/imx93-mipi-dsi.c
+++ b/drivers/gpu/drm/bridge/imx/imx93-mipi-dsi.c
@@ -76,7 +76,6 @@
 #define REF_CLK_RATE_MIN		MHZ(2)
 #define FOUT_MAX			MHZ(1250)
 #define FOUT_MIN			MHZ(40)
-#define FVCO_DIV_FACTOR			MHZ(80)
 
 #define MBPS(x)				((x) * 1000000UL)
 
@@ -89,6 +88,9 @@
 #define N_MAX				16U
 #define N_MIN				1U
 
+/* struct dphy_pll_vco_prop::vco_cntl[5:4]: VCO divider 1, 2, 4 or 8 */
+#define VCO_CNTL_FVCO_DIV_MASK		GENMASK(5, 4)
+
 struct imx93_dsi {
 	struct device *dev;
 	struct regmap *regmap;
@@ -216,6 +218,18 @@ static inline unsigned long data_rate_to_fout(unsigned long data_rate)
 	return data_rate / 2;
 }
 
+static u8 dphy_pll_get_vco(struct phy_configure_opts_mipi_dphy *dphy_opts)
+{
+	unsigned long fout = data_rate_to_fout(dphy_opts->hs_clk_rate) / MHZ(1);
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(vco_prop_map); i++)
+		if (fout <= vco_prop_map[i].max_fout)
+			return vco_prop_map[i].vco_cntl;
+
+	return 0;
+}
+
 static int
 dphy_pll_get_configure_from_opts(struct imx93_dsi *dsi,
 				 struct phy_configure_opts_mipi_dphy *dphy_opts,
@@ -243,8 +257,9 @@ dphy_pll_get_configure_from_opts(struct imx93_dsi *dsi,
 
 	/* DPHY Databook 3.3.6.1 Output Frequency */
 	/* Fout = Fvco / Fvco_div = (Fin * M) / (Fvco_div * N) */
-	/* Fvco_div could be 1/2/4/8 according to Fout range. */
-	fvco_div = 8UL / min(DIV_ROUND_UP(fout, FVCO_DIV_FACTOR), 8UL);
+	/* Fvco_div is selected by vco_cntl[5:4] from vco_prop_map[] */
+	fvco_div = 1 << FIELD_GET(VCO_CNTL_FVCO_DIV_MASK,
+				  dphy_pll_get_vco(dphy_opts));
 
 	/* limitation: 2MHz <= Fin / N <= 8MHz */
 	min_n = DIV_ROUND_UP_ULL((u64)fin, MHZ(8));
@@ -330,18 +345,6 @@ dphy_pll_get_hsfreqrange(struct phy_configure_opts_mipi_dphy *dphy_opts)
 	return 0;
 }
 
-static u8 dphy_pll_get_vco(struct phy_configure_opts_mipi_dphy *dphy_opts)
-{
-	unsigned long fout = data_rate_to_fout(dphy_opts->hs_clk_rate) / MHZ(1);
-	int i;
-
-	for (i = 0; i < ARRAY_SIZE(vco_prop_map); i++)
-		if (fout <= vco_prop_map[i].max_fout)
-			return vco_prop_map[i].vco_cntl;
-
-	return 0;
-}
-
 static u8 dphy_pll_get_prop(struct phy_configure_opts_mipi_dphy *dphy_opts)
 {
 	unsigned long fout = data_rate_to_fout(dphy_opts->hs_clk_rate) / MHZ(1);
-- 
2.53.0

