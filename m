Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795882220;
	b=kdqkIdEYyVp8EFyyYZ1am9TpdFuTBvI9hV5fxUiqWrz5WaBWAtUMIVbUA8EbDVBNkeKu
	 ktlJdC9WwlUCfdkrn15PtaiBglOB+Kee+wVOE+9X+VDxB8ASyNcd1Q5G4Mdx4vFdbPNal
	 yd/RipT22X5rT7ZzkeDkn2npP6yCzEE6dEZB75S6TmwThefa9E4xyhlm8eZwXpjDS3oPo
	 HHRbBERCpY8zp9F8UIWc9iMD+Tcw/I709M8/z73WvsrHrHThV+5NvyREd3/UFONAQGhNj
	 vVJXAAqMBDqTAJNgObuPSZAb80cuPoVQQ5T7MISTRtNLsrEex/gjbMDDqJW5fyrQ1ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795882220;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CQ4VhcdE6arRqEIHUI74KdSfdPPk/2TMBzpKmpBXof4=;
	b=4bUS+olGsytjw4REtExBK1ZYemoiem1cAid6QtD9IPbSEF2OgHAEA//gSI0zIVcMpF46
	 n8QlOAiAFcdR7QX8o6tE/usF29tJCzVKJZjh3hLmvrkSKk+9gJpqHXZ9+GwZEyn+1X1PW
	 OqAVnBdFgd7bqlsYASEFf67bMygOOOLq9oUCjrp9V1pNrxgpNmm4VbyWC8rY4SfCXVRwo
	 n8Ic2n5p2DAGUT12GS+ysvCCPjPeeQoIOm96rAlDktU8vx1+oBwNx+98VNahBG7U0Auka
	 pZcqn/cecRAREsGGlhxhY1QjV5CePA6/fWi/4TUQdJy58L7dO6VOvGEJLDYBErID2bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P2JkTk+Q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D0Wa80Tm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9375606A31C
	for <stable@vger.kernel.org>; Sat, 28 Nov 2026 16:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9375606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P2JkTk+Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D0Wa80Tm
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ASCoswV994172
	for <stable@vger.kernel.org>; Sat, 28 Nov 2026 16:10:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CQ4VhcdE6arRqEIHUI74KdSfdPPk/2TMBzpKmpBXof4=; b=P2JkTk+Q6NYg5hSh
	K4m0BQVoOrFcUugLmoIs1r/zUdt7OeZwonR/niG13zA/K44kn5VcxdRAkRuNNS1P
	4mGR/DbmtqVzQvnMdOInYLCRKMTAWEZJ1cE09I8R85uhvb4z6u8sncEsypmqZ+hT
	5D0IqYJGLY9mUPq1TOUBREtP/NG0IvMBWhEnoROAQZq158EEVlsrBU5tMuJanVTz
	ZcZQ4jARUeZ2UwKCUvFhYhG9t5tN3LCTieYnEyB7GlUBeveccb9UyoOQkWHy7dvT
	eIa+veyM7HN+Wu79Q/09x/XOq0Rxry+/RuOMlN/7cWv2AyEwzOh/p4thiDJYX8TZ
	PdKb/A==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q63179s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Sat, 28 Nov 2026 16:10:18 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-154e9d2d94fso1147709c88.0
        for <stable@vger.kernel.org>; Sat, 28 Nov 2026 08:10:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795882218; x=1796487018; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CQ4VhcdE6arRqEIHUI74KdSfdPPk/2TMBzpKmpBXof4=;
        b=D0Wa80TmIqD7jDqXw9NMudAHqthWfdqry+DdBgHGeg9eNvWrNJQ0F33zP/kVHVE/lb
         LLt0xD/lzKQnYLOiZpWF9/W8OAPSFbcrm4O8RxO2ks8Oojr7BWfh4fBTFfQCsnhpfc5x
         YSOHteeyvIMGS3WpqiJa2o1vr4wQ7K+6JOOw42GIoKzuMUU3SEPVFQ845RbXjmtOM8ie
         F4GgnpD3LZLdn7wFgzxYLvamCABV38pd6/+0/Fq15pM/VrKl+v3sd1hrKpJ5OuywwMcc
         fNY47iDkWmF55xqtNZ0e9VN3TkLtE5NlMUSYAkMNB96vO58jACd/3r3JGKrWFthM4a5m
         xmhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795882218; x=1796487018;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CQ4VhcdE6arRqEIHUI74KdSfdPPk/2TMBzpKmpBXof4=;
        b=0UHDgPNagu/AmBF5CqS0BZZox4yJFqwm0ZmG3XNHAQZYZCNSI5E+FT4lsdWFvJlkzH
         5dt3fX+x5doD72lvqkvm/X1fg0WofrMKx8QHPX4lrbMDgiaE5fhVKUFodUjSlCeJZUWz
         T+3MgLwezaSlWwP5MbAYGhosQOFcTsjw23V6p6e6T0RBevfGUxGzEjwRh9T787QO/00H
         6SfRTmCZP9kndp4L5aTo9SDaC4PQ9KbqzpGwbnMCl+8Jrreke2QTBNP+5MD6B2YcIJkq
         BvYv42KIn2NDvtyawPZ3eA3fp7QOOf6CGj+YBoJ1iTGMni39gjm2Va8cE+j+HDn8PobK
         YzuA==
