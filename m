Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798343643;
	b=xOFDb+YXidcSkLk+8l6R2a5H0JyVwpcX80OuFmUVmmCez62n1TSslS//rw3xXbDpVYjG
	 dEEq5vvXCalqQ2IUeay92uHTkSsLvQ+9CuAJOboxocgxEHkoiPuePlHI4sTBEVNaKiDkV
	 Bg11/HpeeUTivCZLjHODg48+MduBH77niOPwFLasd5zgY2Wpx8a1qihWzswc2Mokkuo+n
	 fm9Qml6atacxPAUtOFBUIpM5UmydnSbj7ZhnyV8DFv+PRLs2nsQ7PIIdu3RsfDhSf6nra
	 +jeywBVjwfOZEZW2Xbkx+gv5xTQVcJAjsMgHkfGsTcCcZABTbHoAPIytCgxCMvOwYyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343643;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MNhElFuTL/x614Xe4zIeSJ0wrDGN17An5hoLj4jMYck=;
	b=u80YJG79BU/mAxxPo0W7s8zJfigMDLzpXZsE16PfuPECvkTeRCHHkTGm7bQQWMyV6yTU
	 dvu+7jjzqjj7Yv6Zv47mj9K2C8uQQwBcbYtHrXEG0t3mP6BqNn0YgS+S6v1UYB9Xct5sz
	 Mbip4LZ8Ww9wZauu5QMKCyri7HU+QfaGAF+/7oi6r6UmHHXCRLy3eSyCgAfPvo4AxrIIk
	 OBoA5yScsyh/QCAXvLLC97NZW3JO9q3VQbzD93cVNVxfAkpCFoMU6eDGw7QE60XsGX+eP
	 UWYe7gLLUKz0z6U0xnwIscsM+EGVrmv+BvsnvTgTzzSyEQjbavGb00mq0vRaXPchtSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W6774c8I;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VL5CkC1v;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B35B5606A323
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 03:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B35B5606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W6774c8I;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VL5CkC1v
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR0kXro1819896
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 03:54:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=MNhElFuTL/x614Xe4zIeSJ
	0wrDGN17An5hoLj4jMYck=; b=W6774c8IRMDZmer5hsbisv2F6PqIZnQDPtaT00
	teMNGIy8yvLTvUPWy2aPEYyJS+ayJNhqYaDW5tAWRYXeOnHbuJ5ckdOxsLH0aBkk
	OpbzE340vx6d6S9WIBTX6D4fovQtJbpFBWOAivyDXyDQCHmkacS2UI0G8gv7pxr8
	oL6Ah84iFA4uQn7eYN2xDzgfK96e338pYblTFjKXDiHKoJaYBI+cpO2sgQV7WYVw
	fJcXWW6l5iZLL5R3Wwr2uWCPZ6kdyWjyTEh4TYrFFgCCZAHu083GSzlhl28KYWvP
	y+tI6DjlFX7/VhjIqM/jT5udKC9AoyOxW1MmfdWjmEvavMtg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6v9sp2f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 03:54:01 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b075c37beso1044996885a.1
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 19:54:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798343640; x=1798948440; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MNhElFuTL/x614Xe4zIeSJ0wrDGN17An5hoLj4jMYck=;
        b=VL5CkC1vuZ48ZE7mcHu5dJvC1t/kZGMxMLPfxcPmNYgM1zUxHbj7a8Gsy30y1i5k3v
         d1AJQZG6OsPMqJ57wTgAw1y5j8FGk/Vhp3PihwNAudEXO1aQf92iz/qQRa8D71G7bVe5
         Q2G06Ay50IPe4hkOXqhtF6jgVEGwLUw9U/hYBRSeDKjP07eueEtGDj/qojangcwm64dE
         e49YFOv9NBPv9uUQv2R2zNrSfMuJb6YJLGDPDS30YuY1tJqmGX7twZS6tRhUnN/8MfVb
         Ea8B159tqI+Mfw4PnA5GHsF9cQIgG5iWCPQJl4M+KiKxMLevHB1Hrs8+AC5VD0GTx1sQ
         bdAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798343640; x=1798948440;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MNhElFuTL/x614Xe4zIeSJ0wrDGN17An5hoLj4jMYck=;
        b=ubaTvOoYLzIdXqqqZ0kuXv+j6QKryL7fCjhH5zYCAGcKUrM2YPI3yObQXjNQHNhp+Y
         3jEs1zLWYzZ7sGnwsiZv9uadSV3xWWciylHJ10lgbqcDHmFY+vt+QbuXBsB7f3ZsRqqz
         AVujxJSTpdlGNL4vlsqGHMlB7SlN+LYn7tbLh8FMwH1h9qPmRLaRCG/FmU87fNhm9EQ7
         QNTMldnWm63lNUfu3Ll4MT4FIPzLGvzdVBGZ02QbzRFMLY14huO/I/ex8UFY2pbUXwHK
         pk3plkxW2ySuVU1TNkMuosczsFlWaNjuYi3IpejRkkxV9oRRN9TU4dShnFzZfZ4ip9lH
         FmuQ==
