Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796281172;
	b=C51yNs4/Kp0yZwBzp6DyAZ/3smnX1I4AqBtHJXw0iuYATfoY4izLqYsyAHhIygDY+1qj
	 GfPNJ86o33riOWKzT6/+sPv4S17z4imlWS1+FuDyzQlzRw5Bqkclrzo5UGriQf4IqX18G
	 9ZhgGOVAPBuxjYYb5NjIuLVqrU+Rg5lqEa/GUEbGoPKs2SRp1EDLQHJWdcN3nPWAxeBbt
	 TmyjmQdzC8jMxSF3+0GXIdtzQska6rfo+bnGqc4bkWsGZeMZGgH/jORd8I+dmUFmsRUZ1
	 H7sBRW83l71OidJUBgMdHMJi5lEKkb8uP+mELM5p3R8S33ry5ZjcC2TzE3m7X90gL8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281172;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ECQP51sICgesDfR9oOxAXwCGlOrHaIeZowX+jnu55sc=;
	b=3l0zPQ4grSGbqTxYHHIIyXNjzalnOAxIBMRku5lW3VbcNqLzTdWtrDaUaJUoS9HcrfBO
	 phRzgSBK9wDiTYhEDcWlctR7MjRP7AhhoEjyJbUwsgEgp2N8O9S966n5V+rm9WS8e7ZMK
	 crdV2I37cNnnBg1ysfJfLel0naTCXuMlZV6NHnhkDKSOplF+Pesv6hvblYvW6ChKs7c1L
	 2XXswpLwWG9RtbMcgkOiuRuNG8EghCw263WOOZKqo1gnnPwvdoRjZI+IRazbRAkmdTRWZ
	 mU5ZMQJQCwY8WmHxZOYj/4VzdUtEIfC0govMcmGR2oR9iC0TWMUrOA/xmug+rH8+DyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pzXkFx3c;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A8+T9LJb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D97F1606A32F
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 06:59:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D97F1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pzXkFx3c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A8+T9LJb
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36mpWG2591931
	for <stable@vger.kernel.org>; Thu, 3 Dec 2026 06:59:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ECQP51sICgesDfR9oOxAXwCGlOrHaIeZowX+jnu55sc=; b=pzXkFx3cta9hnHzW
	3H3Dx1Ah6meuNUc1X3T3G6VPH55hHiRH9VFqtV179qV6W2YQRbKeA2r/ypYruIPE
	OWuaaem9fsQCpWWz/P5v5C7WaGH2ekaP1Pdm4WevkP0pRgOGX2ZJT8Dtc4j8Mf63
	0nrKjixI68ZzHoQq+bdRTJh+pTcVth/X8sc1oiEZ+59ldWiHNwUNC6IPIZeOOAsx
	IKTm5kihFgrDCiol/JNoieIaLZrnhlIaQ3psuEre6G/3+3qey4VcpnMbbDqcz4SE
	FHBkR8fZWlDmclbvMoE82AWGUUteU2aV/Ugs842X+nO5oTUVzURCHZy3vmS6gRYr
	j7+i2w==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g401ae-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 03 Dec 2026 06:59:31 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso11979761a91.3
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 22:59:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796281171; x=1796885971; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ECQP51sICgesDfR9oOxAXwCGlOrHaIeZowX+jnu55sc=;
        b=A8+T9LJbDhtRF4yNDhk8uKx2gpJb7jQAvYCwpb79lBSZASCfTXr8hkQAcx/nJWWV6F
         ART5qgrg3RtSd3p9ATKTojoficQlL8BOCoz0OUcz6aqG2iqUVKzngvo9+wjkwYxObB08
         0rXniDLQNhycSuulpuFpAgWBf0TXJz3XkbVnIkJKWTJPyfWsJxQBFVaGEtz0Dwv5rhq6
         BMWNSVAKf+8X61UDSnzh9ZPBbIPUao9ah1SKskoI4kY6pxgiqoT6uwOhl7c38MAUz3SE
         1WlUKLrKkOKgRlods7l6CkNtaj5ruhDyaCJAlzanaZ1ZGKEXovaazmz4jGogl9FbnwCs
         nJ6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796281171; x=1796885971;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ECQP51sICgesDfR9oOxAXwCGlOrHaIeZowX+jnu55sc=;
        b=kYxWrS7BXUPUcsBbpVBqrs6sTdAhZ/jr/aWI3J1JquHrzmrOIKwJSOr6+010Rcn7VW
         NZBfk2Qm20wes0ZVWvOz+OJp42/qaJBJ4hwH63NVkY8cfwdfFOTqOZgBxwDHFOsFh4jg
         IxAEEEhjV64e4EBpwY8G9gqfp7uIfMUf7Dwtkuxu5Vx9xTwyHWzXolGVvjhS/e6nC20H
         PoVsduV20wA2QUXT55gfup3lggKndzgumgNU2FjixbNNL3iZX2+JzcdjoZyMM620pAt0
         8WHi/bXF4ljaKIY7VBye65P4KFxX2oQBn9rfroYq5U1XViKmcXuQC/LFoDR/jX75ZLz4
         vKHA==
