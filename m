Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589175;
	b=ENzch8AWjk9MxzsBryde9vnOJ8v5TEoGmp09SEvGYuyESGHiw+Pv0ctTbPjWOGLCDK4K
	 GwrWqhySuMe1lZLPmOj9T831MMG8GgpgmqubkZRqk2AdLHBRjuZ6TPXEDSrhkW+Bfz8HN
	 NMbJf7t6Ls/QVRVVvazGKPrcm5atQmRrzJvVDyeTnrrvPWoM2S8vvvOH4Qc4rah93soP3
	 uQFF36rUwvSfGKjuhplzgfdFbCv5y5bpA5ng5LLSN9+tXDSbcSnGq6TPf02qUhknYl8Ti
	 ac1/XxKSWRZDI/DsuTOQDfyoWV3FRYAdYfv7cGiSiWb7yfSt3BePY3wwiBXwV8ZvWHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=rHrvoPlINlWFrrwXsug7fE/vQSEvWgRdIjxZSsP72OQ=;
	b=12i0gYcMO1cndg4ZPGFCnMZqMYNNHkqgx/Z3SLol7Wl8ZQt3GUJ+7aBRQnrogHgn0Hj1
	 eswLql+y7TveiinJfM7zznlhBc0JKMHJqB8ezDJo7cABLDswuhKdrwZK18z8siN6/eYTM
	 AaeafQ2G44pTX+AffC1locPTu8Fyb1hz/E7tqL12nQQQW095r9WYxRkrMpPVYJpNmgMXC
	 39ie43tkiqx0S5eSko0/G7lPEihDmLC307Dgfgk5LchnM5HqSu9qbSf39Jvux5NaQGB4g
	 fY585Xtq3NWlKt7YCnAaW/2cWNmEGUHH7jqJRZk+C1ugyK1+0n/kfPiME+eVf3OA5uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HH7SGE4a;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28CB9606A333
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 10:19:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28CB9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HH7SGE4a
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c559e9bf774so246654566b.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 02:19:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797589173; x=1798193973; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rHrvoPlINlWFrrwXsug7fE/vQSEvWgRdIjxZSsP72OQ=;
        b=HH7SGE4aMYxTJIdhuiKNkRtB/U/IJJKzQi71vPx6amLqEmOGURK9j/b0pfJk88ztQU
         GnJ/rqjVfmLL1YzDDPyeGSItWWEIyvIDOVk/OKmVAqef2VusvUZmbjI/n4/yXKLtta/y
         Ql90Bs4KO2v0/lpY6ZKtb+LtOWB3qcoeC5TVcqIDr5OTtiKlahG6s7FmjO5lPOrSnSgz
         pCl4gua6io27ucSI/Vn/b6kFVug4l98l5oHxSB8oR/ETc2yLG/gLNqdD/4+umcfuP+Oz
         tGS+1o6aRZaA98ag/RYdAz6OkQeGF3OWbAEwQbXiT5fWQeWZjMx5Njcb1zRC3Bo0zddO
         q62Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589173; x=1798193973;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rHrvoPlINlWFrrwXsug7fE/vQSEvWgRdIjxZSsP72OQ=;
        b=Pk+fY7K0LGMi4zQZ/p6SGtqX/6nmApZW/NxFqQ5WM0r/u7tSh5d6umiNXg89hthQJ2
         iw6FEnBUQvRMhKtLc7lk0WexKAEkgJpO4L7tVx3ZlOuzYPFrGUh/RLuTEZvNSnfvj7wx
         LrKtHLf/g621Cpl46MGGeMa0EvIxDdjPv2DFGXk5ATv8lSV/bzYyeCNtCgXsOJwncy7+
         az18NPVbEa4GTWUHpKnPwXgxZCxlwO9cwyJXgrEAySwovIobGXBHbxXMu4pJ9cZdGwS0
         JQgpQ9pXEZjE5VQ6YDgHU/9OS8vDG/kSi0h5wN+Vu8Nv4mql7P3p7sbFZk4luRpbs9oK
         lz2g==
X-Forwarded-Encrypted: i=1; AL+hErH26D7y2L+xFEmEWhRzt8xdCJnUlpNLu3spM2DkluuToKqZRVN1SQoG5S8jTV66O7Ic/K27gFE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsjzNhO4DDziBono7LpGkaIN9ABhqOtKoVu+tO7WEYc+7U/v5h
	6hhgSwfQj/htj9Rc/wrY/6eO4r7SKhhDEQT2kgZAuohexlApXHYDFQVB8iUDUfAgEQgN0OXZ+aI
	9eSAM45I=
