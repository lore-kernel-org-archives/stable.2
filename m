Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812285;
	b=29fRyhDJmJjEroZqiizTz9k1G08QbLb3aELNZmlXd1Rfz7aZo1fqaRYHp7q7qTX7IMhy
	 kDhZma8OKHhckBQ3BCLmIfqqgv3DhvMB9iNV55tHiTVPLx2Fd+B74v1egARdKT+DiOQY2
	 C7rhKUZBC8LTO/iiwJ1aG4F0K+hQP/z6WJGuLCD/nwX+wJ+Y+skcQ7tgkk7D53yzU6FqB
	 sFernEeKwTRrpowjTmKyvk+Bw+S1ExXWvFkg7KtTaKoA7Ku7UsZI4+oBYPULrYjZrPBvR
	 pnlS1NvHtp5b9d3N1g7QranjtxGN1xkQEY20ge56Mpcnve0sAXYZTzb6K8ZzRC2PYCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812285;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dTUAfp30W4fAutHC4CZRvXzXGqEGBoh4UERd/OBstT0=;
	b=z2uVe1S0bKI3KHEEQ1fW0JSCWZ8WoDkr6q54YZiaq/3PYZupYTrdFSQTPNyAltJ/KjD4
	 t5KxGotQlHJtOpuq5B+zTb+apwJynpkhqbaEHMxttpo1vwaqBQy7/isIyJTeF3Db8XhQM
	 r2EjwmRcyy9aRADhGFcSISDvyOd/D7iw8svdLbb786eyGUja+kXXEizRrUKPPbwUuSXIh
	 pLGtXJ0ezsrJqX9hTIwX3AANO1rD3MQhTCjz0aG3ofxc6CM4vLR9qyqBvObcTh/NolyjF
	 ZEquZQzE1UUxsoQdnWnP69B7cQs7y8M9FmIf6JHaAlAsif2ZfUZMKs5pEgjoNQKIpUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BdPkf587;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FnbCu8Av;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FEE1606A68B
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 10:31:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FEE1606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BdPkf587;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FnbCu8Av
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASU2o3665877
	for <stable@vger.kernel.org>; Wed, 9 Dec 2026 10:31:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dTUAfp30W4fAutHC4CZRvXzXGqEGBoh4UERd/OBstT0=; b=BdPkf587aTLHKYWP
	fEJCHuw63Q/pa5cHlUw/Ihe1mN90UPLJXTgjwGYZa60SqiGkGhOcgevsjSwwPVZq
	8JE5NuT+Dypz6DUh54n7Zvf9fDBuMGe5/MipHPEoZssO5Gn/OWA+NXgDYTtwV88Z
	t7hRQxVORX7bftQsMpWSvQCjphluVLUuuOmhfiIXbhPRBcTmicXvYFAEqX/jtXi+
	KpQ5FRabMp8caq73h1rBW0gNjmLlautbFz4vytqIPXfBcxx4SgjsK1DBhihNuW7Q
	BB9HO7W2JM0Nq8FEGGHUWW5HLezWPCzfr3LHQj88W1j466pnHXxyHZm6ThW9k43H
	VsIzZQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9aa1x6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 09 Dec 2026 10:31:24 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41f4ca1bfso803886a91.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 02:31:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796812283; x=1797417083; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dTUAfp30W4fAutHC4CZRvXzXGqEGBoh4UERd/OBstT0=;
        b=FnbCu8AvVwsV6uDTW8Vzbka/4B/2wW9Eii/5+phE5VTZAaRYtDvvphNRwCERSQS3+X
         pOxnT/iVZnXnPaKI5hAsixgPnqRGyhV/yDSfmXsLMu05YYt2o8rLZA/BkaeR7tTzSUrG
         8JHGPI1EWpeocxdeBriFiifzRDdbcB2j+CvHZHcFJzdnsrsKydmc+sGX38VFluuLZb1x
         ZYjSOoRMK9BxKByt7zlaRz4AkukICtoYaIP+ylnVnBu7LjR3H1Af9ARhcL73D9qYMYRD
         9jQK3osEjODPEHflOeFWbomuMFjc/yduBesqdyI2YxS9JdL2/98e98Rpk3WISCf4RmSQ
         FUKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812283; x=1797417083;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dTUAfp30W4fAutHC4CZRvXzXGqEGBoh4UERd/OBstT0=;
        b=DZonzG0JZOgFQ+AIOhsRm1YvdsFC4ygy4HQ00QHt1LTXjjfhiBkBzD7ON1mAM9JOwA
         kB7bK1yVk0Czx6PnVoy/3ethWeKCNFH4Qxbbe59RkYknxKV4egTBPDgNBiD731zK9P98
         BOlshLxoAuZ20NgLHFEDNDSUueggECKk6Mlq2YOcrV+u8Qj1pI0DgddZBArKxF/QQR6B
         CVVePAUCayXEAtmLzyFt8NBzeeJVzntbZxQlXiwB2nTuF/qzfgvdeX3aQp3ugMY7sWar
         4N/r0Q8mnF9ZWk9rmPOz5NgnGJSuAs1XAMQdmOqU+udEm6yZvuznFMFaVJG6o/JTEafe
         MJbQ==
