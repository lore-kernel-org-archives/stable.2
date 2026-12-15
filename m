Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352240;
	b=zB9C3RSVdhopX/I7Q1SztyutHuTp4/7xugloy/kRJYrcF64D189CYn8SmWsGsHwz1MYI
	 EDURGaJugSIk9UG01kJbAR+SYLKI5dOwj1rZ6U6ca8ijY1Mak78dJtZm1JJ6mPVM/ngE0
	 W0tcimerH16igKHUs1AHm/XXA/mxPFsToI6/Dt00Xs33JdJJKloSFyem8aFDAxpj7yVdC
	 It5c6BGnh1da/PrdI1Ygp1GOeRbSzT967HzVLE5gRjN2SixdP95kAXxgeUNNYVuE2RpWO
	 RnYKvuVUkyx2acHxkn06yXFrpJLvpoGdsUUQwIKfugCwbCnyJtTQxHzEQ5lfA0tvtSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352240;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lcTh0NDyTkl3t6wUcVuDU24hdwlndydPBjm1cmkM3lI=;
	b=wvm+vk0DTvCN1ZRr70QVn6sgqbbxV6KcvCFJa7ZthOpvF8jNd2q4svXLawrmagsLZZEj
	 rVdOzvs8a3ekKNT4YUHz4f/kLybY6k0uSVHsp4Q9nD1tLEvZ4wNxHNkHcxgP0P5hrCPuJ
	 Ye14NT2jjsdIWSjR74oJbJ0DsEoCF5kQlaafBBD03fQiKy9x+iQcOL7ZglrApgBAelloa
	 6cXtr1OtgeuRZOIJdfk4wvzUPGuPou0TvM6D8ExgV67aVxri6Ilg9BFIkXZj7Sh3FnLx/
	 AJfj+zU0hQsaVVaKjKKWj8mth0/7RKGS9HeTPO8+5k2ZTtOjCLWePwAIdPFIvekSXLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UBujPVlg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hgOorwUG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6748F606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:30:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6748F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UBujPVlg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hgOorwUG
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD25g22573090
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:30:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=lcTh0NDyTkl3t6wUcVuDU2
	4hdwlndydPBjm1cmkM3lI=; b=UBujPVlgPklg/J2PQPfMBhFXDlHZyuj5CjBOgL
	rQ4GM92Q+9xjKrF2KCIUtM9uZ2oJclruL6vHsBMzrsYRlpyPFbAqJRsHEhXuIKMt
	dvB/V5hCiwxrtYquVwsqpTAOzT7QkD/h+ZRt44p2MfKe8hRGOXGoTu9wkk3W0yYK
	03qla2DLOLY0xH0RnjAoO32bCjbJVKmJWjsmb9UeakhtNiXmpYj5kpIhp2BF+OP4
	j7goJNUDd0QDKG35WhklcVYvH3HVxBd42M60QY/+3bxFFOwEgLFXDHCoTtBlyk9P
	3UFDM4/eKLKC1HWfPwumcNq9+aUP/rWt0pOMMXoKLqq7AGMA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy42xn3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:30:39 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99ebf2756e9so85302241.3
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:30:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797352238; x=1797957038; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lcTh0NDyTkl3t6wUcVuDU24hdwlndydPBjm1cmkM3lI=;
        b=hgOorwUGkx2r6xlIljkd/ci4aWT5kvRl/sZSdjOsqSRAAL/nv7vMUk9Bd/i9XCHsDH
         w2zPBdhqQx1WVMaBM93+YoCMi7dSUlTK6Dnw3Vo4pnFEcdIlaehJlnZ9ruHR2SiQmyY7
         cSoX0zvgwMIEUz1dbpcqitCcqyH5fUNBwspMf0faFHoMe/Nc93ItBw9ingucDtCGMBiM
         WCqiueGmKKmNXcx7ZgFOVnon5UtPOsNqJAhwQ73WOqZXQx2oq97LTW1AGaQUvT4uzPSu
         qkhDE14cLLOr10UN4raGN+S25awzkVekCDtgDszQgZ0E2pb4kmMSdj0PeD8+hW/W5yCY
         IazQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797352238; x=1797957038;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lcTh0NDyTkl3t6wUcVuDU24hdwlndydPBjm1cmkM3lI=;
        b=B+E1WSDTZ9iMCEt849xwjUkvwytVCe9VDHyJWYsX44D1XMwYV2BP/OF4v2zn7zdKNx
         8TiW316153vCRH66R3ThL55TDWx/JyyzlfpD1SWazry86hVCTdQoMUbzys1bvS6QGJrJ
         z+U7L0C6+abJncmXiyNopcrwpdhuFko7xEMIwNS8mEbQ69UjR42Q7y4LkO+F6id+KxZi
         16+v1HNbdVtrluDwp6c9wreW7msC3xGg0AlAoGb1Fnrh7s3bq/cR1qk946Zocr7Iu4li
         Vj/RlmjRD8vAPeC+W9O7pJ+l+PD3eXqS9iJXgpljGU0yGU/dRR0zP3s+1XyXvE8tl4Xe
         oUOw==
