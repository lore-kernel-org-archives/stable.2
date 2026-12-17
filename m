Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517699;
	b=UJwVItDq8vG/FLjiubcHQoZqrt0QIMtf+9loI0QYLfHRLrBaB+DjftCzFCN6cDFNGGAU
	 POhAXFEXNMf2N4u61qxN7XLtEHPdIsE/sauXPgdABj/+3uitjDlnL26jdLHbc4iP9Fpuu
	 v1vQrT2rf2Rdw+vf9j0iS2ook5uxQhKObA1GF/qTA9xyzHIUm+tDlsnOrJOekH1cKevZD
	 NLKUYMo/GA1JuV91QDWo6zeBGkP7jUdUlKMXNIYDI2ZZ2eZEutp1/u34qX4QaQKufY6Xc
	 pIAE6LWC1SxcgK/7T5DFX6spHj6e9m440Q+WfSWuxe8jsbFpUeCgxH2y+jDlJ6brufw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517699;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zuzOLad40cAXx8+Ln1K+e0ovh+gNWdV1Ut05JaFAeIY=;
	b=bzSawAcoM5ZnN7dB04lImQHkjq9zpH9ux1IFhzQVv+kc493h0iQw63c9Pcs7ZtnYN1oC
	 7WJnBcWv4vtUyfQleX8r8ofPDMKJQvIHEHWwxStxysI3mNROi23FTJr9qPdxWLuFmoKcz
	 Fe2/KjqLA39zY/BVkaIQM93GDrgfx4+B3BuxcGh9UE+afPQPaHJMYFRVJ9GD9J+swJiH+
	 wG2H6u4YATsQwfjoyKW0b/dGo1ZeqH+byy6UjwUo9Qyp0so8oSO9n5xcS2y9PWeGV2AmX
	 0EePyH5MYA0fYv2uUrGZmlfjCF507sgG1j9lmqSw2kTqjWEyoOPVSZMDFbhPME3NkHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MNVyR/tX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1657D606A329
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:28:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MNVyR/tX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26DAB1F00936;
	Thu, 17 Dec 2026 14:28:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517698;
	bh=zuzOLad40cAXx8+Ln1K+e0ovh+gNWdV1Ut05JaFAeIY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MNVyR/tX4W0fJoooNYWUsIOiXLpd3b9oFZaKELO10pp33S2AtVnvDtwUllRq8ASwZ
	 DibgnktkHJ0BcTjxBWfPE2B8EwBhPVwL4emwTf8Q696/gt1zFoPrBBUO5LMsax6t/h
	 ipfTnrgYrGZsO63A0wunxkpRgyyiplwPCWlH4S3iccA6yfzjtO4YuN1+c9ypD5eY6q
	 jdTWkHnzT0GnXx4qvjHictOr72gWF/exdg4Ha1yukO9rLtzqBo6Q9+58yuEji944yk
	 q2jcQwp6UHYsefL2o4pnALQD8Z8fTgNS9HUsT73WNczgDXtdCpLUps3i/U1rbFkGlN
	 /I0OCrB2oI9XA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Ben Wolsieffer <Ben.Wolsieffer@hefring.com>,
	Linus Walleij <linus.walleij@linaro.org>,
	Ulf Hansson <ulf.hansson@linaro.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 1/3] mmc: mmci: use peripheral flow control for STM32
Date: Thu, 17 Dec 2026 09:28:15 -0500
Message-ID: <20261217142718.2921472-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121623-cricket-wifi-9655@gregkh>
References: <2026121623-cricket-wifi-9655@gregkh>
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
index edd447744d6e0..34a3e646d06b3 100644
--- a/drivers/mmc/host/mmci.c
+++ b/drivers/mmc/host/mmci.c
@@ -249,6 +249,7 @@ static struct variant_data variant_stm32 = {
 	.f_max			= 48000000,
 	.pwrreg_clkgate		= true,
 	.pwrreg_nopower		= true,
+	.dma_flow_controller	= true,
 	.init			= mmci_variant_init,
 };
 
@@ -1015,7 +1016,7 @@ static int _mmci_dmae_prep_data(struct mmci_host *host, struct mmc_data *data,
 		.dst_addr_width = DMA_SLAVE_BUSWIDTH_4_BYTES,
 		.src_maxburst = variant->fifohalfsize >> 2, /* # of words */
 		.dst_maxburst = variant->fifohalfsize >> 2, /* # of words */
-		.device_fc = false,
+		.device_fc = variant->dma_flow_controller,
 	};
 	struct dma_chan *chan;
 	struct dma_device *device;
diff --git a/drivers/mmc/host/mmci.h b/drivers/mmc/host/mmci.h
index 253197f132fca..34d9897c289b3 100644
--- a/drivers/mmc/host/mmci.h
+++ b/drivers/mmc/host/mmci.h
@@ -332,6 +332,7 @@ enum mmci_busy_state {
  * @opendrain: bitmask identifying the OPENDRAIN bit inside MMCIPOWER register
  * @dma_lli: true if variant has dma link list feature.
  * @stm32_idmabsize_mask: stm32 sdmmc idma buffer size.
+ * @dma_flow_controller: use peripheral as flow controller for DMA.
  */
 struct variant_data {
 	unsigned int		clkreg;
@@ -378,6 +379,7 @@ struct variant_data {
 	u8			dma_lli:1;
 	u32			stm32_idmabsize_mask;
 	u32			stm32_idmabsize_align;
+	bool			dma_flow_controller;
 	void (*init)(struct mmci_host *host);
 };
 
-- 
2.53.0

