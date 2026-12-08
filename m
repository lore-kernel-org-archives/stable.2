Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751654;
	b=HTckDp+39ZQKLtSWorPZ2WxdJFE/ohk0F5918UeZi3aIaegj5Ne+lXQkh7ecFm3JSwsF
	 l1cwaaXc+o2CEP0sYMoHb8Ao5Bedj9C/QCdm3H4FXbRD4SWAgAIcEI4VNUJnyPf7U0Jw7
	 fcYTD9fpAmS6vFXxLbquP5PSKHgw+mak+3/1+H7RaW2sGqDNcjKAPLAXUUQN/bQTLLUia
	 cuHvI1IL6o8DzOyE9hkJreYisdRywvxpYnod5xVjIgE911JFoL5aaHxZoefyQ79vJf92q
	 B4AY0vPUywPCozcCDiCfZOA2VNd2+J3bd+WLNMQp0OFqK21GXpXZq7WaKx5Cr5agb6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vaUXZXhJ2/oR81S1DBpoHyAoxq+8DQTxky6ZNrKwTVk=;
	b=BhZPpNrQWAlA/6PgS1nxo5vNRXO5RMHQk8fYp82w43iSMMUGPxzYZ0a686HyX278qnJR
	 Xtn2KOm31icTyL9rVkzpx9Xj+zvYGpskSxMquO4eJJg7WNF/ooZyLXE0vWBLOs7rckVyy
	 RDH8jaYK/vHOw/R6MPNsGh2zedzztZwqLGSL8heKH1vBuSEvYqrcibJqZSsSWAsoPVTk1
	 Nsr6nnlEMI6g/aXjzTmRaIg5LZx3x4H57N+02gHqf0dSzU4RSGkAWyZrvk/pVQlp3T6iL
	 533OXezd7o8o5DynkkBRmwxUvXP13hRelYnT207Bpxb+KNzafo13capXHFqvm1wqnYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fXNn8y/u";
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE3EB606A69F
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:40:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE3EB606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fXNn8y/u
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f04bea9a93so880705ad.3
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 09:40:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751653; x=1797356453; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vaUXZXhJ2/oR81S1DBpoHyAoxq+8DQTxky6ZNrKwTVk=;
        b=fXNn8y/u/IWwlsSkLpEMWGvXgw0S+WQZxqC3cL9FxVlnIgHgTaaTDhgrJMZd2sVX+s
         8rtX+O3dYEqSaPENXFgzDdhkMUvWUg/0ZdfJY429mRbNsvqzQXcMyBkGYiGsJpfP2T+G
         g3/uHgagEjMdF9zRHt949Lvoe2vlC9hLO82w0hS4qK7QJgZA7HyNF2K5OtNoPX5tAU4H
         uhzDmN3oSEK18t/MpaA/3ZlkV/BLwQ9Hpma7VXAYuY2xVW1BFevlnZ/uGiXV9XkS+5Xm
         d2cgt2QrjFu1Ge8wSUOTQAwdXygQhCtbnCB/fy2Drn6HRCrLHn1kqTPpMvh3AbLju1KG
         95xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751653; x=1797356453;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vaUXZXhJ2/oR81S1DBpoHyAoxq+8DQTxky6ZNrKwTVk=;
        b=pvJDsezTFc69sX6O/lSsIv27Zaz23DlLyqnrBOC7ydJVn248i75U/bLXu2Oars02HQ
         dhvpUDW39Ztp9B3KXBCvyKUbjRMz99SyGUkhzm8JB+IX7Ulh17+poEFwdfUo7Gzdm4yZ
         1YIzCA8zLPTSQaonr6FoMVbF44l33Xjxyh7TFCOzUbP8mGmtkaa9WH4CaPIBbAszA/h6
         5hQD115j4L0OoNW5hyRFwtdpnBE/N8dcA6/aarbLvAE6qBOfuhu6QuOe9gTae8vLbWc/
         7mqga/tGFrIvECKbAS4yzKnxl41VKlvedKYenP+k0s3HPljy1PqeWV+qm+3x8j9mw8nG
         e6Ew==
X-Forwarded-Encrypted: i=1; AL+hErEhPMS3eiqxXLcn3HeTd6FW7bi4oqk3OAO6gkI8atyFLBMw2bpmMSqgV42g40X8ufbVr0NU8JQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfwHgOn3M5qBYDJ0HOyiGQRkIaXE+gryNr8pPeUVtmyGEnJhO8
	zOLgw7Ci//jUXu8voQfvJrhmbYfAINKv2aT195GqQ1vWJ0rL0pJh+00=
