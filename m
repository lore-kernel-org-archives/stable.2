Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704341;
	b=HzrfiyGcDDSLNsR+PGFgqp8rzoNHFpvS9LiCYZOuGCB2o/mn8AdWzTdT+gFNiPJotTF3
	 EVYhDSYB2jO5aqw7F+w58iiZvWrVsWHg3WaIWM3mEiIdqYw5UGnKPR6f2Nwuyv67dENca
	 jykMPkCbaLRdEonGfWVI8oXgNampPyJu8etBecjjIDDh5KfLn9HcmbsUSeVJ26U6yG0VU
	 25+LjKsdNI99ot5byJ62obtn6k6F6bxM3ZjRe3/zP6auIWGIrAqpPU3LiKdCCu9zc6Tt8
	 TQhvuYQne4Asu9VL+T+0WQTCCmYFZbpWihPT30DW2HdL/cySfyYDSEOSjDIM5tbr5pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704341;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kmqB3/e+iyR2vkZsTNhVZ5oMHCvqWa5iiWklQY4bF6k=;
	b=zkTrZ/IbPQGECj1tgFzsDnBDY5xl95Rq5LFAq1KvNLSlKFZZszKuqVzg/HiJhIGVffUK
	 bmrlK/ie5YkOY/nLF1/hIBxZQfJbXRiNu3fB7EW5JR3ACuqsIcIm2rYmzUwfPu1EgJC+E
	 ZYWOuAwHSsTz9EaBQI6L0ZPtsnuNi8TY9IrtAQx6cDypR2PY62l2AFxZ0lmu5c0o5UGJQ
	 4AdJyMv6FNooLmM30dzgN56fqwgLWBBQDXoeXJgxbLERl2NwpLXpOMNX0T8b51LQMR8Nm
	 o/eHTzu8yJEXP0z1qEYwlvGIXS8i08zzCSdYS63/X5R5az+9MmpE9dhjxGbpAG7SONg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sb0tsiCS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KaD686g1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A071606A683
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 08:05:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A071606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sb0tsiCS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KaD686g1
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV5uIvp2264537
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 08:05:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=kmqB3/e+iyR
	2vkZsTNhVZ5oMHCvqWa5iiWklQY4bF6k=; b=Sb0tsiCSBemK96hM2PBns0mWvwk
	eF0QBNw1U7bT7QAgzulNLJU/lNwG2XNprwnlcA3K0KOOIexbRcT+9BTayrAC5+Rx
	iQrib9u3Ta/rxl3s7Pyc7AfOIJ05x5ytmRUgUbf/Q5rXqPocHEy9cHDIiDmo8HO2
	A+a+r84ArifuLaKceV6sB3+5GRFiBsxX6+Q13B2bwk1dw85q9Fw4SLhH3S+kSRPm
	KGBVMXuZhA3mQqHw0K9hRsEnH+LyIYAuRMSP9s9vnwRFLD4iYNgVrNvX1tgiOK/5
	ZpHeUvM1Gh9a6nLAGtMTZRx01sr6voWRlv9Kk7bObJlZmbPfVZ475pUwDjw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m6t8s5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 08:05:40 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f24493769eso4038637b3a.2
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 00:05:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798704340; x=1799309140; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kmqB3/e+iyR2vkZsTNhVZ5oMHCvqWa5iiWklQY4bF6k=;
        b=KaD686g1RqvxReLbsOnETYCKi/FBNvUhhhH5Mv+I3kJKjrv7Rmk4iR/ptoDeKFOoE1
         wFS/5ufAjbPQrDkyE+Is703Y3RMvvpAtrIwdRFGbGZposBHpSi+paG1JH4cEDBvX/kap
         Ma/v0csfMWbhOvZ5Rhkd1tgdMtZUQBCkS55Vg/emYYUMzEj4AaybesBrC/M26YDDm8GJ
         25FTe7sS8yAECxSlm49IsZyZ6s9ex3ty4ubxQ9Nd+d6KHwfWiU6+jpjnY7nmuo3sSWCD
         ACGzNfkGSKsk1eal4ETpEHwDZ4J0UVcUGt0EgSGPUMyRmkf7u12PAnbQ2QAb8KXFyFMt
         KeXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704340; x=1799309140;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kmqB3/e+iyR2vkZsTNhVZ5oMHCvqWa5iiWklQY4bF6k=;
        b=PGRaeDFjoxaV+SLvxnk7gM+k0WpVET7waN3nLG000Miqe1tNHcvim29MOMoj/p5fqF
         LAYN4XsxjnCz6+NkGtUrC4liP1ac6MuG/jn5MZ3utlVwGmdOBhOxYoOwjpR0uNmz6Zpj
         T+ZOCo4B3sUHCTLr01UJESWVyIwYXcSmqfwIdLnX/JEr9+CSplUFkKmpalyka/WLyhbJ
         9BoYK8dODm+sifJUrEv/htNRWxjwSx4Tdwm0rBqSx7TZ3YxgpzMekmOUjNgzJs5QMK80
         ob94G1bZGwlsZ20ItpBVwtuZoYDjoiDy/8JrFNjXDM+IJhGlGb3Lk2gm3hGyGlx5A3SG
         tFlA==
