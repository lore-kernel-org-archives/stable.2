Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357504;
	b=wwlXLJnU0QRYI8RiFWVHXM3tv7Qp7EH9eLwVwXvHpg8XSbsqeAAYiClShVLwef7Hvjj8
	 Lm4Q8tg6r9qAuQHevYshjv6KpnXcsuqovQlpQHqEb6vLsndhzdPClz0J3o00Q2oK41/Gy
	 JHKqxGTKnG9ThlKX+52WgEr70hcf2dZx7pXEFO29m0Svjb8bMsxkiZoSpXUvZmAWKdOVR
	 62+w14TKxEJSKeATJj+AweaqSSCm5TUkEMWuAvo2XuAWBEt4RlRylnDh9xdApEulp3X31
	 O3N1oY9+sYqt/uEJDyltB1x6BiRb4rqkEdOoAmlLf8L9SQ3ARytZFwsAmzyx8DKZ0NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357504;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ds/8n4eSSAeNDnrQjHDmEFfN4K1lIcz1w2EPeQsD/3U=;
	b=RrDCX7fxGcR17fSp9+RAvos3hiXcdGg16hUWYeWSziwCGVYZ4L1OD/J1kMZl1WUSSzAY
	 bBwT8D/MYV1yj3xcuFXQfg2aGwYkzzaKJ0BO6pSfJ631BAwYjsGtQyEOoAAsm2Qt5azIP
	 shR8OkCb76AfuNTOp92EyCxp9muruk+6dkVLKmewlj9LlxI10kpKDJ2L0niaRGohwc5zM
	 31sEnRrl3AftDb4ydean7RXAFGyjccDSbEht/YKj4qGMRA6v7dRdG2C6EgKmDaEWFWZ3e
	 3P7wszA2qRfJuZZfK52L2jV4d36HVtpR39j6RT2Ljap7F44sDbhR6FGiExDTLYipIuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bbWrnJyn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB46A606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:58:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bbWrnJyn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D50EA1F01565;
	Tue, 15 Dec 2026 17:58:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797357503;
	bh=ds/8n4eSSAeNDnrQjHDmEFfN4K1lIcz1w2EPeQsD/3U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bbWrnJynZMvTRx0JJ5BkeD5lhSDDLMV6QDoPdYAyRkKpI/mTCJhXTCu6yLXV1tuV3
	 OqBxsA0nIabZqP0alGgQzvJrk8ixyr88+govS+lQeFtWahSN6ZK3mM6UQD8XiUGE9g
	 PR9uj1oUdyfNmJSsj4OB/62OOrfcVTBZDMeL9qCqoIU3vndWeeOdlOhKyhM25x+KWI
	 cBPY5pxGnEktWvy7GsdAV/j57o2hVccPXpBG06OzW+3pJ+KdCJxq3Uva6YyRgLPJrY
	 w9D5I6YP9Ymh1CZYfw6cIRrM7aGLMA8xySvPamcUT3f2ONqmFlHk3I4uSHkw2M5K82
	 7lJnJFTGWBazQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Wentao Liang <vulab@iscas.ac.cn>,
	Sashiko <sashiko-bot@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 5/5] memory: atmel-ebi: Disable SMC clock on probe failure
Date: Tue, 15 Dec 2026 12:58:18 -0500
Message-ID: <20261215175809.1265490-5-sashal@kernel.org>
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

From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

[ Upstream commit c3cc990de568e949bf6a3cc93c8950bc1bd58dc1 ]

Unprepare and drop the SMC clock reference, if probe fails to avoid
resource leakage e.g. during probe deferral.

There is no remove() callback, presumably on purpose so only error paths
are handled.

Cc: stable@vger.kernel.org
Fixes: 87108dc78eb8 ("memory: atmel-ebi: Enable the SMC clock if specified")
Reported-by: Wentao Liang <vulab@iscas.ac.cn>
Closes: https://lore.kernel.org/all/20260917101623.2146392-1-vulab@iscas.ac.cn/
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-8e236c81-01b2-4274-a213-11c3f31acfc2
Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Link: https://patch.msgid.link/20261030152405.281376-2-krzysztof.kozlowski@oss.qualcomm.com
Signed-off-by: Krzysztof Kozlowski <krzk@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/memory/atmel-ebi.c | 27 ++++++++++++++++++++-------
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/drivers/memory/atmel-ebi.c b/drivers/memory/atmel-ebi.c
index 00ea70214b00c..d200f805eca52 100644
--- a/drivers/memory/atmel-ebi.c
+++ b/drivers/memory/atmel-ebi.c
@@ -562,7 +562,7 @@ static int atmel_ebi_probe(struct platform_device *pdev)
 	}
 	ret = clk_prepare_enable(ebi->smc.clk);
 	if (ret)
-		return ret;
+		goto err_put_clk;
 
 	/*
 	 * The sama5d3 does not provide an EBICSA register and thus does need
@@ -572,14 +572,16 @@ static int atmel_ebi_probe(struct platform_device *pdev)
 		ebi->regmap =
 			syscon_regmap_lookup_by_phandle(np,
 							ebi->caps->regmap_name);
-		if (IS_ERR(ebi->regmap))
-			return PTR_ERR(ebi->regmap);
+		if (IS_ERR(ebi->regmap)) {
+			ret = PTR_ERR(ebi->regmap);
+			goto err_disable_clk;
+		}
 	}
 
 	ret = of_property_read_u32(np, "#address-cells", &val);
 	if (ret) {
 		dev_err(dev, "missing #address-cells property\n");
-		return ret;
+		goto err_disable_clk;
 	}
 
 	reg_cells = val;
@@ -587,7 +589,7 @@ static int atmel_ebi_probe(struct platform_device *pdev)
 	ret = of_property_read_u32(np, "#size-cells", &val);
 	if (ret) {
 		dev_err(dev, "missing #address-cells property\n");
-		return ret;
+		goto err_disable_clk;
 	}
 
 	reg_cells += val;
@@ -603,11 +605,22 @@ static int atmel_ebi_probe(struct platform_device *pdev)
 
 			ret = atmel_ebi_dev_disable(ebi, child);
 			if (ret)
-				return ret;
+				goto err_disable_clk;
 		}
 	}
 
-	return of_platform_populate(np, NULL, NULL, dev);
+	ret = of_platform_populate(np, NULL, NULL, dev);
+	if (ret)
+		goto err_disable_clk;
+
+	return 0;
+
+err_disable_clk:
+	clk_disable_unprepare(ebi->smc.clk);
+err_put_clk:
+	clk_put(ebi->smc.clk);
+
+	return ret;
 }
 
 static __maybe_unused int atmel_ebi_resume(struct device *dev)
-- 
2.53.0

