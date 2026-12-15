Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357076;
	b=rak/W9US5wzrxS+l2JGpEy2h2zA9JwmtiSoQWWy1Xw2842HAEGpIP3Q2rERLm+OZBmvm
	 xUaHPmZzoi3HImN8LHNDD3QfPiOVzqQrIigjJ68nHSKgeNwYciOGWCj/dFiVhNwTe5wD2
	 JaIAUtNuJRqqpEKIclGRpGMKMqzNR92eHe8sH1el8EwZA6NKuhtL0ISjmBiW1ueN31qz8
	 gZsaG33VSget9IRMGppJGeiQVbjwOeD0NmVECOVpCfT4r4OesmDfX/9oga5POTPSmp+iq
	 cc/3kjFBeuF6wUkx15s892Tf4jACzNrYRsEAIKUxCMGdBLvK7IKslSj22+jLYh1LqDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357076;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+oPRnlKIxrD2W/qqxNz1A3nIRFbcSkTw7WNRFqt3J6g=;
	b=Uk2D20j63+lyEszl6MVK+6yAMDCxOakW5SNlHrBE5hYoeE1myfO20viWmS17cbKRBy2a
	 DW1W31q6IoRn76ky91v767epKuW5UTANlYgvZxs3QYB3SZo3WTro15h+33NPN2lsAXrT2
	 YKpcFQ6rA4ANzay+XzatxWbSXhRAHSLXX7c3PoTWy8UvbcHdsAPwhXbYwLKUc+C4FWLTs
	 fXaK4MUK17014g1HRsKyoY8oVWM8HksEk5tFVTmxYa2W3didUCL5zV7KMrVtoZlEfCbgA
	 uEcDy/8kM2ghyuKnvI89cH/RiWL3LpGM5KFWxPqHjGw+HIMRVnbNjMlvc0YpJQ7Z/CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JOH8N5EZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33CCC606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:51:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JOH8N5EZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C3A41F01566;
	Tue, 15 Dec 2026 17:51:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797357076;
	bh=+oPRnlKIxrD2W/qqxNz1A3nIRFbcSkTw7WNRFqt3J6g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JOH8N5EZD4P/4FIT+Pe7x4npW6tN6k+oHxiRvkIBhIb1dPRoYuO44yJgb2NU8tL5T
	 eGnqnvREpCxRuOeI7xL/H/Mf5JLq3MBxUB1s6+e0iqz9dehUIjOOw3WdcdS6Uuqh/n
	 EzwU2pUeYr/aZUs6yBEsUjyZv9XYB21GHN9Eqq57mFvBQV3b7WbNkYiTaUyZP2dDYQ
	 VDtKHjHh8YzkTshoy5z0AXsGBDPmh135GvtEE4HxuVpKiwuFKnMmUuK2IH3L+yUJtQ
	 OALBj5BPmAmeUbeB2SqQjiK5jZKHIHG9MqyMuXbMfJvuZj4BZ5HuJMwWFwKRF7Ocy6
	 8hj5FFnLHIL9Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@linaro.org>,
	Jonathan Cameron <Jonathan.Cameron@huawei.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 2/4] memory: atmel-ebi: use scoped device node handling to simplify error paths
Date: Tue, 15 Dec 2026 12:51:11 -0500
Message-ID: <20261215175100.1230161-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215175100.1230161-1-sashal@kernel.org>
References: <2026121533-sandpit-contently-d72d@gregkh>
 <20261215175100.1230161-1-sashal@kernel.org>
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

