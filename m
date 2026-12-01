Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117125;
	b=HBUclDwLq90VinFg924ZQaSyXilwJs67ReUrzHUQB03plJ9sHGg0Ugfsm97LPu1DDnT+
	 DdLsEZNKDn7TAwhD7gZz1I9eOQtTX0+5kqaZKhwbkyev2eGjR++CluJ0o3q9++hM6qkoI
	 Bq3ywcniDwwFV1pREmhMqkTAX7xilr6iSqaSi6221nIWTNaJoLVs0XrVkpRgRvsd1V3Yl
	 epYWkGlKugU3iSugVIEqoAomq6R9IJuHBq7Ks9NYo14kN2elow+rkC8I17y8Q2d59wq9f
	 iSVevuEx00LmLIS/PDTAq/eCUOK3GKDaLfNWMI6vYwJ9WAfT3CcUqiU/KWpYysz0sBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117125;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nR8aDWFMExa6SHO3ltIKF4CiF+4Fehy6FjsR2b5UlJg=;
	b=yTofDK0XRKuZZvNBV9bYp5Glok5qA3LdlBhCYSMsUyR3YX5Y5Oa6Zq8aChoywy4k5mk/
	 xucqrLXuYZbyDY5UTHpFguxVDE8Bh0E8NcyGGh4ODuxmt00Mf8I/RWXf2dbu9oHWvqoA8
	 IHDdvGtZiGN6jk7XwIhv6QcOduYne4A9yE4OdSV/GLoIPNWY4VX7aQRGTip+++qW6HSAR
	 W17D5v2xF2cDbKAQldI6Z/xC1QKxNZKtid0IU7yevUfOORZGAmalxuiu7WBqUlIqdLjAR
	 cxdt1OhCSrGc4Fb/xw6vWQmeeruHTyfM2VteLzF0p5ECdg0q2m1Aa2blfc9G8HrwVQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jOIzCr0I;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jU47V6Nu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EBAA606A33B
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 09:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EBAA606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jOIzCr0I;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jU47V6Nu
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B19NmJn4156645
	for <stable@vger.kernel.org>; Tue, 1 Dec 2026 09:25:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=nR8aDWFMExa6SHO3ltIKF4
	CiF+4Fehy6FjsR2b5UlJg=; b=jOIzCr0IreGqbVpLU7ZoeJzGU3kxATsNs6aMEi
	Ogmnzp9JTk84Yf9wb4Y8Hsljh3fIk6p13/F46TyCCqg4xk5nrxJ4NiE9eaI2Zlw1
	BZOe/QbcgEtIxhnM+shZsZjcmqsgo3d2MMjjv9ow16PJn7+EVtpik8RtiAS/PK2I
	b8JQAqIV9kCldP5ew8a/obRjedW2lfUZ85Iu4Arh37qIbX/7nGbdZobTPHQHIGo5
	oMyYohZ3S0+wNbLdBNw8sSQBJ5naa7cpw/sa06YY0ccAwTGyiP0lTiFggqrUw1Tz
	V3CQh7Y9zF34xWMWsgp/APpC8Kn8n7rlGpVwPf33nYn/6bRQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts1913-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 01 Dec 2026 09:25:24 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55c5caceee8so188567121cf.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 01:25:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796117123; x=1796721923; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nR8aDWFMExa6SHO3ltIKF4CiF+4Fehy6FjsR2b5UlJg=;
        b=jU47V6NuFxBsrdGFpnY6a/4rc8+Ove9g5blh9+Z3IEsaISC6ywSvRtdE9MfgQ90gz/
         tzdtYMA6q0bZGFZfUO/xLnzbIy2QO2bC+lBCJyj9/QEhJw8orjoTc8fg3bLxLQqpWn5U
         PbcvvWeNkCH8juz7LZP/tgEqtljs4uTksiC1RFt0WAHONaOed98DRNBL4jS+YLAvQi1k
         8CkTMMsYBlgrwuW7Mtdq62n+B3A0LPL1IVMOebpQvXdB0xNC0uEyr16qRZyUMCGL/EK3
         0pll8/TKhiF8WZyLRJ6guVxEf2owMBGqjO5tRXF/OADjzoRRL3x3iMP6UO1o4/7mSGDp
         uUZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117123; x=1796721923;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nR8aDWFMExa6SHO3ltIKF4CiF+4Fehy6FjsR2b5UlJg=;
        b=mjAdR1GV5o6O65IltN37NQPwaK0NxIEpuXm/9SDRfpeybBbmOAFabPX5oNZWPUwqHK
         hcK7j3zYS+6+1G1qbF39QHPBv1PLZds27M0WpJCjpsWBRUQJUl8smbYcnLHnpJLmJRaL
         +cj7u8qizgsQ2giXBngxlTdmL5ZvmfPFdA5hRQqAMDI/y1QWDBeo7wWrbsN10Ts0r7CC
         5vGt3ux+Gl6QObNnZ3Yrj4c2ENAPsngyYQE0vzDOyfCrgrgOsqIn+S+H9DupUwIe+00B
         7OaOoUKdtffvfXJjOty2+hQhEGF5+BiOPYC5G5dLIDq1aw4VaYsdhZJGeaeukMrfa8gP
         Cm7g==