X-Forwarded-Encrypted: i=1; AL+hErF5VE7gVC3LRxv7mRoImGRbUg2JR1Ay00EHHmTgPiKLayxYf40MDeMxoufv7yVg7cw+N0CqoN8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Bfq2XjBG5WQPhVUUyupK0PAqDhiERi5O8z3miZZNrgUyeP00u
	zIm2+6V62EfOI3lwd3LbEPY4ycncE0cRXVbhwfJ/budMXjgn9cTKpiFvddLl6kVh6ercQbdgK2C
	6/GhRcB3IL59dtX/sy+PBexm/Uzy/LfScGVJymmoN94NRYPlRuL8RdaQi2D8wPXAsTSo=
X-Gm-Gg: AZFdTZcT16oH7favt+uShhhRBvp5avwNJWOXefc8I5oXc3O8vspBsXauq9jBGEwcWko
	cZR+kq1rq/uDQS7FgvN4KlIkg4hvr6xgVaIVx6ipsmajGhJ4TVZCGcnWT/2xlJxUcOjCyW3QJTb
	Aed4qV1XmSpXddO5IrYfjww60O10DdsuL18ruL75JHvG7sit2yOdIL0utuyIg3ENlH7qUeNnuz1
	eNpYXt14zYbFot6DAxZ7W0prPNO/oyTG5qv/0F2semXf2Sm50uasUXQHWaxEy8YDCzOJeTbNlX4
	0lF2Sxu9NYvYm6o0qa5/sOV5RVZv2gq6+hu6vuSumWGuv43oX103fs2L++q27Dm4iRWwa4P4TwQ
	EJ1pn97jypxPE0vJ6MBDp7Ra3Htj4hHymviG63VweAKL9leIo4tX2tDZxMGVzWbgCL+dxVJ3QU7
	exgejnC8KoyA==
X-Received: by 2002:a05:7022:ea8b:b0:1ab:fe29:5081 with SMTP id a92af1059eb24-1b5568a8a15mr27593741c88.20.1795882218269;
        Sat, 28 Nov 2026 08:10:18 -0800 (PST)
X-Received: by 2002:a05:7022:ea8b:b0:1ab:fe29:5081 with SMTP id a92af1059eb24-1b5568a8a15mr27593725c88.20.1795882217738;
        Sat, 28 Nov 2026 08:10:17 -0800 (PST)
