Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798473444;
	b=cnjzy6oOrO6NNoe8ec8lexDdIg6mbhaf9GW/8WhEgCrcz14+iR+JSgiMKYKb6kBfpBsv
	 3jN21oeG5kOI7e6TMV0TuheggsbPYZjfxTShvjB56/+vkCsly5AO2E515oiQMSFJQOgNZ
	 XQPQWHB7Q3tUJz3TagCEU5UwLnrHyKZJ1qz1A716xk7SZLM32eJYH0zyZ9VN9RkVuOPB5
	 Act+0C+poGEK3S6tyrMdpmqwSWi6IAtflASClnTPb5EbWtUoIf0poIIJeJ5htyW/H9Ae9
	 jnIWgiXXR4v68OQbwKcB0eHjwl8RW5i565CBOAl7LeU+EuR6ST8izgVFIt6NMa3cEtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798473444;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=23ggiWtpzfozfcMCKgMI+HfQ/gjd6ubbdDH4FXznEEQ=;
	b=wJ5NoCTA+sJ3/YFkTXyZjV6md8ym114AGMXvPsBRbFTEMa+FzVAsESr8BACemwD84ixv
	 RTZ9hFX7t4TGJ5oNpcw7TeH7Z3X9N7r/Zdt0oOlu8IjSEo9IoprU3UXFEFKx88u4Zlghe
	 qUVx1buyO9p5HDQCD25Gu2WkqaAFDipU2j3vXBL+mpV29kOQAKycn/XZc7IkpMmyVooiD
	 wKzQxqcsJs3u19STR/hmqYwYN1HhAH9+vUKqXsCtYU1gLrrnuzw4GxpIAquA2EULI5SE/
	 z9ReJueHrltNteMiweaj8MbB3HqpRqS/3tA7hmdQt/DTe/61r4Cns5UiaegUabB2DxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z+nmOLx8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 841A8606A689;
	Mon, 28 Dec 2026 15:57:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z+nmOLx8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798473444;
	b=G+yvmErB6JdfYFlUMa2/74Q7DCNPSrrplOGw1NeCTFFSQdSwOBrKzCWcxgUdm56yN+gv
	 F6Sip3GzAfO6ZUyEs8+Da/DQ3BWYxi1d5tgfVLcFsw2GmO8PO+vv4Mh03FUhcX1r5GZD+
	 99oRHClF9YLqX9GZ5EGnuLGpe9Pxr1crEgDJrbvdAUkYCnG12Lqmeb1A1hW5xenzSzBxY
	 s5MUBTl9DLGwSam5sgZh/1EOos7Phh6yo5+0rQxvlk7/Cl51XPnJ9ZhW+lvs4H3Enk6E1
	 XT9f9JVd47On9PXpvTfeqLEdiKoDceP3h9Lvqd6k3a++bmUPIVqFu8GYQPewJCdF/PA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798473444;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=23ggiWtpzfozfcMCKgMI+HfQ/gjd6ubbdDH4FXznEEQ=;
	b=P+dhfbHi7tZzTh3hTZXhyEr7Nkapo+6hku9rNz3cowbqJICJfGRxOn8lmQ4pCVr5seSf
	 QxMPnOsxbAE19yppDXjP7/5sjVBs1ilxrAZYLwxZopVzfI8UIZ6DvC6+gmCQaDdwMLoK5
	 P7791JozfUEF+dKJCr5JOaXDQ4GxYQQBoP71jLUzDPsgpL2pho9GntcOwJ1L/RxPCP7Kr
	 xkDXw5aTEmh8znTtmPqUQHItM8mqqxKoJ6k1P9jKg67AFmIIi5i1PSAtHBwHsGFPVNBzn
	 GQ7VNe9XeGoclMQ8qLJr94T1ydFRzH0H2shCt4xXNFNLQUoRVfdm3CT7bhmqNrPzUVg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B6ABE1F000DB;
	Mon, 28 Dec 2026 15:57:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798473444;
	bh=23ggiWtpzfozfcMCKgMI+HfQ/gjd6ubbdDH4FXznEEQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Z+nmOLx8ydUE9XHVsNEnYxzEbOZwuItOZfHeqBjn1X8VbEW1agB6IBwGq/76QZxzg
	 JzKXdhOOJfJbPuToa+Tgkw+9C6Ftwa9wxFiUeUF95DxzBFrFk4V5fHmF0Iv4Mf2+A1
	 GWkyDPumw8FgYtBZ1IZzBr75wXogC/tBpbOFz6ID5MxSRoyuFJS3ZFYXNFxuyFtrpz
	 dbpywtF4LiXLNoRlBwVx/Z9504Ht5qrbKQBHnBPYT1i6ITfFVpbXI7CzqAlLfhdu7B
	 GwH4iZiHIeqRW+iHbKJqE5fq/8Rw4QOXsvED35PQco9m6gqFcS7dm1v0uuoj3qEiSI
	 7y4CiGRSoLX1Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 435C4583D6;
	Mon, 28 Dec 2026 15:57:23 +0000 (UTC)
