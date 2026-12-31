Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798688575;
	b=LSGtjfyP/yzx0ZAddhpMxwZ05IDkJDsvnGWRloLmqf8ocZ39MrMZOdF0lf2EjrTDox3w
	 S3gB1V30KkIWPu4QaF5nkmZLMIZAeRI2FOp2LJ0US9nHkXDQLXYd9gHkDbh2BYk4bKdcD
	 qfn0NLQe55C3wYkyD1wlEiAaHkIU2L+gzdDq8NcepYZiRmJ3lae4nyvx0tXIneHqONq3R
	 FI+p348BEYDPlGeUanUa/oGJfHkX8wwVk7m2AkjYIcr7VMRVyPeY2zrKL5qavphfReBzb
	 p6Zs9Wmd1H3kwp97VGELXUdmWDTuhbGlLRdsM3Cl1YatVWAKQSiTFxgNYA+Has/0pXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798688575;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CknAT8Di0Ttx3MF1Iyk2lgsjjroB+lHnqpW37wxy5/4=;
	b=u2dYYfLj6Xm342yLFE49GvPyx9fN15srYNv+Gdm1dyTiXdHtYVwqvec6f9SYXIrcHv2f
	 XJPgQDBVUEb2Mzhac/OXqZqMSyhcTzPE6YOFEEJLX5GGbzDH6N1Nt0bgCpfGdxt/gTRCh
	 crnwDZ7uBvZZ8xrvfTodozV1Nwdm82qqCejFzoXNpFfeA7vR+piUBJ497KULY2quVqPlt
	 oSg6C3LkWszpwm6Prqpv9K8TmyqgeKeC+Msmlap5I77MLsZYRgWjIWA6yKNMnlm1J8sKv
	 NgrvGBmuj47VooY6k6AkYPhIcBwVAZ95YzCezRuXd0CJ6k4xjZpW7RWv3qG4NPja2ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bhNBrPza;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sc23CU8P;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D45D606A683
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 03:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D45D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bhNBrPza;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sc23CU8P
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV26H542874252
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 03:42:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=CknAT8Di0Ttx3MF1Iyk2lgsjjroB+lHnqpW
	37wxy5/4=; b=bhNBrPza6vPgnp/sr1R80kL5a0cWYRnf5Q+LHBoatg+Lh60p0lR
	lSbQ6SqvVjvtoHmUP3fN28oCZb6vrXyAmtQJ4LiSyOIwFkUkAI9BIGyXzCmDNGDE
	rhRwmGzQZqEGpF+E4QSrTWzLNOvBnUEgWrYP+2BJHe0UMSiWo1uJlZdd2Y1XxSIi
	HDr5SLzAu4PDjUEW+b5xuaAVQhPgDBvzitRXdaKqq/Xbu7hw08HOhK36EfcGb0Rr
	FNOeoPArJr2Lu2AFee81HYcEWxqWjqrQyl6GqeA6jFrfLWknx7xpwWdj+E4Wvr3Z
	MK8vgDBUGeNppfL4bhZzPii2CT0QYPhjsFA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwdu4067f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 03:42:54 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bbb2d6174aso10192138a91.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 19:42:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798688574; x=1799293374; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CknAT8Di0Ttx3MF1Iyk2lgsjjroB+lHnqpW37wxy5/4=;
        b=Sc23CU8Pz8kptvuUN47njzQVBZIEZ8KxBh1n2I+WUmLkcyK0XVzjTogzFpdhR2OiTX
         Kvx0iHARS2seYFQfxlJL7iDwCAzICglHy1JIve8esb0267Q14FEU8BfE69cDuvbGYii9
         3FQXWGb7gAPgrx2NN0q2bR1kTmJXqKF9RDGpA/xojclKzFN33K/4+/5XdKKiZHqsvI0T
         bdiKxMW371+A5Dy5/JxdZDxx3ce89iF6D3FVLYYSU0vTaGuAzXQQd0qs2CDYJKoiys+U
         L3AnyuIEGSkRDUXr4+/8EhaJoUHMUit4zGXeCRGllN4SOML4M7J+a80ckM3VfAvmKiM7
         PMUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798688574; x=1799293374;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CknAT8Di0Ttx3MF1Iyk2lgsjjroB+lHnqpW37wxy5/4=;
        b=2R2eYmL+D/EcEsfI2tgOlCoJz53v7gm+vRe9lY4eqwUdw1xn48sMTihgouF4AHfQet
         bL+Olpw8EHsoZwpFSKHgYHjMeJpaPZqPyRXKvdSw9LR9qHqjlNOACiw0zMIfsjz+3uW2
         jchEbXIDDbTa6MXIIeeObHFsL6T4SmM4DOaKSitrar8R0rviAKP1Ystywnl7iFQsB/m/
         618boNm2T7pAcQKVZE1/W7x8UIu3tYWfCvGJNE+zseL7rCCpl095A4oQDqEIggiCokh0
         8WcxO2QqJajQqmBNrXbHd6y3E9cVov90lxHn4ROfzR3M4oy+rSd3JZC2oqVB4cQ5mSs1
         Rd0g==
