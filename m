Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517700;
	b=USmx59GMAuSMTHy1/L4h1XZG6G3rvMBHEuMbR2LlEitbEpDiYDgm0j5tvsWbXngFb7Y8
	 TXELvFBnzfX2fg4xyd+ddsCz2Pu4pKkLi0yflHLckfwLoQVorGyaYiZY73boxolyMO6nV
	 LHIZ1RKzqWAuKkYM2vOljuLQSL6+/OmRnLL75em6hynGy/hYpQrzKPcL5FXY/OI2YRygK
	 As9rox5GEm44JjPh8IabyaXWczuig0CaRtseGbKUpF0G9LfLYeBdwcYrVC4rX4wDhXyoB
	 jRsLULApIdkUWSTy3nmvTULreDpi3G7X8UiBipfbWJ+B/aTkEEqASaGJYjs4VJtQevw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517700;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zu5+9AaDHG/RMgnujKH7n1vCBx3VRDT/lGwdkAQS4uo=;
	b=ABssZ/vpWl0oWrlvtxmiyWoRGP8JQmLGMPbirDP+JuHICMujX7kWrGfUgJEBphizwbXD
	 ayyX73+pdLEKspjYEWM6ExvdurV57aJY2DxXTCqu/JqyPW3shnQA4Se2zCRUPvaEmNvM5
	 wzzZb2+vhz/RrxedW9uQLewXlW4Lg/zUgTshsv2spO+aB9LRlfISTwZGAiiqMhbmMZB/1
	 jxW8Q228ePzdtCHnC3P16pUD7YFOjFOC1M4GFFIGQIMCR7riH3uiV/ixlQjcrppi26g4v
	 Wb0vwv5ARGkmA+uvSPV8Yv+DESpSoZ7vFAODJ8am+4R8ABn2TI3ZcsoYZEHW/9DFdEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="osA/Ghux";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F9BA606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:28:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=osA/Ghux
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B42D81F00936;
	Thu, 17 Dec 2026 14:28:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517700;
	bh=zu5+9AaDHG/RMgnujKH7n1vCBx3VRDT/lGwdkAQS4uo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=osA/Ghux2sz5jn3CjQloT0JHiXGRM8Wo5M2YcfsKHlfTfv2Y6m5cSG6gGW0wwV9CU
	 nlcuQKBr7UfhMCBY2EJ/LxjTSP9qCVPcrVuGlhbQaMTNLGdwboL6p18bHPV8jggkj0
	 VQEFUQbpbjmF4kys76/XsRF5+Z6eK5oQouiwtskerKew0o3WeihrPlIBY5Ep1vS/i9
	 BRRGuIzf1eIOqUV5Tnum75TYQ6E6VmtIMxsPEM6Aq+kFv19fee1t6qSMC+E3gyI21Z
	 cHQBInhqb2rt73/HQhTJv1JtP9/Bf3Ktd+iJEONRItAQh4bBTywbBwOj9Z2KO96oMR
	 zH2TxlhWBgA2Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Christophe Kerello <christophe.kerello@foss.st.com>,
	Marek Vasut <marex@nabladev.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 3/3] mmc: mmci: stm32: reset and restore SDMMC state on system resume
Date: Thu, 17 Dec 2026 09:28:17 -0500
Message-ID: <20261217142718.2921472-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217142718.2921472-1-sashal@kernel.org>
References: <2026121623-cricket-wifi-9655@gregkh>
 <20261217142718.2921472-1-sashal@kernel.org>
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

From: Christophe Kerello <christophe.kerello@foss.st.com>

[ Upstream commit f552cd223c3f097cd88e25c0c4339d821f8f62be ]

On standby exit, the bootrom may reuse the SDMMC instance used as boot
device, leaving the IP in a state not known by Linux.

STM32 variants do not set pwrreg_nopower, so MMCICLOCK, MMCIDATACTRL and
MMCIPOWER are neither saved nor restored by mmci_save()/mmci_restore():
their content is expected to be retained by the hardware.

Add a reset_on_resume variant flag. When set, and if the card is powered
off and a reset line is available, reset the IP on system resume and
restore the cached MMCICLOCK, MMCIDATACTRL and MMCIPOWER values.

This is done from a .resume_noirq callback, so that mmci_irq() cannot run
on a state left by the bootrom once device interrupts are re-enabled. It
also runs before pm_runtime_force_resume(), which does not resume the
device if it was already runtime suspended before system suspend. The
clock is therefore enabled locally for the duration of the sequence.
Clock and reset errors are reported to the PM core.

Enable the flag for all STM32 SDMMC variants.

Fixes: 46b723dd867d ("mmc: mmci: add stm32 sdmmc variant")
Cc: stable@vger.kernel.org
Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>
Tested-by: Marek Vasut <marex@nabladev.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/mmc/host/mmci.c | 58 +++++++++++++++++++++++++++++++++++++++++
 drivers/mmc/host/mmci.h |  4 +++
 2 files changed, 62 insertions(+)

