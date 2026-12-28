Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439482;
	b=QLDAj302xr4l9CeC5CCfJxmu80gb8f+DimKKp/O1di4VYNH183GrEy3wDuU4MvPO9dF2
	 GSOcNWhRr8Q0A3/t68Mwp3AJFlknZ4PajnuyiuBE5GQvZAsAeNsTEmkDmWnkt47X+jU9B
	 aT0e5+QkVvrFAkOLvav6wAwwN3IAzbBgQOoYuWHO4PciwfQ0WaCscqDcPezKZiK4hMZmK
	 jo1exPk5LBwiE/Ngqh8PZVIXunOBK6z+YNieBqD3iQzh92fOTWK6/ALSZ2e5SylInvIRb
	 1iuWuedTsyqOxMPcrN6pGcXvt/BJTDKNgQOAOUGAwrTvXN9uQCtolBuilZGKu+50whQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439482;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=QBA/SMLn3rdm9A35/GPDyUnceacjgeC9YEqTB21rYf0=;
	b=e8uTusZMG5oqjqe3whyl3Yrtoe3GrWdYNAB39KTs2pzApySK6tUT1ntaRMbSG4Qa56Lf
	 jww2hmEBAB7aronNfZ53kZILGcqMI4FF4TC/lwM6HHYMr2Yen0SD0sHxQ9sHFIDM2QXMK
	 bCdL/ce6YH6od/ZYiRNIWZmG7SvNdw8iXkUB9ulVuiEe4MNFf4DleEKNIqUrEF1SMk4xi
	 O7bDQ09mh6QY2LQ60ARXL8W86gBZdLvhVsbowpAy73WSXFJd8jRRWITzLyFudOCDzq2lg
	 Nn/i3Fy8c+E3hYFPIHXwokCwxLfyCRzAcKJmmPtLsdFKr5aX6Cjs/6dEDGS87ngfIuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TMC7DAzL;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1867C606A684;
	Mon, 28 Dec 2026 06:31:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1867C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TMC7DAzL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=QB
	A/SMLn3rdm9A35/GPDyUnceacjgeC9YEqTB21rYf0=; b=TMC7DAzLkH0YQlKLMA
	jqDNiwbHAWNUMC/AxV85gFKe/ljFoJLQDuFw4lbqeepX2N9vpForHOiWrLAUAhov
	gfis6Qjw2ZuoVfDhjSya46U/+yjo0lUB0QOVu+3PIugklfnEYU0kMMMOng1l6bR2
	O8Q40Cp8NoeDD3CLIKGjKHGrE=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgAniaCMATJrY0hnOQ--.52210S9;
	Mon, 28 Dec 2026 14:28:37 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: maarten.lankhorst@linux.intel.com
Cc: mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	robin.clark@oss.qualcomm.com,
	lumag@kernel.org,
	abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	sean@poorly.run,
	marijn.suijten@somainline.org,
	arpith99@gmail.com,
	hverkuil+cisco@kernel.org,
	gregkh@linuxfoundation.org,
	sakari.ailus@linux.intel.com,
	j@metarealtyinc.ca,
	i@seaslug.moe,
	arpit.saini@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 7/13] drm/msm/dsi/phy: 7nm: configure slave PHY clock dividers before PLL start
Date: Mon, 28 Dec 2026 14:28:19 +0800
Message-ID: <20261228062827.1604-7-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <01-drm-msm-cover-20261228@163.com>
References: <01-drm-msm-cover-20261228@163.com>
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
X-CM-TRANSID:QCgvCgAniaCMATJrY0hnOQ--.52210S9
X-Coremail-Antispam: 1Uf129KBjvJXoWxCF1xAFy7GFy7XFyUur4xCrg_yoW5tr4DpF
	W8tw1jk3yqyF97WrsrXF4DZrZ5CF1SqFWxtF17Kw13Can3t345GrW5C3s5GFy3Cr97uFsr
	X3sFkayDXF1FvaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jctxDUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7BXM0GsyAZUVsAAA3N

From: Jiekai He <i@seaslug.moe>

