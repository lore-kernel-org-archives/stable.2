Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797188154;
	b=hP4l2cpoSXIeCmzmneolTlXkYzZwboGuyC3HO0eW8cZGJNv5CE3Zm36YAAKPb7ASWI1b
	 IZlsfhfwvLdHcqqqtDkBk2jXRA3dtoHidh8Lb6QdmDx/KPcP2JxxV2/bcYGjtSHfjHHiz
	 sexglOCfXe8EkW7XGslwgV5jcUU35BQpM6US6w3JqGRgiEuGqr64GKKPN0wa2ReFJo9bC
	 wUgq4hrUfsxd0c3DmXjrlo/DwUxsTd2NUuSkGAoG4naSl4v14hFgIJLhuPusRXHXIFMOC
	 x8onawmXDHb+Mk/vhtUYKWk5Bruyht8aIw5XqnFO0jBzope1NT5ncaexPEa1A0a+5ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188154;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mrUbjRjqC2FDcFQIXn5eOLpOsFmCmvTdXylhZS8H3xs=;
	b=sXUrc+7tRPlTTA095pefXSnLUK5BvgRt//JIbmene1dwyk+MxisVse6cOS5azyk2sLsw
	 8cY2akYjk0kUhXMOrAqpBG00AYyyKH2h44nIZGTCentk6Sh7J2LMlOY49Y8soS9TNpuDl
	 79PIYSuqsr30lw3W/kGhOYke0oi7Epsi/6Fl9d5A4eP/oKdO5MaqZdWnxMlFjWqc3yljh
	 qtY7n+jSAIjjJR0jtdYb8hgandDaRO2CW1sUo4hd+ZQcasIERbfrAmv6dvSBb43h5pgSq
	 20n+ECTSGIxWbYAgDTDBP/WBLUA0cES/mRq3w5+CdOII63TTPtYKEnivwG+KnhTbtVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ZLeROF/3";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dFgmy5Y4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96574606A329
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 18:55:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96574606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZLeROF/3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dFgmy5Y4
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BD9Rx9d009803
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 18:55:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=mrUbjRjqC2FDcFQIXn5eOL
	pOsFmCmvTdXylhZS8H3xs=; b=ZLeROF/3yFYVr0ADvNXNUWQG+bSpwdRDcbhyj6
	BM4LJ9vbWXL4Q6zfRQZuvHKCThI/lSgiwfUPRTgAgrnpNIVUGBdDjU40ib9xHza0
	Ild5wXZG7EwTu3j/o/ilzKyfcmZZF1La7eWdB4uVtJRxT/OBsLUf0RHxJiBXHFxB
	sr09FB28wjFYxcO9E/GNjfEI8GnPShQWg+YmxOg9c/gf0Eet2S77emC+y/IETwGb
	kx5Sw49CC5lk35EW6l86ZyvEkc+Ftsp1e8rPoUE/CL1okjRVjxlXLBe0kwcJXmIg
	KQOdv342vrBzUCtsDd+g194/TtutbZl2I9v9DkNDwxoixonw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjq3a2b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 18:55:52 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55eaf4e5730so11090851cf.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 10:55:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797188152; x=1797792952; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mrUbjRjqC2FDcFQIXn5eOLpOsFmCmvTdXylhZS8H3xs=;
        b=dFgmy5Y4KURKXB29W+yDJWGZC3Pkq4UeA0wHLNVChURkmD9gmpWh9VdEalwE1dto//
         HQARdnkxFgv3sHfoP6i2NGxvdGoBrliprGdP0OrkIrexkSKJxnSFpxkHyRC9qyfRmN5d
         kRBjDPD0g56ljuZiT6qzQ9kRXELbi5PjmGlQL+Qfns+m3uWhWQCsPIokVzNlLv+eNiwN
         mIFACFq85H7CPfZIsv7AqoQF1fBpj2vrYjGkC+2Ci3iYfokT1ykB5rRtddZdc8h97m2y
         n748EdBebQsQx8JAJK3x9NGSvP7+ZF13AIGc3G+8GafToZT+fTeL+op932YSqZV5HiU5
         TgmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797188152; x=1797792952;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=mrUbjRjqC2FDcFQIXn5eOLpOsFmCmvTdXylhZS8H3xs=;
        b=looitf5mV9uvas1/X7CeNIbe5Wt+D3y8J+qmmhJELzM5IVNqWURrgRLhBU8bcEU+x9
         N4drhinplmPtMCQeLdqjx0CRWeHHOBeMZ53tcm8sfzOT0dWdmS63wwzTvm7LOnwdhclH
         7wm24AxniYDTckPL5oqWO7W4mdn9tknuH5KBdZGK9i/1QotbZHX17DoEU4xHxuueA29D
         w9Ft/N3aqyk8ZMlqeq6A4ntl3zSUjF1hSaYYBuYX7mkjPGOLNxdnh6xEhgg/+YP4s7Nt
         OC+nTiKJSUOQ6OdTHmphbzMcfB/RirHHdDkt59msn5PcGC63dIILPaSEh9LGtjSzsYev
         tfAw==
