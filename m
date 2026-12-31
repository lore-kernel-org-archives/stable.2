Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798697607;
	b=rBnRO/lZAtad05IaYz3ceYpfmHKdiU0CmdawxQYtD3oQ8GMoLs4HWKKAqM5ontH+xV8G
	 gVh2j20JkqRXa3hF3hbUVgsJC44tFCxjX3CCkTnbUtLFIognnDTOwnRjQ29km0CVom1o9
	 cTbmXbmDRDwWUdBNPexNm0kLn/yURP1+/7kfWPbHjP9jV1UN3La/zCmq6xijmisdDgOU6
	 X8P4oYQrNnAUCOIkwk9ecNWWmJsFiZoC4DbU+iD8SyJm1MtyUmLDflBJq09LZ+IxakPfi
	 m5xpfmRyLoH8/a5ckL8vHF7dADSVCYXbX+m+amHg8TNWYiN9bi8DfL/RrHzPPfhYp4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798697607;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ji+RPdy3edX999LRAj1P03LePBbB8vqnAZcxUFBuetI=;
	b=3N4iRTJkWixuvJ2oz3L6GEdaZijdrVHKhz62ELtaKmafY6sCGB2UyaIhyghQfp0enwd6
	 zomRPKUBPwC40lISEK/H9LwrfK/r2OL+hcxlv9YPCgM+uiAuFZTQq3wyH9Y4sgk88zdBo
	 mfAER2yCcBpySabY1rYzFsOlVKi5Im8/OQS28xOxBvHf7DbDBjE7Kyr1gAiKwNvs8W/wt
	 pbY85sFcdVUceZDFzOjJzMDEKck1s0TbjtuuUDgyLAWuwT1GWNhnm8paxyGp2K793yzkZ
	 FtzYtfAUyb4det0dp1EDjXJCTrgEgagK+6zERs1hPV6EvZ+HWiyFqa82Hf2dWnPtP4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="DKD/nRyG";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PelSUfMZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6375606A683
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 06:13:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6375606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DKD/nRyG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PelSUfMZ
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV5uLpO2837264
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 06:13:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ji+RPdy3edX999LRAj1P03
	LePBbB8vqnAZcxUFBuetI=; b=DKD/nRyG4YUG8OxV0EQ49S6xdcWZuUKr6yJlxo
	e9pprRXkkVaOue46Pgf9GlFvkuNlphJSFnUzi3dAk18qmQaYDBIHJ44BdhQqsyXG
	EYpLd00zDT6B5dFEznK56ch/YN8UJ1Xx+RgpW9o1FxZGiqA/kn+Hr9kc7u9BX22C
	4q49ErBgcXONR81pWkdVQufJgZJIBMqs17BQA53vlOCzo3ZIdOEPPFy1RCvx1CoO
	hoNMOqlLM/5ib/IdfR1zlEa60+py3lFQO9OvfnpY/Vhsoi04sAC6W/DGyR8SXArM
	TLbIhJvInLQLxf56UeTAIHZaeRUdHE0AHSBFY8o0X/lTviIw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvmawmmat-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 06:13:20 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bd1222a0aeso196988a91.1
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 22:13:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798697599; x=1799302399; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ji+RPdy3edX999LRAj1P03LePBbB8vqnAZcxUFBuetI=;
        b=PelSUfMZw46Og783QqNHmEHX55UmGucgeXnTdP1A98pncbysXESU1MU9K+OJhZGQHE
         ue56K8lChrmAYusEyou12cCAUQD+CxMo+p6ZGDxmvJgEgomFIKYg6lQ9fGmrVC4nxF7G
         Mcz3QAoKXoTqzFx3hJW2Meu9Ud96jAH88yjpaTdC8ZltsiGGA3yhJ3UFQMKZZQl00g5r
         Q4OYBA8WXDnSRF3jq0FHOgjZwkMpPCDbsLOLkLCpegYiuUYooHX4vtsFHOtH+/9uiDyk
         B2EnDch/wtWhxRCrIPRuDVP1aefdPasj5XBNUYrskpijaNK7ETcxYNsSEgiYHJaIcyxv
         ZZCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798697599; x=1799302399;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ji+RPdy3edX999LRAj1P03LePBbB8vqnAZcxUFBuetI=;
        b=d8/p+KZsaKezhfWdL2bboVp7kdil+VunGa4D1aw2eySD84ln2rTWcfQWhtAvFOAwMi
         RojZ39WqyZiBaI/qo88cpmq9ekRL4HEBnEEXVJNR8Mf4rfKwKqspYO5Lwr+Z1bk/i8hb
         kfA1cODk5NgwyTxrkEG4Ql4LYI3lHJ+dMuWiXstuh+oCl1kzXATjonBbxuOZH26ppRyi
         kvBZKvtFzILM+A3h93o4opcnpVbwnvgq8lXbZVrOXrvXfSA/tCOV94ZIvpOrTgKE5EJg
         NJW/Ozfu4+rWP7t779gkFzJE/NOeRr/rAe7pd+vYcVD79V6JCv88Cwwcw3BDnL4qqx6r
         erqQ==
