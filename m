Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798748979;
	b=ozGYrB8sqxwdddNmtHF1IEQTUKcOnWiXdcoPmJuF+qxN/19nj4YmbSHlhnWvN3KEiz1v
	 ufbbKhVLXBp5NFh4biFdzHiJL7MV3YemP0gYCwqEDzWd460Y6DcZzL4befKCJ18747qJv
	 Y70QSIh3DCzgbR2OpP9uT2uPt5S72bvpcy4v5aFyLBw1I/zk5P2kv5EnhrajGtJ7aP4JB
	 9AuMTCnpvKNqi2NvMk+SPgUyMeKoj5zkndU0QijSVh7C7pGkqHgJ8lj/mYyGk3DYNofH0
	 MiMV7YvszYtOQZ19UVuCKY+Qg71lp02Cke8pSULz9NWZ6vdkwjMZv6V8sBnvk0X8rpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798748979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nLRw/9hHwAufgZYZsGS3lENBqmreRVQfp+ncgN2FZYU=;
	b=UF31mcqA5808S6pVpTpHPou/wrz2BA1gRRmIGNmaGPWGayFzIOCbBB7r1eukKBrNouLB
	 RdABGic4Om76JV2WSL7lWvJ62AP2i5uaDW9x8rDY8UAparNwdGYpoc6szbgKFkDqqPSFC
	 UlSWevXBbpISUln2erR/Uo7p2o1gzpg8ONCX3GmtGYYScDj3IiNQYjzuuY2ovGneVqwyj
	 jgW4JRnyHTKz6024pikMRADraR00WuEuT9DUAxgKwzwABgl/iQOTORxMdlQTcpaXsHa4V
	 PhW5vjQMGKntZwiqvT4uzhWjr6RxGmmcpt1uuO+OEoBAP99ImcLkjKP6nSETdLMYjsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PZU68+rU;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7BD1606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 20:29:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7BD1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PZU68+rU
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38431138772so9890712eec.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 12:29:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798748978; x=1799353778; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nLRw/9hHwAufgZYZsGS3lENBqmreRVQfp+ncgN2FZYU=;
        b=PZU68+rUUj0BBsi+t0m3WGSqI249/5/xXCyCxXJbepVC7vYRO+CPFk8iqUgBMt5XPm
         2J+TCadGPCMl+8CVFF2XTa0tuUG/smu5oK3YF1VRhPeMaPSeboPDVuuMu35baoEpfPSj
         LRzxGsKTeAkJU9Ev1qH0TzProV0jhdgfFOAtg4Hd0rb4+d0SwLXUx2bBmF5t3kVqhJuK
         SSUVZV2Zy15jVyNB5NojTqkQhLw7+3gowk+kAZe/E+6ml6/S6vC/D6AIv2qK21q0msTU
         4S6FEhXfavfnKKBULdj5w/sypZxIH4EMdTfOiBWIluT5UULfgW+boqMvMfgFANh4qrQ2
         TRmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798748978; x=1799353778;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nLRw/9hHwAufgZYZsGS3lENBqmreRVQfp+ncgN2FZYU=;
        b=0mZnJ2ED3CiWB2KyTDGAkecgmKrwSn5YSLo3ej7Rnp2V+J1WUmNbXC2EyILbIKEBvU
         lJmTFU08hdb1YFrX671umnfPpVbeypJOMSjZ1RITOM5Ee2Y7sZevhxW10ywRmjx2uGyi
         1m9+Vo0BryJAbl9rBl4AwCJ9IcSkYRNua5XuPadE/9zAZJC338iWNwGqGUgf2iXvs0EU
         AcjNZPAC7ZaVwOS168o6QcwPAlCrlyZuAS+/MOK4LXYjrJo8SKWyJ0wFc9qDKeBKOZzX
         2q1nP6n+qiOITFReqTKSj15XdbeA80RicH7PRFRrakZKcGAs1yuZvqbLNK9bXzjAiV70
         1Sxw==
X-Forwarded-Encrypted: i=1; AL+hErETevPs4QYddV0/62O1kQMPhYnPXSY2s/wIFs5qZjlshsdbpkDwMO8bLrMy1zzGoWZuQ12N0Gc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+PlwrEizzk0vm/IlTKTwwmbBLvA87LQLOOl6gdZtfPlxYSzYG
	oUYyKtgPQMavmbVuTq03nJsaXyzDdzabyblgN4NE7y7GMwIkewZpuXAe
