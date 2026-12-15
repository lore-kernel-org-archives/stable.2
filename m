Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352242;
	b=BOwLPy0SjK7W86dJTrenc/LQ45y1dW7ZzlwrrcV0cYDH/bvAjj/Dcpr03BOndupvgZ+z
	 L9qh1QeHnrcYnDx76XwTF647Y+oHH9yXrchD/vcdjbLuxhmmLO+c8PVHNlrbBouAVIrTF
	 brMbZPI99/Ltj5cZUTiQSqtwGeAghqTXcxSHuO4t73u8GBc1GGp+lwN/5J3NmmO4WHV2x
	 rVk6Kg3deAfDk5LcaZnrltRGqQ5jKqsjcPsjtHwJDcaq2cLA6ZWG4j4IS341EF2OfpEGj
	 b7iGGh/IvRcJdFFhnv05DMlewS0QumAvkNuUu/LpSYJJibRlLLBJazLN/iABDBht5SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352242;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=N8noq5pItBdX1j9Mq7Maj6zRV/zx9TcUSlhlAO1QxxU=;
	b=pcYkhQXo/RXhFy4tQYHYoev65HFjd66jr80Y1mwzWnbWyPUvJBvMAZDnSJjK6jTQ5L/c
	 oV4nhfveu66t+kwEzmak2Tt/8xk66BOSGis+LtIfFAFG6roA8Yq8naTZGXobTf29VCKPw
	 nle2HprOSca+wvl+9ttiqNsLXXEdxQM4zG+gK6QjdsanUSKFAv3AN5gxLBW9pIHPKxX5v
	 KqhXEDg7e0AMj9AVZpJjJues7ELkYuANVR/620rrt+nes7Wg4MvaymQETxZlEOoxIHdsT
	 XsepeJckeSbm/qFmUHO+VxmSQ7JM9vDJqmc0s9Mke8cK5xfka0gKwRshzbJXJBUsxrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WnxsxOJQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fjaPqTsg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F3EF606A33A
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:30:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F3EF606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WnxsxOJQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fjaPqTsg
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD18wQ1238280
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:30:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	N8noq5pItBdX1j9Mq7Maj6zRV/zx9TcUSlhlAO1QxxU=; b=WnxsxOJQCCyEshSo
	w8FyqXF9gtIYguL3BREy/SFt3B3L6OHC/IJ+BnXd6WL7x0+q72qmsNwGP6gmS6hi
	tPbiWd9o0+EVD/w6K80UeS8V0yd1wwmFLur9V+zWcyE/9qqtLTZBJ5CW6GdQCjHc
	2BMCljVoJ5vn1eHhJr/orCD4lsx1ZzTll3JH1r1aVBKGlWwHSM8oLx5LDXEXKs7V
	HpClmeMkMY0U1ibICrOC5YqDOxcN8Xs0ZJZtrAYyi9zSCaBF8g/czmQ66sVuvG20
	eMw/R9PuLVgj0UiCVcTZ7YDstB3C03yOYH7Entw573TYIAqOaT86fKuJwMo7Qpno
	zojYHg==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mjwxe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:30:40 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc36b97a77so171734137.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:30:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797352240; x=1797957040; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N8noq5pItBdX1j9Mq7Maj6zRV/zx9TcUSlhlAO1QxxU=;
        b=fjaPqTsgrqsTuRHFTxvVlNkHIWYGWoN+c1FD39WzmWJeD3IduxY8DdKmCy/d7q2Kek
         +GP5UqD+DlkkFgF5R439L7FHGquBz8UsAy+8UH5JGFSeMRDXxbZO9ueePyNbtmk/u/Z+
         cSgVgckl7gOJugXtA7F6wV0nz96uUoZ+1K+IVarouLTm6o9Uu3SRStAppZKuGu77AcyK
         wuiC4tRPakxHN7/PLP9zY+AWYKObpDAfE1PX0dYmPlECu7QFTGpikNaaOfUzGXa+VPmF
         3999QU8TNbPIE7zka7V01EktYT05YU6jfAXpME4FP+4h7P6VW4hVN8XbWvmXWdLD7dAC
         qFqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797352240; x=1797957040;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N8noq5pItBdX1j9Mq7Maj6zRV/zx9TcUSlhlAO1QxxU=;
        b=n8y3Pd3qzxkM6ZQ2+C7JD0Y5bdrGsxLFKosBbXfgthr2q1ZfTobD12CQ5AUGpZyvsb
         spfGOHqZ6eIBwjnXaYUhOzqSquiRtjudchZ1W1mgZXWy8K7x3GwAkEhbrSDc2RSK2QGp
         orGfI/UItPl7iU3R+t+ymWxEqZHJ6+laR6cKhwe8/WisXBTSW8orL1rlapDDaet99xCl
         ovcXkYrvSFbUiH94vpIiUfQXZMhLW0O+cQrcbmFpJmBXt6U0q+J3M2M7qAtELyiNmUap
         tkBD59/dtPCVzFZS1nTo3UratC90ZNA4rXbcaW9Ymy67QCSKF2E+vwqu1gtVm3+PdVJz
         88Lw==
