Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939939;
	b=G6p416quurdwW7DMawOHIR5psIabOHUMMALHqQd54z6xXczclKZ/9+TrLoR/0ALe6v8f
	 02D06IDznWLbS7/cuG6b69OcIZB37gv2wDgfq2xohIHMJWbN8bhx2V33Ry3VYftlwCTrf
	 xFCfKIes9xhOnpkN9icyL4x3IWTnELAAc0u+0I2iA5dQjPiCXm8oGQEqXYkWO3CAasRoe
	 sc44JvqUUGxMqa1kOYCIB/MiJAF2id4V2Fj9ZCDm5pPAB/MN9IGjFPzr2BdVWRArWvW3p
	 Xae7xczeR7OqMsitpkQwOdBw2GbSxdxQqUC5VzjXYd89a+UZYU66Tfv86raCbrcBJPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=XvjxOkjX5fARq7MKYWdtQmMxU+la7KGaIQ+FHf8gPS8=;
	b=0aI6KuYcpo3xZqxaPuIIQvswIjwDaO7UZ+B6bAqC+atx8RpMH8BGpL/ODUbHp/xYGO1c
	 Pe5c8J3+tQvjV7mu+JfFv9P69aT4Qhb4/f/n5xXRR6/O3KSKowEZOWjmjhHEOP85GNmOH
	 RmlMuKPn18xpS9i2qY9bu3KD+Uw/fEVghIKt/P6TmJbpQTxUyy1VCvlU+tJ4Zl/jqu1xX
	 i8MVhNeIWMxC2JdcVpdHw71W6z+yq1QoIuvo5GIsb9y3Qv2DMzzj09oHTVMWsxSurmpQ+
	 b9qe/MYU/pwKCIoXGCdtmQXwMYW8ZgLY7ekQRmwKQqNQcz8iAcksUjN6Zppr2AJ6FaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Z8cPcoQ6;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB947606A687
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 11:45:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB947606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Z8cPcoQ6
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c56ac34384bso126273866b.0
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 03:45:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797939936; x=1798544736; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XvjxOkjX5fARq7MKYWdtQmMxU+la7KGaIQ+FHf8gPS8=;
        b=Z8cPcoQ6hGN1lc6GDdIhwr8jlhKdd84noCJtFscOMZGy4p/Wbx5cLAmxCzBmMNUy1H
         XterRLY4foO1qcJn96ITs17P+evtTI0vQ1UkSCdNfxEX63mNP9OYTdJMApHCICGyojtD
         PtYFVjKIlxVhdcK3Cd46pROA0DaJx0Z7fXO6yTKqTtGrVPDFb/XppVpopGSLML8btE2e
         aP3UMDI3fYCZdavzwLnrCHeaLfxbTnbiPxr9ZglzOcTecJV8jvFT3Q2aQGxeLqJ1X+Sg
         NbHfWZSR4tTvuHfsm0XY8dcWhwBWYe8H1hBH4215scpybEEm/rMWgvyMAnZGzjRC6Amo
         AN3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797939936; x=1798544736;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=XvjxOkjX5fARq7MKYWdtQmMxU+la7KGaIQ+FHf8gPS8=;
        b=JHjALJTFcl46g//XMOpE9t5mNWtxR8O7idfUX1R+S8329gTjzxN5qqq56dMC2FO9GH
         JgprEV2t/G0Ize2ZZsrGpLzBHnVSrdqE2MHR7Plm6jUzt6ZIEqGsHmh7hBxme0n/zJIV
         1U4Vs8WZ/qaoCVbAYZHtDvYGxcXqqrzUozeIVmFEvtydkBIu4EHVIxU3HySMuqRklwCd
         LqNXmDtRamcjAz6OZZHRQVwlLSJTkGu5OKhBfrbEgt32wNTHMDV/bXFRj5UpaQ+Icc2W
         IuPbEl5NYEhN1f+azu19jdUKk32URGEz2fjw8QZOz3nLyICu7qfJLuuQcD6Q5BvBEk92
         17mQ==
X-Forwarded-Encrypted: i=1; AL+hErFDa0inX6IebzBNIlXuko+vqgncEHb1DLgOPSESCK3tbE66DeiCCSdO9E1abmvwo2WIxLfOQqg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1iB1k0s3oNkpBjmmz4MrFjl4iljEgpdEsXTAYQjrXfYEY3tgN
	YMz5oV9dKCHu2scr0BhQx3R5WCFPLjmd0amkYli9JffhRbnHCIvgH6zuqs9aNJnjKSA=