X-Forwarded-Encrypted: i=1; AL+hErGEsgdWKfzeE8459lMLw7njVP73dqbVFavgOr2wNaCfVti5HRPJwRekZ/jQFqwuEWK82+JgzjQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbDBDxip6YDhc/py+SA44+LPFr6TfXv92K6U9o/GdHgtC9OwhM
	40OSSHrW2y3W7eixFDtRDNxonKeKYaOgBQ7TtFuC2axzOGzgak+xIsWLURWGhseA8AJNk47arDO
	K10eDqwcXmMLp89Ku8h7J+3onTPJ6zg9a9jx02koUVYjCr+gCYR0aHTAvv3w=
X-Gm-Gg: AZFdTZeVKeqn8MVGnJJIU8Yk6BZHqwLUsuGVPxY82xQg3g5NbNszfV2Rxa7txydjQh9
	NLvvejSx1/UWEscxfHnBJNRiAd4nF9514yTCTdaRVFp8LKy2dDcn0BsCWrOn5cZF7wn9JWPnrdn
	R4HqvGm0qmQ+Zc/SNusr2ZwNs6y4K/aK1niwzycMqsi3eArNOlx1rA+ZBDQKICCKHZFeefTh9y6
	QWdxDDFhChxN5JuP5bVHQUYbrPtgwDb5EexGnm3xRX0OG7wg9hJiDEnyRQLC43BewuCE/6jripO
	UnX4UIKxhUw5A+ubhIPEX7uUg7VtwN2Ev98nzSrFb4P11MzZLyI9M9shAYEFjgmZz9SShJ6aTu9
	P1Dk4hapVAiLbCSvUs7lOt7No+lWGzNli1g6cxD2FsHfnpq8bux82SSVbHPZRie2fpa7yvUyYut
	DN8InGk3dd32zdy12b0AM=
X-Received: by 2002:a05:6a00:3387:b0:8e0:467b:9b28 with SMTP id d2e1a72fcca58-8f274d739f7mr21452201b3a.29.1798704339522;
        Thu, 31 Dec 2026 00:05:39 -0800 (PST)
X-Received: by 2002:a05:6a00:3387:b0:8e0:467b:9b28 with SMTP id d2e1a72fcca58-8f274d739f7mr21452177b3a.29.1798704338954;
        Thu, 31 Dec 2026 00:05:38 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm26437748b3a.4.2026.12.31.00.05.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:05:38 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>, stable@vger.kernel.org
Subject: [PATCH v3 1/3] pinctrl: qcom: lpass-lpi: Keep the LPASS votes while pins are in use
Date: Thu, 31 Dec 2026 16:05:18 +0800
Message-ID: <20261231080520.2256719-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231080520.2256719-1-shengchao.guo@oss.qualcomm.com>
References: <20261231080520.2256719-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: sdtqjYYQ0BiKslzLN9bMBf-9nb3qtIb4
X-Authority-Analysis: v=2.4 cv=G/uJgNk5 c=1 sm=1 tr=0 ts=6b360cd4 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=zreCsX0ivM1qgspWaB0A:9 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzMiBTYWx0ZWRfX2B1k3RW0A751
 3UlmlEPQVzjWJ/o5QmXJV40kgWTqwz/GuJd3tNLAjgI4g2KMGLoyEX3MGOQtRv1MGz8t36Nhe0V
 KhYmU194iwHvW2vHoC8uDCYlddL7KOE=
X-Proofpoint-GUID: sdtqjYYQ0BiKslzLN9bMBf-9nb3qtIb4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzMiBTYWx0ZWRfX+Ae5bhqD/eET
 ++u+ElsAdnj2+W91POaiYGYnONAIblukdwi1vbrndTP/DZGjxNpY753BpW5joX8/lAlXaNuDbRs
 wDssrnlO17HZfPiM+GXyrGTc1n6nk5UWX+ji54BEFzUAolFyZTG+vC+ALKqO+WjhM6CnH07B7d/
 VvUsiffWJhREIYoxUqovmAT07ylNkwWtjHZVZcDfZjfgXi3JC8O9pPp2CTxdj/fyyZgRKLghvQi
 iMmfOTjIvzEZQLerzGcx/1tqe8FLGxe0nzHJMf0Sb14p8S3DzPkU1BvspytK2MsN1yUCi/YSCU5
 6+jAUmTQpTHDnh2ldFoVJoH5ctyw55Sh/O8e+R9l6M4umYB5UcReeFiriv1df8HX+HcGgoK8sfq
 kuK9EvkAjGPACIv/pkMXAcpP20riw3iNr2vm5uf3cVW3P0z5DNganMNEhiM2vmCo4RhlztxOG0x
 bgmI2r1gRaIHHMMzBgA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 adultscore=0 impostorscore=0 malwarescore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310032