X-Gm-Gg: AZFdTZdvZGOWQUoCWNUMAzXfzvkA4pAzBaogFXtisU8joPzCxhTmqkTYG2lJPSj5j5t
	Guh7D8ZSoRBSAZnxlEZ47zOBaftpC9+3Aqx9tmONTp6gVGNhE9PXjSSwpZkZSkh/xS/8BQnX9zW
	rN2V7CKWDtwgR5lz0ikTpE/bYQj/cl6tXHiP5m90Ednd/JTzzLbcoYuf+9T8b9/rZSb+ljMxBTc
	TKpCbWJI8CfyyBz1AgdeJ5+NhXki/fFm07DthknIbQydJpC2IuhZoNKs4mq9h2IWXkQpmyJC6xS
	ji8QL/VcjPviksP7W/2WDryaHms06QiXYA7Ybr5JlNMT1dR/gWDaix8pInfTu/8YXx+9gAQt6g7
	c06VFgbxovhydCHqiZyU9c9bpRWIm5zwU2frARozNhaHDlyQlvRlzhqRAKe6hv7E0P0W0C+J3be
	VSr7/wzVKF8+nH6qF6wdeBQxx/JbiO/vfh3mvb1pvIEWsV6usKdoSWV1e+xLUUSYZIK31wOfYWe
	XTWqPj9gRve9mRzAlLxRpSmv8pxdYAFj+X5JpvzZPyeiGLtMO3zUZp54ASK3Fm4aRLxCp+3vErj
	AphkEn11PNdRcubPsYqLY6bs75tJttjwpfY=
X-Received: by 2002:a05:7300:f692:b0:38a:cbdb:3695 with SMTP id 5a478bee46e88-38b27896b1dmr47584861eec.8.1798748977806;
        Thu, 31 Dec 2026 12:29:37 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm106315425c88.3.2026.12.31.12.29.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:29:37 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Inki Dae <inki.dae@samsung.com>,
	Seung-Woo Kim <sw0312.kim@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/exynos: fix G2D teardown after component master removal
Date: Fri,  1 Jan 2027 04:29:31 +0800
Message-ID: <20261231202931.3226161-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

g2d_remove() frees the G2D cmdlist DMA allocation through
g2d->drm_dev, but the component master may already have been unbound and
freed the drm_device.  Free the cmdlist in g2d_unbind() while the DRM
device is still alive, and clear g2d->drm_dev afterwards.

The G2D IRQ is devm-managed and therefore stays active until after
g2d_remove() returns, while g2d_remove() destroys the workqueue that the
IRQ handler uses.  Free the IRQ before destroying the workqueue.

Also register the DMA device before allocating the cmdlist so the
allocation and free use the same device.

Fixes: d7f1642c90ab ("drm/exynos: add G2D driver")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/gpu/drm/exynos/exynos_drm_g2d.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_g2d.c b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
index 280c1a4..5dab63a 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_g2d.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
@@ -1407,17 +1407,17 @@ static int g2d_bind(struct device *dev, struct device *master, void *data)
 
 	g2d->drm_dev = drm_dev;
 
-	/* allocate dma-aware cmdlist buffer. */
-	ret = g2d_init_cmdlist(g2d);
+	ret = exynos_drm_register_dma(drm_dev, dev, &g2d->dma_priv);
 	if (ret < 0) {
-		dev_err(dev, "cmdlist init failed\n");
+		dev_err(dev, "failed to enable iommu.\n");
 		return ret;
 	}
 
-	ret = exynos_drm_register_dma(drm_dev, dev, &g2d->dma_priv);
+	/* allocate dma-aware cmdlist buffer. */
+	ret = g2d_init_cmdlist(g2d);
 	if (ret < 0) {
-		dev_err(dev, "failed to enable iommu.\n");
-		g2d_fini_cmdlist(g2d);
+		dev_err(dev, "cmdlist init failed\n");
+		exynos_drm_unregister_dma(drm_dev, dev, &g2d->dma_priv);
 		return ret;
 	}
 	priv->g2d_dev = dev;
@@ -1440,6 +1440,8 @@ static void g2d_unbind(struct device *dev, struct device *master, void *data)
 
 	cancel_work_sync(&g2d->runqueue_work);
 	exynos_drm_unregister_dma(g2d->drm_dev, dev, &g2d->dma_priv);
+	g2d_fini_cmdlist(g2d);
+	g2d->drm_dev = NULL;
 }
 
 static const struct component_ops g2d_component_ops = {
@@ -1543,7 +1545,7 @@ static void g2d_remove(struct platform_device *pdev)
 	pm_runtime_dont_use_autosuspend(&pdev->dev);
 	pm_runtime_disable(&pdev->dev);
 
-	g2d_fini_cmdlist(g2d);
+	devm_free_irq(&pdev->dev, g2d->irq, g2d);
 	destroy_workqueue(g2d->g2d_workq);
 	kmem_cache_destroy(g2d->runqueue_slab);
 }
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