X-Forwarded-Encrypted: i=1; AL+hErGii+Bkv25aTNuvyrfezTuKrMlVAOsiBE4jiGZrKJj+18yhQsgwKDxLIVxrAeqofy+OB+gnVIM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8I1F+tNxM02qN1iTsBlw/4YCgJi3P4cUnR/Ll8QkstPo42vuf9
	En3RgjPuKVqBmXnqfTwzke84YuW0pTp9jEIN4U1lMyyKZTVSm+b5mL/1dA/b08hScr+rmQT3x46
	QklMnkg/21UKjZ/fuNIVclvcMsMGwSzjpFHX5HmPx2DfcHemjckIm9/hejgY=
X-Gm-Gg: AZFdTZfmGYhzUDTUWqjJhMIpesXmGaxKrMXDI2nsRgakAC9C4oe4nYW+GkB6nv+hnA7
	xIIfU+Yof/8jinafpk99By5iTctow62tNGalgquBB5yVHMoeQGCJ5ypxMDZV78ROfoYXz7QdW9U
	GWPe1TcsnZIuXA8H722EM4OLbSXC/hXki3bjgROrs3pSkwPPK2cjEDhNTevnnTAIJ7nH9LGXvPM
	bLCqFvcB+5NcYe+7nVgVde1pyW263KT32aza6ex4JWaiq3gGbV7sjaQTEbtLN+JqurLGun4RgiD
	h62kZIQirjKy9YOtYuOcCjbwlmFMfPoo66UZTYrP/TMMfH/TXFRW1NEnnZEICpBDvfkZN61C7GM
	bvQt3Ai2L+2xpikPXBQYMJtGy7nN+1RZTS9Tmboggrw7rdPdKe+qEcssWVnXj6iGVjzrU5p/8nC
	kD19efWYK+2Kaekk8dZy7lkxh8b6RoykqcEIPynWRlEm6U7M9eCahdPbrV0aOwJQ==
X-Received: by 2002:ac8:5f94:0:b0:55d:17e:f7e with SMTP id d75a77b69052e-55eab5f74cdmr79876151cf.75.1797188151624;
        Sun, 13 Dec 2026 10:55:51 -0800 (PST)
X-Received: by 2002:ac8:5f94:0:b0:55d:17e:f7e with SMTP id d75a77b69052e-55eab5f74cdmr79875901cf.75.1797188151134;
        Sun, 13 Dec 2026 10:55:51 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b5bebf962csm5296301fa.12.2026.12.13.10.55.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 10:55:49 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 20:55:36 +0200
Subject: [PATCH] arm64: dts: qcom: qcs6490-rb3gen2: disable L1 for the USB
 controller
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
Message-Id: <20261213-rb3gen2-no-l1-v1-1-7cabd241689d@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIACfqHmsC/yXMQQqEMAxA0atI1gZMq4JeRVxMa9SI1KF1RJDe3
 Y4u3+L/CwJ74QBtdoHnQ4JsLoHyDOz8cROjDMmgClWTIo3e6ImdQrfhSsi2Kkutm9oMBKn5eh7
 lfH5d/zr8zMJ2/08gxhvFOJ/hcQAAAA==