X-Forwarded-Encrypted: i=1; AL+hErHz7AskzkMDl8UOrWAHVca7g3+lFaddZRi6BqXaYPzEyxaqvIcsIQLFsIntisJ/pZXWmkbAIMI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+L/RcHKkAK9Vuw2+QNN+lL4910vsGgqNkuuXFyseZ+u/y7LMSV
	NXs7hScKPdgJAGhtAKH8su1sV/ZWdQnOIvbMo+oRB+SCPUpg+GkD9lRckdYQSLQG4McamqBJCtG
	znvegA8mZGEjJrhBrjUH0+tMJVIF59kcyfg9x9VHK2Yn0oy2SKxhtfw2nZU8=
X-Gm-Gg: AZFdTZcYVKbJ43zP2rE6yf6UHfHJ6sZ4lEsVJjICMP++kXs/UxqgtPnP1vg9zpPZzWw
	FIUdAnhhw/XYECfGGmjOWn2cDVlxcI8txpCeX3wZcddx7hozdxkqL0AENNJdZ05Jbw1993d90/l
	7gFlJunU45fEisnKhxkQucHFlrV0TSXStJPrtFRtXNJoS+LyGc4ko1+wGnjXjTa9CGy48IEM9bD
	fPLUartUiqqTPYBTLUE17SigG4XEojiAoQj77LVP+PdY3YR03v1OanCtdH+adnMRepgzoUQcnH9
	/yd8bylw/r4KzRrnwKv3GmglDCn6wfAevL4l+IIe/i9PUbHXmPjyEygeqqgvBOhjG24dqbzwDAw
	a4ctNCzxbSbSvKwko2B+nfZfPp7vJzvInAX8DfKHzCag5VvE7hg1fMtEROcDJ5e+ctfvBXGjaWt
	9jbLF8TOE=
X-Received: by 2002:a17:90b:3d4d:b0:3b4:1ada:3c81 with SMTP id 98e67ed59e1d1-3b41c9080fdmr42356293a91.34.1796281170496;
        Wed, 02 Dec 2026 22:59:30 -0800 (PST)
X-Received: by 2002:a17:90b:3d4d:b0:3b4:1ada:3c81 with SMTP id 98e67ed59e1d1-3b41c9080fdmr42356272a91.34.1796281170052;
        Wed, 02 Dec 2026 22:59:30 -0800 (PST)
