Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514310;
	b=R4fo7VTa9gqbn2FFTYO10Azeh+Bh24LFwlHyUHbp0tAVfbkhAhU5DhJU8cRqwfeTA7E8
	 PdQyQ1PgyRfo/pEGi+9wlGRdw0C2BnZmeBqz81CtL/HTEpi+HgllFXdlG/bRYwL6Ustto
	 VQ0s1bVxnSJNc90kMfrK0s+2/YSvSIpwYULhrGmwv7rDcQY5JOqaXnu8Vl/dEkgkvz/1j
	 Ch+Lc1FHZsJrpHwYINKbpaFxJUfN5BmSwlDj6a47AnqlEzxqsew6m9Cu0GAcELnnHR71c
	 DlZ+JPPYKAdqKhUT0RylWhqO0QJRRIyQypkFUdW5jqWIQZeFRdyWllyKM/XTKMiafsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514310;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kUeqU6Fce8mchfGS4HIqtBYQL939YVfm1vQAH4pX8Qg=;
	b=2JZwIudmBe1ibDqvO0kVXd9vkB3e7SA+2v4nS1OQr1wvVZt/GFa+5qq1QoSeUC8th0mD
	 ki6w3THclN/E6o43HV1DBiJ6byBOUp6UiOuEi11g2yd975UqBsx0pJbNW/pKX7YF/+T/l
	 nrxAGi/+rKUf330f2L1bT0cs8dHZAsjSzAMblaNVXZhX2toDseBx59zXzxRADzntB08/L
	 wqMa2OdUqLJiw4dF9Pjo0ecfTolakdkgIqwBrEa/xt8ZEBrayA9xeCt6flwhnqG1DRjGD
	 SL4ORv94s3ZxTfLN56mxnMGcgk7tHAUySxfDa/CcqxeyO1DK6OSqJQB4mSKNgUorrDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SHlQrg5S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47EB8606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:31:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SHlQrg5S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FDE61F01565;
	Thu, 17 Dec 2026 13:31:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514310;
	bh=kUeqU6Fce8mchfGS4HIqtBYQL939YVfm1vQAH4pX8Qg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SHlQrg5S5/8iMdmJN1a+xdVYgf0ABGXC9rZyN48ld+Ea6Wz+jNIrNjkXvpTIjsObv
	 PkdNgD9GXa9EKjpboOtbcDUl/lqzEU+iTBrMJHVq+YVh8OpqxM6pgYjs6oQSV2Z6XH
	 WvUbdryFzIhI2oFWu2x7uWOmODbGUKaPienHKBNd7DRZ0FgpFxMMPq+Vle3nMjokd2
	 g/NhnIlPgKffg9VNx8I2D2tFbt6RVx9tdV9fNph1U9/JAeO4wDWfTJItHGVcmSGNzK
	 mX0jlI/gc1frafQ+dlqVLPNp7l2wvdzOeTGpKEtRSdoE2gpWBhnl5D8MqE8e1a2a7B
	 dEeAmCoUgvUcw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 2/2] Input: mt6779-keypad - enable keypad clock before programming registers
Date: Thu, 17 Dec 2026 08:31:47 -0500
Message-ID: <20261217133133.2800181-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217133133.2800181-1-sashal@kernel.org>
References: <2026121639-preformed-galore-8733@gregkh>
 <20261217133133.2800181-1-sashal@kernel.org>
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

