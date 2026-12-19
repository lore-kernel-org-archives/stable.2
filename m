Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797709582;
	b=ZL0ZTOGGBfFIheSZzzeb/+bUfcEmo1rIXaAG0uDKRyu67h23G/0QOGvH4qSR7wgmqiCX
	 e5cpBOQRif/EeRIStittsBgQxEN2aw1giVs94eiTwnA0TVcaDFEWNCg3tYLrvPWDUvC7N
	 oY209vMJft/xOdhBQxCUa8+JEXcG+n7Iec+ATTLfpIYgJw/7HD64YDt6lf0zm4upAEC5Z
	 +aYwbreL1+XIsCqCcMC+fZCkuyNl49zyvKfQ7S0+eFbjqO0ghBO4UxvR5YnNRlpgNEMMR
	 gZT4eGK2O4G3mft7apbpYJfAjJ3Bbtp2YWPX+2GYvYZ5CNJX+ed4NlJo64x+9m+QPVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797709582;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=29EKVNad6/5YdTAboXQ18eBA2vprUR2OuRKfiFC7O+4=;
	b=hZF8+jWLSK+J1RcJRTiXvXtjkdddd6CQbRdZOPc+PdAB5ZXBLdwQnPWvrCMPWwjpQdk0
	 6QBr/Oi3X4Mo+lH9thCtpfSQ+xwNSNmzHj6c/C4mfuR6k/xOYcjNHllqJXXnmlPxNMutp
	 +Z3Q78rvUPA/0HqEn/OyV8LeSP/vP6ur4/9qB1vjXrD2ZpXwfY29s5Tk6I+TcIVn1c/Ei
	 2v4Kg+yH9J0T53M28lIh4mwt7nHEoqI82Nge+9dX7snIphV9do1wHuIujvO8DKrPr6POS
	 +hLcPy909Vq+e/t/zoOqznmTVu9szYUPFtGMk3MurZ1cj+uA/JdiqD9I9WyJRZun+cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5e6wyyN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A23606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 19:46:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5e6wyyN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12A491F000D9;
	Sat, 19 Dec 2026 19:46:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797709581;
	bh=29EKVNad6/5YdTAboXQ18eBA2vprUR2OuRKfiFC7O+4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b5e6wyyNdHa2ECdr8l947yLdS/IjmXrokK/vnKQ2Tr4WpQmlTd/8gVBbtnlMTSv9Q
	 IXZOZqIRrvUNUKVaF+n2mV35oUbZhmmSaUsm9oSx0zcZkOdzIUE09Kse0e3qSAphZ9
	 OYZmddFnceI8yaD/73wKg5uV28LI5pkLC2T5/ggPP26jeNmjC6lGwfRj3YLvcEvUEq
	 t86k9mddql06Hzgf7qWdj/2ELSzSKkxrpH2cmsOmIi+YzFoO2xO38zYtZ4rwxekjH4
	 Y/2EAO0ECdOyloWog8t4mQudXiWlW/GXroorVwpb/oadjNdMFEh8u99m9vGyPq/T9B
	 NdcEpO5jlYbFQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] gpio: davinci: Validate ngpio against MAX_REGS_BANKS in davinci_gpio_probe()
Date: Sat, 19 Dec 2026 14:46:19 -0500
Message-ID: <20261219194601.1645538-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121939-boxlike-doorframe-ad4a@gregkh>
References: <2026121939-boxlike-doorframe-ad4a@gregkh>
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

[ Upstream commit 05a86b7a2153f94da495e48f5c57fa67c8a0039a ]

davinci_gpio_probe() validates nirq against MAX_INT_PER_BANK (32) but
never bounds ngpio against MAX_REGS_BANKS (5, supporting at most 160
GPIOs).  A larger ti,ngpio value causes out-of-bounds reads past
offset_array[] and out-of-bounds writes past chips->regs[] and
chips->context[].

Reject ngpio values greater than MAX_REGS_BANKS * 32 with -EINVAL and
size offset_array with MAX_REGS_BANKS.

Fixes: 8f7cf8c65746 ("gpio: davinci: Remove gpio2regs function")
Closes: https://sashiko.dev/#/bug/linux-59cf1b6f-2241-467c-a82a-93a3d1bf5d16
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261213164134.3360665-2-lee@kernel.org
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
[ sashal: Adjusted context to place the new check before the existing ARCH_NR_GPIOS clamp. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-davinci.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-davinci.c b/drivers/gpio/gpio-davinci.c
index 3464f94b4219f..ca3208f7a15e3 100644
--- a/drivers/gpio/gpio-davinci.c
+++ b/drivers/gpio/gpio-davinci.c
@@ -46,7 +46,9 @@ typedef struct irq_chip *(*gpio_get_irq_chip_cb_t)(unsigned int irq);
 
 #define BINTEN	0x8 /* GPIO Interrupt Per-Bank Enable Register */
 
-static unsigned int offset_array[5] = {0x10, 0x38, 0x60, 0x88, 0xb0};
+static unsigned int offset_array[MAX_REGS_BANKS] = {
+	0x10, 0x38, 0x60, 0x88, 0xb0,
+};
 
 struct davinci_gpio_irq_data {
 	void __iomem			*regs;
@@ -216,6 +218,8 @@ static int davinci_gpio_probe(struct platform_device *pdev)
 		dev_err(dev, "How many GPIOs?\n");
 		return -EINVAL;
 	}
+	if (ngpio > MAX_REGS_BANKS * 32)
+		return dev_err_probe(dev, -EINVAL, "Too many GPIOs\n");
 
 	if (WARN_ON(ARCH_NR_GPIOS < ngpio))
 		ngpio = ARCH_NR_GPIOS;
-- 
2.53.0