X-Forwarded-Encrypted: i=1; AL+hErE1Ebau/CYQSAwobXTePX2o/qXCNC5xRbCtnsD9+BYLhpaAp0W5OPwVEfSmw/RYh73Sh75+PAY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/mIdpyoGeMugpcqSC5agsRthjLzYn/Kzu+O1MPBLuhIMuHD3Mm
	Hb5lCKu4C8L8Fdirfaxn+CFdnOOzIcFrcuf03IYhZl2glg96wtFWIpRvhdawJqexD+70Rh6cccW
	VpMEl2wRrm077D/wk3vIh2tyI6j7euLBbUU8kiJxCzA1A+0Lq9UPasNyIRG1t4v/H/94Tew==
X-Gm-Gg: AZFdTZfLemrYjPayN9F0P5DusvAiEHck79SDalqOUpSitp0OW0VQkn1LVQ+ZkxkASUE
	Lt9VPCF3tKXA+mIWkXRgc9TIjuIeRo+ZGHKhSTxQmcssnPRqEGMp6LofTh3wDNy+D3bzT1DQIRQ
	7Qm5stTLJBtvl5CFmHoRZnMM3znyYM2lsqF911S0F+PDZKNkN5Pwf0UHo1Vcu9si3pHifQm+4qW
	/SeJMzYB+G1ZbiNTlrkBJE9qH50m7a6ygV+xQzbrvGprWTvuUuWI571OlSkl0oslABL2QxVPuds
	6PV2+3x6nlQ0SglUlgAemzIfnn8LJ3QLaHYHqzaiTu3C+6QOKE1Du9fGE4C27Y2L+XD548vGW25
	lde+upcNG4zlbNqQJdpGkENfGcrPt7+YKH9Ro2EseQkbeIou04WKAbiB5QMrohRRolRplEVd8UA
	tw4HCZnYQM/KS9tkLXfENYShWUtaA3vTfuanfjty76JA==
X-Received: by 2002:ac8:5752:0:b0:530:42d4:4c9a with SMTP id d75a77b69052e-55d76a72580mr700772961cf.44.1796117123528;
        Tue, 01 Dec 2026 01:25:23 -0800 (PST)
X-Received: by 2002:ac8:5752:0:b0:530:42d4:4c9a with SMTP id d75a77b69052e-55d76a72580mr700772731cf.44.1796117123066;
        Tue, 01 Dec 2026 01:25:23 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7889ea4csm304373521cf.26.2026.12.01.01.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:25:22 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 17:24:52 +0800
Subject: [PATCH] clk: qcom: camcc-x1e80100: Use clk_rcg2_shared_ops for PLL
 sourced RCGs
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
Message-Id: <20261201-hamoa-clk-fix-v1-1-5d38c3cdfa16@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAGOSDmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwND3YzE3PxE3eScbN20zApdU1OjJEvTZOMUk1RLJaCegqJUoDDYvOj
 Y2loAkEhOVF8AAAA=
