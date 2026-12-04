Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350860;
	b=VyK/u1QdJuwmrJIIhR/FRqmn12jCrUinWDRV8Lq7u0GYRe2YP01QKmkWTwPMuDou46hZ
	 SPuI3zRXoVNOoqtQJTwJsgAZHsg10C/4P7c4VNZ56CEHx2jQK89papxkQthHz+vEJtwBN
	 sknZQ7JVW1C9ZMxKFEvL9kvFDGJIA9KQsXhEWSHE5eg7fEoCEjA/gtiH/MKAoI7css6U9
	 tsSn/sC4cQqHHsg7VV58fEmuPZqxDpQ8TZOfpqgRj5B8ADGaazeJKMq7ZYiKrQSlQdudN
	 houhlTCMfVubZR1JdfQyuWUgA6XsiieL6w0CQBaFr9wPjKV80+KUdgau6++iOP7K+LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350860;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=88vR91cd/S+qaCkfuF+PRZ1/nw1oVeUAt3F2OTNv5R0=;
	b=LifI5vV3hrPng41FYLKeW574pzFdTrLekS8nI9eCzsWFR2tT/zsxS2MGzFtbd923iiWy
	 7oQ9NWqHMM0t5E3Rql3Endek5jarT4g3MSMGwEdAjdtB8RDNNRmvof6803Xg+SYt8GvZ5
	 WsfLP4Rh8jBWHPwVi3gnk+1ll+iHFDQrFcmln4pVkQEbxs91D2jyzPCkgrWM326JqFfKe
	 DrWF2Ey7r0YUgk0hU/5db0zrR2C0IC1RkelzaNlYWMJvdin8Q2kLOW3D0vzpqQUcSB4mL
	 lM6r7aTjUDC8JPLg3feHxXqYLh/+q/3rrmP6LL3bFTvp+kc7BLshnkLWTcOJt1QXFeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PTpsApJj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B5C760A3815
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 02:21:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PTpsApJj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 771251F00A02;
	Fri,  4 Dec 2026 02:20:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796350860;
	bh=88vR91cd/S+qaCkfuF+PRZ1/nw1oVeUAt3F2OTNv5R0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PTpsApJjnuQdHJIsYIPFD8+TdjWKFP4D8oC1NKXbq8MAZ5WDqDEox0ZYUiXA2PG5l
	 hC8rL2+L6t91BXv/RlaWyO6rx2Das7dFL0u/HFast1D4tl8QV/L2nW/xxvZ0VhxjJp
	 HlJZeVvol27O6ZKeHzSGA6FdxNJRSYW67kPT7mCcMPX5//2B/yKwtTRbdFV5oiszpL
	 3rFUUisVh3YL6NTZYWFs145vLp2F4Vh5QAAK6UEbGJMcdks5eldD+CjDM+Wd1QwDh6
	 FCGo0YNbWQTgnt47LUtjmipjM/iV/WTjcAjJXfT2NoEDQCniToVQlxQIpBtMN94WLT
	 phdMB7YVI6Pmw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Ian Forbes <ian.forbes@broadcom.com>,
	Zack Rusin <zack.rusin@broadcom.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 1/2] drm/vmwgfx: Standardize use of kibibytes when logging
Date: Thu,  3 Dec 2026 21:20:57 -0500
Message-ID: <20261204022021.1992989-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120217-blob-aloha-1ce7@gregkh>
References: <2026120217-blob-aloha-1ce7@gregkh>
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

From: Ian Forbes <ian.forbes@broadcom.com>

[ Upstream commit a54a200f3dc710db0572aba45c5c06b12b74489a ]

Use the same standard abbreviation KiB instead of incorrect variants.

