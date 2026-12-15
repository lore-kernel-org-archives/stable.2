Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349467;
	b=sQhyeuVrsmiuwBVAuyw/vV3oeCHSek5V1KhHH4L8UKrVTJu100TdsfwDa0+vcrqGhlE/
	 +XSk1rjrSg1KxP1+u9TIxkTjdbcr1fB6214JrUx4Pd684YUd/NfSxzms/gUFpZ2ZpMzps
	 EkYdbD1NX/DDj3MUlfsGTAMet/Ks56bB84YRWM+j6Yw3Geph9dxLgYvNVNtRbSJpj5CHp
	 y7s04etw8SkW50YrrC05bfuKR7ZzBAL/OO7wI1hCkRxubQD/9Udm++0e6zQfKKh6KPLX9
	 7FAKESkcCSh6Avz97jfcMYYp0YGDoLM/aq7+rLhA7XKzayhU/TfoFI0WQDXNCpe6kPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=n/Z1idUwY/sNqG32PdCk/3AURffxPQA+v8ghUaJOIEY=;
	b=i1gvQTkeh02w9R/T9f4a+CWskXhlRxls/0dGgjd2Y5itDnw69NJybFnK5N38UOZtm2Hy
	 erokfHQOPNygHR1HkU1u5KXYL1UGRQPQ+YaZPp9y3bFLcA1Gh0UUacwavaRqZ2uvweiMi
	 JD88o044t6uFyx1S/UxUz90TTJQVeRXJft2lKdbVinOqtWI8DjKdCpmbCuzti9ArTBo+D
	 QHbrJErpS0ldIVwKoY6W7MX+Vkyouek40zVhNXt77CV4FhjCjFV0cmX4v61G9EZLTROzO
	 IQR2Z0I0rdTsW8NtlluzRvp3QifAwGpHpe3i2p3EbCEQsdrX1R4oR0jayfCmcFdze+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PIVQOUT8;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51AD0606A336
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51AD0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PIVQOUT8
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c55ceef2408so139768766b.3
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 07:44:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349466; x=1797954266; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n/Z1idUwY/sNqG32PdCk/3AURffxPQA+v8ghUaJOIEY=;
        b=PIVQOUT8RAfd5cenY8aR8/WM2nb4Ze0aHYmxPwHW/ERsNjRvWa0/ntWvBQ7jyXC2oo
         5jAB4RWHiJx3vcuFbd4am92XRbuE6stlF1Cgl54SSRnKOoAtXBJ4PWfcG07WQJssc+HL
         +ds0ZmEmpQ6vMu7H/rWbP55P1moV0OKjbC88UWiUH7hcPe9BBkTcCkYVS2ozwZugO06L
         QqMy3ghYnStPTkShITzvNEQopaEmjsRsEbifG8KNvlqlgPQ0xrj6OyywjMPjiJtAfSHE
         XuTQ6ZX3xDwdWBRG8pjgDCX1Lka3mnFpDfttG2EWyxPuUnetkqmegBZxJpXy2TTu2uUo
         5I7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349466; x=1797954266;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n/Z1idUwY/sNqG32PdCk/3AURffxPQA+v8ghUaJOIEY=;
        b=L7nviqgaezYAKr8mPJfboRjG2eisnuMlMV87bN5PVxPNABDaXuXaF6L5SjoN6KMjds
         JzJTYLk9H6P7ISyA0D1XnLKSVN+gqNFkLUM2fjMZV1vbHGi6TkDRdNCDFTM0WoEDxjjO
         184tSK4cRKlVZa7qzLnkyPWbjI1TdSwBdRsgKPd/fBpjq3oSQfU1hxhq+sz8ViEG88df
         Rg81rX98CZqy4R8yp7pDjsJyKbukv8ejsEMqF9ExLq/ZUfH0kgKOVmvM1JhbB1v7e8B2
         /scZLQ8Nvj6wmxyqyrwlroFilT5ye4HtOWb2hO1pUmdKYDa8H8mG/Q9uGkj3TxfYcMqQ
         pMzw==
X-Forwarded-Encrypted: i=1; AL+hErG2kl8ugy5hXICAyCjo994Fk/STCMdF13/3LskfAN9DaBMts0uHzlQ3iviJukhoBVaK5p496JI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9r/7vOEmN/7fQEPG4U9ononxFcvp+LtiPXhuez3/jg/dEf/g1Z
	lttR6qVykgzWpuNRJr1fGworujP3jYsKjncUs8qLKn3GKL6/rOXgg6IHxeoZPx/zjhA=