X-Forwarded-Encrypted: i=1; AL+hErGpzpxUiJdKWbZlMIPUovdNcnlxQqAMN3G5c8xz1OXxvDgG+rU1w6h0zxFgwrNhuUJBPTx0Uew=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfqxxujKNsDv8/+BAU264Rd/0zSOrAkVqv0jEWGxFi++uWb1g+
	dhFJo9yR2oyXZVZ34pvepoEGQjtWJsbLPsA0bSWI9kaBYNheyAucJWB5NCX3TCWLWLHONKD+qJm
	sLiwAyu4OzdfkabDbVm56aqSjG5DjTD1rEDJXoXt0uFkoHyuDOrWw6hdd3ao=
X-Gm-Gg: AZFdTZfEaw3jdIw/MITiuvkHFxJGGY/6n9ACSKw6zwNBvEQQu9Zs/ESERiBUXG9swAc
	syNZuoaWmQdPy0B3zMnW2YuLLU6WNIsLRZbcft5YsO1/9pwW91ljPAUMMuy4sKAZ/5mCRoT1ZdH
	b0S+MW1gnLGZR1CG5E7tyb45NtrdGJ4qrN5SrkpNPQ0d17dP2MhUkuvmvNGRKUbk8Y9UVMvRH3O
	BaaEI31XWK5MF2ImGhSjIcgGRDLyhCt8GB8XQEBh8bQim3rqtxgz+/jQszeCE7wxIXfO+0HXzwp
	vXzhI3PYwNtcaiGVy/rLeLQJt8jcpn9uqrVfiEAHl1ybXMQ5AF/me+U54AWgJkjNbZMV+Mfqv6Z
	5V1TkwiCktEga5wzvkoTk5tCmmkEvR2mKfTyQbqnqgPNAj04gwa/gFcQbdIwHcn8DyLPADmLtMI
	HfOYeq4hJfDKLNp79cDOBSTRkn23xs3BpG3wHSLSXCJCsW265muBEpN94ErAdpFuHbYPYpvWHs
X-Received: by 2002:a05:6102:6d5:b0:7da:da9f:f35 with SMTP id ada2fe7eead31-7db8df4a8d4mr4724106137.18.1797352239651;
        Tue, 15 Dec 2026 08:30:39 -0800 (PST)
X-Received: by 2002:a05:6102:6d5:b0:7da:da9f:f35 with SMTP id ada2fe7eead31-7db8df4a8d4mr4724044137.18.1797352239141;
        Tue, 15 Dec 2026 08:30:39 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040d326sm570370e87.58.2026.12.15.08.30.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:30:38 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 18:30:17 +0200
