Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585297;
	b=VRxHF5ciKQ8kTSXssrX+ouCnIp3+QfkipAl1mPAcztSUTm69rvt+6txwysWVOFjlh+uy
	 A83q5V+KdpGAyXHjd1/WCIMkt3oxZZQNMSSYujy3pPAgBAfJF4n7UEdN4YUTTADNkkRx7
	 tDy3vV/onAU6ISN90DDgLIkuiM8lwrFwAZS2St7IZWsiWZ0acTwyrgfzGyu08yBEnJZSs
	 Q6AJQEZosvttydRI8aPpF3v3QHT40G2AUXy+kC0iq333aICQiUFtVgnQ5lvyaS8Bq/Miz
	 Yd8/sV8sMsuNLjN/a4v5woC9jCo5ExdN4slUaopwO6CQ1ysilZUVwS6UjysCM/6kcXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585297;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J2qGE54g9upAXJS54nfWPETgS0H1Vkmew/KzNpyPSIE=;
	b=eSYlZTredkt3AJXbcoWeCnX6DP3/muSXKGrJdQViNnSwEBYJEBw0wM5xHrgZ5SnnjlWV
	 0V4z4WPoj1KanYW3BKiT8rjlwiNM9RMrTb29XDMbuo7IsWFFaywTXwdybxctH1AMGF8zv
	 yb6I4YfIwIFlKYOW5mPuP0x8UhmzkufF+52RNRul2EnzODTHNBu7J4GH6Ic6bOHS2Q0RD
	 ALcy31bQjwO3WQ/6Yv5yLdrJ5Bs2dlpqfNEyXS/fjXjVU1siA0acidfmweOE7f0a6Km52
	 Dkuf3JijwI4rIhMHtHzP14Hbet+FlilUsbj0L5lullcyr7TNP72xz1f8GhsebWkZ5yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fZDW6D7n;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dayqWDbT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A968C606A333
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:14:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A968C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fZDW6D7n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dayqWDbT
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QRBf926045
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:14:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=J2qGE54g9upAXJS54nfWPE
	TgS0H1Vkmew/KzNpyPSIE=; b=fZDW6D7nudVY+5dHwPD9gzPq2rltJVgUfbJH3X
	se5dWkqOBSRRN9V40g7FpGEsP9JMpUIfsyoX7cNNLteOYDPdmvSfXoPw1Fzy87ie
	XSffowC2+Y2jxuRZznTSx1AdOEsNKAgDHBr7XDlheX88jU+RRIrKmBX3r4Obmy/i
	FS64yZopuHJt/IhZd8ii17lLw/0JJsmVPoo1q1uZFg9N4Q0fqGYUeMQWMbDIG/7Z
	G2MccNksZg0UtMiNHDHjpDr5R/NJkl8Zfa3kh/vljBEN8CE2Vy0ErKVCtRq40piU
	xBsZJWQSvGwWyz3DmePT/3qI4qg619d149JT4HwMmeIDqIaA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5htur2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:14:55 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93cb7f9bb86so367199685a.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 01:14:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797585295; x=1798190095; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=J2qGE54g9upAXJS54nfWPETgS0H1Vkmew/KzNpyPSIE=;
        b=dayqWDbTnlHtWLA7eSAoDWkogJmEQ2C6tG3YmZx2/EW2JZRKNyJu3PIFIRHY8UJ3j5
         7bQI9F9qsG3hKM/rfmHJR745EJvEmhuZfAp+4iTP/vmSMJ2nuLBt5qAIacIRw8mMizGH
         2Mo2z5Gu1JdwXa8+izR5wTn3lHVbbcZigDTngjBbef3g9eXBIjpq7x3Fu5gJ2pGEet+X
         QxcmBqR8okMxoJhY+tBbrrYM7uwy0lAZn0v5o8Y8/UGlfrJf4WcykgHHKFA8ZR/D7dBV
         9RDYqcQA2NuDc6w9T4Zd9LIpZJLLSkowpIRYqyXRF+ypdlNA2QIQuYwzslw8vdQwpZPD
         Ijow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585295; x=1798190095;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=J2qGE54g9upAXJS54nfWPETgS0H1Vkmew/KzNpyPSIE=;
        b=PbdNd+gBGUd0oCAC32J4tvNBhF2aqOZ0htp06E2RCe1cQ1mOVKFvEc5k0LjtGmNes8
         0H7ImJj89Knm/R3/g9A8nuSukNxDD0sqPtBYXbnuJucI+RfbyYgIsVGbTTpWp8DYMS7k
         WqQirAKEB6NAcEB/e/fZofTlTEHU9vJUIeQHuccdZYY7cyEu47AFvYCAw6zbGLTYIiWT
         yJWaUamBZl3tZ1e0ByQupuG1UFSP49/idksGLbLg9fbj8LNv0q/k7LTj6ihPZN8xhz7r
         8HTdB9SZMFGA6EeTJqMLam9sXfv4X16NS30UwefTjCoCOw2jdy98JQE8v5erEe9U07Vb
         R5cQ==
X-Forwarded-Encrypted: i=1; AL+hErFupIXjj1VnBGlb2taRyHpWZ21PMmt3UvA5/a/NCW17/lyF/jgsuLYJqcAWbHdvxANITbcqTZg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQUmD+fTl3BnoswwFMl6InpMw+WN6w9hHKboQVs2xJpDZ6L0Qz
	h1iVYbtv9hmkzjcg8UnSIwFPUoFALButeAC8o2lm1BuaRRkkw0Gy+ZUD4a/GEfcdlZK8X4fpkqZ
	i1zqJOJ88X4QfNX+lOVR1EW8pTTMMn4HGIMJ5fXQcd0tpZI4GnOi1fBuspFA=