Received: from hu-anupvish-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm98647481c88.14.2026.11.28.08.10.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 08:10:17 -0800 (PST)
From: Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>
Date: Sat, 28 Nov 2026 21:40:04 +0530
Subject: [PATCH 2/2] soc: qcom: aoss: bound the cooling devices to the
 binding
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
Message-Id: <20261128-b4-aoss_cooling_upstream-v1-2-55c1b0578582@oss.qualcomm.com>
References: <20261128-b4-aoss_cooling_upstream-v1-0-55c1b0578582@oss.qualcomm.com>
In-Reply-To: <20261128-b4-aoss_cooling_upstream-v1-0-55c1b0578582@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Thara Gopinath <thara.gopinath@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, stable@vger.kernel.org,
        Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI4MDA2NCBTYWx0ZWRfX77ZgZsfv93hw
 s4F2MP3d5MbuDx+lp3IYurOsygBWqw8dx9KstJurfiCCIkoaJxOsPxiL5M0y3BoTb23O/3zdrwO
 ZQn21xhqnhBXK+FWOwuNgPdjiqwnpdI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI4MDA2NCBTYWx0ZWRfX5wc27tZNNFQI
 vwDxEAzuHc/6ikiW5vAL14wFc9zRW0O2tplw38tNm/YlE7L4lg/pCZ2J3mcYLiAfCdu3Aag1AQS
 E544YrS9mq5Nh7LSA9BozuPKGu4ZyXxl691xiq4Y6rxI4yv8ylhvWXQ/ZiYrtv9fonZub957Vd7
 uQx1JT9mlQ/jrlYGDB6RkkBCkvffCa4lKSPgFZSos0UKt2mac85d+/xleKMVfS+n8r+qYbuJr3o
 MkRuhk2VwU1FVJwwMLurwwocsvk0XwmlaKUK6uGYlk8Y708Phf+Yd6myQsIWW3JO385aESnDaIZ
 VbMElCp7dcbhh42FjNuW80Mh/Ys8h8qheu4fjwqI5Oif0D3WvCXBqOyvS0K8My+2iHjq0YUobJQ
 q+aISHQ+wJbcUU2Z8RN5U2tQNO0O+s1hU3URPzpUQUQr+1hD/OGYzC/2R/3XqOKwwWT/CXzfHRn
 lFviC8U+CZNgfValTeQ==
X-Proofpoint-ORIG-GUID: GCqContbx_XjZjKQ2KDpRyPX0gCpQvnT
X-Authority-Analysis: v=2.4 cv=WtO+otfv c=1 sm=1 tr=0 ts=6b0afcea cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=_5cCeYdfwWRxwekHKasA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-GUID: GCqContbx_XjZjKQ2KDpRyPX0gCpQvnT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-28_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611280064

The qcom,aoss-qmp binding describes three cooling devices, cx, mx and
ebi, but the driver allocates space for two. The registration loop
stores one entry for each child that has #cooling-cells, so a device
tree with all three children writes past the end of qmp->cooling_devs.

Size the array for three entries, and stop the loop with a warning if a
device tree has more children than the binding allows. No in-tree device
tree has all three children today, so this is latent, but the binding
permits it.

Fixes: 05589b30b21a ("soc: qcom: Extend AOSS QMP driver to support resources that are used to wake up the SoC.")
Cc: stable@vger.kernel.org
Signed-off-by: Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>
---
 drivers/soc/qcom/qcom_aoss.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/qcom/qcom_aoss.c b/drivers/soc/qcom/qcom_aoss.c
index 44b0c457e4ac..6bffbf4c64c2 100644
--- a/drivers/soc/qcom/qcom_aoss.c
+++ b/drivers/soc/qcom/qcom_aoss.c
@@ -47,7 +47,7 @@
 /* 64 bytes is enough to store the requests and provides padding to 4 bytes */
 #define QMP_MSG_LEN			64
 
-#define QMP_NUM_COOLING_RESOURCES	2
+#define QMP_NUM_COOLING_RESOURCES	3	/* cx, mx, ebi */
 
 #define QMP_DEBUGFS_FILES		4
 
@@ -410,6 +410,11 @@ static int qmp_cooling_devices_register(struct qmp *qmp)
 	for_each_available_child_of_node_scoped(np, child) {
 		if (!of_property_present(child, "#cooling-cells"))
 			continue;
+		if (count >= QMP_NUM_COOLING_RESOURCES) {
+			dev_warn(qmp->dev, "ignoring extra cooling device %pOFn\n",
+				 child);
+			break;
+		}
 		ret = qmp_cooling_device_add(qmp, &qmp->cooling_devs[count++],
 					     child);
 		if (ret)

-- 
2.43.0

