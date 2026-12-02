Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203951;
	b=TLLxeWGsNK/7x7rFTpilPYG/zM9+ralMpqFMrttfTntzafvLt/2haKvFjtzVLETSBWnu
	 nkrkkAt6UpB/6yiXyWbAoPUAKJ93mzeyXysyhpHdTPSDEywrzVvQHR/qVzhE9LKaKDYCw
	 u7bPyV7rbQpxHaF15kU88K9Rhzb6EEdNqwQ4CeYMA1Bqxl/kjdQbQYxupk7ies5+mR5b3
	 Kio/djd3iDshJgV+ytbsMY4LgWEGNof+Gk1khnZXTfuErHHXFcZIaS6IQKghDfEUbMGbG
	 MbZGV/8uzyzX1GFhh1iUg54zlz2lPdLr0arQ8xLqr69ZLP9Gtw4LDlX1kRuIePPzcmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203951;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mgHM8ZX3K+2kaA35tAwJPvb+h47n5OAOOtE1s4DX+Xo=;
	b=oPCyrqJYUgZLVGJlqypZiVPIB6H0lK4kIbTF7HHcmD6JcZ/ALhbI+jPRuGgwrs6YEq6C
	 q7zL5PDfGeyAg1JXUJTb0j5HmknKU6t8H0Ex7yttGstYMdwYPGOI5nikwObRsnRvbsLTv
	 nSpUYt7vLAVI/ObK/u+k/tI86hrmHjISfs6YpbxbtQ4YE/dUY95HDQTDVuWjiqb9RB3Ix
	 nVAAAehmtiBsdSlWQWwSIgjimR9jqJ5jfncvy1SD1YY1WjIY5dx/9Hm1SLYEAnPMr9htX
	 sgM8n6nlzonXIxf12knIXYv7L9Sy3UI3ZvZHsr8IUxA+4E7kkbxYLtV0a9gRYYJXUFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aXU1pzgh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AC3E606A327;
	Wed,  2 Dec 2026 09:32:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aXU1pzgh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C57D81F000C1;
	Wed,  2 Dec 2026 09:32:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796203951;
	bh=mgHM8ZX3K+2kaA35tAwJPvb+h47n5OAOOtE1s4DX+Xo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aXU1pzghPlCtOfNCMW8X8+ncBnmry6E82naZ/kyGD3kdRgLpygMI7o6bINB2p5AEU
	 PhjxM3goqRT0F/ftpWHbSx/49CZM6bwUzMSwnmy8Pao7/+Yk6n7kndL/QVXXpnaTQp
	 u9aMuTxW+ifjPHfu5jLoG6aqeo2abCcSe1zuzNO8nN37TcbwlP+LpldoHsayXRiDIw
	 9uTtOsL3fbjZj0bVzOgkrpHXMs//4gnKcBILe79N3iq+vYT0Sl+R+hs7FSb2djMjo3
	 DsRE6uCVCim9SYgraBQkilXlhE3xRFrY9+92cF1MfhQlG10VrJXnvfMyC8f+k/Ucmk
	 JJBzFCYcJe2zw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Dong Aisheng <aisheng.dong@nxp.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Jacky Bai <ping.bai@nxp.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	NXP S32 Linux Team <s32@nxp.com>,
	Linus Walleij <linusw@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Haibo Chen <haibo.chen@nxp.com>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Danilo Krummrich <dakr@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	Shawn Guo <shawn.guo@linaro.org>,
	linux-gpio@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 06/12] pinctrl: imx: Serialise MMIO register updates with a spinlock
Date: Wed,  2 Dec 2026 09:30:00 +0000
Message-ID: <a73c02be436c1c088b4bf24ee6f9aa15f9ddd55b.1796203691.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796203691.git.lee@kernel.org>
References: <cover.1796203691.git.lee@kernel.org>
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

The pinctrl core does not serialise .set_mux() and .pin_config_set()
callbacks against one another or against concurrent .set_mux() calls.
On i.MX platforms that share mux and configuration registers via
SHARE_MUX_CONF_REG or share general-purpose select-input registers,
concurrent read-modify-write sequences in imx_pmx_set_one_pin_mmio(),
imx_pinconf_set_mmio(), and the GPIO direction callbacks can race and
overwrite each other's updates.

Add a raw_spinlock_t to struct imx_pinctrl and hold it across MMIO
read-modify-write register updates.