X-Gm-Gg: AZFdTZf0Fqhspfb/Zird4t1KhKRCFbzOKrvef4rPLzMZPqih+I24gkvo7SUd8dWC2LU
	9X3tdD/De2yj+A97GI2fz+CCXTMUZI+7sGQiMIhwvrei+lnZCaTQwJL2D1dlCZJnWjCNSR88Vca
	k6+PHpbIpyfeo1uvYzdi8jVC9Q0/wmDU/J7PXtzEbXOlqOsO65g1bcj4kw8ws3mnLO4E4NKOsCq
	KSu3+2hkes92bxKgqcA0cxpo2Mvr4f7KbXS+M3JUTKUmeb3u3p7FRcqaba8j2WUBlVDyYKayvzu
	LJzBFxpcZeFmnmoOJDjRXrhHdeMkS6pJJ9BH8ge1ImHwRK2waUGpgLZMxsevl9cV9XS0pXYeDkJ
	LqjM2yUAPtTwCoe5bHgwvrr7chWj5hz0dmjtPbvQmh3ca/Aa3pT6zDGXGNjT634HmLYBGX9gVaJ
	VlGl1o0whcGdq09WVPYRX0kTNIfJlUTsJcDAcmOmFc7xd6yTdqBZI=
X-Received: by 2002:a05:620a:28cb:b0:94c:9e64:a808 with SMTP id af79cd13be357-94f0e9791ffmr894054085a.5.1797585294748;
        Fri, 18 Dec 2026 01:14:54 -0800 (PST)
X-Received: by 2002:a05:620a:28cb:b0:94c:9e64:a808 with SMTP id af79cd13be357-94f0e9791ffmr894051385a.5.1797585294298;
        Fri, 18 Dec 2026 01:14:54 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94dfe81f958sm503403685a.15.2026.12.18.01.14.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:14:53 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Subject: [PATCH 0/2] media: qcom: camss: vfe: Fix out-of-bounds line lookup
 on stream-off
Date: Fri, 18 Dec 2026 17:14:37 +0800
Message-Id: <20261218-vfe-fix-v1-0-fc08a3869f4c@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAH35JGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ML3bK0VN20zArd5LRkoyQzU0NLE2NLJaDqgqJUoDDYpOjY2loAyUA
 DkFkAAAA=
X-Change-ID: 20261218-vfe-fix-cfc2b6519439
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Depeng Shao <quic_depengs@quicinc.com>, Robert Foss <rfoss@kernel.org>,
        Andrey Konovalov <andrey.konovalov@linaro.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
        stable@vger.kernel.org, Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797585289; l=854;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=BFKb0cDriDctjFwIpZos0O372sfR2oQpLiepCdyQ48g=;
 b=p9HYuFzaaS332C4Ue4Z0bHbyuIDUA6782EA+yRPNC+//quTAUL6xlrsDLSz9bqH1aSedhGe9m
 Lc0Qm2CI3krCkleJcaueRfQi/lIikEHl+E0u4SYt8AvP078owZcj7ec
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b24f98f cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=xX_6fddLSoL7brW-6-AA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: 7fuSv5rDcU46bofRhr-yOTMwgIW8zbJv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfXySR5sz5rHYfB
 seAUXbUfCv0xoWzjaGFSxFon0Td6vpoJk3pX5rI9GUG6u+o78nHkywBtMCF2rzdQ0lafplDDF90
 RgcOd4B+oSxn68FIybREP5r9/MBUhXF3UfD0+oYiqvr7QhvKIgmqcMGg9XSrWRTvtwCcZFhR3Nw
 AHEDJihMT3b0g81hCmD9iVXLMOuZX9KgzynEbhaD1NUSRKspAsOwmpPurTROqG/oxHh8KLVVx2p
 tYXAldjcTeQzp4S4Q8al8An5+nxJ2Hj7sFSCJ8jFk2zjY4HX1ctPKtvwiJjIfLB9W/i4X2GOGPS
 YVIBrhlGe+f2U6pVVI/Gsf5cBUUy+22d5JysZNwj2c+vI/eEBl//oOHPkrmJfbv/fSkZCJkTtkU
 N4f4X+ERUw6KnMIBTXh98VYRuCvNIeCT59RFlIvyX43wWGMVaUeeG+5UU4iSAjywS/UfGRgyhPJ
 LwoOfREVD1A/+/kc6rg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfXwYZOGGMBJ3me
 jk4uqRo5UpiEA2dd0itjE1E4nrCSsPQrjspEs3btNDMDvMHjKaVYFBQXPxHxFF3U5VIPHQBG9JL
 XvgVe7q0Cgb2OTHLWmY+Ch3iBqIKwKs=
X-Proofpoint-GUID: 7fuSv5rDcU46bofRhr-yOTMwgIW8zbJv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180036

Both VFE buffer-done handlers index vfe->line[] with wm_output_map[wm]
before checking it against VFE_LINE_NONE, and before taking the lock
that vfe_put_output() clears that field under. A buffer-done IRQ
racing a stream-off reads -1 and indexes vfe->line[-1].

Split in two because the two sites need different stable depths.

---
Wenmeng Liu (2):
      media: qcom: camss: vfe: Fix out-of-bounds line lookup in buf_done
      media: qcom: camss: vfe-17x: Fix out-of-bounds line lookup in wm_done

 drivers/media/platform/qcom/camss/camss-vfe-17x.c | 5 +++--
 drivers/media/platform/qcom/camss/camss-vfe.c     | 5 +++--
 2 files changed, 6 insertions(+), 4 deletions(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261218-vfe-fix-cfc2b6519439

Best regards,
-- 
Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

