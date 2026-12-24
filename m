Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083148;
	b=u1GSwpeiMnZaOsC0RovrOb4Iq3AIxkpSsiCQVzhbRoVaMY6BTBnl5rlZ1WU9ml/8oDVl
	 5R/c6sOGEgHEP+5I3XuDi2POf0IPV8+fHUEp+dd6Ju5v8Y972gSlKTf4mByPaZ4vVOuNr
	 VZuD0+zqnJIDtPwTsIzMO0RC7CWm92YdrNsRCZ9mvoJ9QDGg2jlZiVcUHaDhFsVz1mLx+
	 vq4YIdPFXuVp29+Q/XsQdeQJ+Cc+0TW4hj27gPmZ0gPUw4zHFWgwLtb2QO/yKIOFLa9PV
	 d/e4WyaoENoeuPb2O+BPwoFT5zTp0E3Mt60SoABH/9zQkx6LGHebkkYUI1Z9SBp8V9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083148;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3D0atcA78NkUMRBAy63nkgnzkeFqfwkxO6PsjhDeEBo=;
	b=qlR0Hx+w/LuLl4EmMyJP8Jt6GOK9x73QTKv5d1jZH7Mx8ku/Vh2w+ABzqu6tajaRe1PB
	 4krD8cbD0CjtZPuv19xzR6b9A7rbAbQx1fjtPbzVqVzYFHZWJeIrTSIprCsJcq5Nr29xG
	 LFN3EqlYYDviFLIPSjLAiwNdUKVAAYgDm7xApWfAKkLQRr2cARK5IK9QBg4x3lLXyOHak
	 y4TV6AEjsL+HPkXTTgS4J1LVYXxGqcBbGjWhnRuZR2z/pHHx+P+p0YBxI+0g8xR6neN4D
	 rMItzM1qVTJEitSSaB2NvGttbjv2dUMLIPpl/mRAYnGw86kOwZMS5RLhoLs8XVAkM2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="PDM31Hf/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RLOQwbOG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70CA4606A336
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 03:32:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70CA4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PDM31Hf/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RLOQwbOG
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO1aAWE1772337
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 03:32:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=3D0atcA78NkUMRBAy63nkg
	nzkeFqfwkxO6PsjhDeEBo=; b=PDM31Hf/l2YADhVOsO0bg2rz1IJTnvr+jOSr7A
	axxC47adMUh1+qCPeqVknzxQNNthpqn0vK7A/cdr4RqEs51xKk0nxhXBAXzAxR5A
	FNDFtPfj/oN7QFVkq9+YZxyOfzYg+6wpYuItAwDMFXazI+929APIXWxGNnRilrDL
	BNHnMH5r5UO0eRdEtLWikIFXl7KHIuUYSzrYRaYjkwre7VbVolSBblRbMFn0kpEx
	4AjDpZJOm+oocwehFZDG54UJ1oFyJpQrAlYPPMjzP0m6fnbzrA9Mssjx5ut2Kn+m
	86eiFAM8FSlt+B1cNXdIHNAqmkK0Xz0frtim0rbemZyWvuFQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw70u9e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 03:32:26 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9525571f5ccso588192285a.3
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 19:32:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798083145; x=1798687945; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3D0atcA78NkUMRBAy63nkgnzkeFqfwkxO6PsjhDeEBo=;
        b=RLOQwbOGj4KxVO1ovfHUUyYlgR5L+IDed57NMcWY0S0JHtAchBVlusLduQTYT99c9D
         O5NUENH3a0T//gnJCmhpu7qM8A+hw3AZ4UJCedm20QEtFaKYD72+EdgYkhuc0mMrnaFR
         xidm98HfMPRzBcxDkQSD75PHHvVzR8q5JbCpONvHd+mV4L7uG/tRFlOWUB422QarUZ8w
         4u68dWWztZIXRF+MuYYn2c90GJnURGkBO0OUnxM9nbBu9x1+BU13caUYlQSc7hTvnK9A
         jcBgZjmWpWJe/drCQZ+KMsaqqBBYHZzD2j6/au1apD4+YZIRB7x4okTG2SYZLq2g2yst
         1mlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798083145; x=1798687945;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3D0atcA78NkUMRBAy63nkgnzkeFqfwkxO6PsjhDeEBo=;
        b=ZCERCZZBXfMEtENgHAvL8R2OoWsTeOBmSw//W/HdFnI+/vdCPkTvlLQ/b/ScgZvrST
         ctVU1o1bwt5a+CAKI1fZKataKAw70rtU2ZWfOO8X7vuilwhQA28jPWJQ8aokcxZW7jV/
         YtzeIcDmfAq1zth3l46vwC+h9XubAeZX0yI8RbSfmrXyrVxqgyAA5eI1WXKy0kK3pEzk
         yLxu9sNRuhTs6hAHMVDTy6z6mPq6j+wXpne7gcUZqTTF72eQ3m6xNs9XPpftk6dWJXIr
         GDQatMjFanSheYE7KAg97xQkCI1WLYSdVtel6KHDYiKU6MYrB8LMeC4dETLZAPGjt73b
         jyIA==