X-Change-ID: 20261201-hamoa-clk-fix-552b95c3d4e9
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rajendra Nayak <quic_rjendra@quicinc.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        stable@vger.kernel.org, Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796117118; l=5784;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=foVpu8D/r8DIkP0V9qbj+mtFBqZIMTxDnGxLt/y3BqQ=;
 b=dywu169HbqxC42Y8+/KBLpnWPZglpco98tjwNy4/fJODbkiwtNc3jgvORY0mcsBCGHqOzY+Vx
 svvR4Hllz9JAlxZ7gLrASF9Zy5R6ftASnvYzidkxKGZaDSQ1JEZblnr
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNyBTYWx0ZWRfX9tXRDWxNdk/6
 BIbaxyD1Q9KPfvvOjm87/9nRnDhxjhj+nmif9uwxEZANEM4BglxV1IOuNfHBZxOgLhePfsVHZDt
 J9bEeyTsHWeshQ3T+/no9BV215+b1oJcc+NtaDO1Ra5BdnWhy2xwHGUR3dwG/Q764VTcf/ocQ9f
 MY4+SB8VquSdGbPw0xjlAGqD7uc7syJW042xfB1y8Sy2sA+BdPqaVIt4xdhbjhNA+FzZbMk9z4/
 9LvUgRCsjNy+havi0P180yH0EGRUsIlQo4HyV4C391ddNsduu5wps8YQqWLudO8nNPzdHpY9PCp
 NgusDa5d8SzLqfZJWP7o3lcQ3VbxYQHrtFtda9AplSi7zhWPQADJle+Q/QwaM86jNClz2RGggcG
 WRLbhqr9NngdTWRJ27/J8XOnKROA+IAwFCFVD3uXUIcfSqVGDXC/AFmEjDalE2G7gAObzyxPSVg
 /s0C+S+gblQIB73bu9Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNyBTYWx0ZWRfX9naOJm8jlynR
 ZS0T+zwlY4f3KjmXrC0mv/rzD2+4MGuI4vWkhXoLwuJXbHDqDOv94Ln9IF3KjDqDIu3K+imURds
 YZ/YffdMeGWbUmABHpJFM47PCiE+5S8=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0e9284 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=-to9cEFa4cuY3jGNckIA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: oZevRs4bxMN8EqajbizEBPxeoFAKAsyS
X-Proofpoint-GUID: oZevRs4bxMN8EqajbizEBPxeoFAKAsyS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1011
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010037

The camera RCGs fed by the camera PLLs use clk_rcg2_ops, so they stay
parented to their PLL after being disabled. Once that PLL is off and the
clock controller has runtime suspended, they are not restored on the
next use.

Use clk_rcg2_shared_ops for them, so they are parked on XO while
disabled, matching the other PLL sourced RCGs in this driver and the
same clocks in the X1P42100 camcc driver.