X-Gm-Gg: AZFdTZfzraEno/SAhKYXlOJpp4zKKvlMhszh1CMRaZa/AzpasLLHRZSeEX7QxYn9PGj
	PHBAW6Dz1o6YqvMxHKS8s09oU/eoB1cHGP1wnW9hUfp0NQrpUf0yxhjbggotNnInarsIcESMn3Z
	P1iI50VWeO7g+RzZnzAss/09nJ1sxaOOfJFJ1NJMYjo0/cLq/m7weerZyzhcB80A4tUdT+C8ZQc
	jd1qhb2Tw5encCBtdJX/g7flHR6tyqu80/IrRw7mPeTvvs3promyWWbNqppIZ+Tawwk9/g9UOcr
	QWHjB3kKcSJCxdvLu02FJg8ailJ7KtuFkF8mQw/Pb9wK+B8gDDxyOwJrSSxOkRIgimyakHxVl9Y
	Y7+6O4Eli7f0JhX2bkS4EFMHfR14WTq8f8xdy+Uux1l5HfcbKl3omKC5IABJ8u3jF4UadqdUHJK
	QJaBk6KcgpWoWAvQ5y93142F03rceih1RWY9UGtLGOp0TqX1zT11XDxD0xDjrdKdv88QgoExicB
	c8JbcOg4RTN0Q1qWEpyQoEGQWIHwQouQe5XX1Ikibup9O54pyi/ex8ooHEZJop4b6BwDuN9czeH
	4O2HFOdS5P00cNJ3lyJfV/dN9D0bMiRK2M43HphFaeRp/NL2OaEMaPkqdtpO6aAJYa4OQMCRIUk
	myHJcW04fZLFHMk+5MkZnf3kHojL/M/OUA4e3kHY=
X-Received: by 2002:a17:907:60d0:b0:c59:1ffd:98a3 with SMTP id a640c23a62f3a-c59ea9393bamr121506766b.46.1797939936018;
        Tue, 22 Dec 2026 03:45:36 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a773964sm239603666b.85.2026.12.22.03.45.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:45:35 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 22 Dec 2026 11:45:34 +0000
Subject: [PATCH] phy: phy-google-usb: skip continuous RX adaptation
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261222-lga-usbphy-rx-cca-v1-1-52555e5411ef@linaro.org>
X-B4-Tracking: v=1; b=H4sIAN5iKmsC/yXMQQqDQAxA0atI1gY6oVjtVcTFTEw1RaxMnGIR7
 96pXb7F/zuYRBWDe7FDlLeavuYMVxbAo58HQe2zgS5UOXI1ToPHZGEZPxg3ZPZIHG7XqqbehwZ
 yt0R56HY+2+5vS+EpvP5GcBxf2oBkGHUAAAA=
X-Change-ID: 20261218-lga-usbphy-rx-cca-2cb74682dab9
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Neill Kapron <nkapron@google.com>, 
 RD Babiera <rdbabiera@google.com>
Cc: linux-arm-kernel@lists.infradead.org, google-soc@lists.linux.dev, 
 linux-phy@lists.infradead.org, stable@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

On Google Tensor G5 (Pixel 10, ROM firmware v2.18.0), a SuperSpeed link
drops into SS.Inactive ("Erratic Error [U0]") after ~75-80 seconds in U0
because the ComboPHY ROM firmware's mission-mode RX continuous
calibration and adaptation (CCA) loop ramps VGA_ADPT_CODE from 0x0a0 to
0x1e0, triggering RX 8b10b decode errors in GDBGLNMCC until LTSSM
Recovery fails.

Map the "usb3_core" register block already required by the
google,lga-usb-phy binding and, once the PHY exits reset in
google_usb3_phy_init(), set the mission-mode skip bits for RX phase/DFE
slicer calibration, VGA/DFE continuous adaptation, and figure-of-merit
evaluation in RAWLANEAONX_DIG_RX_CONT_ALGO_CTL. The skipped stages match
the workaround in Synopsys cases 01698072 and 01706410 (slicer
calibration and VGA/DFE adaptation) together with the figure-of-merit
skip in ComboPHY firmware v2.27. The broadcast always-on register covers
both Type-C orientations and persists across P3 power gating, while
start-up RX adaptation and continuous AFE, duty-cycle-correction, and
reference-level stages remain enabled.

DWC3 holds GUSB3PIPECTL.SUSPHY clear while the TCA transitions to
No-Connection, keeping the PHY in P2 so usb3_core APB accesses avoid
static power-gating timeouts.

Fixes: 8c2b331e6327 ("phy: Add USB3 PHY support to Google Tensor SoC USB PHY driver")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Tested on Google Pixel 10 (frankel) and Pixel 10 Pro (blazer) at
SuperSpeed (5 Gbit/s):

- The skip bits apply at every link rate; testing covered SuperSpeed
  (5 Gbit/s) only.
- A 150 s continuous-U0 ADB stream soak holds U0 with constant RX VGA
  code and zero GDBGLNMCC errors (previously dropped into SS.Inactive
  after ~75-80 s).
- Applies cleanly on next-20261217 and independently of
  "phy: phy-google-usb: reset USB3 PHY before init".
---
 drivers/phy/phy-google-usb.c | 39 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/drivers/phy/phy-google-usb.c b/drivers/phy/phy-google-usb.c
index 2acdb2b0e534..e8e3efcc2e93 100644
--- a/drivers/phy/phy-google-usb.c
+++ b/drivers/phy/phy-google-usb.c
@@ -6,8 +6,10 @@
  */
 
 #include <linux/bitfield.h>
