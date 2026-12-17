Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479142;
	b=ZwDsnoo2mHQ3R1x94rRkTu/v113bGQoutwNYYF/G4vMtXtw05t29kgDactSitxriMT7O
	 cy4R6TwfMOQ8CWSVTHtaIq23hGxj/OhYFvL5WTjkq7FBnsSAkOvObTufTPs5y2L71tLQo
	 /RwevABIXF+6rS491XIBsKFAbQMqeEDsuOw3H6n1w6sXGoHeQt5nIXng0fEntlEAqpJQV
	 93zxcLji7gB4bWJDc6NDtLOjwBfvgqvG3JUd0IWwCYSGm+qI31rgoJborq/5FxAF/f5Ij
	 XrdmHeU5g4tmgqvc0/teTJ9dITwJ74BJKBuE3kGwms9OEKAz5U0Kd7m6/4SquozP9cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479142;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BIEXBPexfLOowqZH+GIJsp9o1gfD7FBIc31bmJAnHsg=;
	b=SocE23mm6jFwzf53F5qj6xgJ3CcynIUy5g29+0KATAaOJQah8Gu0PDzehNdkTgeQpMDL
	 KAIsXJkZLRKfl/MaVlRP4KLyzhoq7bW9TK1jT4/Yu5cKS4kA7S9zaWxNOr4zXnaGPH2gA
	 p8lrpWlOkhJsFgPmyDFWInBCl+30JM1MYKT0/Of2jmTF7bFlu4t5P35VoiGba0jpQe4zT
	 nzKchVViOPaazV9Wqw7/bL4fblGMpe1q3CIDzGRKzt/Lx19PNCZ6pC436xqNRpHFdYdkM
	 FZHwWjyFMoK5Xvt++6HM8Mtsb4+uQpVanFhhZNl7ALlqItCXowyg8ItSzbFogEcZLnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BCAENsGf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gYPhRYJs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5B9A606A326
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 03:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5B9A606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BCAENsGf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gYPhRYJs
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3b2M7263926
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 03:45:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=BIEXBPexfLOowqZH+GIJsp9o1gfD7FBIc31
	bmJAnHsg=; b=BCAENsGfrdUkZrpvQlOgBkX8OQc4BE8X9VHBYmexqDFNT4k/BdY
	dA7xoaaN/q4E65kASFqpz1Zwnf9G/mgFuDSWj9R/PhvR1Gf4mO0GsuJPle2LFbOt
	UW0yzMo2dbnCEOkdj437AUC9RPnUdiVeCVFsN06+JsDnSHlFzq519+flQKskKewD
	qrBMcA0LUrKIEs5QKIi+maqrn4ujZ9CSPpaZYbiI/+7X25Z/zTpkITl4XbEotTzj
	qep1R0+9Dim8C96t+poPa9kj6/GVsY9LYbEM0sWl6/XsZ8A/DrruAXcYLbT8MBLM
	jRr1gkaOJQqQtYLaxIcF2tU7KCax1awfn7Q==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9cu24y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 03:45:40 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5fdc87860so401794c88.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 19:45:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797479140; x=1798083940; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BIEXBPexfLOowqZH+GIJsp9o1gfD7FBIc31bmJAnHsg=;
        b=gYPhRYJsMYqGPnsF0H5Sd+L4yqiLnJcxP71QdPzPk7YFwIWNVaG9fEMeLSBZdnKCS7
         mCgiQIptLumM+8VvcJL01B3bv7tSX83DxST2cqFLapMlOD5sBOmAJkukNrb6oyjdPNo5
         LWZSISoS/Ncy5VQYJrpnWlbjHApdYor4+Ttnc6OKdGJs5CUrSo4gNcupt/RXbmLZUGrP
         yMDWXul4TZGaIdfCE3RQ98Oumqxc4pD9oLYZ4x8Zcp61wxb5vXhW82K8lmU4gS587p8R
         OnsnuxntZYVQUSqTd6R57s2NqhgoGdQ5VNZKYUCRQApQmZYvqR66+IGHH5QYdqFvSzIh
         yvOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479140; x=1798083940;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BIEXBPexfLOowqZH+GIJsp9o1gfD7FBIc31bmJAnHsg=;
        b=IeFoxwhJAZOgF5GsJZMfeeMc/xEjm37Wk0bKpPOLKutaOYIEo4IsLnn6tbsOm0Ebmn
         kMNb0G1EziaIA+zej9IDQclSxQAJ23ly0PNWpbEEwIuKunNOwWZIFxsvueQAEA4thvcc
         XppKE0usmcnKu4PwQXOx8vty84Ym/Yf/OxmhYsi+C2Mhc7l2TzUmdaCCwQ+Ki29BYgfk
         V+Nqd+aLZBe3PCjPxmpF2BLxnKGyDlnLi0os7xZGtN6OJluJvQCswdPOJ00LkQAVoj4H
         6bIDgKDmW5qYctAtti9BQXUezKyiRwld5+3x+D5qv2mxaZw3OEKE3VacXCPyvt8lf+Fs
         GpFg==