X-Forwarded-Encrypted: i=1; AL+hErHxujrLk8j2vn9ST1Zydvxo3FatfMJ+eQ40YOL1bYoK7y7xwWiCN0dHkDpe/HztZUF9p0UrDCI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfk4IcMiK2M+5Eu1HTbdvx4tmKd6kTQ1RMrKbh22wC2w74XMDI
	v3jHSHu2Un8nEVAkUKiKAfM/aIpSSm2uVj7B5wPdF9PxJsowZGk8ctVEDv4D+SnG36d5mHP5p/t
	5SBU7TV26GxUsswVUHcU42xKLE3z9+SxpMZDAwdyys1sTPJC8w881HxBC+1Y=
X-Gm-Gg: AZFdTZe+/6KO8cFkjWosiXRZcbA2RYsWlet+xu0lw7HfLAgN5aiRX1pTcGjtPOMRKDw
	YxvVYSH61mijAnz2HXWyD8Agka0knGQ47pi9NDLzfXrXZJTh0600XR3zSsRp/SyUR6j4NwtMEzA
	Lm3WKtVL9WlP1xk4m0yUWldjG9W8Bwd5e7w5SQJRtR8ErTA9+lWmNq4viaMvRDDthcqO3j2vw+G
	4GeCE1qURinFYU4IaTc4Omzo+wup+gHfTzeq1T3tEAsXn41El7FQbIFctFi+v4/fhAXWOEffr8i
	TvYDBF2vneLQ5BLvebywLil4zidmzCsO9Z83PGSq6gr+s8ncfxF3Z6htAyRk1IYIA/DkryQ6ZQC
	MSwdLEx8tHsBNRnMrqV+hm+6oz96jSQIhoKoIXtUj2llaXr89syITNHHgyDzsVJ6W4wB70gUqpw
	spTYI8C+l8gw==
X-Received: by 2002:a17:90b:4d02:b0:3b8:5f5b:4cf6 with SMTP id 98e67ed59e1d1-3b86f397b42mr2553217a91.19.1796812283157;
        Wed, 09 Dec 2026 02:31:23 -0800 (PST)
X-Received: by 2002:a17:90b:4d02:b0:3b8:5f5b:4cf6 with SMTP id 98e67ed59e1d1-3b86f397b42mr2553190a91.19.1796812282636;
        Wed, 09 Dec 2026 02:31:22 -0800 (PST)
