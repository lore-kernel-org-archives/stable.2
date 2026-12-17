Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518368;
	b=0iYfkTZ4xM0RzQM5+oj3C/8M6SF6OCzudpCv2EgtkWcDHyoIN64/4SkncogUSe7Du7Tf
	 wCw16wZIKbo78JMOWkKW+DvS3s7eZrwRmLdyF5loN3OeIbYwFvYfdsyih6vj7jCkiIRUq
	 WkWiaLN+YfOZXezO8SQZ2FJ1QvQDBjOhWazz3xk29+IVY8FVwodQiLyLOXlcvKyDYXlnD
	 oli85LLDVE6lefUEDTwo7oVjF12nv4OlTnjz/8qBHkdTwJWERqKm/CclB7Dtp+6Y+4vfU
	 v4O4t7Nlmd6wkvL0v957DQACYK3znJhZqCNWFZyMIfddhX5fhEJuZKQbYsb1cdCRpiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518368;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=g/7NRtjJNMzMxeY1irbiBhF7F2rS+KQ70wDG5uBKY8A=;
	b=xV6D6CLLQHzv0x+39vy8ptkvAbfcew3GD9xnUezRMlHilrkIuHsSOI74J6DPFnQsC7Nb
	 i7b/9PpMftrPZnNPxT7srxeps69ig6QXBTDdjOyv35D/dj0z8VqQ8qyEPx2Yl18b6hkvD
	 VzVtG0GkVlLRXjsDJ5WyNxHaA3nuGtfU/3aLCO5B+SJWolUSKKX8GgmndxA5KtWWsh2Vj
	 KMBKnw8zbwAHbBGonrgdaVx5Kxn5WxDqg/7W8lWfuWoBL7iZUUIGPW/yZgWaG3Hvd21ZT
	 wP0/n224lzCrniC360JG0HQP0ZRGz0kUfiHDnlyAdeQ8W+t6HbmAt71gfl05hFQqXXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aGGs2AHB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9732606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:39:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aGGs2AHB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B7701F00936;
	Thu, 17 Dec 2026 14:39:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797518367;
	bh=g/7NRtjJNMzMxeY1irbiBhF7F2rS+KQ70wDG5uBKY8A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aGGs2AHBJDU+k+7FpQ7axwtf810kR2VDycAITV4V4c8OPwNgNZKoYWurdqZxU6vGm
	 Nmf5otLbbhakMbULqNcOwSSl9z+pbAVWMaJvfpDslfXLNiIXe8bSMX9fl5JrYZ50n6
	 l0gkkRG/y8epCf1BQ9kN2pRFn2V0ULKWXJsi8+Z39OFQNbnDEx8FSIwNT/A45ISUA5
	 h5sgnMfIwYQ7xd6hCTwXk6k29N+PBw0hQ3r0d4KQfrxbWtHwguK3cquF86Si5h0mU+
	 Bx+BeNmJyvYtp1CidSV8uxSnEGq2yUr2COB/9YaRRVfICdmqu0rwi2LFmbkyqEo9uk
	 RrJyD6YTM4aLw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Yann Gautier <yann.gautier@foss.st.com>,
	Ulf Hansson <ulf.hansson@linaro.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 1/4] mmc: mmci: add stm32_idmabsize_align parameter
Date: Thu, 17 Dec 2026 09:39:23 -0500
Message-ID: <20261217143804.2926754-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121624-browbeat-reemerge-9036@gregkh>
References: <2026121624-browbeat-reemerge-9036@gregkh>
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

From: Yann Gautier <yann.gautier@foss.st.com>

[ Upstream commit 88167e6c2e8e5d99f83a4d1d466e1d9c35c8f596 ]

The alignment for the IDMA size depends on the peripheral version, it
should then be configurable. Add stm32_idmabsize_align in the variant
structure.
And remove now unused (and wrong) MMCI_STM32_IDMABNDT_* macros.

