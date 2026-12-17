Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504960;
	b=Uwzpj3xquV7t6JEK5ChuNaiLy2ZCXbCd8/66pU8DodJrv5C7IdoYs+1wY3Y2QINHpljH
	 eRlqFJmoVcOHNmfXl4x8z2FRkDglguCcC2uhQUkqurZHkNRpA1LqJeUpg7l6XamikUHN5
	 5ImTwsmtdj/wW8MhEU1ig3GCBOF8MJyXdxQGQfFlqiqhQyz8K5cUtwbIRSrSGHmtozHix
	 wkPLlSBqTy2pf7UdMgrQ89UhKVr4ecQZk4FvNnhSSVKsiSK9adMlyn+MhDlD/YFaXpGLM
	 xGs6aETKb5WDQBS2YhvfzvW32kYSw0g74P/LmQTxBEgMDfsX26vdsMdyyUKgAv03Qcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kkWnq4oOK+NMsF/YgSJFxr0woEd6ycmzc/ehHguD+NE=;
	b=rTFvsmwieS8Npb3GK68JnIYERVdaZtH7aLkoRo2sw7O0BMx9l8+kxvdr3yxNg/zcDVDN
	 wbFl5EOdpms8CpFtprwTpJPnIbEYkxCukiBcuTg2kvdcGZPqTUqQKovcVKabyXi6gAwEn
	 4D8JuPW/uwyAuP5KuFnZRwAdAoF/jODL034egPxKhxeIdLzbKnH4IzZTxo+qkvzmsgj2U
	 j3ZtsR1A5soYATPDtVSFfI+SRj/jyDyUYRSjDeLP+l3gMJjwnZInrrI3333dAfmQEqFXe
	 X+JjiaPrP8MYg82lG0OhEcQJgiS803SRg9/cETMnlG3oFBTjmiRG3s1g1Vt9rqTIQAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ATZfr+FQ;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02D72606A684
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 10:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02D72606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ATZfr+FQ
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so643985a12.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 02:55:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797504958; x=1798109758; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kkWnq4oOK+NMsF/YgSJFxr0woEd6ycmzc/ehHguD+NE=;
        b=ATZfr+FQ9KUDyppTghf7PWoXV4LUxwfWh639OtdkIuW/Kc5Os7blCEy3kX+nuUTS/m
         4y6YHcnQVA9VVP8q5kLiCn18g8At+4zH59lxy4M/ieJFPi6lfOm22U1JoCz8c66BKhkx
         3abP6RU/oSDry5te/6yAp50sT1Q7RtePh3IvDe714eNzPDYSTs11p3Glv4ExS7MOI4fu
         YHu+1Sb/Oo6JUydSfrED1WX07g2U5eMHuTtt/S8UHuWmWVIEG4r9tjRmK21MQWOBf5mL
         oM6T6h8ohfj6nVX1nljcYnK7feCLGs+bUaTJYJgFkMi0p5bHSrDFx1jR3V9wJNfQKs39
         hxGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504958; x=1798109758;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kkWnq4oOK+NMsF/YgSJFxr0woEd6ycmzc/ehHguD+NE=;
        b=UovoAP/TugBae4co+tu0oE9UdxcQCYJaekZaL/IxMV/3fnErntv+OjsLaq4B0+2sDA
         HZ60czL00iz6c4cex4t9J59Fdm67rCBKW8jkc4otrYpnXYWpunc0atKFIQkjrBXZIOb4
         qJjQsbwM3zUSU2YXEAi5GRTtnnlupSnZv+Y2eKLNlAKzUtsZ5q+QW5OiuRObKAakGcJw
         ltnbzOmxCyXMZxqkREWreFpzy9jtddtj1dxe5izAkfqhrLkdquivl7AIaFzNlXo5dgXE
         sgGb8A+AZr4bedyAuLl+XFCvwLNg6Y9hcMF1e7VMDp4S5GcWZg7S4AQ/XoKYqZhqbbft
         +PaA==
X-Forwarded-Encrypted: i=1; AL+hErFMImBuDSerp7rJPC4lmYifoTlb6lf8HnrRnfxZKnZnqayjMfSM2hsULDDJ2KhQDLT35zxqfck=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnbCOXYltYuEleX+8JbF26/J+H35ywPUft5OFeSOyEexEve7mc
	7hGavsHS3fRcRo6MWkSwSRr3Jed2ryWKGV9oIzKtOD7wScHgjYLmc+QUyCUIEEoPsTs=