From: Bin Kong via B4 Relay <devnull+0x200kb.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 23:57:12 +0800
Subject: [PATCH v4 2/2] soc: qcom: spm: Mask STS1 VLVL and propagate v1.1
 voltage errors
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
Message-Id: <20261228-lumia-07-qcom-spm-fixes-v4-2-e0e93a8aafae@gmail.com>
References: <20261228-lumia-07-qcom-spm-fixes-v4-0-e0e93a8aafae@gmail.com>
In-Reply-To: <20261228-lumia-07-qcom-spm-fixes-v4-0-e0e93a8aafae@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Abel Vesa <abelvesa@kernel.org>, stable@vger.kernel.org, 
 Bin Kong <0x200kb@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798473441; l=5506;
 i=0x200kb@gmail.com; s=lumia-b4; h=from:subject:message-id;
 bh=ln3tszBMt9g4YtWOT6jQeNeZuP2c3ac67yI2NxOWf+M=;
 b=erb62JsRt6MWHPjJ2D1lF7CKuMH+myNoVPEBYNVgaOBrv0x45Z9Insl0HXmkeVx/hD1rMmaCe
 WpHXhqYqhppDwgznIKzmwgArM3pn2Kcn+0H7IQiYQZXM3k6sy7oeZSq
X-Developer-Key: i=0x200kb@gmail.com; a=ed25519;
 pk=JxrXstI7t0Ch0PtgQy9T7B6frkqCxfLPD8H4RK9kxxU=
X-Endpoint-Received: by B4 Relay for 0x200kb@gmail.com/lumia-b4 with
 auth_id=1779
X-Original-From: Bin Kong <0x200kb@gmail.com>
Reply-To: 0x200kb@gmail.com
Content-Transfer-Encoding: 7bit

From: Bin Kong <0x200kb@gmail.com>

smp_set_vdd_v1_1() compares the entire SPM_REG_STS1 register against
vlevel instead of masking the SPM_VCTL_VLVL field (bits 7:0), which
causes false timeouts if any upper status bits are set. When a timeout
occurs, smp_set_vdd_v1_1() only logs a message and never reports the
error back to spm_set_voltage_sel() or spm_register_regulator(), leaving
drv->volt_sel updated to the failed selector.

Mask STS1 with SPM_VCTL_VLVL and defer writing SPM_REG_PMIC_DATA_0/1
until polling completes. On timeout, record -ETIMEDOUT in
drv->voltage_error and, if STS1 reports a valid selector, sync
drv->volt_sel, SPM_REG_PMIC_DATA_0/1, and enabled AVS limits to that
selector. Otherwise preserve the previous PMIC data and AVS limits
and restore drv->volt_sel to its previous value.

Propagate voltage errors via a shared spm_set_voltage() helper, and
ignore -ENXIO in spm_register_regulator() when the target CPU is offline
at boot (e.g. maxcpus=1) so the SAW2 device still registers.

Fixes: 6496dba142f4 ("soc: qcom: spm: add support for voltage regulator")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Kong <0x200kb@gmail.com>
---
 drivers/soc/qcom/spm.c | 64 +++++++++++++++++++++++++++++++++++++++-----------
 1 file changed, 50 insertions(+), 14 deletions(-)

diff --git a/drivers/soc/qcom/spm.c b/drivers/soc/qcom/spm.c
index 8247ccc33..770b4437a 100644
--- a/drivers/soc/qcom/spm.c
+++ b/drivers/soc/qcom/spm.c
@@ -84,6 +84,7 @@ struct spm_driver_data {
 	const struct spm_reg_data *reg_data;
 	struct device *dev;
 	unsigned int volt_sel;
+	int voltage_error;
 	int reg_cpu;
 };
 
@@ -302,14 +303,34 @@ void spm_set_low_power_mode(struct spm_driver_data *drv,
 	spm_register_write_sync(drv, SPM_REG_SPM_CTL, ctl_val);
 }
 
