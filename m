Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134274;
	b=25XCDB49NIdwH2okOe88cPXIxZkOVgYwP77/mJag17+GT0kGhyRULozzOhqZjM2wTEzL
	 WCZkavrikTkplylsCPlpWuiiECxnlEB17JKkCFAHZ3b1jLrqrxQb512JcKzLhi3GyHIaa
	 tDqKymywfAKNrECK0Z6vrydSa2nVF71IgkjhPhs1LXDu+dUJPjfSYLqZTU8DcvcG9ybc8
	 sOf1KZs6P/Ypwva2TsDGv6lX1XK3L0RSvV89pWI4+7meFiuVOSMASIhiG65XvZE6foHUF
	 pmASZahZX9wg/ojigEF2GdkVv8863LxZXY+8Eb8nvFXXS0YkzPzJNYY/1m9tIWX0Gyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134274;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9utOgscl9rAxBvyvX1thLdWrYflRbA80eVxN3GASmSM=;
	b=j50yl2dlHXo9XJkIISSMXFe0C244N2S1FA/zowwAgHxQGY6aLbRJPe/fucXQqHSYevZx
	 Bs9HJIBssIeR0Ma63O2Z5f34YGFfumrqkOYYRJBTApv3ChulFBG2qgskRhyWLfz6jRHWP
	 8rWPB3p2UFeZ2jyp881s42lYsZhUfF2MCu3dw4DLIQRBpd+my3hPKzEdF9kMMf+VNbxxg
	 uoZrnUfkIorsvCeWaA26GY+gUecqIU8uoQ/DVXwXHa6joT6kZ/64cJU2boka4lHkYl34S
	 EjiEwAJPWQ3BXoneFU2e1w2ccvKJ1lyMLvDUN4Ob2LAu3KQZiS62j/VBXLcA42AWdhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C1xfPEyW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dgtL9d3D;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D6A4606A33F
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 14:11:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D6A4606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C1xfPEyW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dgtL9d3D
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1RNu799918
	for <stable@vger.kernel.org>; Tue, 1 Dec 2026 14:11:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=9utOgscl9rAxBvyvX1thLd
	WrYflRbA80eVxN3GASmSM=; b=C1xfPEyWycIAOHuo2SMOfgFsIe6kLEjAL2Dk56
	MeeUfPnguqwSwQEY0+VTgc9oxub+01MSrcnz4hJ6DHFbKFBr3knVXDAzSsMWCM8i
	VxoiNtw/5KwNAT9BCFaAdLsFI1T9KUo3/VRXd+BNZOJ53Ufw6gi8FOBa5BMM3n4T
	v9B8kmlgXXeRZJ+ZVoJxfrEeenD79vp1hkrvYPFgiYhT0mIcGW1X+WP3WLVvuc4J
	fr9M1/EakwwKQqaKX6Vf0v+Q+YtJVvjAD2FOAQKqIJIefovHo74lEMlFQ78atSEr
	Ghk1eYyQpvLLYvScAGrKw0UBDZ6tD5QI1Qop8UzY0XXUNwCQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth25w8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 01 Dec 2026 14:11:10 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd0cf3b1c70so7199087a12.3
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 06:11:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796134270; x=1796739070; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9utOgscl9rAxBvyvX1thLdWrYflRbA80eVxN3GASmSM=;
        b=dgtL9d3Dycus+WHbcspAr41c8yPL5AzV/Rozfy6VEiLmetmZaF/1rOAYJn+lBGzFow
         blmV1EzyHaV0yqOT/J49YXR0jfvMQwuLvwn2x3qYzUUVO8b2hl7eRp8dpM1Dpy3XKYv0
         XKGwuhP3HQnD5zpdU/X6NuXB3/YKEOAfuKEyFXWadoY2Jdam6wP2Xn13Xt7Dz399OIxy
         jdFvBRtY45ubP1HLHQLwN4xTJRS6eyFb3hD24OekJaUMXitItKNGfyqajBSI7WHDBowE
         zoWMHoDSJ1rJ8z6GhFO2lASnXzmAd8VFTAoqcFMmV/kXM0DoMK3kFMwYZJ2la4NT+f8N
         SY0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796134270; x=1796739070;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9utOgscl9rAxBvyvX1thLdWrYflRbA80eVxN3GASmSM=;
        b=C2EWgBLaJZOHYlyetufx2ThfBuR06wIFrDMDRoLv1VicUJfdqMYWvRff8U7Cv+6kAL
         tTRHFdsjzUt0iK2tn+HqaMIylOsuNV1cVuYi3ohxBC/4jM9ti0Z1k/at8SRXab6BHbtK
         SVkrlQDX75+OjNmBqIitKEsAWi3g0UdRVW24zriVRtQkLUFA55FPAVzjwZnpTDgbSRsT
         d/v8M4RZjSEflJ8lKXhuBjQNWyKmiXT0kfpl+TGxv+YCkcGawLPUWTY2hYFwz+gb8HSu
         5gps6iFaCtFH2stxpT3/C2TvnRUCaY+GAVZAVPjAt2Lx0XaGlMIEErXbNc+yVHPJmQXD
         G/Cg==