Signed-off-by: Yann Gautier <yann.gautier@foss.st.com>
Link: https://lore.kernel.org/r/20230619115120.64474-3-yann.gautier@foss.st.com
Signed-off-by: Ulf Hansson <ulf.hansson@linaro.org>
Stable-dep-of: f552cd223c3f ("mmc: mmci: stm32: reset and restore SDMMC state on system resume")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/mmc/host/mmci.c             | 2 ++
 drivers/mmc/host/mmci.h             | 3 +--
 drivers/mmc/host/mmci_stm32_sdmmc.c | 4 ++--
 3 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/mmc/host/mmci.c b/drivers/mmc/host/mmci.c
index 1be8c86c8a90a..9d9c9609e76b9 100644
--- a/drivers/mmc/host/mmci.c
+++ b/drivers/mmc/host/mmci.c
@@ -270,6 +270,7 @@ static struct variant_data variant_stm32_sdmmc = {
 	.datactrl_any_blocksz	= true,
 	.datactrl_mask_sdio	= MCI_DPSM_ST_SDIOEN,
 	.stm32_idmabsize_mask	= GENMASK(12, 5),
+	.stm32_idmabsize_align	= BIT(5),
 	.busy_timeout		= true,
 	.busy_detect		= true,
 	.busy_detect_flag	= MCI_STM32_BUSYD0,
@@ -296,6 +297,7 @@ static struct variant_data variant_stm32_sdmmcv2 = {
 	.datactrl_any_blocksz	= true,
 	.datactrl_mask_sdio	= MCI_DPSM_ST_SDIOEN,
 	.stm32_idmabsize_mask	= GENMASK(16, 5),
+	.stm32_idmabsize_align	= BIT(5),
 	.dma_lli		= true,
 	.busy_timeout		= true,
 	.busy_detect		= true,
diff --git a/drivers/mmc/host/mmci.h b/drivers/mmc/host/mmci.h
index e1a9b96a3396f..edafe5746e54c 100644
--- a/drivers/mmc/host/mmci.h
+++ b/drivers/mmc/host/mmci.h
@@ -227,8 +227,6 @@
 #define MMCI_STM32_IDMALLIEN	BIT(1)
 
 #define MMCI_STM32_IDMABSIZER		0x054
-#define MMCI_STM32_IDMABNDT_SHIFT	5
-#define MMCI_STM32_IDMABNDT_MASK	GENMASK(12, 5)
 
 #define MMCI_STM32_IDMABASE0R	0x058
 
@@ -361,6 +359,7 @@ struct variant_data {
 	u32			opendrain;
 	u8			dma_lli:1;
 	u32			stm32_idmabsize_mask;
+	u32			stm32_idmabsize_align;
 	void (*init)(struct mmci_host *host);
 };
 
diff --git a/drivers/mmc/host/mmci_stm32_sdmmc.c b/drivers/mmc/host/mmci_stm32_sdmmc.c
index 0511583ffa764..1852d8d8e9985 100644
--- a/drivers/mmc/host/mmci_stm32_sdmmc.c
+++ b/drivers/mmc/host/mmci_stm32_sdmmc.c
@@ -15,7 +15,6 @@
 #include "mmci.h"
 
 #define SDMMC_LLI_BUF_LEN	PAGE_SIZE
-#define SDMMC_IDMA_BURST	BIT(MMCI_STM32_IDMABNDT_SHIFT)
 
 #define DLYB_CR			0x0
 #define DLYB_CR_DEN		BIT(0)
@@ -69,7 +68,8 @@ static int sdmmc_idma_validate_data(struct mmci_host *host,
 	idma->use_bounce_buffer = false;
 	for_each_sg(data->sg, sg, data->sg_len - 1, i) {
 		if (!IS_ALIGNED(sg->offset, sizeof(u32)) ||
-		    !IS_ALIGNED(sg->length, SDMMC_IDMA_BURST)) {
+		    !IS_ALIGNED(sg->length,
+				host->variant->stm32_idmabsize_align)) {
 			dev_dbg(mmc_dev(host->mmc),
 				"unaligned scatterlist: ofst:%x length:%d\n",
 				data->sg->offset, data->sg->length);
-- 
2.53.0