-static int spm_set_voltage_sel(struct regulator_dev *rdev, unsigned int selector)
+static int spm_set_voltage(struct spm_driver_data *drv, unsigned int selector)
 {
-	struct spm_driver_data *drv = rdev_get_drvdata(rdev);
+	unsigned int previous = drv->volt_sel;
+	int ret;
 
 	drv->volt_sel = selector;
+	drv->voltage_error = 0;
 
 	/* Always do the SAW register writes on the corresponding CPU */
-	return smp_call_function_single(drv->reg_cpu, drv->reg_data->set_vdd, drv, true);
+	ret = smp_call_function_single(drv->reg_cpu, drv->reg_data->set_vdd,
+				       drv, true);
+	if (ret) {
+		drv->volt_sel = previous;
+		return ret;
+	}
+
+	if (drv->voltage_error) {
+		if (drv->volt_sel == selector)
+			drv->volt_sel = previous;
+		return drv->voltage_error;
+	}
+
+	return 0;
+}
+
+static int spm_set_voltage_sel(struct regulator_dev *rdev, unsigned int selector)
+{
+	return spm_set_voltage(rdev_get_drvdata(rdev), selector);
 }
 
 static int spm_get_voltage_sel(struct regulator_dev *rdev)
@@ -353,22 +374,31 @@ static void smp_set_vdd_v1_1(void *data)
 	spm_register_write(drv, SPM_REG_RST, 1);
 
 	vctl = FIELD_SET(vctl, SPM_VCTL_VLVL, vlevel);
-	data0 = FIELD_SET(data0, SPM_PMIC_DATA_0_VLVL, vlevel);
-	data1 = FIELD_SET(data1, SPM_PMIC_DATA_1_MIN_VSEL, volt_sel);
-	data1 = FIELD_SET(data1, SPM_PMIC_DATA_1_MAX_VSEL, volt_sel);
-
 	spm_register_write(drv, SPM_REG_VCTL, vctl);
-	spm_register_write(drv, SPM_REG_PMIC_DATA_0, data0);
-	spm_register_write(drv, SPM_REG_PMIC_DATA_1, data1);
 
 	if (read_poll_timeout_atomic(spm_register_read,
-				     sts, sts == vlevel,
+				     sts, (sts & SPM_VCTL_VLVL) == vlevel,
 				     1, 200, false,
 				     drv, SPM_REG_STS1)) {
+		drv->voltage_error = -ETIMEDOUT;
 		dev_err_ratelimited(drv->dev, "timeout setting the voltage (%x %x)!\n", sts, vlevel);
-		goto enable_avs;
+
+		/* Keep the previous settings if the reported level is invalid. */
+		vlevel = sts & SPM_VCTL_VLVL;
+		volt_sel = vlevel & 0x7f;
+		if (!(vlevel & 0x80) || volt_sel > drv->reg_data->range->max_sel)
+			goto enable_avs;
+
+		drv->volt_sel = volt_sel;
 	}
 
+	/* Use the same selector for the cache, sleep sequence and AVS. */
+	data0 = FIELD_SET(data0, SPM_PMIC_DATA_0_VLVL, vlevel);
+	data1 = FIELD_SET(data1, SPM_PMIC_DATA_1_MIN_VSEL, volt_sel);
+	data1 = FIELD_SET(data1, SPM_PMIC_DATA_1_MAX_VSEL, volt_sel);
+	spm_register_write(drv, SPM_REG_PMIC_DATA_0, data0);
+	spm_register_write(drv, SPM_REG_PMIC_DATA_1, data1);
+
 	if (avs_enabled) {
 		unsigned int max_avs = volt_sel;
 		unsigned int min_avs = max(max_avs, 4U) - 4;
@@ -419,6 +449,7 @@ static int spm_register_regulator(struct device *dev, struct spm_driver_data *dr
 	};
 	struct regulator_desc *rdesc;
 	struct regulator_dev *rdev;
+	unsigned int init_sel;
 	int ret;
 	bool found;
 
@@ -453,15 +484,20 @@ static int spm_register_regulator(struct device *dev, struct spm_driver_data *dr
 	 */
 	ret = linear_range_get_selector_high(drv->reg_data->range,
 					     drv->reg_data->init_uV,
-					     &drv->volt_sel,
+					     &init_sel,
 					     &found);
 	if (ret) {
 		dev_err(dev, "Initial uV value out of bounds\n");
 		return ret;
 	}
 
-	/* Always do the SAW register writes on the corresponding CPU */
-	smp_call_function_single(drv->reg_cpu, drv->reg_data->set_vdd, drv, true);
+	ret = spm_set_voltage(drv, init_sel);
+	if (ret == -ENXIO) {
+		/* Target CPU is currently offline; keep init_sel cached. */
+		drv->volt_sel = init_sel;
+	} else if (ret) {
+		return dev_err_probe(dev, ret, "failed to initialize SAW voltage\n");
+	}
 
 	rdev = devm_regulator_register(dev, rdesc, &config);
 	if (IS_ERR(rdev)) {

-- 
2.52.1


