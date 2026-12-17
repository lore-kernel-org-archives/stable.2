Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518369;
	b=4dHg8ouxbIjZ1z+C6F4oUiyJwnWAy8LfbG2XJaSC76wEs9T8xb25ylRzpL44l2YDmwq5
	 CFYQkE50CL/bceUBK5qq20c5WDPUtoCNG2y9GYynBwvTp1TIs+nApCsMmvLlMICLcjiHg
	 egxOw8UuAZ7I1fAYVnqw2gYN80u7brxMFCOd0amKk4AItSh7501aodHwXqi19XLyUsgs7
	 M+QBI9StCa9FOtspaVToPg7Nh9Aw6MQDthHyU+pb/C8QxAmxlR4rQl6VE7dTwLUVttMFB
	 B5p17PRuP4CtEh750X/We/cXmaoEBeSuieN0VltKthdCYAZkZdMKktDi+hBU3f0M0Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518369;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uvAIx8x0/LIoZNmGMJXjvvC2RbygDk7bjy57MJiuRrw=;
	b=5p9UfHlipQgic/0yKG6++n7+XQ2xopCaPDLcydB+OtHTh2izMGoZWVvgPojj7L3kKXyV
	 n94BVR50BTx21lA8k0AiCOIU8T12dVnLpmnNjtoyA0racPdm3oSaTC9V4ZFS2YpgbC4Yd
	 IKI6PbATKWN50MuKJKuYQBU0Y+jWygpx5FeswVrRBGHyMZesPQTCr+wlUnCz0iLxu0rfT
	 WGs/rYQDKQSMTE1+WilsQktFdHjoHXK0SO6/C1b9HvHqPTQDHKbIveUzWAM0Iu1J9kKM7
	 RudV+t6a7WdMtDIsPRYwDsALSORXjt0gXBpKjne+R17393rUuuG2b4BViG3h1Iidg+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RggYo/Db";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C99C606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:39:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RggYo/Db
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D36641F01566;
	Thu, 17 Dec 2026 14:39:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797518368;
	bh=uvAIx8x0/LIoZNmGMJXjvvC2RbygDk7bjy57MJiuRrw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RggYo/DbHZbBLYhkiMLr3gvzK43UJFlWgiCYmotKiMoYJCxKmBa9H5eMDQg5i/bRe
	 tkp6KcEWPfxMZwt5hQDgPO0/pSPOSu7cWoWcUuq+vxQYERUqMcca2cWnPHDiTN3ZDl
	 38KKBc/JJ9uYSXVN/NnjhLl+rm0s5hAwfJF3mYxSCP9laqS7lGBD8GisxAFQPvb8Ku
	 WHkAMzSaz3VSFvAiXWM5oxI25UCVi6BcuXGoNBGcAQ1xzyIePDIaglG1ZQU22SZPUr
	 hnmGqQFTAov6bO9SUr8sf0+MlTBX79mepHOOpRauwsqC/QN5qOWNcykHwcJKCrE8sn
	 0Xo6zKpBdlWYA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Ben Wolsieffer <Ben.Wolsieffer@hefring.com>,
	Linus Walleij <linus.walleij@linaro.org>,
	Ulf Hansson <ulf.hansson@linaro.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 2/4] mmc: mmci: use peripheral flow control for STM32
Date: Thu, 17 Dec 2026 09:39:24 -0500
Message-ID: <20261217143804.2926754-2-sashal@kernel.org>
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

From: Ben Wolsieffer <Ben.Wolsieffer@hefring.com>

[ Upstream commit 44ac5e91580b9c88212bd0336214ac204e6e9fe7 ]

The STM32 SDMMC peripheral (at least for the STM32F429, STM32F469 and
STM32F746, which are all the currently supported devices using periphid
0x00880180) requires DMA to be performed in peripheral flow controller
mode. From the STM32F74/5 reference manual, section 35.3.2:

"SDMMC host allows only to use the DMA in peripheral flow controller
mode. DMA stream used to serve SDMMC must be configured in peripheral
flow controller mode"

This patch adds a variant option to control peripheral flow control and
enables it for the STM32 variant.

Signed-off-by: Ben Wolsieffer <Ben.Wolsieffer@hefring.com>
Reviewed-by: Linus Walleij <linus.walleij@linaro.org>
Link: https://lore.kernel.org/r/20230928135644.1489691-1-ben.wolsieffer@hefring.com
Signed-off-by: Ulf Hansson <ulf.hansson@linaro.org>
Stable-dep-of: f552cd223c3f ("mmc: mmci: stm32: reset and restore SDMMC state on system resume")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/mmc/host/mmci.c | 3 ++-
 drivers/mmc/host/mmci.h | 2 ++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/mmc/host/mmci.c b/drivers/mmc/host/mmci.c
index 9d9c9609e76b9..6ff3138fa7465 100644
--- a/drivers/mmc/host/mmci.c
+++ b/drivers/mmc/host/mmci.c
@@ -248,6 +248,7 @@ static struct variant_data variant_stm32 = {
 	.f_max			= 48000000,
 	.pwrreg_clkgate		= true,
 	.pwrreg_nopower		= true,
+	.dma_flow_controller	= true,
 	.init			= mmci_variant_init,
 };
 
@@ -915,7 +916,7 @@ static int _mmci_dmae_prep_data(struct mmci_host *host, struct mmc_data *data,
 		.dst_addr_width = DMA_SLAVE_BUSWIDTH_4_BYTES,
 		.src_maxburst = variant->fifohalfsize >> 2, /* # of words */
 		.dst_maxburst = variant->fifohalfsize >> 2, /* # of words */
-		.device_fc = false,
+		.device_fc = variant->dma_flow_controller,
 	};
 	struct dma_chan *chan;
 	struct dma_device *device;
diff --git a/drivers/mmc/host/mmci.h b/drivers/mmc/host/mmci.h
index edafe5746e54c..6befbfdbc4f53 100644
--- a/drivers/mmc/host/mmci.h
+++ b/drivers/mmc/host/mmci.h
@@ -314,6 +314,7 @@ struct mmci_host;
  * @opendrain: bitmask identifying the OPENDRAIN bit inside MMCIPOWER register
  * @dma_lli: true if variant has dma link list feature.
  * @stm32_idmabsize_mask: stm32 sdmmc idma buffer size.
+ * @dma_flow_controller: use peripheral as flow controller for DMA.
  */
 struct variant_data {
 	unsigned int		clkreg;
@@ -360,6 +361,7 @@ struct variant_data {
 	u8			dma_lli:1;
 	u32			stm32_idmabsize_mask;
 	u32			stm32_idmabsize_align;
+	bool			dma_flow_controller;
 	void (*init)(struct mmci_host *host);
 };
 
-- 
2.53.0

