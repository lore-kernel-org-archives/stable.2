Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518370;
	b=LmuwcStlGn//ZjMAIUEXtSmpptMEohiUIjkJ4tVQQI3VMTD/vMKM3lCvI/QYEhsG+tjC
	 IJe0sFakI1bH0FmHAS4axELbqmnngS3hJgJFA1bzVzAPMJFWv2DHHlsrINrTMuEAofU/j
	 OK+JyAem4BGaITaX31t1WvFAPOoXLJehQNUsFkLsQL5qKhNn4fLBWVER6S8j1c78neqY5
	 x4ln+C5c1KAsTurPzXsrcB9laDsdzQ1/oNYVOidR+iUpUS9NuI8W2pbwSvXA2dGbugxOC
	 rb8yU1+0RknO/VwAQvEtD4F95ncGtIypyKKcteFHKE5a7N3tQjLVEaWiAKzRNl11r4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518370;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pcRohzCp13i9X2taLeQ3cQtR+nTl27JNTsxrTdEV6pY=;
	b=PhKPF4gMPdk4sDjrCZQLBHGe0UMspn3QbmJzP8WRfKSD5zk1LfnF06kphrT/h+pslxut
	 eGfr8NxYMWetd3trYY3SNPWQPnYeRruRw3vuIoEt8a/RFmA1RBm27QKVr9MxPMigbo6jB
	 T+tKKUVvVq+ukGyOJMun3SJqqGmxlNXE5S1eN6buAo830UzmQ63DkBMcgM9lcDXy1kr7Z
	 euazRh702cbUibC4lVpTllHzQVnwanAqTsYpI/Wl3FHHhMtxMC8XgoRY4qnlpFYdWWi7J
	 a7mvJfdLkiXN75Jrrmmqx/EgY+sPukZ8mSgRMRoQhD3FptkCFo7hUlUPFnPZwSMXOxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZF6Yuv1l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ED98606A329
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:39:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZF6Yuv1l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FF231F01566;
	Thu, 17 Dec 2026 14:39:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797518370;
	bh=pcRohzCp13i9X2taLeQ3cQtR+nTl27JNTsxrTdEV6pY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZF6Yuv1lZYYnuFB9rVJvae2ZYI/d11c+udjuwMHzBbdgu8l+0ssByhPazNggMDNth
	 o3e2klzUAvq3XuhpMojpfZX7v/W64lYb94cDsZ5fPlBKYclFuXdVZ8z08vm2/yuSxV
	 ssTNgVG4hwzGUSr8+wog3GgYlnqFlypF6noWgw5V+4Fbwrrsni53fdrazBzZZXveSz
	 VKWfKn5NInyOao896/kozJtYQYcV/XtYSzSbOeWgIa6sDDqVbodOE7fYnKYIM73KGy
	 WaGg+ugOnYzEI2mc1e0UMyvEIa9JRIUGIJT84GBDSDdeYm1UMZlPflJ3DnW4PU5hyz
	 JpVDei5LQNkjA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Christophe Kerello <christophe.kerello@foss.st.com>,
	Marek Vasut <marex@nabladev.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 4/4] mmc: mmci: stm32: reset and restore SDMMC state on system resume
Date: Thu, 17 Dec 2026 09:39:26 -0500
Message-ID: <20261217143804.2926754-4-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217143804.2926754-1-sashal@kernel.org>
References: <2026121624-browbeat-reemerge-9036@gregkh>
 <20261217143804.2926754-1-sashal@kernel.org>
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
[ sashal: omitted the reset_on_resume initializer for the absent STM32 SDMMC v3 variant ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/mmc/host/mmci.c | 57 +++++++++++++++++++++++++++++++++++++++++
 drivers/mmc/host/mmci.h |  4 +++
 2 files changed, 61 insertions(+)

diff --git a/drivers/mmc/host/mmci.c b/drivers/mmc/host/mmci.c
index 99c0651da9478..08b099061baf4 100644
--- a/drivers/mmc/host/mmci.c
+++ b/drivers/mmc/host/mmci.c
@@ -276,6 +276,7 @@ static struct variant_data variant_stm32_sdmmc = {
 	.busy_detect		= true,
 	.busy_detect_flag	= MCI_STM32_BUSYD0,
 	.busy_detect_mask	= MCI_STM32_BUSYD0ENDMASK,
+	.reset_on_resume	= true,
 	.init			= sdmmc_variant_init,
 };
 
@@ -304,6 +305,7 @@ static struct variant_data variant_stm32_sdmmcv2 = {
 	.busy_detect		= true,
 	.busy_detect_flag	= MCI_STM32_BUSYD0,
 	.busy_detect_mask	= MCI_STM32_BUSYD0ENDMASK,
+	.reset_on_resume	= true,
 	.init			= sdmmc_variant_init,
 };
 
@@ -2372,8 +2374,63 @@ static int mmci_runtime_resume(struct device *dev)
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
index 6befbfdbc4f53..bdd557b5aea16 100644
--- a/drivers/mmc/host/mmci.h
+++ b/drivers/mmc/host/mmci.h
@@ -315,6 +315,9 @@ struct mmci_host;
  * @dma_lli: true if variant has dma link list feature.
  * @stm32_idmabsize_mask: stm32 sdmmc idma buffer size.
  * @dma_flow_controller: use peripheral as flow controller for DMA.
+ * @reset_on_resume: on system resume, if the card is powered off, reset the
+ *		     IP and restore MMCICLOCK, MMCIDATACTRL and MMCIPOWER, as
+ *		     the IP may have been used by a bootloader or the bootrom.
  */
 struct variant_data {
 	unsigned int		clkreg;
@@ -362,6 +365,7 @@ struct variant_data {
 	u32			stm32_idmabsize_mask;
 	u32			stm32_idmabsize_align;
 	bool			dma_flow_controller;
+	bool			reset_on_resume;
 	void (*init)(struct mmci_host *host);
 };
 
-- 
2.53.0