X-Forwarded-Encrypted: i=1; AL+hErERFftFY1s2PGPng96+GPdHgtItLahioR5/BaTqfnl5tcTqOBj/sJJmMI/UVP49uJg4cBtcPzw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4uHiHECi/wteKQeB/UUiHydLU0aIgqUGZK+Gr3x3TsjS+Fyu9
	5IGNziFJpQJPmDDf1elNbyJNJhNalOp46xkXkNVRZ8iTj3EWKZ/sof3NSNVeCjuzoyBXDl5hlZP
	hiDAKSEntTQITJbkE3/HvLFdduej599IfDWIYAcFmNBYe1PpNRpVHXij1UYE=
X-Gm-Gg: AZFdTZf1bEk08RiCvDPAnTkBRWD2aA3sKSzEBtlNH7N9+/pSHd3qL7Ccv7MVhTXPVmD
	oshgpxJLFcDKiKfLkQBBPQtWHeqQGRv0FTyv0jhiPJG5wZDcmxrmSUZt8nocHlFeysSQYEVBf7u
	56nB1OF1Omr5S1QOEHDcpHcS96XS0MObGyGGUtK8vY6MnQsQ66WL6LWenbVxtlaTmsc/cmrDg4q
	riUSZQyvjpXZuZtbOnq1u7i+/fLtTrsrqXr0xrwuZnXX54WJtDkNn67wbjPQ7ANejbjEQML89Y/
	fKnhPf5OkF88JEn5akt974cZK9zmYI6vHhq7I2uxqB3vy92/WCwI7TTX1wP3hhUJ3Nj4QxwDcoh
	KV+O6fCnNjXXVqvxfBzbCdCGX2KOz0p7FZMfHGoatiP6W417mcCsNvrQgSPmaT7ZQaw0EtfWJ64
	d0kztgCpt/3oyYiIOnVdtuXxeX0DoHjWOc0DuU9LQFyjI=
X-Received: by 2002:a05:7022:b197:20b0:14a:d8fe:3390 with SMTP id a92af1059eb24-1bc0c2fa250mr441815c88.32.1797479140040;
        Wed, 16 Dec 2026 19:45:40 -0800 (PST)
X-Received: by 2002:a05:7022:b197:20b0:14a:d8fe:3390 with SMTP id a92af1059eb24-1bc0c2fa250mr441797c88.32.1797479139501;
        Wed, 16 Dec 2026 19:45:39 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm15262244c88.1.2026.12.16.19.45.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:45:38 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>, stable@vger.kernel.org
