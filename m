Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704346;
	b=3m1qIDdvtmOHDsbKe057pIbIMWbPBupMuwT/2Qi2S3SMPcTsYvlQPj7iLriPu+e0MZgq
	 bXGoHFb0U8Mi3LHL3/0b2d4HyfPGkUrI3YuI9hXPjPC8efti/m5LVMY5hOqu5kmJFQ1t9
	 tStiuczNmt3zUOzIs4l0SDZeb09Uaj7qnt2GopXWRQLWGWclsvNhFu9+yKs3kH80+uogE
	 cgaB8t1faKNQ4z9kFwBAS8x0lKyBVbWZU8qDPvgbHAtxoV5R416MgrBawgYmtPQrWNZIs
	 o2LlyCO+C62gyxWgoICQmYZ1Y6KI3x51951w8ET6adaOf4EJ4wFOYJxfZZzcAA5yJ3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704346;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kBhY4zCjHF9JEMnFG5SLCbuBN6dCQzahBXflWTgmrAY=;
	b=0+jl+e8m5XB3f5SNk4l7CGRhEGkeMlzFxj7wEgOmGjb7AavphFSOQ4L+tyKBu972yUTW
	 tojJ+y0mShjdI+NV8kTa7Cp4duGttR0vN7pKTtKoeJAQSwsn9QkFjwsEjcKJ9O00cvT0D
	 WdMjUC7JddC3IznH5xDx7JFjPn4c/AiPtb1zhCVWoWSB1mFBYI14n4t7GUhrZSgnNMUsy
	 CDcQ+7hgQYu9ZD4P32dWZx+i1XVhOixV0j1mRtyX1DBqFbkffl2MTF6R10GG+FiEH/J9G
	 8VgTa+CzOaWBcF6FZhcAVMheH/W8HzU+28UVTVvQPqnt+FtrestBdUz1Kc9jIWZooFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RptnWPUP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TurjG8eH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFB84606A684
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 08:05:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFB84606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RptnWPUP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TurjG8eH
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV5tnxI3361348
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 08:05:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=kBhY4zCjHF9
	JEMnFG5SLCbuBN6dCQzahBXflWTgmrAY=; b=RptnWPUPnEddwOsoG3uZGJ/RMSS
	N2aM25zghRX4k/sge1KgqCPTsvBa4U0SN2iXSa8pS/rmIcMZM/cAOXxbN3E8Zyln
	z6gzgidUi06fQYYpxRU+6BAnIqJUu8zqVgEpUTmBz35+2SoGFry7/M6NYvhcsUNP
	fR0g+VVP6pS2KXxRJbKIMuKrc/58SghBJxbP5Hplk3lCS6ZYxV2iI86OWLVxFNp6
	54HI/k7eDk2Ec9voRtZobQBnjoNq3Tfl7usy+WfVyeeUnbBvRIfQx8xO9lTBF80d
	QSnKkVohXTFGAIjMjnJ3mI8bztTDpRvlcuTQEQCWQjWYiBvSDPxSuj+7ggQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwdu40q70-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 08:05:44 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8f2299aeab4so3880174b3a.2
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 00:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798704344; x=1799309144; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kBhY4zCjHF9JEMnFG5SLCbuBN6dCQzahBXflWTgmrAY=;
        b=TurjG8eH7Suolj2NTF+j4RYfvPYaho06pghaBTbQuQzgxkvqPpR+VA7phISTexu68S
         PpmLu6AyXwjOAW/QFvuGRIbdSNREO+XAi4IVGpw10J5e6vvl27XsqF3ldnzHhDKrgnTX
         AllI8t4AY1q2E5eEm5VsA0BwfjSk0Be3dNzrzFrxCarwmMfdnduFIY+Wu9DvmqUVPbbs
         MQ4oJjLraUjSBq0Gbwn0V9LqGtZ331OxSG0neXM+mOWgu3kDlfDKYoD3CYWcp7Pm7MCd
         vK6p82GlUZO1PPaUbay0ntSAYoTXEcehtT9pEX+O1rvqbUPDk4FvB04Lzd9yey2lL2sA
         qxyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704344; x=1799309144;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kBhY4zCjHF9JEMnFG5SLCbuBN6dCQzahBXflWTgmrAY=;
        b=p9b8F4+OTWvy1VVw6i8vLU4UqzmYR9c/k2mGvtIuHn8huO+Xby1kcWV4SbtgvQjyBB
         oZ2U2k+iOMKs3Tf2nW0WGtjikWKNR3gGscdZ68Kv9RGlKOQWEMwvJoiMW1r2LQwR28Sc
         RxBdyJyqzqp/0VEz7gT4zG7W5eJ2wVLyK8BTc2Av9KbkJdMHpb0IdUGvrSk8ql+XftU4
         h4GwbJNvzsLzh2Wln2On0WieHqD2djXQDypeBLZYmwqJerkjvJcq2Ke8CuRLfaX7YybY
         uNYTPtHEMlhiZLBxUuDqWc56/f8LaP0vgJqSCMqR9QhqWnzamP0pFUByELoCaCOP5+wZ
         +2RA==
