Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357502;
	b=CHl3VgdGv958SiKAgqXR+jMYzHRjewr833FADlWew3J60fD/VB4bl6HS/mb5HY2hVW+i
	 YGA2FFSW71L7XalpSxncdyIXYKaqTu7OhiZvlgADgMmqZOwVZU/obyLZbNIAZ4ZfU+wzq
	 gzW8xVrmVfwjJuT8p4+khE9rjSdzxR9N5S2gZG0Pi9A33zE6mnNiydbgOPCVojargGW3D
	 wpHVwmzOiE3X+OOnwHl7FkNScDqKKRNlv1XCvg2A9PAOD/EIXMKXSOQqh7xRO/C18vOCt
	 gmKBgntWfx6npT+YTugRsgYTrbxsI1PRZPHtybHSI+NuqVpe8JSnCAzXqwcLSw20eDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357502;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+oPRnlKIxrD2W/qqxNz1A3nIRFbcSkTw7WNRFqt3J6g=;
	b=snd1Vw94S2elgW55QbLxdW5ewiXBMPQd3wII8x5pW/9ok8QaY2M0MlMQQIcj5YpAc/OW
	 eHYghBFqdGPKYGIfBP1uJ4dkUFPvTXIrI6kE39ewx5g6dqQr9KYcY5K5h9zmX31OdMJz5
	 R7dtTLLKgciSHlCD1eaz/HnOm4D7YTjhU0w3bjRMvkpydhKCr9TpX+/8ymDs5pQg0Sy4i
	 OQmtuf4Q9QIm8rBJEpVm2I6BG/y1vq4OBQTG0mnKVcN+nOtXawwyBblwdbeH/2ZytP4lz
	 KD8lQME4Kj/wllkLnQ7cZH5uivJ7igOGyHnvKZ3tZ+AlV9tPonVb92hK84mqk9ezvRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ex5wnjVJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18B07606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:58:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ex5wnjVJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F0161F00936;
	Tue, 15 Dec 2026 17:58:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797357501;
	bh=+oPRnlKIxrD2W/qqxNz1A3nIRFbcSkTw7WNRFqt3J6g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ex5wnjVJBxT0PUoKoAYRpKaTuJIuDWB2RpLme5hkGr++bAJvzrFup5p1jW0Zq7a5B
	 kg15oU30gDOmxAyXUNExvA9LpGnTpmqLWSCBJuN6WPZ2GthkE0lKbxi/614kR26GJq
	 ocMeUwk/3DCH8NLLOppJEkGJIVx6laDkDmd2b3RWkwkEl/Wzrh8+Wb86n7uM4edMXA
	 L2NkHPMNAq8l0GFXNdBU0FISfZyPCyCaWCuKk8R4nWP1dExYV0Q1ENfr716rXkBuDD
	 FmPnP/hOLuOc+5fznSSMOaidmRYXdWAo7ZWTejGRUIehQsc3GgAF7fG/mvdR1ZARt6
	 heZcYNqGckh0A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@linaro.org>,
	Jonathan Cameron <Jonathan.Cameron@huawei.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 3/5] memory: atmel-ebi: use scoped device node handling to simplify error paths
Date: Tue, 15 Dec 2026 12:58:16 -0500
Message-ID: <20261215175809.1265490-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215175809.1265490-1-sashal@kernel.org>
References: <2026121534-stalling-manual-d3c3@gregkh>
 <20261215175809.1265490-1-sashal@kernel.org>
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

From: Krzysztof Kozlowski <krzysztof.kozlowski@linaro.org>

[ Upstream commit d47d52554d0233120ee74ab874cea979147f00e3 ]

Obtain the device node reference with scoped/cleanup.h to reduce error
handling and make the code a bit simpler.

Reviewed-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
Link: https://lore.kernel.org/r/20240816-cleanup-h-of-node-put-memory-v2-1-9eed0ee16b78@linaro.org
Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@linaro.org>
Stable-dep-of: c3cc990de568 ("memory: atmel-ebi: Disable SMC clock on probe failure")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/memory/atmel-ebi.c | 29 ++++++++++-------------------
 1 file changed, 10 insertions(+), 19 deletions(-)

diff --git a/drivers/memory/atmel-ebi.c b/drivers/memory/atmel-ebi.c
index e2e255690ee24..50f474abed527 100644
--- a/drivers/memory/atmel-ebi.c
+++ b/drivers/memory/atmel-ebi.c
@@ -6,6 +6,7 @@
  * Copyright (C) 2013 Jean-Jacques Hiblot <jjhiblot@traphandler.com>
  */
 
+#include <linux/cleanup.h>
 #include <linux/clk.h>
 #include <linux/io.h>
 #include <linux/mfd/syscon.h>
@@ -517,7 +518,7 @@ static int atmel_ebi_dev_disable(struct atmel_ebi *ebi, struct device_node *np)
 static int atmel_ebi_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
-	struct device_node *child, *np = dev->of_node, *smc_np;
+	struct device_node *child, *np = dev->of_node;
 	struct atmel_ebi *ebi;
 	int ret, reg_cells;
 	struct clk *clk;
@@ -541,30 +542,24 @@ static int atmel_ebi_probe(struct platform_device *pdev)
 
 	ebi->clk = clk;
 
-	smc_np = of_parse_phandle(dev->of_node, "atmel,smc", 0);
+	struct device_node *smc_np __free(device_node) =
+		of_parse_phandle(dev->of_node, "atmel,smc", 0);
 
 	ebi->smc.regmap = syscon_node_to_regmap(smc_np);
-	if (IS_ERR(ebi->smc.regmap)) {
-		ret = PTR_ERR(ebi->smc.regmap);
-		goto put_node;
-	}
+	if (IS_ERR(ebi->smc.regmap))
+		return PTR_ERR(ebi->smc.regmap);
 
 	ebi->smc.layout = atmel_hsmc_get_reg_layout(smc_np);
-	if (IS_ERR(ebi->smc.layout)) {
-		ret = PTR_ERR(ebi->smc.layout);
-		goto put_node;
-	}
+	if (IS_ERR(ebi->smc.layout))
+		return PTR_ERR(ebi->smc.layout);
 
 	ebi->smc.clk = of_clk_get(smc_np, 0);
 	if (IS_ERR(ebi->smc.clk)) {
-		if (PTR_ERR(ebi->smc.clk) != -ENOENT) {
-			ret = PTR_ERR(ebi->smc.clk);
-			goto put_node;
-		}
+		if (PTR_ERR(ebi->smc.clk) != -ENOENT)
+			return PTR_ERR(ebi->smc.clk);
 
 		ebi->smc.clk = NULL;
 	}
-	of_node_put(smc_np);
 	ret = clk_prepare_enable(ebi->smc.clk);
 	if (ret)
 		return ret;
@@ -615,10 +610,6 @@ static int atmel_ebi_probe(struct platform_device *pdev)
 	}
 
 	return of_platform_populate(np, NULL, NULL, dev);
-
-put_node:
-	of_node_put(smc_np);
-	return ret;
 }
 
 static __maybe_unused int atmel_ebi_resume(struct device *dev)
-- 
2.53.0