X-Forwarded-Encrypted: i=1; AL+hErEIKpONTCKtSE9w5TgaOGOPGpaMQaNO5PXmMA/3e3f4dEyXnCBHAEQ7PQZ00ZfUg9fg402CUDA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFc2HqkzTih92R1pNGC3UwHz0JBm8GfTc0cS6mioN023AgpS2ch
	AfMZhsy9ezKcfC4hq8Dd1m8MPVe4b3mSr7Ag4+c4VWGgG0WjAfQXB2t5U9W+xjZY6w+ddBAAXj4
	XFNYoW4iiI8WPli2CUhyhknpOHU+z01kn88saQHEr/XXOxthXWD5tbBeJX+Y=
X-Gm-Gg: AZFdTZe4Czlr2mJc4cleZ9UYeZ/hMr0M/71TUZOBSqf+jfqXgE+xUGIZhILcGvSk10e
	vCRpOQOUcAGopzMuKbHpklR466abz9qm0bf6WynNRSwbbiIdOJtY+OSRv5R965R/KMnSawdtd5o
	MT8/IOddimavJMAQijAHTJvbeYD3Y/it1uADz11hjh2tof5Ho8R3KmMZgUf1KiR+HfoPHFSnlnr
	GxcVLl/ZS4YwcW7RCwkvJDYUuq+/8vBbE9gc47t1sAO+GEIgLppOielEMgnr6lsGNE1wlHipHwK
	3Ke5QLlNGquGTN2/wCgcB33Lzjz0gNqTrdMaO8CMMSjO+GClbjSOgkFp+UG8H7Qi07AeqyVmtsD
	2ETyXVoVbz4f/PxsSN4kENoMjwHo0JTR3Ik/To3EJWpuPl6a4u6PRqTNmfwcj9m8ih6yBHrlDfn
	TrtUDhT94ZonAM+UQD4TYWcqnMRoLbaIrlb+QlQZLq4JplNE0hY0f9sk4e+KvXfGYx1rEsiURC
X-Received: by 2002:a05:6102:5494:b0:7db:af8:66dd with SMTP id ada2fe7eead31-7dbbf304ee1mr1141199137.18.1797352238216;
        Tue, 15 Dec 2026 08:30:38 -0800 (PST)
X-Received: by 2002:a05:6102:5494:b0:7db:af8:66dd with SMTP id ada2fe7eead31-7dbbf304ee1mr1141128137.18.1797352237584;
        Tue, 15 Dec 2026 08:30:37 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040d326sm570370e87.58.2026.12.15.08.30.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:30:36 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v4 0/3] phy: qcom-qusb2: sort out register layouts
Date: Tue, 15 Dec 2026 18:30:16 +0200
Message-Id: <20261215-fix-qusb2-v4-0-0cec74b14d48@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIABhrIWsC/3XNQQ6CMBAF0KuQri0pU9qKK+9hXLSlSI1QodBoC
 He34EIWuJnk5/+8mZA3vTUenZIJ9SZYb10bQ35IkK5lezPYljEjIMCJIIAr+8Ld6BVgygmRnKl
 KS4Pi/tmbWK7W5frNflR3o4cFWBa19YPr3+uzkC27PTdkmGDFdMUYh4xBfnbep90oH9o1TRoPW
 vgAW4BvAYjAsSx0KajKSiX+APQHFEC2AI2ABkGNYLqodoF5nj+Qjm4mPQEAAA==