X-Forwarded-Encrypted: i=1; AL+hErHJ1QBUNed6iyB6Pek8ZcL5q2MDwEDoOFl4zOazxItKbvvdtj9cjbR8jl/USqpcBaHOZQF6pVo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDCxD0JG1lnTdPDFkkMryqXhiM7APZJk4BzpCHCASAvCLFhN9h
	pxBRyqnZR6mjZzMtjF/30Ux0eR0dTq+Ik8sLqri5HSRvxn2krRZB5Q9C4XoXFkbpL2ErtM4faJH
	sFODyREz7vODTv9d3JRKMHLgX6bHf5gapIfA/WB3lmXcVCj/bztITFPz23+w=
X-Gm-Gg: AZFdTZdAUfhvmHtsXYCGCj4+8H4NxcFoLuvcF4j7RvDiDUbf3TfDsEWBKQqon9vDcpa
	jmJW1pqpi0TtqBgF3nUiaUk+kZ+/eiYAvfn4FDz+tkOHVinlk9r1zb+bp/BslWem4YmPvxJFFNW
	umXLeIVCM5naCqBjM0+q3ZtTBjmmFZ0FDYKZbUHPuR0PSUve2JWps1rrbny9h3fgca3CjC2scwT
	VvyT2S/TsUfUhPPnhtlfJqqM9jVf124tmasm12nadWqOBN8HxLLYawHjnxBoJYIftkdDaZPwVEh
	P3DH/uabQqwh+o8VF3/e36o7juMU+SL5rKpxmgdbdSfaEmUwRSmZOy2bQmwFaDSThZ4++lPDHQF
	ArvTu5XKCxP9fhNw1GzGEraizzpagbpjqu3I4Br24P5lRLQaqxGe3ytNrzDCnrgqNHC0cY5Yhar
	Q3Swu9E6aFOW5BhChUaSY=
X-Received: by 2002:a05:6a00:3409:b0:8e2:eb7:35b3 with SMTP id d2e1a72fcca58-8f274d98b14mr21500054b3a.28.1798704344028;
        Thu, 31 Dec 2026 00:05:44 -0800 (PST)
X-Received: by 2002:a05:6a00:3409:b0:8e2:eb7:35b3 with SMTP id d2e1a72fcca58-8f274d98b14mr21500033b3a.28.1798704343511;
        Thu, 31 Dec 2026 00:05:43 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm26437748b3a.4.2026.12.31.00.05.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:05:43 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>, stable@vger.kernel.org,
        Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v3 2/3] pinctrl: qcom: lpass-lpi: Don't mix up pin numbers and group indices
Date: Thu, 31 Dec 2026 16:05:19 +0800
Message-ID: <20261231080520.2256719-3-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzMiBTYWx0ZWRfX8b8rNgLOEDF+
 r1CPpewHrDqQJyIZ+KXjzsXxc8K4pLJRoZ7yeb19JMhyv5qQs1lGAd7dKPWacv8Zbk3rpmh8h/d
 CP6S6V1MsKiNB69aPLvV2TF2Ti2Rwks=
X-Proofpoint-GUID: A-zTgxx63_6VgRafi5Dz43hVpsunIrOX
X-Authority-Analysis: v=2.4 cv=dPYzC+Zb c=1 sm=1 tr=0 ts=6b360cd8 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=GX1ubD9WeORT7HqlTqoA:9 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzMiBTYWx0ZWRfX31j8OP6Hk0Vn
 U1g5DMMRbkxlZT25GP3qcQZh8lKZL/7O3Ufj3z0obSqDm03I6h0EEaadrvdfpiwu7bOipQiPHCj
 qxo+ONgNeORDEXDc6OM8CwcQSpQihb9c+lzWGkoSh4cdWECYPUseeVmq9qZBL+j2FFgYav3nmzW
 p/7HEIjV1tCyWa7YcLAMARNIqJxAMPsCXUelpNGTnRlwwEBF/5YJj9F/vctWykThznC2ctaFWv+
 l/PAGEhYhE07ynCAbAIbe3SDvzLGqq3TVgH/qRmtU/jS+JHDvRS+TjP1pOy/nb9gurHiDLZl2hN
 KK6OMPqoom/4elcosJkoW//eXYFpu26FKtT1t2+j9plOz5/vhLtobIZS36jIG5gdK/B8F0Px7f4
 xtU93YRvFs3mxIyadwiD1eMS7oJksqXCZxfmOVPN5l0MBdTTVjVjSmxPFWwFJ8VZxX6kGVDvKoT
 v4QeqoCp67AqmNUXwuA==
X-Proofpoint-ORIG-GUID: A-zTgxx63_6VgRafi5Dz43hVpsunIrOX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310032