X-Gm-Gg: AZFdTZfnCRtxKBcWVC8cA6GEvhdbIW1uEtFUvEShTMq5jG9+uLeM+DeSE7Sb+eDcJj6
	bgH3igo7BqHWPPkfE4fV4XJqA73eOIGCc1nIMxNfigOkxWY3wvd+CuixZIzAspbLb6N8nQW7bif
	Dd++J3dBhHcUFrih0/p9vxecxom0ya3LlqfdGoZygD+VIHYzTLzgZX2K2hzRr6RLyUhc1TnrY/4
	xM2nBeTXFT0dEGsjs7/H6cBi6Dq6joi2IYRfSUzbzxEpn5nw5lNCbsx1pwKxBCWAyCm55vmAFDo
	F+qMp1jKX+xwRu2vZG6h6hR4vBvwsTErulqbWT0EBQEzwjZdsb07/7JI8LjFdcG5RBQqzgo4s80
	wrB6PXtIfW3j9Z641AopMR3h+IyUCMDp2mjC1wpY5mvN9lkM+41yNFK9GAGV3C7vhwkZziQ4PQB
	HjSNYCKEu9v99QI45VCmaB+XmItggGhGBt7UMuynTJRTbAuAcUT6GK1OgiZVzlOljgI4IXQ+eB0
	K9MpmwEQpbfDSfC2nmALssnbp5dt11rNflZjI/qejbiwWem7sU7RGTi/nOQqz0wiB1XLRBNS1Rr
	8ZFrlH+r+kphm+A2Y4yW+fqBYkte4CGvb7Q8dqZMBPWIAq5/PVd8fFtCQUiwXMz4agt9aLHmDtz
	Ts0IBs3/B6FxCFOct7xnSWRyCfVJol/ao0AbHeYA=
X-Received: by 2002:a17:907:d40e:b0:c50:5d6f:df2 with SMTP id a640c23a62f3a-c55f3c07568mr647341366b.45.1797349465653;
        Tue, 15 Dec 2026 07:44:25 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:25 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:11 +0000
Subject: [PATCH 01/11] mfd: sec: Mark s2mpg1x METER_CTRL2 as volatile
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-s2mpg1x-odpm-v1-1-4e28d6b77caf@linaro.org>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
In-Reply-To: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

The meter regmaps of the S2MPG10 and S2MPG11 cache the METER_CTRL2
register. METER_CTRL2 contains the ASYNC_RD and ONESHOT_RD bits though.
Setting one of them makes the PMIC transfer measurement data into the
readable data registers, and the PMIC clears the bit afterwards.

With the register cached, regmap doesn't notice that the PMIC has
cleared the bit: it skips the write when the bit is set a second time,
and reads return the stale cached value. Measurement data can therefore
be latched only once.

Mark METER_CTRL2 as volatile.

Fixes: 5338709089b7 ("mfd: sec: Add support for S2MPG10 PMIC")
Fixes: 3a17ba6557e2 ("mfd: sec: Add support for S2MPG11 PMIC via ACPM")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/mfd/sec-acpm.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/mfd/sec-acpm.c b/drivers/mfd/sec-acpm.c
index dfba9e08e09e..b62372235a88 100644
--- a/drivers/mfd/sec-acpm.c
+++ b/drivers/mfd/sec-acpm.c
@@ -187,6 +187,11 @@ static const struct regmap_range s2mpg10_meter_ro_registers[] = {
 	regmap_reg_range(0x40, 0x8a), /* Meter data */
 };
 
+static const struct regmap_range s2mpg10_meter_volatile_registers[] = {
+	regmap_reg_range(0x01, 0x01), /* METER_CTRL2 (self-clearing bits) */
+	regmap_reg_range(0x40, 0x8a), /* Meter data */
+};
+
 static const struct regmap_access_table s2mpg10_meter_wr_table = {
 	.yes_ranges = s2mpg10_meter_registers,
 	.n_yes_ranges = ARRAY_SIZE(s2mpg10_meter_registers),
@@ -200,8 +205,8 @@ static const struct regmap_access_table s2mpg10_meter_rd_table = {
 };
 
 static const struct regmap_access_table s2mpg10_meter_volatile_table = {
-	.yes_ranges = s2mpg10_meter_ro_registers,
-	.n_yes_ranges = ARRAY_SIZE(s2mpg10_meter_ro_registers),
+	.yes_ranges = s2mpg10_meter_volatile_registers,
+	.n_yes_ranges = ARRAY_SIZE(s2mpg10_meter_volatile_registers),
 };
 
 static const struct regmap_config s2mpg10_regmap_config_meter = {
@@ -336,6 +341,11 @@ static const struct regmap_range s2mpg11_meter_ro_registers[] = {
 	regmap_reg_range(0x40, 0x9c), /* Meter data */
 };
 
+static const struct regmap_range s2mpg11_meter_volatile_registers[] = {
+	regmap_reg_range(0x01, 0x01), /* METER_CTRL2 (self-clearing bits) */
+	regmap_reg_range(0x40, 0x9c), /* Meter data */
+};
+
 static const struct regmap_access_table s2mpg11_meter_wr_table = {
 	.yes_ranges = s2mpg11_meter_registers,
 	.n_yes_ranges = ARRAY_SIZE(s2mpg11_meter_registers),
@@ -349,8 +359,8 @@ static const struct regmap_access_table s2mpg11_meter_rd_table = {
 };
 
 static const struct regmap_access_table s2mpg11_meter_volatile_table = {
-	.yes_ranges = s2mpg11_meter_ro_registers,
-	.n_yes_ranges = ARRAY_SIZE(s2mpg11_meter_ro_registers),
+	.yes_ranges = s2mpg11_meter_volatile_registers,
+	.n_yes_ranges = ARRAY_SIZE(s2mpg11_meter_volatile_registers),
 };
 
 static const struct regmap_config s2mpg11_regmap_config_meter = {

-- 
2.56.1.987.g2ec0ab4260-goog