+#include <linux/bits.h>
 #include <linux/cleanup.h>
 #include <linux/clk.h>
+#include <linux/err.h>
 #include <linux/io.h>
 #include <linux/iopoll.h>
 #include <linux/kernel.h>
@@ -20,6 +22,7 @@
 #include <linux/pm_runtime.h>
 #include <linux/regmap.h>
 #include <linux/reset.h>
+#include <linux/types.h>
 #include <linux/usb/typec_mux.h>
 
 /* USB_CFG_CSR */
@@ -49,6 +52,15 @@
 #define UPCS_PIPE_CONFIG_PG_MODE_STATIC BIT(6)
 #define UPCS_PIPE_CONFIG_LANE_RESET_NO_PG_EXIT BIT(9)
 
+/* USB3_CORE */
+#define RAWLANEAONX_DIG_RX_CONT_ALGO_CTL_OFFSET 0xe206
+#define RX_CONT_ALGO_CTL_SKIP_RX_PHS_CAL_CONT BIT(1)
+#define RX_CONT_ALGO_CTL_SKIP_RX_DFE_CAL_CONT BIT(2)
+#define RX_CONT_ALGO_CTL_SKIP_RX_VGA_ADAPT_CONT BIT(5)
+#define RX_CONT_ALGO_CTL_SKIP_RX_DFE_ADAPT_TAP1_CONT BIT(6)
+#define RX_CONT_ALGO_CTL_SKIP_RX_DFE_ADAPT_TAP25_CONT BIT(7)
+#define RX_CONT_ALGO_CTL_SKIP_RX_FOM_CONT BIT(8)
+
 /* USB3_TCA */
 #define TCA_INTR_STS_OFFSET 0x8
 #define TCA_INTR_STS_XA_ACT_EVT BIT(0)
@@ -157,6 +169,7 @@ struct google_usb_phy {
 	struct regmap *usb_cfg_regmap;
 	unsigned int usb2_cfg_offset;
 	void __iomem *usbdp_top_base;
+	void __iomem *usb3_core_base;
 	void __iomem *usb3_tca_base;
 	struct google_usb_phy_instance *insts;
 	/*
@@ -355,6 +368,7 @@ static int google_usb3_phy_init(struct phy *_phy)
 	struct google_usb_phy_instance *inst = phy_get_drvdata(_phy);
 	struct google_usb_phy *gphy = inst->parent;
 	int ret = 0;
+	u16 reg16;
 	u32 reg;
 
 	dev_dbg(gphy->dev, "initializing usb3 phy\n");
@@ -410,6 +424,25 @@ static int google_usb3_phy_init(struct phy *_phy)
 		return ret;
 	}
 
+	/*
+	 * On Tensor G5 ROM firmware (v2.18.0), mission-mode RX continuous
+	 * calibration and adaptation (CCA) drives VGA gain up after ~75s in
+	 * U0, causing 8b10b decode errors and dropping the link into
+	 * SS.Inactive. Skip the mission-mode RX slicer calibration, VGA/DFE
+	 * adaptation, and FOM stages while keeping start-up adaptation and
+	 * continuous AFE, DCC, and reference-level stages enabled.
+	 */
+	reg16 = readw(gphy->usb3_core_base +
+		      RAWLANEAONX_DIG_RX_CONT_ALGO_CTL_OFFSET);
+	reg16 |= RX_CONT_ALGO_CTL_SKIP_RX_PHS_CAL_CONT |
+		 RX_CONT_ALGO_CTL_SKIP_RX_DFE_CAL_CONT |
+		 RX_CONT_ALGO_CTL_SKIP_RX_VGA_ADAPT_CONT |
+		 RX_CONT_ALGO_CTL_SKIP_RX_DFE_ADAPT_TAP1_CONT |
+		 RX_CONT_ALGO_CTL_SKIP_RX_DFE_ADAPT_TAP25_CONT |
+		 RX_CONT_ALGO_CTL_SKIP_RX_FOM_CONT;
+	writew(reg16, gphy->usb3_core_base +
+		      RAWLANEAONX_DIG_RX_CONT_ALGO_CTL_OFFSET);
+
 	gphy->phy_state = COMBO_PHY_INIT_DONE;
 
 	retain_and_null_ptr(rst_dev);
@@ -570,6 +603,12 @@ static int google_usb_phy_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(gphy->usbdp_top_base),
 				    "invalid usbdp top\n");
 
+	gphy->usb3_core_base = devm_platform_ioremap_resource_byname(pdev,
+								     "usb3_core");
+	if (IS_ERR(gphy->usb3_core_base))
+		return dev_err_probe(dev, PTR_ERR(gphy->usb3_core_base),
+				     "invalid usb3 core\n");
+
 	gphy->usb3_tca_base = devm_platform_ioremap_resource_byname(pdev,
 								    "usb3_tca");
 	if (IS_ERR(gphy->usb3_tca_base))

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261218-lga-usbphy-rx-cca-2cb74682dab9

Best regards,
--  
André Draszik <andre.draszik@linaro.org>

