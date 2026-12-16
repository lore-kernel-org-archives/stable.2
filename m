Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430639;
	b=BsZAxqkxB9neXeSUCAtAjblPK5u++TiioXFiBdTMpEj3fKkzj3auZvmPvpzzw0CAOv62
	 GR5xWCTTbHWp5yFU1aeJmuavVscIdWIk7LixWS3RM+KmcwsFjFaF5S9d4jGhkgi+0Mgju
	 /iAKsCfpaEYZFkGbwafO4//lbCyRZjRLUmL36DgE9tJIOpG2OqnPsmADQLy8TKTQt9g5E
	 k5owm5ASdm6MmFW8uR9a0n+JRZQmCr1/NgqbJTXEbcK8l+2lIHGEdSR35Zy7u9BK7lIcV
	 eZmwrnqBL692Vs0BZuM0ck6A+YxMGJP6IfbUz34AmKrK60VVvHhoG5z4VSXXxxhZHZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mOOWXuy2FuzVeev3aq0McnAdhnX9ycDwtRSD03TdA7o=;
	b=MeXcecXXJiiFLzEgRbEQ4I3x1zELvUh9F2FxTAmH+pEY/5mD2SqwXecpKRPUNYDBg8Xu
	 2YPWcivycJdHpyOqys5eWH4HScl1/l2MAjP5CYrLJSUm5aevjmZ2yM1GYxfMZ7Di1j2WR
	 sqLiW7Zm3jDvEXMC61touN1w4X6A51U9o+dWOWMVru6bl7w73EJENCIVVZzxP+Gm4cY0D
	 WtVhILEdaTCVSTXxiXMDqHAM9FuFXDPiDwCpy8ZFNb0BIN3fwGWH3ba/KSV2IoSrHsxvb
	 nnq9oaoZFgKgNjE7YkEq7g6zOm3VtvFzy6BaF4ynyo9+JYc5ViY7kyE/j6NOwwFTAPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XUXpYCzH;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76FDA606A329
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 14:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76FDA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XUXpYCzH
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c521de65d01so171752466b.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 06:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797430637; x=1798035437; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mOOWXuy2FuzVeev3aq0McnAdhnX9ycDwtRSD03TdA7o=;
        b=XUXpYCzHlWjX909wG+b+xwpVAuOU9RXYR/rjvpTJXVvKOXbjzsQtUMONj0YDEs+Bst
         tGfz6k6LQBeZLlyuPUCV/NrsIOe/XVQUu6HY1CT3LcYrBPTojGaz+IvaOXeF8gGR9A6Y
         sAy8e3185SuVpTF2x+Eqby4FJnWH5NQAN3zPnw8sqdsgkrluAtm1f0Swp+OwmQY/0HQN
         QneebVBD6kTYf9BU3K+cJ5K44iYrJ1QyVMw2qpPAdzR4TIreHTp9YVVMljVFypCz/hkW
         lwx5wr2kTGicFkFGVAXa6ewlQ1x+p+CBT4RXd1P9+9XqdcQFLk50jQnG2r5MzEMfV9g6
         DJHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430637; x=1798035437;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mOOWXuy2FuzVeev3aq0McnAdhnX9ycDwtRSD03TdA7o=;
        b=m4i+TrOKSrvzPzeA3SOmCYyMCLYLK8hn+wSET5MC/ot/UDOwHCHpbOcAO80iOBR73z
         hOjBKzxoJpiG89cUNaJGgYwo+5x5g3mmIP8XmL/T0eVP38PoqF7f0q0jMt7aVb+uAsxQ
         ecy2ecY8NO5vlelUgkfKw4gqCa/nqMhXh5FlyxPl/kJdOuG4RI2YSLGKFxyczhst/NDI
         W/AG+HrSGCSFK46nkHiQ0uNu8tvIgaTgbomHxkrNHaRm4Znzoy+zggty+22G54a7FzUh
         zZAKcBsu8WtAojth8zF7ZleweNR8cmMTkmG9kQOv2OdM2Apo18zUGp1W4dw0pDxt94N8
         CQ5g==
X-Forwarded-Encrypted: i=1; AL+hErH6hMLzVYVqsXt9Vu+0ozTUXhc3YE1ldRofHwxTl3aNmLnCYZB+iSINptp/wGBTVENtD+h8RbM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQ5zwiEdz2A04E/s3pF3asDjVANet0LbFuJkZ4j/4fQ27ZV66A
	Y2iR2tuQU3K15OxEUn27c4XLK0mrTBtSqtGGaq4+IEUahIyZP1XCyt3Nbq/cNntj2ck=
X-Gm-Gg: AZFdTZeJZH7vDMvq2XnuiMCDiad20hyo2/+AC+1XLnTUG26rGbTHXPGoO6M2iT+V9Ya
	kTeJL9dpPyC+/92jBLjZUYPuZOAKOO7f5RWJdyD5PEZtaM9UMSq9Pggcp5eAmub2OtbucD+yDHU
	+yjZE0T2H3XFfR2kGhKCuTP9r7k+G6DEyc9XQ7eL4xBBzbPlOonOEfkqdIoADaSfGyEYK6U8FEB
	CZ8ejLbFdJifeqghcL7YwNGKzCeTEEVja0+eMZrNC8bjDgqhcRrLeDgQCGOaQwV1AGI+m1Q65Vd
	pNMnbEaqCh0xzkbQyiOgEHdA+dtUw2lfnrymYH6zeuiKSLa3TUXfi3zQv6RmDUtad9evRENgxbY
	E0S8nlgUe5QPZdIbU8I6Oifn8BehP5ZaeyoBkAUsCxHjSt0t8YmC8/iu8Q9Ewg/3n3JU1AmTbXm
	37VyrXV2aehCRYRG9cSknujObCRF8CyJB393mMYsqWHRnSKOD+Byt2hjUNFeO2pa9QB8xf4S9N/
	qLR73DKo5lKPF/EiJetYewO5LKlF1NbuPrZHuFKDiHdkPc68wWV/tvQaWw+r1ZlZ8FP6QzPqj+I
	/bEgvJaydnBtcCnyGeYLnVHw0PNk6OSa5XOV2hgKvED4ZnDbAkB2U811f5Y9895IIk01OzWP3IA
	xnh7jNhFKw+SG0SCNCUD0SLlPRRps3AOfxwR4GCU=
X-Received: by 2002:a17:907:86a4:b0:c52:5592:14c1 with SMTP id a640c23a62f3a-c566e61ef51mr255673566b.46.1797430636661;
        Wed, 16 Dec 2026 06:17:16 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed0da1sm85262166b.61.2026.12.16.06.17.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:17:16 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 16 Dec 2026 14:17:00 +0000
Subject: [PATCH v2 1/2] mfd: sec: Mark s2mpg1x METER_CTRL2 as volatile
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
Message-Id: <20261216-sec-acpm-fixes-v2-1-6f20d64def7a@linaro.org>
References: <20261216-sec-acpm-fixes-v2-0-6f20d64def7a@linaro.org>
In-Reply-To: <20261216-sec-acpm-fixes-v2-0-6f20d64def7a@linaro.org>
To: Lee Jones <lee@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org, 
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org, 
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
2.98.0.rc1.278.g4ba0cf19fe-goog

