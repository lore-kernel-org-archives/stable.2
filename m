Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751660;
	b=Zx+GroqMGsJ8T3dCOB/8Tp5G6NN80s+/JWqvlEhmOZlvt0jxolKQmamLQ9oFns7kd7nK
	 EjSl45XXmMhZp/9sHYI4A7EHZ58BJSNyn4rOHARlgM+XugbthHXCgza4wQ9AcGm/9Aylx
	 /BsOnEJjrRKSqwyy78CPh3UjzhYj9Ug1uTL981GEVSjv/evmzFRH/6nt/lLMxdJ2LRnYn
	 Fqsydu5/vOhbJqRVFOFJkF6Inz6DhQAEGPkgF5iwLOzNQwYMKYhfP5R7G5smq1YOk/wht
	 NPLMBv7pt2CYfcH3kcR3PNnxXeDLlklGCZ/Mmk0nuyUZeMaAMDJoMti5voLA8WPp3YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3QxXaCo2JFAC+ZJpB0t460oineWQ/0maGRlsApMAxZ0=;
	b=Jz3YBaZCkrXT5AT6D98Jo5tC/9wXQ9zwKWg4WotC8bznO8awysZbJS34s9uLhmW1DhAa
	 BlgtGt47yiwgk//2ibhV2lAwAPUBCodT2t8iADW63wDl+YGyL5dtUQvMul4o9Vr1ALKuI
	 CPI9NWisAFE3mtRZ4mRiPbQAE0QV/QRpyJasM+N2DSAuT2JNem6m9175oDNsnVRIQmHsZ
	 47vcNUnKVd8VPv66O7Nfru8Tigy/gp9qTZABQasjuvDNLPYLrMbuIUzoaDWdWMDjAw5xo
	 wjPMUNqcQ0o9mvUEkldhPjwTtCNZ7/lD2+0XfGiPxkbm7Ervk3qPMZBSyV6Cyvma+Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UPTitPum;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAAEA606A68D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:40:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAAEA606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UPTitPum
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f07a960666so979405ad.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 09:40:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751659; x=1797356459; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3QxXaCo2JFAC+ZJpB0t460oineWQ/0maGRlsApMAxZ0=;
        b=UPTitPumJ8gtaqi0oJsRihKHbJhxxynIQEWQG5LVniSGB4io49Ya6TuOJZ2NAZgnMJ
         feo2j+WTxXViSEO/YgTFXzvv19uvXuH4VFvGQocjGp91J1RbYQmd7aQKEeAEKOsFrGVA
         6clk7TfmZ5nFP10Yu+rsAfINbs2LnTfZcmh1oUQwcMxfBCcv2vKy7MI986oLtHjqFLmo
         7XwDWTyUnGZ9wVyX4OWzuom5I1Xb6ip0HJeTLdUuAnbQbkSS9/cusJNK5+eJcbq3xXw9
         KG6/bxHAvMjh/hgQTsLrOVgaiPVeLDhbQMcBdiBGtNEJ98C+SbJb/fgbV0wxbNcifZ83
         hydg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751659; x=1797356459;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3QxXaCo2JFAC+ZJpB0t460oineWQ/0maGRlsApMAxZ0=;
        b=AUc4TIQ4QWu8is2s+fXvIJTPpBTKsTruxw2tyRaqH24EVeZvRGvbkZbr2Ikw7NZCJ9
         TM5gA0h8FVUnlqknTHhBbhSairv4nGBGq8jXtKDwhgak7k9n+tiWMtZwIdtWZ/3eKaFj
         vbUZSbg0JyQloTD3ineViU/xvTz4/85LbPWfCAQazc5OmndB3c+NEN2DK+575dkAW22r
         BOrd6PW6anklNgJAgEfjGB47inADoPKjDVAgrGk4ROHLSxYvJu6OgSAY53PZjYJlnH70
         sqFsFO9zNyEMXQPsq9TzHhIxVJiB2SqUcSSjbrGBmQVCFK0/JScSXZLiiVvboPJPop15
         PTYg==
X-Forwarded-Encrypted: i=1; AL+hErHhcDxTogwgmPqD8EX9cwaCBbEBVT++POe94QEOow+p3LBhmVe58l5aXIWELjGfdG381mnV3aQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzaycR7lsTmjTJxV9ta6h5xs2wuzNasZwcuMnnTB7txNaAAmTV
	fFc9dV+gUM06QyIXa/mS26abWJKzaYGmqpU5k/PEsZ9cIz4HOfoOB8Y=