Since commit b719ede389d8 ("pinctrl: qcom: lpass-lpi: Switch to PM clock
framework for runtime PM"), the pin controller drops its LPASS clock
votes whenever it is runtime idle. Its consumers being idle doesn't mean
that its pins aren't needed: an idle SoundWire controller stops its bus
clock, but expects the peripherals on the bus to keep their state.

On the Lenovo Yoga Slim 7x, the SD_N lines and the SoundWire clock and
data lines of the four WSA884x amplifiers are LPI pins. Once the pin
controller has runtime suspended, the amplifiers are found reset at the
next clock stop exit, with their device numbers lost. Enumerating them
again doesn't always succeed, and when it fails, the speakers stay
silent until the next reboot. Keeping the pin controller runtime active
avoids this.

Hold a runtime PM reference from when a pin is first muxed or configured
until the driver is removed, so that a board using LPI pins keeps the
votes as it did before that commit, while one that doesn't use them
can still drop them. Drop the reference from a devres action that runs
once the pin controller and GPIO chip are unregistered, so that it is
also dropped when probing fails after a GPIO hog was configured.

System sleep still releases the votes, as commit 55d571be69fa
("pinctrl: qcom: lpass-lpi: Force runtime suspend on system sleep")
forces the pin controller to suspend then. Without it, the reference
would keep the votes held in system sleep as well.

Fixes: b719ede389d8 ("pinctrl: qcom: lpass-lpi: Switch to PM clock framework for runtime PM")
Cc: stable@vger.kernel.org # 7.2.x: d4a6257af491: pinctrl: qcom: lpass-lpi: Move dev_pm_ops to the common driver
Cc: stable@vger.kernel.org # 7.2.x: 55d571be69fa: pinctrl: qcom: lpass-lpi: Force runtime suspend on system sleep
Cc: stable@vger.kernel.org # 7.2.x
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c | 37 ++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
index d855fa3bb3a6..e68c37913616 100644
--- a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
+++ b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
@@ -40,6 +40,8 @@ struct lpi_pinctrl {
 	DECLARE_BITMAP(ever_gpio, MAX_NR_GPIO);
 	/* Pins in gpio-reserved-ranges, possibly protected by the firmware */
 	DECLARE_BITMAP(reserved, MAX_NR_GPIO);
+	/* A pin was configured, see lpi_pinctrl_hold() */
+	bool pins_in_use;
 	const struct lpi_pinctrl_variant_data *data;
 };
 
@@ -121,6 +123,30 @@ static int lpi_gpio_get_function_groups(struct pinctrl_dev *pctldev,
 	return 0;
 }
 
+/*
+ * The pins need the LPASS clock votes even while all the consumers are idle:
+ * an idle SoundWire controller stops its bus clock, but expects the
+ * peripherals on the bus to keep their state. Keep the votes once a pin has
+ * been configured, by holding a runtime PM reference. Called with the
+ * device runtime active.
+ */
+static void lpi_pinctrl_hold(struct lpi_pinctrl *pctrl)
+{
+	if (pctrl->pins_in_use)
+		return;
+
+	pm_runtime_get_noresume(pctrl->dev);
+	pctrl->pins_in_use = true;
+}
+
+static void lpi_pinctrl_release(void *data)
+{
+	struct lpi_pinctrl *pctrl = data;
+
+	if (pctrl->pins_in_use)
+		pm_runtime_put_noidle(pctrl->dev);
+}
+
 static int lpi_gpio_set_mux(struct pinctrl_dev *pctldev, unsigned int function,
 			    unsigned int group)
 {
@@ -169,6 +195,7 @@ static int lpi_gpio_set_mux(struct pinctrl_dev *pctldev, unsigned int function,
 
 	u32p_replace_bits(&val, i, LPI_GPIO_FUNCTION_MASK);
 	lpi_gpio_write_reg(pctrl, pin, LPI_GPIO_CFG_REG, val);
+	lpi_pinctrl_hold(pctrl);
 
 	pm_runtime_put_autosuspend(pctrl->dev);
 
@@ -356,6 +383,7 @@ static int lpi_config_set(struct pinctrl_dev *pctldev, unsigned int group,
 	u32p_replace_bits(&val, output_enabled, LPI_GPIO_OE_MASK);
 
 	lpi_gpio_write_reg(pctrl, group, LPI_GPIO_CFG_REG, val);
+	lpi_pinctrl_hold(pctrl);
 
 	pm_runtime_put_autosuspend(pctrl->dev);
 
@@ -625,6 +653,15 @@ int lpi_pinctrl_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	/*
+	 * Registered before the pin controller and GPIO chip, so that it runs
+	 * once nothing can configure a pin and take the reference anymore,
+	 * also when probing fails after a GPIO hog was configured.
+	 */
+	ret = devm_add_action_or_reset(dev, lpi_pinctrl_release, pctrl);
+	if (ret)
+		return ret;
+
 	pctrl->desc.pctlops = &lpi_gpio_pinctrl_ops;
 	pctrl->desc.pmxops = &lpi_gpio_pinmux_ops;
 	pctrl->desc.confops = &lpi_gpio_pinconf_ops;
-- 
2.47.3

