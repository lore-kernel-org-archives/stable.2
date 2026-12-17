Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514309;
	b=lt1IVnFoaHo3JBhqu7I/LnbFKGSerzdae+7iT5a07FI6LvriAFxw+H2ix3Cjz993Yq09
	 EHV9Ofv5fk6KXRSpQ4UdfR3N8GZi6D2O4GK5Y3aPt6x7PExCMkmBIaSad6cCO+5Ci6og7
	 KpKLqnN2vYlyaiPSuYbt7siGc3+SBTXPRCLGKH3ChRkUJgMP8JYHeUehwcAyJgcU3SoJ2
	 NnKZTdR5/9V9Xf0CL+jJ0Czzx26WBfxYMz6iXR7kquHr0Bo64pRkKSztVWMl2DpI5ojAU
	 4uh1d+nqIgVJu6OL74pjqDqCeTWEgVMCr4QGO6tHJKFHuNtta5FTyOI9u36CzgiEZEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514309;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=H+/yOtXN6b9AcYZ7ch4CB+2Sq+f2AMX+FYUIb6kjpGY=;
	b=uM3JRwec3UHO3XhLyj6KQECsexxXqkPBxYLMzRHsdxd6zzoI3vGQT27wNhPy68stVhNT
	 /LVQ+iS7vwF8Vf9DMjjQwhzh1Aizm3XdG6MNlsC+60wlrrXGjCkDM1+ryFeqvGyLZcDA2
	 AjyIDnysiwpNRGgYJqj7gb3SvPXwIM5ryfp/ZI/RR1Cw97l567rFrgd/akPFbeIYlPnKt
	 6mh6oaEebNx/qMaL4H/lujVamVLV3V/C/4khH/NdayJXwmY2nqIe28I2it+D5luwW954B
	 c39cy1W+KlP+24qDHJUXGV8EC9U5Pfq1DVbz3XQfPeuBF+vBvkXD6jF70RhnIynH5HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jv0VJfMd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD371606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:31:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jv0VJfMd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D92241F01564;
	Thu, 17 Dec 2026 13:31:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514309;
	bh=H+/yOtXN6b9AcYZ7ch4CB+2Sq+f2AMX+FYUIb6kjpGY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jv0VJfMdEX9CI0dIk0oBj5bFaTcrEPh23LktV4BJpIPjFwRB8fGOOISnUnkdLwQ5p
	 gNRHzC3jOM8doQHC30k2TmC1TIRUvwTx1TJ1KBXHlDLYbr2mHi0HI1kWm/zDR7vQOJ
	 8klIaFKEt6ScA+5hUhCBCGBB0+Egn7LzsQykGZ/iPJdUI1/uXYpDuDjDeDxX55WLbS
	 VO/kRuuCQTRC8UU+F4iFVFgM0dsNAbB2BHSlT/gX8c8qw+HeJ3V8uJBAfleLs8jqO3
	 bbse3FVu/yX1dzsM/nYCKj+mJP4yenNEJ+M/UF6LI5nXeYWV/rehNBSxAYdlp0+wWR
	 D6fczTvnicw7g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Mattijs Korpershoek <mkorpershoek@baylibre.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 1/2] Input: mt6779-keypad - use devm_clk_get_enabled()
Date: Thu, 17 Dec 2026 08:31:46 -0500
Message-ID: <20261217133133.2800181-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121639-preformed-galore-8733@gregkh>
References: <2026121639-preformed-galore-8733@gregkh>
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

From: Dmitry Torokhov <dmitry.torokhov@gmail.com>

[ Upstream commit e2e75e4202d70086c1061b692da0c979d89f7f9c ]

Switch to using devm_clk_get_enable() helper instead of acquiring the
clock with devm_clk_get(), enabling it, and defining and installing
a custom devm action to call clk_disable().

Reviewed-by: Mattijs Korpershoek <mkorpershoek@baylibre.com>
Link: https://lore.kernel.org/r/Zs4UWGKt3hLjNmoP@google.com
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Stable-dep-of: 5ceb392b2f93 ("Input: mt6779-keypad - enable keypad clock before programming registers")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/input/keyboard/mt6779-keypad.c | 18 +-----------------
 1 file changed, 1 insertion(+), 17 deletions(-)

diff --git a/drivers/input/keyboard/mt6779-keypad.c b/drivers/input/keyboard/mt6779-keypad.c
index 19f69d167fbd8..c138801034290 100644
--- a/drivers/input/keyboard/mt6779-keypad.c
+++ b/drivers/input/keyboard/mt6779-keypad.c
@@ -92,11 +92,6 @@ static irqreturn_t mt6779_keypad_irq_handler(int irq, void *dev_id)
 	return IRQ_HANDLED;
 }
 
-static void mt6779_keypad_clk_disable(void *data)
-{
-	clk_disable_unprepare(data);
-}
-
 static void mt6779_keypad_calc_row_col_single(unsigned int key,
 					      unsigned int *row,
 					      unsigned int *col)
@@ -213,21 +208,10 @@ static int mt6779_keypad_pdrv_probe(struct platform_device *pdev)
 	regmap_update_bits(keypad->regmap, MTK_KPD_SEL, MTK_KPD_SEL_COL,
 			   MTK_KPD_SEL_COLMASK(keypad->n_cols));
 
-	keypad->clk = devm_clk_get(&pdev->dev, "kpd");
+	keypad->clk = devm_clk_get_enabled(&pdev->dev, "kpd");
 	if (IS_ERR(keypad->clk))
 		return PTR_ERR(keypad->clk);
 
-	error = clk_prepare_enable(keypad->clk);
-	if (error) {
-		dev_err(&pdev->dev, "cannot prepare/enable keypad clock\n");
-		return error;
-	}
-
-	error = devm_add_action_or_reset(&pdev->dev, mt6779_keypad_clk_disable,
-					 keypad->clk);
-	if (error)
-		return error;
-
 	irq = platform_get_irq(pdev, 0);
 	if (irq < 0)
 		return irq;
-- 
2.53.0