X-Gm-Gg: AZFdTZeUcivDYI5UcY8g6k3myNTQHtJXqFBokX3ZUTI0wlMmXMtSf6Y+iSRhWoKU5zc
	iszL/7Ur3v4BRkbYFEZZw1cLj/F2M42iBoa/VFys/55DsVFmFs70Ecw3x8ZI5/FFrS169m34mFw
	0mg4IPx/OGuStYUv7s9gvMWy2OSCJrjyDjPAOMmVZQSqSAd6PW5FRzwneffoLC3KgBFcgmIenpu
	MPPVQWFVa41AvpQCyhSEv16+/P052V4ynvI0UdmR4y5Tfg8V9o4KDDheFEzi9E+hjVHbNaYSU8f
	IzGaRfIlvIxWdHwARrrLXRPRFurYWjqxCLmjziVhQrUu842DfGZ+F+MrE/JbW6A23udU6YEJTa5
	K8SPAISXbshI7JoZEmZrH6x9hmIpCDoEKBTddLa5GAkIOIRmEmSeO2Iq2BIMcqZScuDd6E9Il2b
	rk4Q8a7cVZ9TsHYwptXIcXZPufQ2xcsgK+RucsMeRMqtRJ88khyeHx2zOwtmmE2+NEyTFqyfS8W
	O6K71YiGSqUFhOUht6hU1bZ5laJkDtrd/Dnl4eJfweWcsYVgxhK9xekxz8wIGtoJqZ5i1F0RfZr
	ZpNgu4tWvKbyjmL1rgEQUhuAgZlUewqZk5QwPIDum+nL+XJ+pNkj0OisSDSSSqBOKxYa
X-Received: by 2002:a17:903:2286:b0:2cc:6018:f030 with SMTP id d9443c01a7336-2f1ba139d5fmr180223315ad.14.1796751658979;
        Tue, 08 Dec 2026 09:40:58 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79904d6sm70903155ad.76.2026.12.08.09.40.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 09:40:58 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Sean Wang <sean.wang@mediatek.com>,
	Vinod Koul <vkoul@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 3/3] dmaengine: mediatek: hsdma: Fix channel unregistration on remove
Date: Wed,  9 Dec 2026 01:40:47 +0800
Message-ID: <20261209.dma.179674684729.76181.9303558247913646915.3@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209.dma.179674684729.76181.9303558247913646915.0@gmail.com>
References: <20261209.dma.179674684729.76181.9303558247913646915.0@gmail.com>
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

mtk_hsdma_remove() deletes every virtual channel from hsdma->ddev.channels
and then calls dma_async_device_unregister(), which finds the channels
only by walking that list. The dma<N>chan<M> devices are therefore never
unregistered and their chan_dev->chan pointers are never cleared. After
root unbinds the driver or removes the module, devres frees the channel
array while those devices stay in sysfs, so any local user who reads
their in_use, memcpy_count or bytes_transferred attribute reads freed
memory. The channel devices and their per-CPU counters also leak, and a
later bind that gets the same dma_ida id fails with -EEXIST.

Leave the channels on the list, so that dma_async_device_unregister()
unregisters them before devres frees the array, and free the OF DMA
controller before that, as the probe error path does, so that no DT
lookup can reach a channel that is already unregistered.

Static refcount analysis identified the problem. An LLM assisted with
code review and patch drafting.

Fixes: 548c4597e984 ("dmaengine: mediatek: Add MediaTek High-Speed DMA controller for MT7622 and MT7623 SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y, CONFIG_ARCH_MEDIATEK=y, CONFIG_DMA_ENGINE=y, CONFIG_DMA_OF=y, CONFIG_MTK_HSDMA=y (object only, no new warnings).
Not runtime-tested.
Trigger: on MT7622/MT7623, root unbinds mtk-hsdma through sysfs or removes the module; after that any local user can read the stale dma<N>chan<M> attributes.
Allen's DMA bottom-half conversion also touches this driver. It changes
how bottom halves are stopped and leaves channel unregistration order
unchanged.
https://lore.kernel.org/r/89d317d0b1fbdcdc7e7b8683f607e59759f09ecb.1796741955.git.allen.lkml@gmail.com

 drivers/dma/mediatek/mtk-hsdma.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/dma/mediatek/mtk-hsdma.c b/drivers/dma/mediatek/mtk-hsdma.c
index ad5883cf6165..a75b37db5cb8 100644
--- a/drivers/dma/mediatek/mtk-hsdma.c
+++ b/drivers/dma/mediatek/mtk-hsdma.c
@@ -1030,8 +1030,6 @@ static void mtk_hsdma_remove(struct platform_device *pdev)
 	/* Kill VC task */
 	for (i = 0; i < hsdma->dma_requests; i++) {
 		vc = &hsdma->vc[i];
-
-		list_del(&vc->vc.chan.device_node);
 		tasklet_kill(&vc->vc.task);
 	}
 
@@ -1044,8 +1042,8 @@ static void mtk_hsdma_remove(struct platform_device *pdev)
 	/* Disable hardware */
 	mtk_hsdma_hw_deinit(hsdma);
 
-	dma_async_device_unregister(&hsdma->ddev);
 	of_dma_controller_free(pdev->dev.of_node);
+	dma_async_device_unregister(&hsdma->ddev);
 }
 
 static struct platform_driver mtk_hsdma_driver = {