X-Gm-Gg: AZFdTZfjjqxbGA9bfTxf0GLj78mZoqODo+5SJms9KXQPReTcxmNM/tbLC9mqkzbLKUk
	IBv5AGfJitjuQmI6EvYxUdVzg/7S6RTHuf5CqTFoDfISXChgof5gEXlggcPUD3wDgOJRYz0e1zX
	YcCLQYcAyeEh9eE2CJUQG9yuQJVvFdzfT2KR2zfcSHR9m4DHzONW9aHb5CfOmK2JREBsTPoONkY
	OExXFBpMYQlIk4p8LvUAPuxtYZA3YNYqZTHmMA3zPnpSZ6ok6N8ey/Yy5eFxMqoKUhO08XUPeYQ
	1mbTHKSNbXWsJd7IG1crTR5bdVEmqBEvg2CrcxwNMz3DOAi0iqw/cnWHNMIEpDcoQs/rrtumb7J
	ApbXzR/Cikx/4/wJ9UQy5kmJZVmaQw4Kkr1B0VML1h/3HL6UUqm7PzOuYlI66UjPbvVw8FfNm/Y
	31J9QRrkIxz9whtYLKDembhD+e89lvNqFHO2ipau9tIq14HdqY/8ffxXjP44Fws7UH5to0KMAUa
	ZbuyDSXpT6o7v7uQq9Y3U7ELMURL/70nz3QSZ7F5LJqmbwuy41ayxunYrElCwLEoSkRyvkf7tzp
	E9B3f2iWs3pWLljvFLkeqnavFxvMe6GvEntaSaPdd2HNx1ziGSbgYvM09/dAZBnX8lAp
X-Received: by 2002:a17:903:41c2:b0:2ed:3ca1:848d with SMTP id d9443c01a7336-2f1ba168915mr150176525ad.25.1796751653346;
        Tue, 08 Dec 2026 09:40:53 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79904d6sm70903155ad.76.2026.12.08.09.40.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 09:40:53 -0800 (PST)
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
Subject: [PATCH 1/3] dmaengine: mediatek: mtk-uart-apdma: Fix channel unregistration on remove
Date: Wed,  9 Dec 2026 01:40:45 +0800
Message-ID: <20261209.dma.179674684729.76181.9303558247913646915.1@gmail.com>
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

mtk_uart_apdma_remove() calls mtk_uart_apdma_free(), which deletes every
channel from mtkd->ddev.channels, before dma_async_device_unregister(),
which finds the channels only by walking that list. The dma<N>chan<M>
channel devices are therefore never unregistered and their
chan_dev->chan pointers are never cleared. After root unbinds the driver
or removes the module, devres frees the channels while those devices
stay in sysfs, so any local user who reads their in_use, memcpy_count or
bytes_transferred attribute reads freed memory. The channel devices and
their per-CPU counters also leak, and a later bind that gets the same
dma_ida id fails with -EEXIST.

Unregister the DMA device before calling mtk_uart_apdma_free(), as the
probe error path already does, so that the core unregisters every
channel device while the channels are still on the list and still
allocated.

Static refcount analysis identified the problem. An LLM assisted with
code review and patch drafting.

Fixes: 9135408c3ace ("dmaengine: mediatek: Add MediaTek UART APDMA support")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y CONFIG_ARCH_MEDIATEK=y CONFIG_SERIAL_8250_MT6577=y CONFIG_DMA_ENGINE=y CONFIG_DMA_OF=y CONFIG_MTK_UART_APDMA=m (object only, no new warnings).
Not runtime-tested.
Trigger: on MediaTek SoCs with the UART APDMA node (mt8183, mt8186, mt8192, mt8195 and others), root unbinds mtk-uart-apdma through sysfs or removes the module; after that any local user can read the stale dma<N>chan<M> attributes.
Allen's DMA bottom-half conversion also touches this driver. It changes
how bottom halves are stopped and leaves channel unregistration order
unchanged.
https://lore.kernel.org/r/89d317d0b1fbdcdc7e7b8683f607e59759f09ecb.1796741955.git.allen.lkml@gmail.com

Arina Kharlamova's UART APDMA patch fixes runtime PM accounting during
channel allocation. This patch changes driver removal.
https://lore.kernel.org/r/20261201-s2p-c03-v1-1-1db0d74a538c@mbzuai.ac.ae

 drivers/dma/mediatek/mtk-uart-apdma.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/mediatek/mtk-uart-apdma.c b/drivers/dma/mediatek/mtk-uart-apdma.c
index bf242c4c262f..d1d3a3a20fc1 100644
--- a/drivers/dma/mediatek/mtk-uart-apdma.c
+++ b/drivers/dma/mediatek/mtk-uart-apdma.c
@@ -579,10 +579,10 @@ static void mtk_uart_apdma_remove(struct platform_device *pdev)
 
 	of_dma_controller_free(pdev->dev.of_node);
 
-	mtk_uart_apdma_free(mtkd);
-
 	dma_async_device_unregister(&mtkd->ddev);
 
+	mtk_uart_apdma_free(mtkd);
+
 	pm_runtime_disable(&pdev->dev);
 }
 