X-Forwarded-Encrypted: i=1; AL+hErFuEUwPpAA7XhQm/w4uqKggmAm8WJo5+/jD6X63/fcwIheoYESO/32EiEdKUjcsc6MdcUpUbos=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAQf0Up/rT1QvMZ5SpvWoFPfsHhn/+kHLcfsVwcmyTI5gXW2wI
	+t7MwEN8/D5zUwvqUkLFlp5SdFfizZsuq/QHwFjhLsp3cK71/x5HaO+owLuIgfbxw0ZdYJ4wp4j
	5qdn3h6/olSdbjB/bS956KKoly7TllHOkXBz1LJ4o7Wyu68mHIpQMymhJvtA=
X-Gm-Gg: AZFdTZeT9lc/y2QJi7zfJlZOQSDdW3+GSbukN9g7AB8JDO5lBJGOf1w25g62u2nfbYy
	zHK8zjo3cCo+x3spyW6tW+3/L3AGLgwOWAnbXqAjx0+4AYNyo6Fviv1QP4i/7VzIrBkIT2gBxb1
	REu/5qgffGrdDc38E3BOQdsyDmq4be0cSgzqe1g7Lq3K7JgVAy+TWsmCQlI1kVQcAleHEhgdi+c
	7hvsYdsIOvGVD4VtMl0KizP6v3esbHOenoxRIc//nfG/lQVAFFRDhdHxTEEr7adM893WzXeAsej
	U7Ics6KcakdPvhWf6eH1rFV81V1WmN0jUr54I8EZpAium1A3FfWS2PD8Au0UcpmfKF3pMIarFHC
	7X3hcP74uZJfWhqBf+6vZXvpk6KojjJYx7U0vLG8d7d+QfYkyytnxD6WS0TAqEhFFhU1xsGArRd
	59LjgEM8bFU56QaNKXERMR
X-Received: by 2002:a17:90b:3a43:b0:3b3:c675:d923 with SMTP id 98e67ed59e1d1-3bbbb455566mr22587504a91.28.1798697599330;
        Wed, 30 Dec 2026 22:13:19 -0800 (PST)
X-Received: by 2002:a17:90b:3a43:b0:3b3:c675:d923 with SMTP id 98e67ed59e1d1-3bbbb455566mr22587484a91.28.1798697598768;
        Wed, 30 Dec 2026 22:13:18 -0800 (PST)
Received: from hu-kumarab-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c27e43c6sm62195450a91.12.2026.12.30.22.13.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 22:13:18 -0800 (PST)
From: Abhishek Kumar <abhishek.kumar15@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 11:43:03 +0530
Subject: [PATCH] PCI/pwrctrl: tc9563: Don't power off the switch in the
 probe error path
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
Message-Id: <20261231-tc9563-pwrctrl-fixes-v1-1-2f0e572443a1@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAG7yNWsC/yXMQQrCQAyF4auUrA10Yi2OV5EubCbaiNSSTKtQe
 ndHXX48/reCi6k4nKoVTBZ1fY4FYVcBD5fxJqipGKimNhBFzBwP7R6nl3G2B171LY6JmsBHSlE
 CQ0knk99QynP3t8/9XTh/v2DbPo/IGMh4AAAA
X-Change-ID: 20261229-tc9563-pwrctrl-fixes-d241c82d9e1c
To: Bartosz Golaszewski <brgl@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        linux-pci@vger.kernel.org, stable@vger.kernel.org,
        Abhishek Kumar <abhishek.kumar15@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798697595; l=1754;
 i=abhishek.kumar15@oss.qualcomm.com; s=20261119; h=from:subject:message-id;
 bh=GdVTup1nFtD84mwR5XDRqs00nocz7bCELUSIpLj1yYA=;
 b=2h4EXYa1/UX5PqggWgMtwePXa6RXCkU8tZ3nTJs4AmEki3+KzBBjhiK9IP8Sw9AyZtdX+diOf
 rE8TAhZeUu1Dy2eIGtOPHId9g4rSd56dSvwSrfnLbwnH42XqVdIUT4c