X-Gm-Gg: AZFdTZeyz6YHoH5YGSk2L1RTyQFnO+DxvEY90AvjQzJhlcro8ApxTe6Ts+DXLTKw2z2
	At2LAVR5OXNYK90IRYCfmPziD8lC06B+l4uHp5B44W2McIzVRd+J5nZIe+ZQHIfaYinoRny2SMm
	1gidyiPoH0eyBFlUSGRQNqKIy06zFEaRe6CZs2fSm8ukXe0RECil+CLvs1rhN5tQKzfLgr4XEU8
	c4kFeZtPYnkj87eUWccJT9rv0nkdy7d84MEJ6RP+Sde3zh7Dy6XjSqhO9NDZhuOIjN/eFYddedx
	34+gp7A/HWYfT/TgrOoZSwwD1B78a4y2D0PxLqzyTvC4NklgGh13Lxk894tTN7hW8bgzNVgNEie
	oEkjMrpej5T+85cE/fFkWF1j66JjgHwrGIDiwKnB5fHWRkrGIdAxL1QVKhyzO1HIeIdJoi0xSvU
	1nDviX21YjzIfQNlSw2va1WL5Ra+9dt/1jbBskcjMLd2iENVbdmdSvecyqSW99pSC1gB6k9w96S
	fm/cGNu+do5In6WKA5m8vsghwAugBzNFHJBagHF0JQXXfdqxKeXTbq6WPbl0U6J4YbiXONvSsqY
	zvSJpMjD9pVDUtNqcNgCJ+pyhM5LEdeO/OtthoSmkgjEaj6+iInvJ2AwqHO4O6zqa4M2/HKfGO7
	zhyeRHQjsuFZqqKhO1p4y0IUh+dXLtf58he/A/QQ=
X-Received: by 2002:a17:907:8e88:b0:c55:5eb6:7ee8 with SMTP id a640c23a62f3a-c56a37692fbmr367499566b.42.1797589173451;
        Fri, 18 Dec 2026 02:19:33 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c578e59b47fsm26258666b.32.2026.12.18.02.19.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:19:33 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 18 Dec 2026 10:19:31 +0000
Subject: [PATCH v4 1/2] phy: exynos5-usbdrd: gs101: re-init PIPE3 on
 orientation change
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
Message-Id: <20261218-gs101-usb-phy-orientation-v4-1-21a630cee35f@linaro.org>
References: <20261218-gs101-usb-phy-orientation-v4-0-21a630cee35f@linaro.org>
In-Reply-To: <20261218-gs101-usb-phy-orientation-v4-0-21a630cee35f@linaro.org>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>, 
 RD Babiera <rdbabiera@google.com>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, phone-devel@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

The SS lane mux on gs101 is programmed only when the PIPE3 phy is
initialized, based on the Type-C orientation known at that time.
The orientation switch callback just stores the new orientation and
relies on the USB controller to exit and re-initialize the phy, which
only happens if DWC3 enters runtime suspend.

If a cable is connected during boot, the phy is initialized before the
TCPC reports the orientation (e.g. ~4.0s vs. ~5.3s on Pixel 6), so the
lanes are programmed for TYPEC_ORIENTATION_NONE, i.e. as if reversed.
DWC3 doesn't runtime suspend while the cable stays connected (and
runtime PM is forbidden by default anyway), so the phy is never
re-initialized and the link comes up in high-speed only.

Re-run the PIPE3 init from the orientation switch callback if the
PIPE3 phy is initialized and not currently locked for the requested
orientation. Rewriting the lane mux registers alone isn't sufficient,
the link still comes up in high-speed only. Re-initialize before
signalling VBUS valid so DWC3 only sees VBUS once the lanes are right,
and only log failures so the TCPM still configures the USB role.

Track the locked orientation separately from the requested one so a
failed re-init is retried on replug, and stop storing
TYPEC_ORIENTATION_NONE on unplug to avoid re-initializing when a cable
is replugged in the same orientation.

Fixes: 09dc674295a3 ("phy: exynos5-usbdrd: subscribe to orientation notifier if required")
Cc: stable@vger.kernel.org # 6.15.x: 2ef1e78ef722: phy: samsung: usbdrd: propagate GS101 PIPE3 lock failures
Cc: stable@vger.kernel.org # 6.15.x
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/phy/samsung/phy-exynos5-usbdrd.c | 68 ++++++++++++++++++++++++++++++--
 1 file changed, 65 insertions(+), 3 deletions(-)