diff --git a/drivers/mmc/host/mmci.c b/drivers/mmc/host/mmci.c
index 4bb765bd2cb5d..ab5b8f8bce0b5 100644
--- a/drivers/mmc/host/mmci.c
+++ b/drivers/mmc/host/mmci.c
@@ -277,6 +277,7 @@ static struct variant_data variant_stm32_sdmmc = {
 	.busy_detect		= true,
 	.busy_detect_flag	= MCI_STM32_BUSYD0,
 	.busy_detect_mask	= MCI_STM32_BUSYD0ENDMASK,
+	.reset_on_resume	= true,
 	.init			= sdmmc_variant_init,
 };
 
@@ -305,6 +306,7 @@ static struct variant_data variant_stm32_sdmmcv2 = {
 	.busy_detect		= true,
 	.busy_detect_flag	= MCI_STM32_BUSYD0,
 	.busy_detect_mask	= MCI_STM32_BUSYD0ENDMASK,
+	.reset_on_resume	= true,
 	.init			= sdmmc_variant_init,
 };
 
@@ -333,6 +335,7 @@ static struct variant_data variant_stm32_sdmmcv3 = {
 	.busy_detect		= true,
 	.busy_detect_flag	= MCI_STM32_BUSYD0,
 	.busy_detect_mask	= MCI_STM32_BUSYD0ENDMASK,
+	.reset_on_resume	= true,
 	.init			= sdmmc_variant_init,
 };
 
@@ -2529,8 +2532,63 @@ static int mmci_runtime_resume(struct device *dev)
 	return 0;
 }
 
+static int mmci_reset_on_resume(struct mmci_host *host)
+{
+	struct device *dev = mmc_dev(host->mmc);
+	unsigned long flags;
+	int ret;
+
+	if (!host->variant->reset_on_resume || !host->rst ||
+	    host->mmc->ios.power_mode != MMC_POWER_OFF)
+		return 0;
+
+	ret = clk_prepare_enable(host->clk);
+	if (ret) {
+		dev_err(dev, "failed to enable clock: %d\n", ret);
+		return ret;
+	}
+
+	ret = reset_control_assert(host->rst);
+	if (ret) {
+		dev_err(dev, "failed to assert reset: %d\n", ret);
+		goto out;
+	}
+
+	udelay(2);
+
+	ret = reset_control_deassert(host->rst);
+	if (ret) {
+		dev_err(dev, "failed to deassert reset: %d\n", ret);
+		goto out;
+	}
+
+	spin_lock_irqsave(&host->lock, flags);
+	writel(host->clk_reg, host->base + MMCICLOCK);
+	writel(host->datactrl_reg, host->base + MMCIDATACTRL);
+	writel(host->pwr_reg, host->base + MMCIPOWER);
+	mmci_reg_delay(host);
+	spin_unlock_irqrestore(&host->lock, flags);
+
+out:
+	clk_disable_unprepare(host->clk);
+
+	return ret;
+}
+
+static int mmci_resume_noirq(struct device *dev)
+{
+	struct amba_device *adev = to_amba_device(dev);
+	struct mmc_host *mmc = amba_get_drvdata(adev);
+
+	if (!mmc)
+		return 0;
+
+	return mmci_reset_on_resume(mmc_priv(mmc));
+}
+
 static const struct dev_pm_ops mmci_dev_pm_ops = {
 	SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend, pm_runtime_force_resume)
+	NOIRQ_SYSTEM_SLEEP_PM_OPS(NULL, mmci_resume_noirq)
 	RUNTIME_PM_OPS(mmci_runtime_suspend, mmci_runtime_resume, NULL)
 };
 
diff --git a/drivers/mmc/host/mmci.h b/drivers/mmc/host/mmci.h
index 34d9897c289b3..95e61f45440be 100644
--- a/drivers/mmc/host/mmci.h
+++ b/drivers/mmc/host/mmci.h
@@ -333,6 +333,9 @@ enum mmci_busy_state {
  * @dma_lli: true if variant has dma link list feature.
  * @stm32_idmabsize_mask: stm32 sdmmc idma buffer size.
  * @dma_flow_controller: use peripheral as flow controller for DMA.
+ * @reset_on_resume: on system resume, if the card is powered off, reset the
+ *		     IP and restore MMCICLOCK, MMCIDATACTRL and MMCIPOWER, as
+ *		     the IP may have been used by a bootloader or the bootrom.
  */
 struct variant_data {
 	unsigned int		clkreg;
@@ -380,6 +383,7 @@ struct variant_data {
 	u32			stm32_idmabsize_mask;
 	u32			stm32_idmabsize_align;
 	bool			dma_flow_controller;
+	bool			reset_on_resume;
 	void (*init)(struct mmci_host *host);
 };
 
-- 
2.53.0