X-Developer-Key: i=abhishek.kumar15@oss.qualcomm.com; a=ed25519;
 pk=9+XmrSHYMfaqDuFEwfVrJC3Sv5YurOo5aeFZ+59/h2w=
X-Proofpoint-GUID: T_rKwIzKXxaqJsnWMQXsQ17TcgcMyCoW
X-Proofpoint-ORIG-GUID: T_rKwIzKXxaqJsnWMQXsQ17TcgcMyCoW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAyNCBTYWx0ZWRfX2hQehF50vME4
 XsxP/EVKg4m9elNxFaTWbt4Jo9HTaX0+uXRQFlt1lGjZtF5GnFktKE/8q9iwYDLTMnhwUqaIAgm
 r0hVorpHjctkHQZePLe2F+Bd9JSXpKU=
X-Authority-Analysis: v=2.4 cv=I+/w19gg c=1 sm=1 tr=0 ts=6b35f280 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=t5TeMDiDnjyxLGGSatQA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAyNCBTYWx0ZWRfXxUipKgy2QSyJ
 TaAFsf1buJunxj4NrJ2bxEdDnVUgGZsR3ze/cjxPdr3QVmP4wgrj+dxYZqMMh33uOGWic/V8LSX
 vaRoUpheqiHlqgEXy+KLRi+JIHzZQLw1HW8R2caPuTtPwTMh8w8fysbXU94XDdeFIZCpmGxKekw
 JbVs76cUIMvPuwLySUR5VOmz7wZmumtqtsyPi/a4Afx8mAFZ/qS/NH8doR1rpEAuWymptZF88jr
 PDwFKx4GD4GmmhLchnwbXgS9dcxxZMZ3pcGsZbSQIKOo/KSZkHuO0pgwP3orpi8z2dP0nyF9Uno
 hlotjmOJkpwUD49JpGG1+T6f5nlJ9BVlXaITuhoH3CV6rw9XsGtYxVCpQJi3HnwIXjhQpGoeHKM
 5Ar7zQyYakPfBwoyRHuqDhBjefCuLNacMPRMmgCOr1apaGK7HaDE/0H5tT2M1z6J7huZx9NzuJf
 FwgHgD/8GyfKT7QsT/w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 phishscore=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 clxscore=1011 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310024

Since commit b921aa3f8dec ("PCI/pwrctrl: Switch to pwrctrl create, power
on/off, destroy APIs"), probe no longer powers the switch on. The host
controller driver does it later through the pwrctrl power_on() callback.

The probe error path still jumps to power_off when
devm_pci_pwrctrl_device_set_ready() fails, and tc9563_pwrctrl_power_off()
then disables supplies that were never enabled, which triggers
"unbalanced disables" warnings from the regulator core.

Jump to remove_i2c instead and drop the now unused power_off label.

Fixes: b921aa3f8dec ("PCI/pwrctrl: Switch to pwrctrl create, power on/off, destroy APIs")
Cc: stable@vger.kernel.org # 7.0
Signed-off-by: Abhishek Kumar <abhishek.kumar15@oss.qualcomm.com>
---
Fix an "unbalanced disables" regulator warning in the tc9563 probe error
path, left over from moving power-on out of probe.
---
 drivers/pci/pwrctrl/pci-pwrctrl-tc9563.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/pci/pwrctrl/pci-pwrctrl-tc9563.c b/drivers/pci/pwrctrl/pci-pwrctrl-tc9563.c
index d27b009430f1..7e120d843b02 100644
--- a/drivers/pci/pwrctrl/pci-pwrctrl-tc9563.c
+++ b/drivers/pci/pwrctrl/pci-pwrctrl-tc9563.c
@@ -756,12 +756,10 @@ static int tc9563_pwrctrl_probe(struct platform_device *pdev)
 
 	ret = devm_pci_pwrctrl_device_set_ready(dev, &tc9563->pwrctrl);
 	if (ret)
-		goto power_off;
+		goto remove_i2c;
 
 	return 0;
 
-power_off:
-	tc9563_pwrctrl_power_off(&tc9563->pwrctrl);
 remove_i2c:
 	i2c_put_adapter(tc9563->adapter);
 	return ret;

---
base-commit: 82b2a2eebcde98efd5791b269cb9b037b57da4f9
change-id: 20261229-tc9563-pwrctrl-fixes-d241c82d9e1c

Best regards,
--  
Abhishek Kumar <abhishek.kumar15@oss.qualcomm.com>