X-Forwarded-Encrypted: i=1; AL+hErHPqBWR5hO+hVa0ooIMc0/0QY/IL/S5lxYMiojU4wkg/s5Qe0zg18M5f079lsZK1DXHWMUdY6I=@vger.kernel.org
X-Gm-Message-State: APuU4Z9hwmle07OiUyerDoj0TC6PEStbo2ScUcfjnH2Sy1e5pqURyuhT
	9M+hAT7lOhYMquDBLG/g8aqkT9Gexw7lejxtd4/hj8fzygjUCF9MtFYFDOEoHeuDQW3Dm4388gC
	RwGtcutsmaiuQrNtASPnoEprdaYeTW4pDsaGxow0ISBq5PnmowMhifV/D6l0=
X-Gm-Gg: AZFdTZclm1fhg+L0lrtJjRuN/0Z95LqhGVJkpWDDWtQmYqEtVRazLATyiXnOmXdRQxi
	4xxsY54SUiNSADl0WXkIOZ+kNglKwznbcDSvC9fOm5LWLXU/sBGY0FNdqfWovHlBkVMSg4KyfpI
	OeU9XpQiQal00gTlhDEHHbLorjLkt2GJyeMMuaVijQDQhf4jfqR30ezYZmJ7Qr4yQ75Wr5l6KUX
	zMOphOzdHHKpGiM68jBVnlshxoLVRvpqE3JSVlPJcUgr/9upU41kOskKXKdb3jko7i8+HUn/To3
	VbMoBLp9wPwXu2Ok1OojqfQDg78oUUbmCeH/UCoV7TObEZoTWu0lxFr96VNnUfU47xH4//1j+6l
	7wklOlC4xuKIzBvw0r7iCu4pIvwZmz6SrmVBLHymlDQbZk3f5HGsg9RXh9Enw+ByXq52+32hoKn
	PQPe/74gJCBg==
X-Received: by 2002:a05:6a20:2446:b0:3dd:85aa:452a with SMTP id adf61e73a8af0-4014b5659d7mr43157337637.37.1796134269810;
        Tue, 01 Dec 2026 06:11:09 -0800 (PST)
X-Received: by 2002:a05:6a20:2446:b0:3dd:85aa:452a with SMTP id adf61e73a8af0-4014b5659d7mr43157304637.37.1796134269324;
        Tue, 01 Dec 2026 06:11:09 -0800 (PST)
Received: from hu-vdadhani-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d0100ccsm20026748a12.17.2026.12.01.06.11.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:11:08 -0800 (PST)
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 19:41:00 +0530
Subject: [PATCH] soc: qcom: geni-se: Silence firmware load warnings during
 probe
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
Message-Id: <20261201-silence-firmware-load-warnings-during-probe-v1-1-4b6df2408f4e@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAHPVDmsC/yWNyw6CMBBFf4XM2knaBknwV4yLPgYcgy2ZESEh/
 LtVV/eezTk7KAmTwqXZQejNyiVXsKcG4t3nkZBTZXDGdda6FpUnypFwYHmuXgin4hPWlzmPimm
 RujhLCYTOnG3X921MJkA1zkIDb7/a9fZnXcKD4uubgOP4AJX0fU+PAAAA