Subject: [PATCH v4 1/3] phy: qcom-qusb2: enable autoresume on Talos
 platforms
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-fix-qusb2-v4-1-0cec74b14d48@oss.qualcomm.com>
References: <20261215-fix-qusb2-v4-0-0cec74b14d48@oss.qualcomm.com>
In-Reply-To: <20261215-fix-qusb2-v4-0-0cec74b14d48@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Baruch Siach <baruch@tkos.co.il>,
        Kathiravan T <quic_kathirav@quicinc.com>,
        Kishon Vijay Abraham I <kishon@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        stable@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1371;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=GN9IIt0iTJ21mbZbxWSFIyLjKvBMosdE3rnrMM4P16g=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIWspqytYKNaYKG9CVOxJpMxVdTY7Rk76OweVI
 oYSfwQc5ZOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayFrKQAKCRCLPIo+Aiko
 1V34B/4y5VCH9QuGBuKmBugFsI8gDg3anV00FMq19fBBPwDr48e3C0z2sOqWYvTmUsNyAsiATjo
 FunEvja7vGTq7LBOzLlBXj1GGmIPB394aXV/C0DOXHIKZP1/Zln8ml6PvDi19SF0g9a8NTzxZcB
 wUeBcMsau3V71Ndx1BKvsBk0ITUz2y/Hby6hPplG8PC8319TsWWFVpkUO+8pF9sawnOyRQGqyWP
 El/p1GZcAVbiDa4uWF+LxssALxXzN9lFyAf58no4yFo3T0IFb3OuVpIQE8qAeu4iVvjkWu+Cg0k
 F9v6WIZtmsTgiVSjvg7kl4xXCBDJSXtMv+WlOMVg//WH8Myv
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: yBA38c2Fd_etJdyHoFpwYt2yPTcM46Gi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2NSBTYWx0ZWRfX8jpbuM0a0DE1
 7ujOGKeEbWoiw3Q87TvxG0H+70JwSCaDmha/7DV7C4VUlXBWmJmP3Yr0GzxSR50dvhLlo9t4+in
 LEK9oXcd1AGTZLi54hUEmTkx78tw+QBG+kQxlEOehYQ3cT8oLHllj9nN8GZaQI8pycZmUhs48MQ
 eR49eRltUg88/kOkhTtTTV5KPv+NDBrPZNAcim37yAKD/1nGsTUXIVBsdEDXMG6HmWWIH2kb6XM
 +beUm+hqnKDK5IvLgSSn8YMvjyzfjIf+4oZ1RaDbtlZjoVe3P1iCmO1LycB3uXTqo/ErSr5KQKH
 m7678lyXS4t0Zb1zFcLXU/3R3sQGEKA2gzYCJSp8DvTqD9zY1KCY881QsHjv/FEk6pW8zLbl/xh
 giH1t/qAlfdlHZehNEbOVEf9o2l996qlf6RyRQZUPa2dbfQGcywAKYYs5uj0xnN4YY+PvJTzIlX
 mfaMSHW0/k5JcrpxRxA==
X-Proofpoint-ORIG-GUID: yBA38c2Fd_etJdyHoFpwYt2yPTcM46Gi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2NSBTYWx0ZWRfX2H6gNPQCzH01
 FO0Qmt/8RJVsAtrJHEEhRmtF14A/s2W3RUDUMFTRwquL7MkFZbiyzNiyRgEOK0qjWNy7fFs9N11
 dBnBRDHchG1MKgMn9HtaF7IIm1hpkYg=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b216b30 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=ylzyi23LCXELzvTucOgA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150065

According to Krishna, having autoresume disabled on Talos is a c&p
error and it should be enabled.

Suggested-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Fixes: 8adbf20e0502 ("phy: qcom-qusb2: Add support for QCS615")
Cc: stable@vger.kernel.org
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qusb2.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qusb2.c b/drivers/phy/qualcomm/phy-qcom-qusb2.c
index 166ba67af355..25bf41d3428f 100644
--- a/drivers/phy/qualcomm/phy-qcom-qusb2.c
+++ b/drivers/phy/qualcomm/phy-qcom-qusb2.c
@@ -342,12 +342,11 @@ static const struct qusb2_phy_cfg ipq6018_phy_cfg = {
 static const struct qusb2_phy_cfg qcs615_phy_cfg = {
 	.tbl            = qcs615_init_tbl,
 	.tbl_num        = ARRAY_SIZE(qcs615_init_tbl),
-	.regs           = ipq6018_regs_layout,
+	.regs           = msm8996_regs_layout,
 
 	.disable_ctrl   = (CLAMP_N_EN | FREEZIO_N | POWER_DOWN),
 	.mask_core_ready = PLL_LOCKED,
-	/* autoresume not used */
-	.autoresume_en   = BIT(0),
+	.autoresume_en   = BIT(3),
 };
 
 static const struct qusb2_phy_cfg qusb2_v2_phy_cfg = {

-- 
2.47.3

