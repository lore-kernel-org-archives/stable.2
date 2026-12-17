Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513890;
	b=Zc8KsPEkM/v+0XKbQEiLUlKO+XAvfS90KzdvrdT2kvalF2aNxTVqiKWiHR8RbHT7Zqw/
	 /iDPA30IZCGyvha06yQDoIyRnSNWvIKtsPZAuL3bM+YLePe8jJ6CT1RR6K9tBUHnnfqYV
	 B2HPMCKed5Ro/7Ll5v/jml7TlVVYq6y/FCYxZ7N8bJb9OkAsFIkbyj59i/6ui5NqVILS8
	 8sU3FP24HLBxNlLfkNGp6wE/HlhQnZRRJR21Syg3UPZ7tMCNLxdO5NBATYZBD4E6Ahkeg
	 VhbBdD+tlSLCo3oWEtS7LYg26MBu30gsqD/Ch80YksL9WvTs93cmvnKlyF6aoCcBwdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513890;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=H+/yOtXN6b9AcYZ7ch4CB+2Sq+f2AMX+FYUIb6kjpGY=;
	b=YlumWYzZp1muTx/CjFqkaBrvT756Mrq9ZRl/zRzBujgSf9Y85fMoBIcKOjMHZIFrIxEE
	 6INfN3sGZTenIhbldUlTgsI8s60XByIS1LdTbEVywhml9wwIGYPEkDZDt9zWeaZIhpkPM
	 6Kk8twU3SsPbq62exE7EfBsILI1JXdSZU5VurEBSI8CZSOpIjEX8cgEk63hgEdOHuvg5y
	 BRV6wTrrg9ZhYAd9cX8tNovVBC9TYPyE2H3u3d03FQodtUtz5iSiIkz/cn3xpj7jWp5ZJ
	 xuIWC6fhBp2bqPe8YDkzDcp22mv2j7SuMRC0VS2161P8L1Y0Fn7ecb992iZnv+ykBDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nHfYjZr+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33432606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:24:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nHfYjZr+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 427BF1F00936;
	Thu, 17 Dec 2026 13:24:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797513889;
	bh=H+/yOtXN6b9AcYZ7ch4CB+2Sq+f2AMX+FYUIb6kjpGY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nHfYjZr+rPwugiNVTsoghMirG070fLC3fCM5fYg0MO922K3LMty8PdvKKGmr/JGhJ
	 zMM1xI+e24PVbE0kfdaqlJex+9PlJZJioyJhqH1bThh0HIA22hdk3KbdR03VuY/lgX
	 BBhdj7ls3qgdyb7AmZ3x4bj6KnzQ0V2/zRk0PstVStSkPAxNT+9uj/joPm9MjIvBKH
	 TGPPqP5II7mY6f9dAONY/fHxBIZnWpDOpXZEmFkgN7a0gBfCJCQvKvR0Upxl1Smv2+
	 4ePghPD/9RhvH2c5nfAHwnnArtKBw6r7WtI6MyS6o4Klr3L0qQW805KGRXr/YIWpCZ
	 HbwALrmD9pW4A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Mattijs Korpershoek <mkorpershoek@baylibre.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 1/2] Input: mt6779-keypad - use devm_clk_get_enabled()
Date: Thu, 17 Dec 2026 08:24:47 -0500
Message-ID: <20261217132436.2788935-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121639-drainer-partition-1976@gregkh>
References: <2026121639-drainer-partition-1976@gregkh>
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