Subject: [PATCH] pinctrl: qcom: lpass-lpi: Keep the LPASS votes while pins are in use
Date: Thu, 17 Dec 2026 11:45:27 +0800
Message-ID: <20261217034527.259113-1-shengchao.guo@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b235ae4 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Sa0itzCnNq9i3QZJeSoA:9 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNCBTYWx0ZWRfXzn1ib/MHQyx4
 pfgxsN7+8a+vaF/DwqI4inHzYfBMPLPrOIhvzJ6mG4cH7xUczhNOtXXC/5uEx16DomygrVn1FS1
 jcHGOQwI2absKC1VSBzM0mERJaw5s2g=
X-Proofpoint-ORIG-GUID: effONi8X-mneKRRxQGpFhlfobKRVOjyY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNCBTYWx0ZWRfXyFM3/2qx3b13
 r3GDCA4FQKiI619xAgqkQGFpGLe3L1Xbb5PeXP8dsnGMA1dkQYy8FY1/tBF2jKRfeJkWHztrYSe
 LQTJUinF3CzXazWayL9r0OH8UeGFU0U6OLfc3SOO16if8CaUhqgpAfz9/x/i3S1isttnnfF2UQ5
 O1+CFS3G2urMcyFzFXp7k5svNPPCgWh5bUaT3k1miwwtTcqSZXCh8MrRNiMfKbhML/5n6ICmiwF
 7IoQuSbCdDv41RtulI/oRs6F0zp2eT6RdTl0WEk5AhAPWmOu//uMSoAkYstUYMKRxT65YUuUnLQ
 EIj7zUlAMp3EsyTLNOP/77P77MDXvltaLQ9zyoO9wXWmLdFiHEA+CvlvDIEF4PhGZwIgOOLeiR9
 AA3xKUDt+0EYlMMAixwjBb15IjZXmndi5HEZHBV5D4i3rQDEE6vEz3VuherHU4qihb7tdJJ0yOj
 08Ng7g/nf9d1L1BOIqA==
X-Proofpoint-GUID: effONi8X-mneKRRxQGpFhlfobKRVOjyY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170014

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
can still drop them. System sleep still forces the pin controller to
suspend.

Fixes: b719ede389d8 ("pinctrl: qcom: lpass-lpi: Switch to PM clock framework for runtime PM")
Cc: stable@vger.kernel.org # v7.2+
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
index d855fa3bb3a6..b368045102f7 100644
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
 
@@ -121,6 +123,22 @@ static int lpi_gpio_get_function_groups(struct pinctrl_dev *pctldev,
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
 static int lpi_gpio_set_mux(struct pinctrl_dev *pctldev, unsigned int function,
 			    unsigned int group)
 {
@@ -169,6 +187,7 @@ static int lpi_gpio_set_mux(struct pinctrl_dev *pctldev, unsigned int function,
 
 	u32p_replace_bits(&val, i, LPI_GPIO_FUNCTION_MASK);
 	lpi_gpio_write_reg(pctrl, pin, LPI_GPIO_CFG_REG, val);
+	lpi_pinctrl_hold(pctrl);
 
 	pm_runtime_put_autosuspend(pctrl->dev);
 
@@ -356,6 +375,7 @@ static int lpi_config_set(struct pinctrl_dev *pctldev, unsigned int group,
 	u32p_replace_bits(&val, output_enabled, LPI_GPIO_OE_MASK);
 
 	lpi_gpio_write_reg(pctrl, group, LPI_GPIO_CFG_REG, val);
+	lpi_pinctrl_hold(pctrl);
 
 	pm_runtime_put_autosuspend(pctrl->dev);
 
@@ -672,6 +692,9 @@ void lpi_pinctrl_remove(struct platform_device *pdev)
 	struct lpi_pinctrl *pctrl = platform_get_drvdata(pdev);
 	int i;
 
+	if (pctrl->pins_in_use)
+		pm_runtime_put_noidle(pctrl->dev);
+
 	mutex_destroy(&pctrl->lock);
 
 	for (i = 0; i < pctrl->data->npins; i++)
-- 
2.47.3