X-Forwarded-Encrypted: i=1; AL+hErGHl2Wch5g8bYZ9JA5aohubGGly49v+vsD9+LY5L7UGa5GfdGkjoQn63949Fi3GEqgvWcCVjgU=@vger.kernel.org
X-Gm-Message-State: AB4q+uECjv32QqhQhXOFPHysiJkhsB5S76dfBWFASr/w3FgKuY/gj3Wt
	CEUAo1nN/t7ysGXsnVErm1+L9sv2mg2MiU1gupYcmDItY8Tb7McJFf9+hN5F1FKdyC2XWxk7xoF
	gwZySIgGiag6NPvYL7azvrtmHYabQqIb2tz56poSM1DeDn3tox1GJe7F2i5c=
X-Gm-Gg: AZFdTZd1I89ALUUm2PTNUi2S/asTZx/dKWrHm8YbUgwB7LuR+MFSp4LqbK6QG+9bi9j
	OH57rpSZYF+G1kiaZtORgS/4OmW5ixH5auk0t6OVCzHb5y6mlfX/eUlDULFt7Pixa4BcRiAqn4f
	I/k0AJ+sRe7Cbn0otzCaoDeiZgAPF0GEo5Z0k1ugHhqf6PJXFPSVQ23lrV8Rst/QdciD83bAlbs
	uhMP4r3tssWLDotmSB+sCB8osfhnp1yQetSgAn7Jyhkz2GKQz09KJBwUXHo90uNYGl6Y3nkMBaZ
	mg/atsur9NdFfROeaxsUBUUY7LApDM0aWH0XHNzEmHUorYmnrp4IQf/qE1EKeYbJcoV6sqHOmvT
	n8dy+wij18qDtdAEBhige3CePF3yDGbdULhOjbNmL1yj0L4dcn+tAGwiwRJ6VTGZLTvDEcm6MAj
	3f/gU+V8PTO1mWOT0u0iEDyJ7shcFYKCyij8fGunvkbjrI7J9FHMqy7OOxuQlbdYAOA/EZker4
X-Received: by 2002:a05:620a:4552:b0:94d:c1ac:f31 with SMTP id af79cd13be357-9562c2ecbf7mr3332578885a.19.1798343639780;
        Sat, 26 Dec 2026 19:53:59 -0800 (PST)
X-Received: by 2002:a05:620a:4552:b0:94d:c1ac:f31 with SMTP id af79cd13be357-9562c2ecbf7mr3332576585a.19.1798343639355;
        Sat, 26 Dec 2026 19:53:59 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c59565b495sm3427744e87.42.2026.12.26.19.53.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 19:53:57 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 05:53:53 +0200
Subject: [PATCH] interconnect: qcom: sc8280xp: Keep the PCI0 BCM alive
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
Message-Id: <20261227-x13s-reset-v1-1-a27450b61f62@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIANCLMGsC/yXMSw5AMBRG4a3IHWuibTxiK2KA/rgGSC8iEXtXD
 L/BORcJPEOojC7yOFh4mQN0HFE3NvMAxS6YTGIybUyuTm1FeQg2ZV2rbVYkeQpHIVg9ej6/WVX
 /lr2d0G3vge77AQXE+TNuAAAA