X-Change-ID: 20261124-silence-firmware-load-warnings-during-probe-20516994cd0b
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796134266; l=1682;
 i=viken.dadhaniya@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=G/xBUKXJMT9+1ASONx5YWiEtehN5p2XhHU6Mhhxbig8=;
 b=/o3IyP9g9S0MzZsxYz7W/G9nVmS0gOZSIAJEj0GEut6AzYIOOjj3kSmOK2UEkoTCdgk+2U7TQ
 aua4eVGflPBAWFtDt52fMZSxYXXkqCx4TUShImVHA/8/PGJRLkC+1mL
X-Developer-Key: i=viken.dadhaniya@oss.qualcomm.com; a=ed25519;
 pk=C39f+LOIGhh/02LQpT46TsUSXRvBn9qXC8Xb26KJ44Y=
X-Proofpoint-ORIG-GUID: mMCjzK71Q8Prip2bo1ARpKPR5awUgYAq
X-Proofpoint-GUID: mMCjzK71Q8Prip2bo1ARpKPR5awUgYAq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1NiBTYWx0ZWRfX5EypTOyjCObR
 /kKnp0rydU4PKOVOLNb72bLti0ihj023COwqR10+94svy8ZXQUpTGySFcFRAwDMyEbPCaLOfbbK
 VQrtA9seqZtTynMh4o3ACjvsTWACV2s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1NiBTYWx0ZWRfX0iDjIms+f3TG
 MPHIZD+cBUU2G5ht2QFjoRXzPtUReaEKegBBN2Wlfk9r2/aqC2EXIAj7Nz28G6kZYSAMSa+V30X
 NX2BnNbA4FTb/tI3JEVZoiCPQ5k7Ovg3b/HJ8YuHgdgpqGzsVPu77apEY8gmlssMwGsF9CHZSaB
 ky987OnmzmIbbBTX4Jcz1eaWJIM7HT4l+DX/qC94+zY43J0ftyH3DAkkVd7zHaT1BnLExsXDqFm
 pKX3vn32VeLDgfEG3OOYkFzL2aKzyh8o5uCeR2WfE9Zvy8E/vVBtaqdhm46JCCZxtvLkdllqTBw
 nFlHS+N0wCPjahvkJFn5Z7rag4rjEc5QCz18kG3Iat41KMd9CKHsrpHBWPdC8kcTcDzA2Ml7Y9e
 MJzE2fVwojJ3b5HPyIvE0gZuIyReZDdu2seTvqlNQ0cY+8CxE/x7FgAIlgo4aE49sZMUU5F3W5m
 oR/apc8DPwgL5L8HN0Q==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0ed57e cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=_i-Ie95Iu8J9OoZ5McMA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010056

GENI serial engines are deferred when their firmware is not yet available.
Each probe attempt currently emits a firmware-loader warning for the
expected -ENOENT result, resulting in repeated messages while the
firmware becomes available.

Use firmware_request_nowarn() to suppress those loader warnings. A
missing firmware image still returns -EPROBE_DEFER and deferred probing
retries the device.

Fixes: d4bf06592ad6 ("soc: qcom: geni-se: Add support to load QUP SE Firmware via Linux subsystem")
Cc: stable@vger.kernel.org
Signed-off-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
---
 drivers/soc/qcom/qcom-geni-se.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/soc/qcom/qcom-geni-se.c b/drivers/soc/qcom/qcom-geni-se.c
index ee519108c107..5257ff7d7918 100644
--- a/drivers/soc/qcom/qcom-geni-se.c
+++ b/drivers/soc/qcom/qcom-geni-se.c
@@ -1599,10 +1599,11 @@ int geni_load_se_firmware(struct geni_se *se, enum geni_se_protocol_type protoco
 	if (protocol == GENI_SE_UART)
 		mode = GENI_SE_FIFO;
 
-	ret = request_firmware(&fw, fw_name, se->dev);
+	ret = firmware_request_nowarn(&fw, fw_name, se->dev);
 	if (ret) {
 		if (ret == -ENOENT)
-			return -EPROBE_DEFER;
+			return dev_err_probe(se->dev, -EPROBE_DEFER,
+					     "Firmware '%s' is not available\n", fw_name);
 
 		dev_err(se->dev, "Failed to request firmware '%s' for protocol %d: ret: %d\n",
 			fw_name, protocol, ret);

---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
change-id: 20261124-silence-firmware-load-warnings-during-probe-20516994cd0b

Best regards,
--  
Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>

