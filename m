Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419895;
	b=o5dsl6nZJZUvjfP0c2rjxvSRvuLY/u2Dc1XPpnfjUczIbVOQlcJDPKuzZuyXxi/cr/lH
	 SvkZevLpWbli5GwiXxIrp3b6rOIch+57h73XQybu6B/GcfMlej+4Ciq3ZjKlM+bbk019i
	 ARB9ly6EmvCLKtRvTlxrn4N1VmeMezKiXYOb8xucSKJO/G37aTqR+shxIWh/O5gJX5Qqe
	 og+BcwFkLTwK5EQ8xsJKi0ZWghZsofwMU8ceeGfA8yvS7m2swQp6kXHu5tY/6S6wntrmA
	 9RnfSl6QVMJzU/b7L42+SvszdBnk0//60hhamCnpZtvaoiVCFdZncI/qqb9KFra9CiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419895;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vanx01fPSHlv8sodwnYjtSOhDoN5l/1xp2dT9jqrihA=;
	b=ZRH7APTFjoGK1nAecQxfSyOdjgSjoPsiDPMc2VIqwgmpblEodM9JOwtuXi8oJBTlETw1
	 GnpHUXOInMoazsG7ogzBvZ/5W46JC+snbGffGjCiu1nN4ebdnNeWP4nfjAq00gNFpsmdT
	 DVmL1I1Z54s4xFM5Xh6qEVvzFpkPrC1IaQnTjiJmi+wlY540huiwgQNxwW5MnZ7rKaJqS
	 aUDUqGGcVaQRrjhxPScok6Wjv1y2y4A4jpLsbDfFViw1AI1w77gqNV7ZOh+QZ8MShN3Ek
	 WEz/HhJSnTtiJjfC7mHrMVx/Enh8O2IDQDfoiVNqH8AvRVsVLmy/sGkqvYkeqY8djPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gKcRzXAr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B5C5606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:18:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gKcRzXAr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D8FE1F01568;
	Wed, 16 Dec 2026 11:18:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797419895;
	bh=vanx01fPSHlv8sodwnYjtSOhDoN5l/1xp2dT9jqrihA=;
	h=Subject:To:Cc:From:Date;
	b=gKcRzXAr0wXjn6JBnruL8J7SxGyu9OK2UM5u1Cwxq6i3MnVO+o/sJ5iwXzwx9+3/k
	 bKZNogcLvDTfmEx5GT3LPaqJ4SqEAROfsCv+5aKy0f633Rp+SyKSE/fTrLOQyHdQ2s
	 6BmqmwbY06RNADRUbdr53yPzUEu+kyXdJkJ6enHs=
Subject: FAILED: patch "[PATCH] mmc: mmci: stm32: reset and restore SDMMC state on system" failed to apply to 6.12-stable tree
To: christophe.kerello@foss.st.com,marex@nabladev.com,ulfh@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:38:22 +0100
Message-ID: <2026121622-overstate-lunacy-8c90@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x f552cd223c3f097cd88e25c0c4339d821f8f62be
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121622-overstate-lunacy-8c90@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From f552cd223c3f097cd88e25c0c4339d821f8f62be Mon Sep 17 00:00:00 2001
From: Christophe Kerello <christophe.kerello@foss.st.com>
Date: Fri, 13 Nov 2026 17:35:44 +0100
Subject: [PATCH] mmc: mmci: stm32: reset and restore SDMMC state on system
 resume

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

diff --git a/drivers/mmc/host/mmci.c b/drivers/mmc/host/mmci.c
index 4db5c55b2700..810a7f00827f 100644
--- a/drivers/mmc/host/mmci.c
+++ b/drivers/mmc/host/mmci.c
@@ -278,6 +278,7 @@ static struct variant_data variant_stm32_sdmmc = {
 	.busy_detect		= true,
 	.busy_detect_flag	= MCI_STM32_BUSYD0,
 	.busy_detect_mask	= MCI_STM32_BUSYD0ENDMASK,
+	.reset_on_resume	= true,
 	.init			= sdmmc_variant_init,
 };
 
@@ -307,6 +308,7 @@ static struct variant_data variant_stm32_sdmmcv2 = {
 	.busy_detect		= true,
 	.busy_detect_flag	= MCI_STM32_BUSYD0,
 	.busy_detect_mask	= MCI_STM32_BUSYD0ENDMASK,
+	.reset_on_resume	= true,
 	.init			= sdmmc_variant_init,
 };
 
@@ -336,6 +338,7 @@ static struct variant_data variant_stm32_sdmmcv3 = {
 	.busy_detect		= true,
 	.busy_detect_flag	= MCI_STM32_BUSYD0,
 	.busy_detect_mask	= MCI_STM32_BUSYD0ENDMASK,
+	.reset_on_resume	= true,
 	.init			= sdmmc_variant_init,
 };
 
@@ -2586,8 +2589,63 @@ static int mmci_runtime_resume(struct device *dev)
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
index 4d3647f9ec06..3a053e40d113 100644
--- a/drivers/mmc/host/mmci.h
+++ b/drivers/mmc/host/mmci.h
@@ -334,6 +334,9 @@ enum mmci_busy_state {
  * @supports_sdio_irq: allow SD I/O card to interrupt the host
  * @stm32_idmabsize_mask: stm32 sdmmc idma buffer size.
  * @dma_flow_controller: use peripheral as flow controller for DMA.
+ * @reset_on_resume: on system resume, if the card is powered off, reset the
+ *		     IP and restore MMCICLOCK, MMCIDATACTRL and MMCIPOWER, as
+ *		     the IP may have been used by a bootloader or the bootrom.
  */
 struct variant_data {
 	unsigned int		clkreg;
@@ -382,6 +385,7 @@ struct variant_data {
 	u32			stm32_idmabsize_mask;
 	u32			stm32_idmabsize_align;
 	bool			dma_flow_controller;
+	bool			reset_on_resume;
 	void (*init)(struct mmci_host *host);
 };
 