The driver assumes in two places that a pin's group has the same index
as the pin, which isn't the case on SM4250: it has no group for gpio24,
so its groups 24 and 25 are gpio25 and gpio26.

 - lpi_gpio_set_mux() addresses the configuration register of the pin by
   its pin number, but the value register by the index of its group.
   Muxing gpio25 or gpio26 to GPIO as an output for the first time then
   reads the input level of the previous pin and may write it to that
   pin's output, instead of keeping the current level of the pin being
   muxed.

 - lpi_config_set() looks up the slew rate settings of a pin, which come
   from its group, by indexing the groups with the pin number. For
   gpio25 it uses those of gpio26, and for gpio26 it reads past the end
   of the groups.

Use the pin number for the value register, and look up the group of a
pin by its pin number. A pin without a group, like gpio24 on SM4250, has
no slew rate control either.

This was found by review and hasn't been observed on hardware.

Fixes: c2e5a25e8d88 ("pinctrl: qcom: Introduce SM4250 LPI pinctrl driver")
Cc: stable@vger.kernel.org # 6.11.x
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-273074@kernel.org
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c | 34 +++++++++++++++++++-----
 1 file changed, 28 insertions(+), 6 deletions(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
index e68c37913616..f4237cc357a5 100644
--- a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
+++ b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
@@ -110,6 +110,26 @@ static const char *lpi_gpio_get_function_name(struct pinctrl_dev *pctldev,
 	return pctrl->data->functions[function].name;
 }
 
+/*
+ * The group of a pin, or NULL if it has none. Pin numbers and group indices
+ * differ on variants that have no group for some pins, e.g. SM4250.
+ */
+static const struct lpi_pingroup *lpi_pin_group(struct lpi_pinctrl *pctrl,
+						unsigned int pin)
+{
+	const struct lpi_pinctrl_variant_data *data = pctrl->data;
+	unsigned int i;
+
+	if (pin < data->ngroups && data->groups[pin].pin == pin)
+		return &data->groups[pin];
+
+	for (i = 0; i < data->ngroups; i++)
+		if (data->groups[i].pin == pin)
+			return &data->groups[i];
+
+	return NULL;
+}
+
 static int lpi_gpio_get_function_groups(struct pinctrl_dev *pctldev,
 					unsigned int function,
 					const char *const **groups,
@@ -178,16 +198,16 @@ static int lpi_gpio_set_mux(struct pinctrl_dev *pctldev, unsigned int function,
 	 */
 	if (i == GPIO_FUNC && (val & LPI_GPIO_OE_MASK) &&
 	    !test_and_set_bit(group, pctrl->ever_gpio)) {
-		lpi_gpio_read_reg(pctrl, group, LPI_GPIO_VALUE_REG, &io_val);
+		lpi_gpio_read_reg(pctrl, pin, LPI_GPIO_VALUE_REG, &io_val);
 
 		if (io_val & LPI_GPIO_VALUE_IN_MASK) {
 			if (!(io_val & LPI_GPIO_VALUE_OUT_MASK))
-				lpi_gpio_write_reg(pctrl, group,
+				lpi_gpio_write_reg(pctrl, pin,
 						   LPI_GPIO_VALUE_REG,
 						   io_val | LPI_GPIO_VALUE_OUT_MASK);
 		} else {
 			if (io_val & LPI_GPIO_VALUE_OUT_MASK)
-				lpi_gpio_write_reg(pctrl, group,
+				lpi_gpio_write_reg(pctrl, pin,
 						   LPI_GPIO_VALUE_REG,
 						   io_val & ~LPI_GPIO_VALUE_OUT_MASK);
 		}
@@ -284,9 +304,10 @@ static int lpi_config_set_slew_rate(struct lpi_pinctrl *pctrl,
 		return -EINVAL;
 	}
 
-	slew_offset = g->slew_offset;
-	if (slew_offset == LPI_NO_SLEW)
+	/* A pin without a group has no slew rate control either */
+	if (!g || g->slew_offset == LPI_NO_SLEW)
 		return 0;
+	slew_offset = g->slew_offset;
 
 	if (pctrl->data->flags & LPI_FLAG_SLEW_RATE_SAME_REG)
 		reg = pctrl->tlmm_base + LPI_TLMM_REG_OFFSET * group + LPI_GPIO_CFG_REG;
@@ -323,7 +344,8 @@ static int lpi_config_set(struct pinctrl_dev *pctldev, unsigned int group,
 	u32 val;
 	int i, ret;
 
-	g = &pctrl->data->groups[group];
+	/* The pin configuration groups are the pins */
+	g = lpi_pin_group(pctrl, group);
 	for (i = 0; i < nconfs; i++) {
 		param = pinconf_to_config_param(configs[i]);
 		arg = pinconf_to_config_argument(configs[i]);
-- 
2.47.3