Received: from hu-bvisredd-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d32fe5sm2886842a91.7.2026.12.02.22.59.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:59:29 -0800 (PST)
From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 12:29:05 +0530
Subject: [PATCH v4 1/3] Revert "media: qcom: iris: use disable_irq() during
 power-off"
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
Message-Id: <20261203-fix-disable-irq-safely-v4-1-2774a9e036b2@oss.qualcomm.com>
References: <20261203-fix-disable-irq-safely-v4-0-2774a9e036b2@oss.qualcomm.com>
In-Reply-To: <20261203-fix-disable-irq-safely-v4-0-2774a9e036b2@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>, stable@vger.kernel.org,
        Wangao Wang <wangao.wang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796281159; l=1475;
 i=busanna.reddy@oss.qualcomm.com; s=20260216; h=from:subject:message-id;
 bh=YXMWNeV1pkqXZzNjOFu43kvMcBuSWjdiPLEN2L97reM=;
 b=GcmYDFWmEe0ztZle2w1Jwb2rcb1k5X59VPjmEfI4TeM9TcaqNtAgQPcB1UPFv4bMRcrEBSVwS
 klz5eU6rwpvD+mJuNpdVtS7KD+7dGLA1Pg91Uk505Lz5I6FBhvKtoLC
X-Developer-Key: i=busanna.reddy@oss.qualcomm.com; a=ed25519;
 pk=9vmy9HahBKVAa+GBFj1yHVbz0ey/ucIs1hrlfx+qtok=
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b111353 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=f9qQdqNCIvW5R771ZgcA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfX5sSTbVihinbx
 u/PprN3RYYURGMdSW62iYvv5ltkIVYbs3WaVT/PDveyMpfurYmhGlZp8WXv/hFPUNJDY6E/Lmmd
 frJB4nimyQOaN8YwR6Xa0BS2pnm3UI95KdeEYgtNq6rY9LS+P5tIe2Ec5E2Bd7QuXFdJZEcgru0
 mqmfYGAl/0WlSDjRunaSLzl3beTaLDJ/OkkQ1/i5EIuRU2SkX2ktWnFf0WFq1ObpkrUTN06qLUt
 8/B9Gb28B8zshpD1L0zktlns5HIL8hhQLsswY5ljxcdS5eWITmFAVm8kZ4nDQHtn3160p++A/7n
 m8rTBEgWhoQ2/JixBPZRfnHlzFL0TL4AK3a7IxSGxnJC8gLB/yzG3bnKaJ1unq6RyAdiPJ+TWFp
 OvknEHVcZcNBvum0FcYo8XqYPii9dsgZ4Orej3EYMTVPx16RVZIrRgxRB1KVd6YbM5wjzk8ReTU
 /eGDfcoGi91IgpWNGVw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfX2v9v4/XPDn3m
 cmisffqcSXhKzJTmcKdW5aJa4TfV/+sRv5tODUOgCV8UzbAlCAV2T/nnK4WGnIrsXngJMxfAjSr
 7jSqbct8e1U+YyELACcIRxAkAMiEdVE=
X-Proofpoint-GUID: uxNXvOLTtW14kddbzyWcg7GFjgUXwLUt
X-Proofpoint-ORIG-GUID: uxNXvOLTtW14kddbzyWcg7GFjgUXwLUt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030026

iris_vpu_power_off() is always called with core->lock held. Its callers
are core init, core deinit and the runtime PM suspend and resume
callbacks, and each of them takes core->lock before calling it.

The threaded IRQ handler also requires core->lock to proceed. If the
handler is woken and queued around the same time power-off is entered,
it cannot acquire core->lock because it is held by the power-off caller.
disable_irq() waits for the handler to complete, resulting in a
deadlock.

Fixes: b9c2215bdedc9c ("media: qcom: iris: use disable_irq() during power-off")
Cc: stable@vger.kernel.org
Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
Tested-by: Wangao Wang <wangao.wang@oss.qualcomm.com>
Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_vpu_common.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_vpu_common.c b/drivers/media/platform/qcom/iris/iris_vpu_common.c
index 243bd845349f..1e183fc4e58c 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_common.c
+++ b/drivers/media/platform/qcom/iris/iris_vpu_common.c
@@ -240,7 +240,7 @@ void iris_vpu_power_off(struct iris_core *core)
 	iris_unset_icc_bw(core);
 
 	if (!iris_vpu_watchdog(core, core->intr_status))
-		disable_irq(core->irq);
+		disable_irq_nosync(core->irq);
 }
 
 int iris_vpu_power_on_controller(struct iris_core *core)

-- 
2.34.1