X-Change-ID: 20260702-fix-qusb2-3600a65bfcae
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1572;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=/DNVw8SLmI74M9q9F1nta0Ki8mXexB43l2n/QdkbQ3c=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIWsaAjLthVsXJjo+lY8g8yznvtqYcm3qc3pQj
 BQhgkBpFm2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayFrGgAKCRCLPIo+Aiko
 1U0FB/93zZqRnCtYkSqgalQqdLBW1lbJKgKDZmmuiO/MQzzvshE8gVvLvWnwlSsWitLmUJbyYq1
 zi9O0lqtm+pz0uQgh1VQ5JUPZ54cYOV4gJJfq4gO1JNTfkLnVOy4OBsyieXXLmtK/qXmWp36FNs
 kz9EQoO4zXw3xzRvqsAFgBozZs2bygwoUmi3uAn1CDffvoLwLCk6jTlZZdoL2liL8idlCIs+VQP
 2TYwyhAA41SspdKN7kpdnIVmbxxt5Qo/IwFX8VbE+srL5w0jY9x/f7B/94xVXod7ISfwuSMp1aZ
 KgQ1T5pndAGWyjJFUuAT0Ybjz+243uiUcYqhLYRVLX4F1I4t
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b216b2f cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=vLZ8uGs2IYTldnpWfJ0A:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: 3nMkuhwt6MfBKlmAp-QVdNy_EOJ-gPo4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2NSBTYWx0ZWRfX5xHmpvrwf1VH
 ukpC258KomtBZFVVUJORp2xOuR/6JQ9lD5ONXc+oFFNSbOMR0UjguW+7o7kcGK9jOKiQS4nkAoU
 YFoC7GjvzflUazd2cnses6xW8kJv/vnR5a1+Ge7wKbOsu1CnA3smpRK+9r3TFkgvbyv6UXTlRSs
 gdcFU0BXUrZr01kivee7sIO5gamlOqaKezdfsib6bEPMXlcdgzR1frbR9BGGDTVTvk1ir7qI6W6
 vPY+xCpy/+yVlu5NY2FS+UELms1CR7118i1/5Niv37S0ZBnQWPOxpcB2+Bo2IndA1PyJHgkS6dM
 Gin2XrgwJVblHOvHFyfEXd2V0JAYlxWBT+rFVfHr7VYvnVXzaN0J7Y267UqyLYsPUnJYAgA4U5p
 YxmTRXAHsEv2ynKXHmkLhOhDyVV9oYhPn87EgekzySkB8VUqSErj4HkQwrW1g3CX+qi+8BQqnQ7
 CRYrk0wa3T3pqjn2y0A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2NSBTYWx0ZWRfXx6oH9V5LmD5z
 Abh3shbFQmCi/1L1TGhBmfHrqPpfWWINIvCa+qfYfan9ztE8HaDaFZNVroECUpoPcworoZob5NE
 Ho6xcC15SSiguxnYOMuk6CNJO3L4wD0=
X-Proofpoint-GUID: 3nMkuhwt6MfBKlmAp-QVdNy_EOJ-gPo4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150065

IPQ6018 and MSM8996 use the same register layout, however for historical
reasons ipq6018_regs_layout ended up correctly defining TEST1 register at
0x98 (because platforms using that layout didn't use autoresume), while
msm8996_regs_layout used TEST_CTRL offset (0xb8) for the TEST1 layout
entry. Fix handling of the autoresume register and definitions of those
regs layouts.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v4:
- Rebased on next
- Mentioned enabling autoresume on Shikra in the commit message (Mani)
- Fixed typos
- Link to v3: https://patch.msgid.link/20260920-fix-qusb2-v3-0-c273e75c9fb7@oss.qualcomm.com

Changes in v3:
- Rebased on next (Vinod)
- Link to v2: https://patch.msgid.link/20260706-fix-qusb2-v2-0-8d9cd73b1db7@oss.qualcomm.com

Changes in v2:
- Reworked the series to enable autoresume on Talos
- Moved autoresume description to the regs layout, it is a property of
  the regs rather than a platform.
- Link to v1: https://patch.msgid.link/20260702-fix-qusb2-v1-0-b5cf55621524@oss.qualcomm.com

---
Dmitry Baryshkov (3):
      phy: qcom-qusb2: enable autoresume on Talos platforms
      phy: qcom-qusb2: correct PHY description for IPQ6018
      phy: qcom-qusb2: describe autoresume bit

 drivers/phy/qualcomm/phy-qcom-qusb2.c | 55 ++++++++++++++++-------------------
 1 file changed, 25 insertions(+), 30 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20260702-fix-qusb2-3600a65bfcae

Best regards,
--  
With best wishes
Dmitry