X-Gm-Gg: AZFdTZcqoq/LJozgN/nr9uOvLbqR+8JFCLkFJTtp1zJfY66lGb9rw+8C0oTDFaWHitq
	/gddBOSeR/+qstXWUdWeltv2kS5zbpkeUmzBlLKcBJkYUZQvEesxzigmjltCEuOEMkGxiH9ED08
	85tBww0n63lM9LiAm7s+kvDQ/cXk4ux28PGPsPHUQT/4fIWxTEn+RJgqoXXfSDjM1MFrxkgjDtZ
	QMFOupeUGmcufApFMr8c2ssRZXUFR9D6SqPnj+Vp+xNgwGRMF8wQnwxNLignc1NVaGfCGWhQJqf
	3j4MowGArAzqnqly3BUedHqF/gaUQhSuy6/zhDiO+EpA5I7kjW874Zmg9sauztxm7eskV/wxScm
	i6VM2PsY375UvtOvo9xk56po0UlFm/me/5JsEGroeRaq1SyAKEWDh0YoeMVZcttRKip5d/FOYxk
	K0oef1NW9feh0dFMZu3ZaAsIbhAn2L6HkM2mwicHaX7N1rhnmPMM/qn1mEsxO0zKjjO0mi8uDRz
	jTWOxIggCmVMpNCVBXedgvDrqCeB1lY5zb5DHvV5EZ9DBJVLSezet/Oo3H0axdxtKMT8PBJroRV
	boQf3/vd1/trwKqKRwVkyoiVs6cBMCfRPR30wjPdNxZhNAFgizx+6A4d1csLgmkbK/FsmJ8fUrB
	tptbr2kPQqMdCNRy5Z+z2oJqmAo0JD7sru5seA6w=
X-Received: by 2002:a05:6402:3717:b0:6b7:8591:4824 with SMTP id 4fb4d7f45d1cf-6cb35a51eaemr809451a12.37.1797504958349;
        Thu, 17 Dec 2026 02:55:58 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb28ec5868sm559422a12.11.2026.12.17.02.55.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:55:58 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 10:55:48 +0000
Subject: [PATCH v3 2/2] mfd: sec: Use REGCACHE_FLAT_S for s2mpg1x regmaps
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
Message-Id: <20261217-sec-acpm-fixes-v3-2-4eb28709fbfa@linaro.org>
References: <20261217-sec-acpm-fixes-v3-0-4eb28709fbfa@linaro.org>
In-Reply-To: <20261217-sec-acpm-fixes-v3-0-4eb28709fbfa@linaro.org>
To: Lee Jones <lee@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org, 
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

All S2MPG10 and S2MPG11 regmaps in sec-acpm use REGCACHE_FLAT with
.num_reg_defaults_raw. This causes two problems:

  * REGCACHE_FLAT does not implement .drop, so when an ACPM write to a
    non-volatile register fails, regmap cannot invalidate the cached
    entry and subsequent reads return the failed write's value instead
    of hardware state.
  * The common and meter regmaps on both PMICs, as well as the S2MPG11
    PMIC regmap, have unreadable register gaps left invalid in the cache
    bitmap by regcache_hw_init(). When debugfs inspects those gaps,
    regcache_flat_read() warns about a zero-initialized flat cache and
    returns 0.

Switch all seven s2mpg1x regmap configs to REGCACHE_FLAT_S so failed
writes drop their cache entry and unpopulated entries return -ENOENT.
Also drop .num_reg_defaults_raw so cacheable registers are populated
from hardware on demand instead of triggering eager probe-time ACPM
reads.

Fixes: 5338709089b7 ("mfd: sec: Add support for S2MPG10 PMIC")
Fixes: 3a17ba6557e2 ("mfd: sec: Add support for S2MPG11 PMIC via ACPM")
Cc: stable@vger.kernel.org # v6.19+
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/mfd/sec-acpm.c | 21 +++++++--------------
 1 file changed, 7 insertions(+), 14 deletions(-)