X-Forwarded-Encrypted: i=1; AL+hErH24YECGgrzAVtPDYhjCSq3bwA7zWEx82+8mmwZzGgz8KYPDRfe6LSq67If60wNfd7roUS3iEU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgxiZ0hls91qwobrCYzXB18PvuKN1+j5SOrl1KcobeLt0tt7IX
	BOAoUGdq9BbG2vyOXRwj5XWx33AM7yOr3dHQ9tkXOCe11ixu9zUizstRYNKs/YZjcHBoJ0vdAUq
	XU+lMQcPI4MEWy8Yl0BK1JA6Huw+rFWYmpaMQUc/XnbDsrqN95L3f4fXuoY6wEDdmo88=
X-Gm-Gg: AZFdTZdvtDilT7+BAPhu9MxRewa91uEp8eUdDV6t8vdkG+jBLgDFTDTn4ooXmmITSCL
	NL5/xCXbtpNAsnIPW581xfnWLz/NRzxmikk+wMUsuN5hnUcxzI6zDh0zLbMajgVQXE/Ok2XEo9d
	0cF33yPtBuQaUavAkd90bLAdDuRYSiaCz4Dd+KhLLG1LsoW10bPHLktxtC1pi5QYo66mt4eCpzQ
	c1cWEZ/acOb3QXs2cywyHlE5MjtUAaa4IkBHOJqVGtFvXcbmqjZ5YxliBgNDI5Zq8jcFAdh6A3P
	rFA4eqlU8D1p6Q1WtBf0lWd9p66en9GMs3/ODF1fb6dED8LW6Fre6WY/UGWYLtrBUugSCATDsPi
	XzYBlEK7Rpt/kB6MdEeLYqCLmnWx03bJUzCnsXp7GvxeU3LLaSWSoPGDtuQFQ+Xkmk55G/I91Oy
	Tjbsnbs4KygeX1i1sC4+0rHjnp81uYasmZyZkB2o6rLeYhQ2njgWtfj0gMaq5+UXj5fcUBqLiq
X-Received: by 2002:a05:620a:4448:b0:93e:c12c:f148 with SMTP id af79cd13be357-9562bf09f0amr1253833785a.82.1798083145567;
        Wed, 23 Dec 2026 19:32:25 -0800 (PST)
X-Received: by 2002:a05:620a:4448:b0:93e:c12c:f148 with SMTP id af79cd13be357-9562bf09f0amr1253830885a.82.1798083145144;
        Wed, 23 Dec 2026 19:32:25 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b8b3fsm2833270e87.27.2026.12.23.19.32.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 19:32:24 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 0/2] arm64: dts: qcom: qcs8550-rb5gen2: drop PMICs absent
 on the board
Date: Thu, 24 Dec 2026 05:32:18 +0200
Message-Id: <20261224-rb5gen2-absent-pmics-v1-0-70304eb7c0dd@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAEKSLGsC/yXMwQqDMAyA4VeRnBdYw6zgq4wdbE00Aztp3BiI7
 27V43f4/xWMs7JBW62Q+aemn1TgbhXEsUsDo/bFQHfyjuiBOdQDJ8IuGKcF50mjofgoXpqmFxe
 gpHNm0f+5fb4u2ze8OS7HC7ZtB61HoXB4AAAA