Fixes: 76126a5129b5 ("clk: qcom: Add camcc clock driver for x1e80100")
Cc: stable@vger.kernel.org
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 drivers/clk/qcom/camcc-x1e80100.c | 34 +++++++++++++++++-----------------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/drivers/clk/qcom/camcc-x1e80100.c b/drivers/clk/qcom/camcc-x1e80100.c
index 2bfd42904a293255bcc31a239b0078751c444014..b8d66db0bd65f1b5afa26055f093f54d9e566e1f 100644
--- a/drivers/clk/qcom/camcc-x1e80100.c
+++ b/drivers/clk/qcom/camcc-x1e80100.c
@@ -578,7 +578,7 @@ static struct clk_rcg2 cam_cc_cci_0_clk_src = {
 		.parent_data = cam_cc_parent_data_0,
 		.num_parents = ARRAY_SIZE(cam_cc_parent_data_0),
 		.flags = CLK_SET_RATE_PARENT,
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 
@@ -593,7 +593,7 @@ static struct clk_rcg2 cam_cc_cci_1_clk_src = {
 		.parent_data = cam_cc_parent_data_0,
 		.num_parents = ARRAY_SIZE(cam_cc_parent_data_0),
 		.flags = CLK_SET_RATE_PARENT,
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 
@@ -616,7 +616,7 @@ static struct clk_rcg2 cam_cc_cphy_rx_clk_src = {
 		.parent_data = cam_cc_parent_data_0,
 		.num_parents = ARRAY_SIZE(cam_cc_parent_data_0),
 		.flags = CLK_SET_RATE_PARENT,
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 
@@ -638,7 +638,7 @@ static struct clk_rcg2 cam_cc_csi0phytimer_clk_src = {
 		.parent_data = cam_cc_parent_data_0,
 		.num_parents = ARRAY_SIZE(cam_cc_parent_data_0),
 		.flags = CLK_SET_RATE_PARENT,
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 
@@ -653,7 +653,7 @@ static struct clk_rcg2 cam_cc_csi1phytimer_clk_src = {
 		.parent_data = cam_cc_parent_data_0,
 		.num_parents = ARRAY_SIZE(cam_cc_parent_data_0),
 		.flags = CLK_SET_RATE_PARENT,
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 
@@ -668,7 +668,7 @@ static struct clk_rcg2 cam_cc_csi2phytimer_clk_src = {
 		.parent_data = cam_cc_parent_data_0,
 		.num_parents = ARRAY_SIZE(cam_cc_parent_data_0),
 		.flags = CLK_SET_RATE_PARENT,
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 
@@ -683,7 +683,7 @@ static struct clk_rcg2 cam_cc_csi3phytimer_clk_src = {
 		.parent_data = cam_cc_parent_data_0,
 		.num_parents = ARRAY_SIZE(cam_cc_parent_data_0),
 		.flags = CLK_SET_RATE_PARENT,
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 
@@ -698,7 +698,7 @@ static struct clk_rcg2 cam_cc_csi4phytimer_clk_src = {
 		.parent_data = cam_cc_parent_data_0,
 		.num_parents = ARRAY_SIZE(cam_cc_parent_data_0),
 		.flags = CLK_SET_RATE_PARENT,
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 
@@ -713,7 +713,7 @@ static struct clk_rcg2 cam_cc_csi5phytimer_clk_src = {
 		.parent_data = cam_cc_parent_data_0,
 		.num_parents = ARRAY_SIZE(cam_cc_parent_data_0),
 		.flags = CLK_SET_RATE_PARENT,
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 
@@ -942,7 +942,7 @@ static struct clk_rcg2 cam_cc_mclk0_clk_src = {
 		.parent_data = cam_cc_parent_data_1,
 		.num_parents = ARRAY_SIZE(cam_cc_parent_data_1),
 		.flags = CLK_SET_RATE_PARENT,
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 
@@ -957,7 +957,7 @@ static struct clk_rcg2 cam_cc_mclk1_clk_src = {
 		.parent_data = cam_cc_parent_data_1,
 		.num_parents = ARRAY_SIZE(cam_cc_parent_data_1),
 		.flags = CLK_SET_RATE_PARENT,
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 
@@ -972,7 +972,7 @@ static struct clk_rcg2 cam_cc_mclk2_clk_src = {
 		.parent_data = cam_cc_parent_data_1,
 		.num_parents = ARRAY_SIZE(cam_cc_parent_data_1),
 		.flags = CLK_SET_RATE_PARENT,
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 
@@ -987,7 +987,7 @@ static struct clk_rcg2 cam_cc_mclk3_clk_src = {
 		.parent_data = cam_cc_parent_data_1,
 		.num_parents = ARRAY_SIZE(cam_cc_parent_data_1),
 		.flags = CLK_SET_RATE_PARENT,
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 
@@ -1002,7 +1002,7 @@ static struct clk_rcg2 cam_cc_mclk4_clk_src = {
 		.parent_data = cam_cc_parent_data_1,
 		.num_parents = ARRAY_SIZE(cam_cc_parent_data_1),
 		.flags = CLK_SET_RATE_PARENT,
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 
@@ -1017,7 +1017,7 @@ static struct clk_rcg2 cam_cc_mclk5_clk_src = {
 		.parent_data = cam_cc_parent_data_1,
 		.num_parents = ARRAY_SIZE(cam_cc_parent_data_1),
 		.flags = CLK_SET_RATE_PARENT,
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 
@@ -1032,7 +1032,7 @@ static struct clk_rcg2 cam_cc_mclk6_clk_src = {
 		.parent_data = cam_cc_parent_data_1,
 		.num_parents = ARRAY_SIZE(cam_cc_parent_data_1),
 		.flags = CLK_SET_RATE_PARENT,
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 
@@ -1047,7 +1047,7 @@ static struct clk_rcg2 cam_cc_mclk7_clk_src = {
 		.parent_data = cam_cc_parent_data_1,
 		.num_parents = ARRAY_SIZE(cam_cc_parent_data_1),
 		.flags = CLK_SET_RATE_PARENT,
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 

---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
change-id: 20261201-hamoa-clk-fix-552b95c3d4e9

Best regards,
-- 
Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