Received: from hu-vdadhani-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb1d37dfsm1438719b3a.19.2026.12.09.02.31.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:31:22 -0800 (PST)
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:01:11 +0530
Subject: [PATCH v2 1/2] spi: geni-qcom: Use dev_err_probe() for firmware
 load failures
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
Message-Id: <20261209-silence-firmware-load-warnings-during-probe-v2-1-191c705985e5@oss.qualcomm.com>
References: <20261209-silence-firmware-load-warnings-during-probe-v2-0-191c705985e5@oss.qualcomm.com>
In-Reply-To: <20261209-silence-firmware-load-warnings-during-probe-v2-0-191c705985e5@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-spi@vger.kernel.org,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        stable@vger.kernel.org
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796812276; l=1272;
 i=viken.dadhaniya@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=IBj6j7Lu1xwmORUP7TC//rkPO9O513P1HL9EFpfEQfI=;
 b=ccmKv1L/PdXm1ICPFDJlU7Vq9SLc1C1+yo981H9wBcoQRd63nkEmctFkVirJs6jRJVlEk1UgE
 ZwvB0w3kfSAAvaa7IBa+OkdIGPyCwHXt0U1cPk8U0E/+QUg9BvIs3a+
X-Developer-Key: i=viken.dadhaniya@oss.qualcomm.com; a=ed25519;
 pk=C39f+LOIGhh/02LQpT46TsUSXRvBn9qXC8Xb26KJ44Y=
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b192dfc cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ap55yCrPrhzqs2zhUgkA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: iEM1PRTCad3NoV-Xs7NQpTfuZMgmME4l
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfX5YhBQrcNAVXX
 d99nJftqkpEPNlDRZPVV1gaijKPz334efevvVAouVoYLVpksa+YWgS43saeRrJz9oOMVYV68dfr
 l2nZQtJLUW/YuoYlnYWf/aali/XG/3YB+YD+qi8/QdB5WFkGB4zNj2kgZwdVFZwyU+KJRCB+U6E
 l9hlR2InzGTE4jD+MuVveipfmQJTH4jehLBosOJXs2cTO9N66UDFEbppaPJ5b8GJroI2+72pbph
 uLAywIZTrA6I/fLpJ+zTHQEx01ZiVOSpf8XUWgZApaqoRQ+MugFx+6w/4lp0cTsGF7q6TPed3Yd
 VQgfVADIUDLzpp5Y9u1CzHmnLfkSkYS04Qtkr+j+EmL4fWO01jlpcQmgczpJEgq8QjHUtveNkDk
 HspBh7M0Npj1/tRjRx6/w9O5IP4xYM/+W9shYq06HLBPBfN+x8ca0p5ezTLZXul3XbkBTSQCbkJ
 4HDHCNB5MtpXaTsQ0Fg==
X-Proofpoint-GUID: iEM1PRTCad3NoV-Xs7NQpTfuZMgmME4l
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfX+z2RAGEFbeIe
 CxglCjwlRFHBDBoQy2SEQHtIqO1KBH9KQyZUwp49JbjOiKZpRfj8OMBqv3iXKDFAyLoNZu/yZ3j
 FKRxutf/eVjymNHc1eL2gn9L42SlhCA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1011 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090038

SPI probe defers while GENI firmware is unavailable. Each retry emits
the normal-level "spi master firmware load failed" message.

Use dev_err_probe() for the error path. It records the deferred-probe
reason while logging -EPROBE_DEFER only at debug level.

Fixes: 99cf351ee1c4 ("spi: geni-qcom: Load spi qup Firmware from linux side")
Cc: stable@vger.kernel.org
Signed-off-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
---
 drivers/spi/spi-geni-qcom.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/spi/spi-geni-qcom.c b/drivers/spi/spi-geni-qcom.c
index 6dcaa31b3304..5bf3461ad313 100644
--- a/drivers/spi/spi-geni-qcom.c
+++ b/drivers/spi/spi-geni-qcom.c
@@ -640,10 +640,9 @@ static int spi_geni_init(struct spi_geni_master *mas)
 		spi_slv_setup(mas);
 	} else if (proto == GENI_SE_INVALID_PROTO) {
 		ret = geni_load_se_firmware(se, GENI_SE_SPI);
-		if (ret) {
-			dev_err(mas->dev, "spi master firmware load failed ret: %d\n", ret);
-			return ret;
-		}
+		if (ret)
+			return dev_err_probe(mas->dev, ret,
+					     "spi master firmware load failed ret: %d\n", ret);
 	} else if (proto != GENI_SE_SPI) {
 		dev_err(mas->dev, "Invalid proto %d\n", proto);
 		return -EINVAL;

-- 
2.34.1