In bonded dual-DSI mode, msm_dsi_phy_enable() resets both PHYs and then
explicitly skips msm_dsi_phy_pll_restore_state() for MSM_DSI_PHY_SLAVE.
In dsi_pll_7nm_vco_prepare(), the driver enables PLL bias, digital reset,
global clock, and RBUF_CTRL on the slave PHY, but never reprograms the
slave PHY's CMN_CLK_CFG0 divider or CMN_CLK_CFG1 DSICLK_SEL fields.

As a result, after PHY reset on a 7nm bonded C-PHY link (SM8250 / Lenovo
TB-9707F), the slave PHY remains at its reset defaults for these fields
(CMN_CLK_CFG0 = 0xf1, DSICLK_SEL = 0) while the master PHY runs with
CMN_CLK_CFG0 = 0x11 and DSICLK_SEL = 3.

Match the hardware programming sequence in dsi_pll_7nm_vco_prepare()
before asserting CMN_PLL_CNTRL: mirror the master PHY's pix_clk_div
(DIV_CTRL_7_4) with bit_clk_div = 1 (DIV_CTRL_3_0) to the slave PHY's
CMN_CLK_CFG0, and mirror the master PHY's DSICLK_SEL to the slave PHY's
CMN_CLK_CFG1. Mirroring the master's current DSICLK_SEL rather than
hardcoding a value keeps the sequence valid for both D-PHY and C-PHY
configurations.

After this change, both cold boot and suspend/resume converge cleanly to:
  dsi0_phy: CMN_CLK_CFG0 = 0x11, CMN_CLK_CFG1 = 0x33
  dsi1_phy: CMN_CLK_CFG0 = 0x11, CMN_CLK_CFG1 = 0x37

Fixes: 1ef7c99d145c ("drm/msm/dsi: add support for 7nm DSI PHY/PLL")
Signed-off-by: Jiekai He <i@seaslug.moe>
---
 drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c
index 43f9182a3..59a740303 100644
--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c
+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c
@@ -500,6 +500,20 @@ static int dsi_pll_7nm_vco_prepare(struct clk_hw *hw)
 	if (pll_7nm->slave)
 		dsi_pll_enable_pll_bias(pll_7nm->slave);
 
+	if (pll_7nm->slave) {
+		u32 cfg0 = readl(pll_7nm->phy->base + REG_DSI_7nm_PHY_CMN_CLK_CFG0);
+		u32 cfg1 = readl(pll_7nm->phy->base + REG_DSI_7nm_PHY_CMN_CLK_CFG1);
+
+		/* Mirror pix_clk_div (DIV_CTRL_7_4) and force slave bit_clk_div = 1 */
+		dsi_pll_cmn_clk_cfg0_write(pll_7nm->slave,
+					   (cfg0 & DSI_7nm_PHY_CMN_CLK_CFG0_DIV_CTRL_7_4__MASK) |
+					   DSI_7nm_PHY_CMN_CLK_CFG0_DIV_CTRL_3_0(1));
+		dsi_pll_cmn_clk_cfg1_update(pll_7nm->slave,
+					    DSI_7nm_PHY_CMN_CLK_CFG1_DSICLK_SEL__MASK,
+					    cfg1);
+		wmb(); /* ensure slave clock divider/mux config lands before PLL start */
+	}
+
 	/* Start PLL */
 	writel(BIT(0), pll_7nm->phy->base + REG_DSI_7nm_PHY_CMN_PLL_CNTRL);
 
@@ -721,9 +735,9 @@ static int dsi_7nm_set_usecase(struct msm_dsi_phy *phy)
 
 /*
  * The post dividers and mux clocks are created using the standard divider and
- * mux API. Unlike the 14nm PHY, the slave PLL doesn't need its dividers/mux
- * state to follow the master PLL's divider/mux state. Therefore, we don't
- * require special clock ops that also configure the slave PLL registers
+ * mux API. In bonded mode, dsi_pll_7nm_vco_prepare() mirrors the master PHY's
+ * pixel divider and DSICLK_SEL (with bit_clk_div = 1) to the slave PHY before
+ * starting the PLL, so special slave-aware clock ops are not required here.
  */
 static int pll_7nm_register(struct dsi_pll_7nm *pll_7nm, struct clk_hw **provided_clocks)
 {
-- 
2.43.0