diff --git a/drivers/phy/samsung/phy-exynos5-usbdrd.c b/drivers/phy/samsung/phy-exynos5-usbdrd.c
index 2186b745d58f..71900530a785 100644
--- a/drivers/phy/samsung/phy-exynos5-usbdrd.c
+++ b/drivers/phy/samsung/phy-exynos5-usbdrd.c
@@ -509,6 +509,9 @@ struct exynos5_usbdrd_phy_drvdata {
  * @regulators: regulators for phy
  * @sw: TypeC orientation switch handle
  * @orientation: TypeC connector orientation - normal or flipped
+ * @pipe3_orientation: orientation the gs101 PIPE3 phy is currently locked for,
+ *		       or TYPEC_ORIENTATION_NONE if not locked
+ * @pipe3_initialized: gs101 PIPE3 phy is initialized (and not isolated)
  */
 struct exynos5_usbdrd_phy {
 	struct device *dev;
@@ -532,6 +535,8 @@ struct exynos5_usbdrd_phy {
 
 	struct typec_switch_dev *sw;
 	enum typec_orientation orientation;
+	enum typec_orientation pipe3_orientation;
+	bool pipe3_initialized;
 };
 
 static inline
@@ -1713,6 +1718,10 @@ static int exynos5_usbdrd_gs101_pipe3_init(struct exynos5_usbdrd_phy *phy_drd)
 	u32 reg;
 	int ret;
 
+	lockdep_assert_held(&phy_drd->phy_mutex);
+
+	phy_drd->pipe3_orientation = TYPEC_ORIENTATION_NONE;
+
 	exynos5_usbdrd_usbdp_g2_v4_ctrl_pma_ready(phy_drd);
 
 	/* force aux off */
@@ -1737,7 +1746,20 @@ static int exynos5_usbdrd_gs101_pipe3_init(struct exynos5_usbdrd_phy *phy_drd)
 	if (ret)
 		return ret;
 
-	return exynos5_usbdrd_usbdp_g2_v4_pma_check_cdr_lock(phy_drd);
+	ret = exynos5_usbdrd_usbdp_g2_v4_pma_check_cdr_lock(phy_drd);
+	if (ret)
+		return ret;
+
+	/*
+	 * Set these while still holding phy_mutex, so that the orientation
+	 * switch callback can't miss an orientation change.
+	 */
+	phy_drd->pipe3_initialized = true;
+	phy_drd->pipe3_orientation =
+		(phy_drd->orientation == TYPEC_ORIENTATION_NORMAL) ?
+		TYPEC_ORIENTATION_NORMAL : TYPEC_ORIENTATION_REVERSE;
+
+	return 0;
 }
 
 static int exynos5_usbdrd_gs101_phy_init(struct phy *phy)
@@ -1783,6 +1805,11 @@ static int exynos5_usbdrd_gs101_phy_exit(struct phy *phy)
 		ret = exynos850_usbdrd_phy_exit(phy);
 		if (ret)
 			return ret;
+	} else {
+		scoped_guard(mutex, &phy_drd->phy_mutex) {
+			phy_drd->pipe3_initialized = false;
+			phy_drd->pipe3_orientation = TYPEC_ORIENTATION_NONE;
+		}
 	}
 
 	exynos5_usbdrd_phy_isol(inst, true);
@@ -1880,8 +1907,45 @@ static int exynos5_usbdrd_orien_sw_set(struct typec_switch_dev *sw,
 
 	scoped_guard(mutex, &phy_drd->phy_mutex) {
 		void __iomem * const regs_base = phy_drd->reg_phy;
+		bool reinit_pipe3 = false;
 		unsigned int reg;
 
+		/*
+		 * The SS lanes are configured during PIPE3 init, for
+		 * TYPEC_ORIENTATION_NORMAL or else as reversed. If the PIPE3
+		 * phy is initialized already (e.g. the orientation is only
+		 * known after the USB controller probed) and isn't locked for
+		 * the requested orientation (including after a failed re-init),
+		 * initialize it again before signalling VBUS valid to the
+		 * controller. Rewriting the lane mux alone isn't enough for the
+		 * SS link to come up.
+		 *
+		 * TYPEC_ORIENTATION_NONE (unplug) isn't stored: orientation is
+		 * what the next PIPE3 init will program, and pipe3_orientation
+		 * is what the lanes are currently locked for (or NONE if a
+		 * previous init failed).
+		 *
+		 * Don't return an error, so that the Type-C port manager still
+		 * configures the USB role.
+		 */
+		if (orientation != TYPEC_ORIENTATION_NONE) {
+			phy_drd->orientation = orientation;
+			if (phy_drd->pipe3_initialized &&
+			    phy_drd->pipe3_orientation != orientation)
+				reinit_pipe3 = true;
+		}
+
+		if (reinit_pipe3) {
+			const struct exynos5_usbdrd_phy_config *cfg =
+				phy_drd->phys[EXYNOS5_DRDPHY_PIPE3].phy_cfg;
+
+			ret = cfg->phy_init(phy_drd);
+			if (ret)
+				dev_warn(phy_drd->dev,
+					 "Failed to reconfigure SS lanes: %d\n",
+					 ret);
+		}
+
 		if (orientation == TYPEC_ORIENTATION_NONE) {
 			reg = readl(regs_base + EXYNOS850_DRD_UTMI);
 			reg &= ~(UTMI_FORCE_VBUSVALID | UTMI_FORCE_BVALID);
@@ -1900,8 +1964,6 @@ static int exynos5_usbdrd_orien_sw_set(struct typec_switch_dev *sw,
 			reg |= HSP_VBUSVLDEXTSEL | HSP_VBUSVLDEXT;
 			writel(reg, regs_base + EXYNOS850_DRD_HSP);
 		}
-
-		phy_drd->orientation = orientation;
 	}
 
 	clk_bulk_disable_unprepare(phy_drd->drv_data->n_clks, phy_drd->clks);

-- 
2.98.0.rc1.299.g237ac43ce3-goog

