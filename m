Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513890;
	b=CKffxEaUhswDzXUT4X5ddBT89SbFwShpkcnWgo83QCv11asIktnHqAu7/j7zZpthijjk
	 BUQtu5zh02MM4iMXoi/EVxr5rCipQ9OL85yYfWp1kWUOoUGmYcL/P+xVIgIlc0R4kEX7N
	 d/i4XWRKi53imUY3/lFYUpZR+L64VTXtSR6ma7tsyJsDtWeBClB7k9knIpaY7xi1nGuyY
	 bQdFY8VMFMoBmrf9IrY6bf4lsuNyrEsE6AaF5Jfm3jxBrXXsBWbT6j0PJT9GY+Ar8Pr0z
	 Isb7qSi0CnnNsif9dRIDvSk/xjsXL8EEB5Zj0AXy86h19IpoJ4ed7NlDWeLr5wPp1Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513890;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kUeqU6Fce8mchfGS4HIqtBYQL939YVfm1vQAH4pX8Qg=;
	b=j0GUN8W3PZJGuKCJOO5DCc2pG4otsUYLh7zDXj8eDHt9QXDFD8BzzU6u1fLwlKJXxgUA
	 +zsfuljxWCQeJpRt92EpnfSEXDvjXda0pefYzRu9iSANuICXe80eXBG7o12p1qT3nOiW7
	 ar5e+POQGY+aRz4i0ODzTLzBbQxMakGPGchg/womYAm+MjcZxdRnfHnq/21dMX+xlVdwc
	 r5sSZasPlhxLEb0wx2Q7UvW0MOxvLdNjb7+LAMi6jipHREQV9cUI91cV1hSmN01oVR166
	 TNm/nRNQ/YDI3P6uThhZR6D6Fglb9/mlcnt9dvdBZzFocmeBYpy5GskiqlTbx/JqfVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fnkm25l8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B64606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:24:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fnkm25l8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 106BF1F01565;
	Thu, 17 Dec 2026 13:24:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797513890;
	bh=kUeqU6Fce8mchfGS4HIqtBYQL939YVfm1vQAH4pX8Qg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fnkm25l86PJFxnYhYsJ7ZsL1LyttC325QdIXl/hgj6X8E3vfy8JbB6zCufbno9JM8
	 nSzG/4dMcXqhkBT+hg78GtJpJJTbJvrm756N0xkhJaRhJj4WrekyaCAwKP9Cpo4z4Z
	 sViKcJZRL2K1UoA5fU2s12mt7736Nn7Nql4v6YaRi8cyvxuODHMcqDCg3jgh11GntA
	 mSemeGGeJguTR7VVCG1RQMEpmfIFBpmwpl9Wvu+1EOrQgUiKkT4hTU8B8i2qrAj4kP
	 ZW4CR7Eu7K2aPV2Hv83Me05HV+evNPSmju3wBAbMo/8rd2o8p10HcsuiWcsSR2bBK/
	 QCHeNmwWiqNeg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 2/2] Input: mt6779-keypad - enable keypad clock before programming registers
Date: Thu, 17 Dec 2026 08:24:48 -0500
Message-ID: <20261217132436.2788935-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217132436.2788935-1-sashal@kernel.org>
References: <2026121639-drainer-partition-1976@gregkh>
 <20261217132436.2788935-1-sashal@kernel.org>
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

From: Lee Jones <lee@kernel.org>

[ Upstream commit 5ceb392b2f932617960eca362c7d1aeceddc4f37 ]

mt6779_keypad_pdrv_probe() writes the debounce and matrix selection
registers over MMIO before acquiring and enabling the "kpd" clock via
devm_clk_get_enabled().

When the keypad clock is gated off at boot or its clock provider defers
probe, accessing unclocked keypad MMIO registers can trigger a bus abort
or silently drop the configuration writes.

Acquire and enable the "kpd" clock before accessing the keypad
registers.

Fixes: f28af984e771 ("Input: mt6779-keypad - add MediaTek keypad driver")
Closes: https://sashiko.dev/#/bug/linux-fc15622a-407a-48b2-88db-195cdb311dbf
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261123183200.3900004-9-lee@kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/input/keyboard/mt6779-keypad.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/input/keyboard/mt6779-keypad.c b/drivers/input/keyboard/mt6779-keypad.c
index c138801034290..f394d59fe42c4 100644
--- a/drivers/input/keyboard/mt6779-keypad.c
+++ b/drivers/input/keyboard/mt6779-keypad.c
@@ -195,6 +195,10 @@ static int mt6779_keypad_pdrv_probe(struct platform_device *pdev)
 
 	input_set_capability(keypad->input_dev, EV_MSC, MSC_SCAN);
 
+	keypad->clk = devm_clk_get_enabled(&pdev->dev, "kpd");
+	if (IS_ERR(keypad->clk))
+		return PTR_ERR(keypad->clk);
+
 	regmap_write(keypad->regmap, MTK_KPD_DEBOUNCE,
 		     (debounce * (1 << 5)) & MTK_KPD_DEBOUNCE_MASK);
 
@@ -208,10 +212,6 @@ static int mt6779_keypad_pdrv_probe(struct platform_device *pdev)
 	regmap_update_bits(keypad->regmap, MTK_KPD_SEL, MTK_KPD_SEL_COL,
 			   MTK_KPD_SEL_COLMASK(keypad->n_cols));
 
-	keypad->clk = devm_clk_get_enabled(&pdev->dev, "kpd");
-	if (IS_ERR(keypad->clk))
-		return PTR_ERR(keypad->clk);
-
 	irq = platform_get_irq(pdev, 0);
 	if (irq < 0)
 		return irq;
-- 
2.53.0

