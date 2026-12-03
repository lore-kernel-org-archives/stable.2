Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796331433;
	b=U8sZiftNq6zr/5mMY/6TUCj0JWCR2B3HXPRL5uDRojMSYjj6Zv5ML/6UNUo1cNLITLv8
	 EsAQ3OlgTgWUyb45GSNiGdXSQqOGqdtQpyc+7phRW0ORyqXbJIenRZz6rCHVbXxmcgJxt
	 gmjjFDcxjc0wmaWbmDo/Uu5JY2oiOYTUKbDJ/rhMhVqn06AerzUHwoxO1A8YVZ7FpN6YP
	 1z6+NZFVcN7wb/wCuoVqH8G9b/84FL4p+Toq1mYeVG4SCYP39CaDznNSMnpNCBqj7YFqz
	 3FgK6hdZ8zW/pAt8LU0inkrlsysqHRKierbiwM5Z1OAh0GY87e1sLDtuhgWgG2yCkaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331433;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9fhuiLuYCziaoteCbdYAmRQx+JWajSRpMDrcgdXlq34=;
	b=gd4KWYTSHVHksNJaVOWX1lYgWU0rabteMay6kvKw+ogF68qCDyYLcWUzF3e2MvA3+xpd
	 Pn75xk2AoZx4z5fpWtEmaBDWDAsrODJVe+M4yjyrmNRuIZ1UOu4qI8GfKC8wXNZIG4Ui9
	 b8PV0J00JFruIb8AGVH8OzoguplH/kjcsgHA4QfvmRO7roTyMMYVjc9OTr4gnQYUhfBaf
	 4DQuHcSLJXYi6zlix87Dbq2TgsnRHUfKAUJlFmrFEmLsoVLMx1U1YkPdbOF2yh0btuYbC
	 htGi7t0VYYbi/KoXE/QBciqQZQ/UjovgqkpYIPtB4Eca2k1gr8JBCfp5L0uoOGf/xPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LQve1l/J";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5A97606A322;
	Thu,  3 Dec 2026 20:57:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LQve1l/J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBD4D1F000C2;
	Thu,  3 Dec 2026 20:57:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796331433;
	bh=9fhuiLuYCziaoteCbdYAmRQx+JWajSRpMDrcgdXlq34=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LQve1l/J1p7bVSKH6sUrKdyiyXt+KxlFehW9jtneiouIRRdV7sbp+soWqRwdTLF1B
	 1Rxcp0buVvusLxGaO6YvAvc/eX/t/Q9tlgm12n3mRQ4oyhbkN7mG/EaGSyQhClZ82f
	 2TahJeWh52sOgd7r2bu7DWctOIZAKeNf5i6AOyKtyzfsSR8SeyuRYiiRv8f6AgXlus
	 0okgnjogQplcYEUqBEOglJPiDSzSKPLGUhouBgl/soFZ3/wtSWFOpFHJ/yDXM5AXCJ
	 9lFpUWSG3VwDlEehVyNRE/R+NZ1PjK3HKMGdNY32LXncfgohrbY02irbShmzk2LTEk
	 8ulATw9MT8Mbw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Michael Walle <mwalle@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	linux-gpio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 07/10] gpio: regmap: Use resolved chip->ngpio for default ngpio_per_reg
Date: Thu,  3 Dec 2026 20:55:05 +0000
Message-ID: <20261203205606.3905705-8-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261203205606.3905705-1-lee@kernel.org>
References: <20261203205606.3905705-1-lee@kernel.org>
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

When a caller leaves config->ngpio as 0 so gpiochip_get_ngpios() reads
chip->ngpio from firmware and also leaves config->ngpio_per_reg as 0,
gpio_regmap_register() falls back to setting gpio->ngpio_per_reg from
config->ngpio (0) instead of chip->ngpio.  Subsequent calls to
gpio_regmap_simple_xlate() divide by zero.

Use chip->ngpio as the default value for gpio->ngpio_per_reg.

Fixes: db305161880a ("gpio: regmap: Allow ngpio to be read from the property")
Closes: https://sashiko.dev/#/bug/linux-85577bd9-c441-47ec-b415-cd40acf50e01
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/gpio/gpio-regmap.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-regmap.c b/drivers/gpio/gpio-regmap.c
index ac6ad56f4479..65e87177baf0 100644
--- a/drivers/gpio/gpio-regmap.c
+++ b/drivers/gpio/gpio-regmap.c
@@ -523,7 +523,7 @@ struct gpio_regmap *gpio_regmap_register(const struct gpio_regmap_config *config
 	/* if not set, assume there is only one register */
 	gpio->ngpio_per_reg = config->ngpio_per_reg;
 	if (!gpio->ngpio_per_reg)
-		gpio->ngpio_per_reg = config->ngpio;
+		gpio->ngpio_per_reg = chip->ngpio;
 
 	/* if not set, assume they are consecutive */
 	gpio->reg_stride = config->reg_stride;
-- 
2.56.1.911.g883d8bcb20-goog