X-Change-ID: 20261213-rb3gen2-no-l1-ec5443396bd1
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1392;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=3kWZmoRKMjLIKzEpg1X/lvhrlC3BuBZiFeDRUzclmY4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHuotApZOfBZJ0aK7JIyGJwp7YGESVnLNpXTtv
 pXRdFlj7NaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax7qLQAKCRCLPIo+Aiko
 1YjZCACvYaSMQs/CaUTaJX4Sw8N1F4ZENeLbY692oYSGYLsndyynBrqERKpbfOpu5DN5CxVrHDw
 FYqK7vcPom9aIxo37NPZJf+OZxYmpwVRy8fUbGmH0ZYCoRiv4ZnKpdraOQKlZGSuMdPi6i1jLLm
 N+jNd9Z/W4bMulxfJ1/srRx35j8aqD9t538BmzB9FO5gnMSoIVPfoVdNFyVBcsfOsdf/WA932st
 mdoBdf1P5asArgHp3dx+MyGWfDcxxgHucnIvuYLTUbEs86b5XGfm4ax/8nBAhk0GKg7Mgxu1Nk7
 kG1c9ZYaLZ7TIkjtaxrfA3hnVuw45QIKq2T84uis4rhYgrBY
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA3NCBTYWx0ZWRfX4CveCLZLdiwS
 XkUyPil8JlaO50SJCpSIJwUCOvt6+87DeCT7J/pup+EU56RHYulMV2gsTekJRWdZXmBx1rw6bnu
 6PQEtCJ6Z/5BVMtNy3xLZmQE0r9jRaGSfqvykUvtWCisggy1IBCvtY/7H5MAdgb1TCYsQ1BW3/Z
 cRk9N6SEGqjaSsVn7xfL+49RsTUWQ6RU9HTdI6rUPEOt5EWVn4xP4sckfYnpk3dvZfoFhfbZPOM
 raxSCZlFDXYPgEZZW5CnhHG99wUlvZXJw+6TIa1eKINolqt4zY7o7xMbD2bT0U1Xp5NxqfTZ8VS
 wkFYcS9KzhI974apzEWZCcBUVNJu7U2zpt6gkSb1tinHK6qDi+sKZcx4h72Fa4tHKK3njq63+7v
 VQV6ikI1TQWtg4da1N3pgMc3eVSsPWXGXa0yeH0FII2tWAdmU8vuZ2rDadxOAhUxf9mSYfAruQC
 gAxrA6nO6Fg8ZNhWucw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA3NCBTYWx0ZWRfXw563UPFU1lLi
 bYd/rfdPBYNpSaFRQblRTfFOpZlZgAqFBH60wppUDoyTaXGgGubJThHYzuUiKzgoYXcu3GYpTDX
 C/iwYePuT3foZNMdFZut2h8w4PaBAuQ=
X-Authority-Analysis: v=2.4 cv=MMz1C8Zl c=1 sm=1 tr=0 ts=6b1eea38 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=ryBuhyfij4G2Y6sdVagA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: WwHLlqdopocmlifmWKodAaKI2-5hgdpg
X-Proofpoint-GUID: WwHLlqdopocmlifmWKodAaKI2-5hgdpg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 suspectscore=0 spamscore=0 malwarescore=0 adultscore=0 impostorscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130074

The uPD720201 often dies while its hub is being enumerated:

  xhci-pci-renesas 0001:04:00.0: WARNING: Host System Error
  xhci-pci-renesas 0001:04:00.0: xHCI host controller not responding, assume dead
  xhci-pci-renesas 0001:04:00.0: HC died; cleaning up

This leaves the board without its USB ports and Ethernet. It doesn't happen
if the link to the controller can't enter L1.

Disable L1 for this link.

Fixes: cde64269eeb8 ("arm64: dts: qcom: qcs6490-rb3gen2: Enable uPD720201 and GL3590")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
index 6cdaf5d23546..d2c4fe31d84b 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
+++ b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
@@ -914,6 +914,8 @@ pcie@2,0 {
 			ranges;
 			bus-range = <0x4 0xff>;
 			reset-gpios = <&tc9563 3 GPIO_ACTIVE_LOW>;
+			/* The USB controller dies if the link enters L1 */
+			aspm-no-l1;
 
 			/* Renesas μPD720201 PCIe USB3.0 Host Controller */
 			usb-controller@0,0 {

---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261213-rb3gen2-no-l1-ec5443396bd1

Best regards,
--  
With best wishes
Dmitry