diff --git a/drivers/mfd/sec-acpm.c b/drivers/mfd/sec-acpm.c
index b62372235a88..dbf0fa7bd2df 100644
--- a/drivers/mfd/sec-acpm.c
+++ b/drivers/mfd/sec-acpm.c
@@ -89,8 +89,7 @@ static const struct regmap_config s2mpg10_regmap_config_common = {
 	.rd_table = &s2mpg10_common_rd_table,
 	.volatile_table = &s2mpg10_common_volatile_table,
 	.precious_table = &s2mpg10_common_precious_table,
-	.num_reg_defaults_raw = S2MPG10_COMMON_SPD_DEBUG4 + 1,
-	.cache_type = REGCACHE_FLAT,
+	.cache_type = REGCACHE_FLAT_S,
 };
 
 static const struct regmap_range s2mpg10_pmic_registers[] = {
@@ -142,8 +141,7 @@ static const struct regmap_config s2mpg10_regmap_config_pmic = {
 	.rd_table = &s2mpg10_pmic_rd_table,
 	.volatile_table = &s2mpg10_pmic_volatile_table,
 	.precious_table = &s2mpg10_pmic_precious_table,
-	.num_reg_defaults_raw = S2MPG10_PMIC_LDO_SENSE4 + 1,
-	.cache_type = REGCACHE_FLAT,
+	.cache_type = REGCACHE_FLAT_S,
 };
 
 static const struct regmap_range s2mpg10_rtc_registers[] = {
@@ -172,8 +170,7 @@ static const struct regmap_config s2mpg10_regmap_config_rtc = {
 	.max_register = S2MPG10_RTC_OSC_CTRL,
 	.rd_table = &s2mpg10_rtc_rd_table,
 	.volatile_table = &s2mpg10_rtc_volatile_table,
-	.num_reg_defaults_raw = S2MPG10_RTC_OSC_CTRL + 1,
-	.cache_type = REGCACHE_FLAT,
+	.cache_type = REGCACHE_FLAT_S,
 };
 
 static const struct regmap_range s2mpg10_meter_registers[] = {
@@ -217,8 +214,7 @@ static const struct regmap_config s2mpg10_regmap_config_meter = {
 	.wr_table = &s2mpg10_meter_wr_table,
 	.rd_table = &s2mpg10_meter_rd_table,
 	.volatile_table = &s2mpg10_meter_volatile_table,
-	.num_reg_defaults_raw = S2MPG10_METER_BUCK_METER_TRIM3 + 1,
-	.cache_type = REGCACHE_FLAT,
+	.cache_type = REGCACHE_FLAT_S,
 };
 
 static const struct regmap_range s2mpg11_common_registers[] = {
@@ -273,8 +269,7 @@ static const struct regmap_config s2mpg11_regmap_config_common = {
 	.rd_table = &s2mpg11_common_rd_table,
 	.volatile_table = &s2mpg11_common_volatile_table,
 	.precious_table = &s2mpg11_common_precious_table,
-	.num_reg_defaults_raw = S2MPG11_COMMON_SPD_DEBUG4 + 1,
-	.cache_type = REGCACHE_FLAT,
+	.cache_type = REGCACHE_FLAT_S,
 };
 
 static const struct regmap_range s2mpg11_pmic_registers[] = {
@@ -327,8 +322,7 @@ static const struct regmap_config s2mpg11_regmap_config_pmic = {
 	.rd_table = &s2mpg11_pmic_rd_table,
 	.volatile_table = &s2mpg11_pmic_volatile_table,
 	.precious_table = &s2mpg11_pmic_precious_table,
-	.num_reg_defaults_raw = S2MPG11_PMIC_LDO_SENSE2 + 1,
-	.cache_type = REGCACHE_FLAT,
+	.cache_type = REGCACHE_FLAT_S,
 };
 
 static const struct regmap_range s2mpg11_meter_registers[] = {
@@ -371,8 +365,7 @@ static const struct regmap_config s2mpg11_regmap_config_meter = {
 	.wr_table = &s2mpg11_meter_wr_table,
 	.rd_table = &s2mpg11_meter_rd_table,
 	.volatile_table = &s2mpg11_meter_volatile_table,
-	.num_reg_defaults_raw = S2MPG11_METER_LPF_DATA_NTC7_2 + 1,
-	.cache_type = REGCACHE_FLAT,
+	.cache_type = REGCACHE_FLAT_S,
 };
 
 struct sec_pmic_acpm_shared_bus_context {

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