X-Forwarded-Encrypted: i=1; AL+hErEf0tnBgkVBUXHUQiFMjjX4+uXBO+4TqhMKlP+V+7aFv8yDVb1wIrolGmu/TBTSq0sMr9NfE2c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRPJr2XJUb4HJcfkLJ3O/pDU+ryd9gB9TCos082Qh5kbIHXmtF
	gLeVcw3var4jC1ytbxKUCkYHdoOdNOg2UbTNxqX6gjQqQ+29xZQyRcOMvGiHtuZPDyVe40EjhNO
	Lzlec1zGYLBWMKFAV/5uuvIMT9LBZx9rAQxjf7+VXWS+8wAv41fFLI6avg7k=
X-Gm-Gg: AZFdTZdh+lCDyayY0TspPoYT7ekqRaBjetSJQfmxFinI4j1wsKUCShMG2vUrT4T/E1/
	s8JiojDyIdu8nppeiwm99p8xZQqjGuWYCCQ2MrKD23z81kpvK3aI8vGYzAvzbjhCha++tcJAEso
	kamMyHhocz5r6E4HxVMzDd9JrrxBBmN+sWu9zShTvzeNRD4M+WvT4Z7Sb/v3YpQqO3nkmEji8bT
	NUMpuvA+YTV1rlpP9YAOFuCx70QreVM0wZAjlFQ7C5SEuGgjSgH350sPcNei2Y4txsRPduXsXmI
	PZuGnzF3czTq6xrTKD7wnMuGvCjVQxpl4V3TmFbPNqFR0mSV/XHQ1eUbC9tfDmhfWSYIRkKZP+3
	/+N1otRpjIxNWbQqygcw7PGiB96kziZZ7Nlrj25ArKE2ZxXXWP0dPQFDge29YqvXAHSh5Vioqpw
	XtjodmMUEdJLFWkxg1
X-Received: by 2002:a17:90b:1c8b:b0:3bb:b6bb:5c9b with SMTP id 98e67ed59e1d1-3bbbaebaee0mr22467596a91.2.1798688573584;
        Wed, 30 Dec 2026 19:42:53 -0800 (PST)
X-Received: by 2002:a17:90b:1c8b:b0:3bb:b6bb:5c9b with SMTP id 98e67ed59e1d1-3bbbaebaee0mr22467568a91.2.1798688573009;
        Wed, 30 Dec 2026 19:42:53 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm12606859a91.7.2026.12.30.19.42.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:42:52 -0800 (PST)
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
Subject: [PATCH v2] pinctrl: qcom: lpass-lpi: Keep the LPASS votes while pins are in use
Date: Thu, 31 Dec 2026 11:42:40 +0800
Message-ID: <20261231034240.2253853-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxNCBTYWx0ZWRfXyW44af/xHt6X
 D6pCQUCh6ULMPXftCUGwsP2wWuUwO5KymMu4TlGHfZ/TlvRzBQk9ZIoiTFsiBERNQkM1LHIpFjj
 B9/i2YM/0N+Qozni8mKFuqxuQev9lKk=
X-Proofpoint-GUID: dYzMIhETpgNaKEhOxw4QDa60PkbWUyQk
X-Authority-Analysis: v=2.4 cv=dPYzC+Zb c=1 sm=1 tr=0 ts=6b35cf3e cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=zreCsX0ivM1qgspWaB0A:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxNCBTYWx0ZWRfX82utbmqzoWa4
 xsOqJ1GfcFp3OieAg6wDXR+jqgErS9M20lSAhEigzC3Ua/oDbcW5yFNjUvebQgZ+JnGpTE0fDsy
 sCzQOUsScHb9xDKPEaB+yK0wjaCur/ylbiyAha66IHSnEfypHKKVeDSoa5t5BJ8p8RPOPmcCbRh
 h0F4qogEmr3KNc2Tx69d4C+Yx2q9X324x4mK4HyNzBVnBWBnWD7HvxdukqxBMz951iccsnloy7Q
 RVshMR54tdSFqc6gQNL7hQmyfYTeX4tv56WxpLQlVPfXlImkYJrPf3QCotCijvMr2qoVAhsMyMM
 ANoxmNLJmR17bbjvmOxRklFVpLQikx6rku/T4jZAvKl5YivK4dIs5XV8SGCylitxmo+aKufUY2k
 pLLyq2zTjoY+xX7I3/N329rN/c3SymOYQ6KOTwYnO+2ONQdzrVwX3IsVjA4gBmK1e+mNXfeEWOI
 oax7s0FXSwBuOyGmnWQ==
X-Proofpoint-ORIG-GUID: dYzMIhETpgNaKEhOxw4QDa60PkbWUyQk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310014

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
Changes in v2:
- Drop the runtime PM reference from a devres action, so that it is
  dropped on probe failure and can't race with remove() (sashiko)
- List d4a6257af491 and 55d571be69fa as stable prerequisites, and
  explain why system sleep needs them (sashiko)
- Link to v1: https://lore.kernel.org/r/20261217034527.259113-1-shengchao.guo@oss.qualcomm.com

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