Signed-off-by: Ian Forbes <ian.forbes@broadcom.com>
Signed-off-by: Zack Rusin <zack.rusin@broadcom.com>
Link: https://patchwork.freedesktop.org/patch/msgid/20240521184720.767-5-ian.forbes@broadcom.com
Stable-dep-of: eee4285a8c3c ("drm/vmwgfx: log MOB limits outside the manager spinlock")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/vmwgfx/vmwgfx_drv.c           | 12 ++++++------
 drivers/gpu/drm/vmwgfx/vmwgfx_gmrid_manager.c |  4 ++--
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c b/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
index 4655c266924fe..a6e7a35750a7f 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
@@ -741,7 +741,7 @@ static int vmw_setup_pci_resources(struct vmw_private *dev,
 		dev->vram_size = pci_resource_len(pdev, 2);
 
 		drm_info(&dev->drm,
-			"Register MMIO at 0x%pa size is %llu kiB\n",
+			"Register MMIO at 0x%pa size is %llu KiB\n",
 			 &rmmio_start, (uint64_t)rmmio_size / 1024);
 		dev->rmmio = devm_ioremap(dev->drm.dev,
 					  rmmio_start,
@@ -760,7 +760,7 @@ static int vmw_setup_pci_resources(struct vmw_private *dev,
 		fifo_size = pci_resource_len(pdev, 2);
 
 		drm_info(&dev->drm,
-			 "FIFO at %pa size is %llu kiB\n",
+			 "FIFO at %pa size is %llu KiB\n",
 			 &fifo_start, (uint64_t)fifo_size / 1024);
 		dev->fifo_mem = devm_memremap(dev->drm.dev,
 					      fifo_start,
@@ -785,7 +785,7 @@ static int vmw_setup_pci_resources(struct vmw_private *dev,
 	 * SVGA_REG_VRAM_SIZE.
 	 */
 	drm_info(&dev->drm,
-		 "VRAM at %pa size is %llu kiB\n",
+		 "VRAM at %pa size is %llu KiB\n",
 		 &dev->vram_start, (uint64_t)dev->vram_size / 1024);
 
 	return 0;
@@ -977,13 +977,13 @@ static int vmw_driver_load(struct vmw_private *dev_priv, u32 pci_id)
 		dev_priv->max_primary_mem = dev_priv->vram_size;
 	}
 	drm_info(&dev_priv->drm,
-		 "Legacy memory limits: VRAM = %llu kB, FIFO = %llu kB, surface = %u kB\n",
+		 "Legacy memory limits: VRAM = %llu KiB, FIFO = %llu KiB, surface = %u KiB\n",
 		 (u64)dev_priv->vram_size / 1024,
 		 (u64)dev_priv->fifo_mem_size / 1024,
 		 dev_priv->memory_size / 1024);
 
 	drm_info(&dev_priv->drm,
-		 "MOB limits: max mob size = %u kB, max mob pages = %u\n",
+		 "MOB limits: max mob size = %u KiB, max mob pages = %u\n",
 		 dev_priv->max_mob_size / 1024, dev_priv->max_mob_pages);
 
 	ret = vmw_dma_masks(dev_priv);
@@ -1001,7 +1001,7 @@ static int vmw_driver_load(struct vmw_private *dev_priv, u32 pci_id)
 			 (unsigned)dev_priv->max_gmr_pages);
 	}
 	drm_info(&dev_priv->drm,
-		 "Maximum display memory size is %llu kiB\n",
+		 "Maximum display memory size is %llu KiB\n",
 		 (uint64_t)dev_priv->max_primary_mem / 1024);
 
 	/* Need mmio memory to check for fifo pitchlock cap. */
diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_gmrid_manager.c b/drivers/gpu/drm/vmwgfx/vmwgfx_gmrid_manager.c
index a0b47c9b33f55..5bd967fbcf554 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_gmrid_manager.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_gmrid_manager.c
@@ -94,14 +94,14 @@ static int vmw_gmrid_man_get_node(struct ttm_resource_manager *man,
 			} else
 				new_max_pages = gman->max_gmr_pages * 2;
 			if (new_max_pages > gman->max_gmr_pages && new_max_pages >= gman->used_gmr_pages) {
-				DRM_WARN("vmwgfx: increasing guest mob limits to %u kB.\n",
+				DRM_WARN("vmwgfx: increasing guest mob limits to %u KiB.\n",
 					 ((new_max_pages) << (PAGE_SHIFT - 10)));
 
 				gman->max_gmr_pages = new_max_pages;
 			} else {
 				char buf[256];
 				snprintf(buf, sizeof(buf),
-					 "vmwgfx, error: guest graphics is out of memory (mob limit at: %ukB).\n",
+					 "vmwgfx, error: guest graphics is out of memory (mob limit at: %u KiB).\n",
 					 ((gman->max_gmr_pages) << (PAGE_SHIFT - 10)));
 				vmw_host_printf(buf);
 				DRM_WARN("%s", buf);
-- 
2.53.0