Fixes: 94176faf279b ("pinctrl: imx: work around select input quirk")
Closes: https://sashiko.dev/#/bug/linux-ccaf34b8-b920-49e6-a8b2-363ee2e9785b
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/pinctrl/freescale/pinctrl-imx.c     | 10 ++++++++++
 drivers/pinctrl/freescale/pinctrl-imx.h     |  2 ++
 drivers/pinctrl/freescale/pinctrl-imx7ulp.c |  3 +++
 drivers/pinctrl/freescale/pinctrl-imx8ulp.c |  3 +++
 drivers/pinctrl/freescale/pinctrl-vf610.c   |  3 +++
 5 files changed, 21 insertions(+)

diff --git a/drivers/pinctrl/freescale/pinctrl-imx.c b/drivers/pinctrl/freescale/pinctrl-imx.c
index b1114dce3485..807f72b8b6ab 100644
--- a/drivers/pinctrl/freescale/pinctrl-imx.c
+++ b/drivers/pinctrl/freescale/pinctrl-imx.c
@@ -168,6 +168,7 @@ static int imx_pmx_set_one_pin_mmio(struct imx_pinctrl *ipctl,
 	const struct imx_pinctrl_soc_info *info = ipctl->info;
 	struct imx_pin_mmio *pin_mmio = &pin->conf.mmio;
 	const struct imx_pin_reg *pin_reg;
+	unsigned long flags;
 	unsigned int pin_id;
 
 	pin_id = pin->pin;
@@ -182,10 +183,12 @@ static int imx_pmx_set_one_pin_mmio(struct imx_pinctrl *ipctl,
 	if (info->flags & SHARE_MUX_CONF_REG) {
 		u32 reg;
 
+		raw_spin_lock_irqsave(&ipctl->lock, flags);
 		reg = readl(ipctl->base + pin_reg->mux_reg);
 		reg &= ~info->mux_mask;
 		reg |= (pin_mmio->mux_mode << info->mux_shift);
 		writel(reg, ipctl->base + pin_reg->mux_reg);
+		raw_spin_unlock_irqrestore(&ipctl->lock, flags);
 		dev_dbg(ipctl->dev, "write: offset 0x%x val 0x%x\n",
 			pin_reg->mux_reg, reg);
 	} else {
@@ -217,10 +220,12 @@ static int imx_pmx_set_one_pin_mmio(struct imx_pinctrl *ipctl,
 		 * The input_reg[i] here is actually some IOMUXC general
 		 * purpose register, not regular select input register.
 		 */
+		raw_spin_lock_irqsave(&ipctl->lock, flags);
 		val = readl(ipctl->base + pin_mmio->input_reg);
 		val &= ~mask;
 		val |= select << shift;
 		writel(val, ipctl->base + pin_mmio->input_reg);
+		raw_spin_unlock_irqrestore(&ipctl->lock, flags);
 	} else if (pin_mmio->input_reg) {
 		/*
 		 * Regular select input register can never be at offset
@@ -390,11 +395,15 @@ static int imx_pinconf_set_mmio(struct pinctrl_dev *pctldev,
 
 	for (i = 0; i < num_configs; i++) {
 		if (info->flags & SHARE_MUX_CONF_REG) {
+			unsigned long flags;
 			u32 reg;
+
+			raw_spin_lock_irqsave(&ipctl->lock, flags);
 			reg = readl(ipctl->base + pin_reg->conf_reg);
 			reg &= info->mux_mask;
 			reg |= configs[i];
 			writel(reg, ipctl->base + pin_reg->conf_reg);
+			raw_spin_unlock_irqrestore(&ipctl->lock, flags);
 			dev_dbg(ipctl->dev, "write: offset 0x%x val 0x%x\n",
 				pin_reg->conf_reg, reg);
 		} else {
@@ -840,6 +849,7 @@ int imx_pinctrl_probe(struct platform_device *pdev,
 	imx_pmx_ops.gpio_set_direction = info->gpio_set_direction;
 
 	mutex_init(&ipctl->mutex);
+	raw_spin_lock_init(&ipctl->lock);
 
 	ipctl->info = info;
 	ipctl->dev = &pdev->dev;
diff --git a/drivers/pinctrl/freescale/pinctrl-imx.h b/drivers/pinctrl/freescale/pinctrl-imx.h
index 8fa7e1e2521d..0d33584fa710 100644
--- a/drivers/pinctrl/freescale/pinctrl-imx.h
+++ b/drivers/pinctrl/freescale/pinctrl-imx.h
@@ -12,6 +12,7 @@
 #define __DRIVERS_PINCTRL_IMX_H
 
 #include <linux/pinctrl/pinmux.h>
+#include <linux/spinlock.h>
 
 struct platform_device;
 
@@ -79,6 +80,7 @@ struct imx_pinctrl {
 	struct imx_pin_reg *pin_regs;
 	unsigned int group_index;
 	struct mutex mutex;
+	raw_spinlock_t lock;
 };
 
 struct imx_pinctrl_soc_info {
diff --git a/drivers/pinctrl/freescale/pinctrl-imx7ulp.c b/drivers/pinctrl/freescale/pinctrl-imx7ulp.c
index 063805daee03..b44bbc77ab4a 100644
--- a/drivers/pinctrl/freescale/pinctrl-imx7ulp.c
+++ b/drivers/pinctrl/freescale/pinctrl-imx7ulp.c
@@ -263,18 +263,21 @@ static int imx7ulp_pmx_gpio_set_direction(struct pinctrl_dev *pctldev,
 {
 	struct imx_pinctrl *ipctl = pinctrl_dev_get_drvdata(pctldev);
 	const struct imx_pin_reg *pin_reg;
+	unsigned long flags;
 	u32 reg;
 
 	pin_reg = &ipctl->pin_regs[offset];
 	if (pin_reg->mux_reg == -1)
 		return -EINVAL;
 
+	raw_spin_lock_irqsave(&ipctl->lock, flags);
 	reg = readl(ipctl->base + pin_reg->mux_reg);
 	if (input)
 		reg = (reg & ~BM_OBE_ENABLED) | BM_IBE_ENABLED;
 	else
 		reg = (reg & ~BM_IBE_ENABLED) | BM_OBE_ENABLED;
 	writel(reg, ipctl->base + pin_reg->mux_reg);
+	raw_spin_unlock_irqrestore(&ipctl->lock, flags);
 
 	return 0;
 }
diff --git a/drivers/pinctrl/freescale/pinctrl-imx8ulp.c b/drivers/pinctrl/freescale/pinctrl-imx8ulp.c
index 88af25b0d48e..a869de92aeba 100644
--- a/drivers/pinctrl/freescale/pinctrl-imx8ulp.c
+++ b/drivers/pinctrl/freescale/pinctrl-imx8ulp.c
@@ -222,18 +222,21 @@ static int imx8ulp_pmx_gpio_set_direction(struct pinctrl_dev *pctldev,
 {
 	struct imx_pinctrl *ipctl = pinctrl_dev_get_drvdata(pctldev);
 	const struct imx_pin_reg *pin_reg;
+	unsigned long flags;
 	u32 reg;
 
 	pin_reg = &ipctl->pin_regs[offset];
 	if (pin_reg->mux_reg == -1)
 		return -EINVAL;
 
+	raw_spin_lock_irqsave(&ipctl->lock, flags);
 	reg = readl(ipctl->base + pin_reg->mux_reg);
 	if (input)
 		reg = (reg & ~BM_OBE_ENABLED) | BM_IBE_ENABLED;
 	else
 		reg = (reg & ~BM_IBE_ENABLED) | BM_OBE_ENABLED;
 	writel(reg, ipctl->base + pin_reg->mux_reg);
+	raw_spin_unlock_irqrestore(&ipctl->lock, flags);
 
 	return 0;
 }
diff --git a/drivers/pinctrl/freescale/pinctrl-vf610.c b/drivers/pinctrl/freescale/pinctrl-vf610.c
index 77d077618782..930e414ca8d7 100644
--- a/drivers/pinctrl/freescale/pinctrl-vf610.c
+++ b/drivers/pinctrl/freescale/pinctrl-vf610.c
@@ -295,6 +295,7 @@ static int vf610_pmx_gpio_set_direction(struct pinctrl_dev *pctldev,
 {
 	struct imx_pinctrl *ipctl = pinctrl_dev_get_drvdata(pctldev);
 	const struct imx_pin_reg *pin_reg;
+	unsigned long flags;
 	u32 reg;
 
 	pin_reg = &ipctl->pin_regs[offset];
@@ -302,12 +303,14 @@ static int vf610_pmx_gpio_set_direction(struct pinctrl_dev *pctldev,
 		return -EINVAL;
 
 	/* IBE always enabled allows us to read the value "on the wire" */
+	raw_spin_lock_irqsave(&ipctl->lock, flags);
 	reg = readl(ipctl->base + pin_reg->mux_reg);
 	if (input)
 		reg &= ~0x2;
 	else
 		reg |= 0x2;
 	writel(reg, ipctl->base + pin_reg->mux_reg);
+	raw_spin_unlock_irqrestore(&ipctl->lock, flags);
 
 	return 0;
 }
-- 
2.56.1.911.g883d8bcb20-goog