X-Change-ID: 20261224-rb5gen2-absent-pmics-f6cf6f77df1b
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Joe Sandom <jsandom@axon.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1610;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=98pIFbVvXUsk3O+g86HkXMCCidjcxYq3RPniImykI/E=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bOJJf+oDjGFTWhoafUNBeHtS8WN2lZ6RIoa3J57z5T7
 +0/35/qZDRmYWDkYpAVU2TxKWiZGrMpOezDjqn1MINYmUCmMHBxCsBEXPg5GLo3OBot39fwKFAp
 XN/Q20f3jLbEhNZOj4WHf554OlfXsJ8hflrBkwbW15ceuzTKZRfH+9w2kn5k4zbJPHN7X4ECf7C
 Hko1QkdCP9Y+KPohP19inIXU98U5Y5Hrxpecayy2LBDxsnDIPSi8OUk0K6ZfZvMi2azNfymueXT
 3OUZofIlMV53+4973P2kLh6ROmXEm9qfenZr68M31+r6CJ0p5/QW5TDq+cX6steS6kt7vc/uPxQ
 6duWyfNPfXRrnrHxIIup9L9zHH9BmknOGRUizZPdb+13Ghedv+6COnwz48CvXcqmGX/f+Ifd39J
 c3FRgt+WfRf09aQ0pZYXJSlP1WgUCr6y6FDdGTO9azwA
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: Mv-HbJ358530LsrNCwo2CeJXJ-g8k7-6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAxMyBTYWx0ZWRfX+/dUIRpvmczj
 Hxr1H+1xty9oykpfUgokGusOA00IWAPBH8jeMKq/5SxO6oqatpJ1qQNzk5YGL8HT4LFKRDzieXq
 dkCMQb4QuiC2B0+0W+cNDC3alzG97qVx1cS8K8WvwkGKQte2gmV872C0tnA0IkFmth3gClEm3g3
 EiiKhmYmXJzpSgiDiPU18EpruSjvafkT/5KUt/OjY8fiyIjf47M2HSsPWlymdhKm9Aws60GxX3Q
 a30kMYz5gdZ1mJoY6ViGKq7Fmt+7mstJeCqG4QHhwjRb4rH42DbZiJuj0pLi6qwfXRdjqD+CJrY
 7EgJgSkB+yTQhrdXBdkwg/j+d8MQ4FIg08j83ae4323qWv3iTeSx9was25ATdR8M5k1ICTg36ld
 goc9z7Jhw6nIGgHB4IT30jZTzJ4xczrxlmWEeEhWsz1IU8/7jUOkvfsD2H0HlNuWnSVhXDayI7e
 Hg58kMhiSXzfdJc+Lfw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAxMyBTYWx0ZWRfX+Lb68WcY7PYl
 6gI6bzx7jzEdnidyhSrNGmYEHFwe4sEQfFb3VAWz2ZaZfPQ726uVKTACVkEDuoRaS7MeVjs4A59
 RT7FYM+cblHS01LtjFeQ/ZKMR1LtGjU=
X-Proofpoint-ORIG-GUID: Mv-HbJ358530LsrNCwo2CeJXJ-g8k7-6
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2c924a cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=1KHgKJ0_Co2gjVTHrvMA:9
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240013

The RB5 Gen 2 device tree describes a second PMR735D and a second
PM8010, which the board doesn't have. The SPMI arbiter warns about the
failing transactions at every boot, and the PMICs, their GPIOs,
temperature alarms and the PM8010 regulators fail to probe.

---
Dmitry Baryshkov (2):
      arm64: dts: qcom: qcs8550-rb5gen2: drop the second PMR735D
      arm64: dts: qcom: drop the second PM8010 where it is absent

 .../boot/dts/qcom/{pm8010.dtsi => pm8010_m.dtsi}   | 45 --------------
 .../boot/dts/qcom/{pm8010.dtsi => pm8010_n.dtsi}   | 45 --------------
 arch/arm64/boot/dts/qcom/qcs8550-aim300-aiot.dts   |  3 +-
 arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dts       | 70 +---------------------
 arch/arm64/boot/dts/qcom/sm8550-hdk.dts            |  3 +-
 arch/arm64/boot/dts/qcom/sm8550-mtp.dts            |  3 +-
 arch/arm64/boot/dts/qcom/sm8550-qrd.dts            |  3 +-
 .../dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts    |  3 +-
 arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts  | 11 +---
 arch/arm64/boot/dts/qcom/sm8650-hdk.dts            |  3 +-
 arch/arm64/boot/dts/qcom/sm8650-mtp.dts            |  3 +-
 arch/arm64/boot/dts/qcom/sm8650-qrd.dts            |  3 +-
 arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts  |  3 +-
 arch/arm64/boot/dts/qcom/sm8750-mtp.dts            |  3 +-
 arch/arm64/boot/dts/qcom/sm8750-qrd.dts            |  3 +-
 15 files changed, 24 insertions(+), 180 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261224-rb5gen2-absent-pmics-f6cf6f77df1b

Best regards,
--  
With best wishes
Dmitry

