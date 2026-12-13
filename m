Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180109;
	b=EWyxNId9rr1bA8qCEriwCPD4Hgevc/k/MV+hlg1wwmD6Mwp442Q/G21HToxVcSFLzDiD
	 azzbKsjMp8zHZx4sNRWv51WFACbGiDmXfQ20TLe333xyEYE8frDw8OnOZPf1TXESGd6Gl
	 ZpT/tfhOjGnibC6/D7TAWo7FlJlIr8tujoFXcntVi6kUdM+hlJsG8zs3zmITcg5gKzILO
	 BcwoEOz5TgiguxgUoH3S5YV63WpNdQSTuTegnG0fI49NXphgQiezuvFbHkMCIVkio/dSa
	 drcO5mEpQ/u8jc27Pyc5bQchXFBZiClY/ssGfsTGeaAuVkbXQdrwOuCGDZganUBZxeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180109;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=H1cOuCK1+HPWyswGXY81pS2rEN8eq/lsjUUVKmvYZSM=;
	b=I4bTBb8+wVjAT/2aM5u1ZMPuqWOKFuhMv6yrl+HjNyqm7JKoUIkJf4rrqJntIsvcHuIu
	 RzBgkzSQV+msUyMmvsH77Ntbo1BylHVrEuM9qdV2OmJkWOhb+SzF8ijzUXBnypBs+YKbS
	 GVTAO904dOMEkuIkVLlJCJ/CYYl9ZBQPzmsda7ofDcWlOtFZUmeDAzDBXoetHTXGD5G2t
	 WkbsMWrGvOb2AIG0XOvgvJZ2OS4qQTBpjSYtjHY00Nqvakpvoh1GfDotNLtkh35CVhZvC
	 kkM5kVmHcyid96KNZQhUFGtw7R2EyhWMm0xRzCpLWJMkpvZvcKKX9Z2uK7x7vPrZ/6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cLW6B0DV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E72B606A32C;
	Sun, 13 Dec 2026 16:41:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cLW6B0DV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 922331F01563;
	Sun, 13 Dec 2026 16:41:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180109;
	bh=H1cOuCK1+HPWyswGXY81pS2rEN8eq/lsjUUVKmvYZSM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cLW6B0DVlOylviOCPk/NhHabzycYntK3cDdPMkGXa2nbYgLILatJv4oTNGbWUVsiQ
	 d7iw5K3NjMKWnIbPFguPxMxm6Z42IZs7oyjHgTAPEiBoYarprSlXlj2Jv6id6yaoB+
	 DPdOfe/UPcRhG6z3WO0CPXJ/xo5iXitDWeGFApNgTT2q4LswLizg+LuGXFIs0aWPxl
	 tE5Iiy1D15Lg/B41QT2CeoizDmR+LTES4AiZ6X/t5nrECMfqaLfBaIxJiQgg4xiqpD
	 3Eq86TGRfAlC+k9jMS15tWth0tPNjPEoiLMnL5HOPlwVeJlqFOG1miIossyNNRZQDi
	 v+OYex0WWSUYw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Keerthy <j-keerthy@ti.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	"Software, Inc" <source@mvista.com>,
	Jan Kotas <jank@cadence.com>,
	Grygorii Strashko <grygorii.strashko@ti.com>,
	linux-gpio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/9] gpio: davinci: Validate ngpio against MAX_REGS_BANKS in davinci_gpio_probe()
Date: Sun, 13 Dec 2026 16:40:28 +0000
Message-ID: <20261213164134.3360665-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213164134.3360665-1-lee@kernel.org>
References: <20261213164134.3360665-1-lee@kernel.org>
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
---

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

 drivers/gpio/gpio-davinci.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-davinci.c b/drivers/gpio/gpio-davinci.c
index 15c6420d25c4..60a044f12750 100644
--- a/drivers/gpio/gpio-davinci.c
+++ b/drivers/gpio/gpio-davinci.c
@@ -43,7 +43,9 @@ typedef struct irq_chip *(*gpio_get_irq_chip_cb_t)(unsigned int irq);
 
 #define BINTEN	0x8 /* GPIO Interrupt Per-Bank Enable Register */
 
-static unsigned int offset_array[5] = {0x10, 0x38, 0x60, 0x88, 0xb0};
+static unsigned int offset_array[MAX_REGS_BANKS] = {
+	0x10, 0x38, 0x60, 0x88, 0xb0,
+};
 
 struct davinci_gpio_irq_data {
 	void __iomem			*regs;
@@ -179,6 +181,8 @@ static int davinci_gpio_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, ret, "Failed to get the number of GPIOs\n");
 	if (ngpio == 0)
 		return dev_err_probe(dev, -EINVAL, "How many GPIOs?\n");
+	if (ngpio > MAX_REGS_BANKS * 32)
+		return dev_err_probe(dev, -EINVAL, "Too many GPIOs\n");
 
 	/*
 	 * If there are unbanked interrupts then the number of
-- 
2.56.1.987.g2ec0ab4260-goog