X-Change-ID: 20261227-x13s-reset-3db1368075ed
To: Georgi Djakov <djakov@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1547;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=1ezGAj2wURf6hjc06vHEHOlUOoqpgZj4R1cjv7r68MM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIvSSxWRLFRRGy8Vn2Nw+eDybtqS9IfCFAFkk
 kRS30077PGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCL0gAKCRCLPIo+Aiko
 1WbiB/9b1ihHbrd7gO+78bXHOzDO6esdrRw6pASKyZXEzCANXF0j6CY5HZaTp2StCEG9WzeZZnX
 EkoejYqfLR5SpTQSFyWGHnd9Ly4IZoApDLTTH57jn4MyjGfmpHT5bLglBgXpK/bbq9QtLGJ/rDg
 d14hYozfEAWe727vFnDpUaRWMUE0muTc9ScJCyoFqFsCTTJMkiIM+74mJJqf0Kl26r5ZQaYgYY+
 DrJFbsnwyfLJngbdaLAPwZaBQZuHoA6D0KVsllobDVr4ZxkaRbCRdSds6ZaAnNdFHjYYPdae6cb
 DWgu4VdNj8N8sUO2EY9hG5j61g+Ts43DSJwn7772sGw+FDgY
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=BKgmP1QG c=1 sm=1 tr=0 ts=6b308bd9 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=joBz3NhMdxHwNu9Kj6kA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: x0RS3eG_01cK_ldyxwW_d5Rka-TQa5wJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAxNSBTYWx0ZWRfX5rhxOJa9UZJ4
 iYIh9P0gMjLgrARfGt/UOtbh/Ssye7y5xnfGUzhHsjpQxtIHkVeWDrMbLJrcsatSM5pEP1oL4NP
 iYoEGn9q42y0OpODBvFkKOl/YjTX6un93zrwe2s+5oJOeHBkFQn+h90qjQnBsluetP3LJ9Nz2ka
 gGOKVDCSGeR2+3kN+jueoDcP+DcEXCo36bl66y0kecKj/oqnhCUpQQZNmAUG9oUSkwop5Es1IEC
 Y6SVIk3+fgDk3WByVKIKtL1gxJLZHI9JOVJwkCV8CPdtokmXULfLPkI/XFeXpvJsqcynBgzGlTV
 dwq6nYgjvPieyag1Kms44/LouTTb5EFsjNmmdW3cTjL3cHhqnIN1NpAHI0WpIcTxtC7r4LwdgXY
 fIB6frn7mCoO9SxYtIe+y5A7akXuKO//xEO6+FVP8pctzUXb0eGdAqbNPpYqMGkZNcah/IT0AQ6
 3YbWCpXoKj0nWsaputA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAxNSBTYWx0ZWRfX4KTMt6lhgtJT
 vOWMTKTV1U1cqNYSBuQPue2pOAkXDtQHYWGd5F4Kcde6qXG+hCeDzQX3a/bSd1pR84uIWZMoOjj
 jLJm0NnzvpezvuwNP696blIzKk70K4E=
X-Proofpoint-GUID: x0RS3eG_01cK_ldyxwW_d5Rka-TQa5wJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270015

The Lenovo ThinkPad X13s resets when resuming from s2idle once the
interconnect sync_state callbacks have run. Since commit 2cc0e7454c78
("PCI: qcom: Add D3cold support") the PCIe controllers drop their votes
when the links enter D3cold. That leaves the PCI0 BCM without any vote,
and the platform does not survive waking up with it off.

The problem stays hidden for as long as any interconnect consumer
remains unbound, because the interconnect core then keeps its boot-time
votes on all nodes. On the X13s it shows up as soon as a driver binds to
the video codec.

Mark the BCM as keepalive, which provides necessary votes and still
allows PCI0 to be turned off while the SoC sleeps.

Fixes: f29dabda7917 ("interconnect: qcom: Add SC8280XP interconnect provider")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/interconnect/qcom/sc8280xp.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/interconnect/qcom/sc8280xp.c b/drivers/interconnect/qcom/sc8280xp.c
index 15e284fcd89a..8f143bb2e813 100644
--- a/drivers/interconnect/qcom/sc8280xp.c
+++ b/drivers/interconnect/qcom/sc8280xp.c
@@ -2141,6 +2141,7 @@ static struct qcom_icc_bcm bcm_nsb1 = {
 
 static struct qcom_icc_bcm bcm_pci0 = {
 	.name = "PCI0",
+	.keepalive = true,
 	.num_nodes = 1,
 	.nodes = { &qns_pcie_gem_noc },
 };

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261227-x13s-reset-3db1368075ed

Best regards,
--  
With best wishes
Dmitry

