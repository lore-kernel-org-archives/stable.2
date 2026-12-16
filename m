Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462938;
	b=v2WwmrtJmM5415gDGKOcCmJ59ivOlnhqJb/b42qP/PnNDqTJOXmZw7mo/WOMlnVBAGPE
	 95PicMUePwHQWk78L4d+5GHhD5Nkb+hcDcbCpU8CJVQSWbWB8jix1X0SDVBZH09ilM18S
	 /VwMNP3ZxzSjaWcPFa2ACk0fnGhiZ9RN0ziH7fxX4IDpAGuWf3XjuOR4XbYiFQp0cTj3S
	 6imYliEiJjVu8/6u21gAbFv+y6plQdgH+asuxG2hF3Q3T/ukcFSyBURb/F+euccyauvVh
	 NvUWAQx6F8SsMRam6XWH4c/WcwHHzFS2ewxB1fI7Uf4ZmPZR0rbEj6R3M3t9vZSRLuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462938;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xgYOV3eMod9gdA/BdGuD1PEBcERL5o3fOX0/OhRsQWM=;
	b=aU+IvAIvyZur/hJ8bMSvrw7lP5R/WlnQuYhU3EwKcHExsinOphXeY5f3G1I47HjbSBN+
	 RMspLcr0I2UzL5N01WIgqJcmmhgz8pjij383UZrZNoXe0SmvXDaHdxJrzdHbGxsXQ9VDN
	 UxXv/fovRkVEnM0E9S1gY8BspBdumhry2HI9Pmm3RCQ8FBsgqZyDgnXsLzuBMoex0jTyJ
	 Q0rrEWRSBxPc2svM7qlJhOZN8ToF5asDCz6yWHOZrUUAE/4A8pt8mbpkVs08TKlyH3MWE
	 mpb0iH0QP4SU4nLe2Ims/wLHhXUQw8cWpZicQrVez5ra7Xa87I4CWQAeFmuxlwugz8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b6lMTcKd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cHsxCPyO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD5DB606A69A
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD5DB606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b6lMTcKd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cHsxCPyO
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6jTB3166637
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xgYOV3eMod9gdA/BdGuD1PEBcERL5o3fOX0/OhRsQWM=; b=b6lMTcKdIz7EvM1p
	3FIHiA/Vs9duFo6Cc7Zm8qOy3iEQPHJD7YwRwqGcvsBNL+lDz1XBf3cwkQl6KBxj
	M+hbfvhDcBi595X5Uqs9zkN76F7UPPhNFHn4hU/ybVMs597Hs2nKA0Z8RAOcnfsR
	sT3r+Na8vbfB7t2fP9RWd7q9NUfBBQwSSGQLYT9r7ncN/MvtMgxBiHanKuyjKYlp
	+vu/sNwwVXFnU3B8xMLWh56cLEB4eUD0XMsenhBl5MD0hTy/ct1hmT0JSQGy7reA
	Vy17OUUCN/zAknOtXI/EkMwz1wwxxPKw3P/5ifQkTwJ71QSm5hhPYJ9TsTF5F9e6
	AiknWg==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn0t2s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:37 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921dfb7ca12so1030146d6.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:15:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462936; x=1798067736; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xgYOV3eMod9gdA/BdGuD1PEBcERL5o3fOX0/OhRsQWM=;
        b=cHsxCPyO79kJJdQ83rgY0H3B05+5dfC1j2fzCvNU2Ugwk85aTREN0V8ct7bhF0D6XL
         sRkx9t4K+EpA3wMNomDHskDzDRTzpk5nm/R6jS6vmUrX1LsawLHODAAt9BLPOjbFKg40
         zvQ7A8zprWUcX/yYd2NgaY+CRIR710E3yerQ2zaBCNcT3Ec60oMpHrmuar/jvMEgVh3g
         3Cyv7Sy0cppidnV3f88AlKdXLx+AHduZ6/Gn62ljUMlHB8gpSGVaixFg0fwufu1SlyHd
         8RMsR66TfBBjHJIfBrcg3sE6ta9cNB+2c7Pi4/hDbR9pQSKwRR+AKd9RCHBcISrnVZfP
         JZVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462936; x=1798067736;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xgYOV3eMod9gdA/BdGuD1PEBcERL5o3fOX0/OhRsQWM=;
        b=HdTh1PEKDnjdkO2/b4CYssvZZvTkZqXglINRO2cH3zClUXZ6vrcdufBlORNXPHLA20
         XH90zcxnSTJjREbTIElSXHJtCJgqjR8YpQYGeT8Wz89ZDw0l9UE4J96bXlf5iEKg3Kq8
         QjyaWf9FNUz0eGWrnJgS2oG4CkjHbAYBVWVBtb7tthiw3BsG5ejmtp5S7QbGS2Evg5vG
         lnqV5ATgAblbdoUcH9LLVgca4fZ7ndzyevt5a8Zvakr/g/YB5T6/Fz8ycT/lBTAKaUNn
         uV19PGzLWOOkM1Bt04WkzuYwZucLvmszqfvCLSR9lGBpsR9/TjUBeqKDuprSHu0kxkd1
         XM3w==
X-Forwarded-Encrypted: i=1; AL+hErFg4jwjDMZyRuQOR5k840tGYIKQunJlB+FuUBmpBtnAdLdvkRzbNrBxVeihpt04JoM4rHmluho=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfhYMPrT3ok5WV60NMJ7w+am8CjDDPPIwi5BOw+9VKvNPzYL2U
	kS5oHiqvFrEfPbnak+H20fV4MlJlYGUpNHarB9KLFRDWAUvudUOmU5DpyrL6CJKa2AL7usgs4/+
	yhkCbQf6AHjzbSBGoAM0PlxPZaWscjcEWdsydoqR02zrZBUBf4KdE8tOTZuM=
X-Gm-Gg: AZFdTZcnvO1Bnu5X2rB9Z99whQSjLf7qwtDBgEQK00o10DRoVpVEWu6Xb3Ksho4lpiY
	PgzSUsRzbcUStYuu1yhZYmKbisxASVxZKts45lOpJ2LC/Y/JLWuKjoAe2HfmFpSsUkDHNGUo6/7
	EokAUOI0asBA2aijNZot1eShfDUIWHdV6LP0I26sTMYc+7ODJaLNJCcv9eED72MTo11UNqI+B7R
	hLr9PyqMQF2mdIo00CecPtB5+ErZ7UwDjICOFhM9CUSLAR6Y2EV3ZjC0WFqHhkdVbdMbLsuFT+b
	4DHfP1p7BywSTyYIXM+CVKke/TCVUMp7rPSF3N7/b9fyJBsnPlSpzD8vmW+Ue4HMvjzuCWiNYsu
	J59pYdo4VLKy490jvMHgyG9JJOx7pLBQBtogi2jJeo7CJU6iUpT4D6PsZd9/b1oYSRFZiZS+v26
	5klNcA6mR+NLvfiXm/jQ1914S+Q4tZ2KaC+utVHaO8Xr9gP6wPQg8XC3qFmZuGT0fTRjrEZ4eR
X-Received: by 2002:a05:620a:2801:b0:94a:7c04:631f with SMTP id af79cd13be357-94d8071d66cmr653837885a.58.1797462935930;
        Wed, 16 Dec 2026 15:15:35 -0800 (PST)
X-Received: by 2002:a05:620a:2801:b0:94a:7c04:631f with SMTP id af79cd13be357-94d8071d66cmr653832185a.58.1797462935420;
        Wed, 16 Dec 2026 15:15:35 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:34 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:46 +0200
Subject: [PATCH 15/27] media: iris: fail the queues on content the decoder
 can't handle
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
Message-Id: <20261217-iris-gen1-fixes-v1-15-8ee658176c5f@oss.qualcomm.com>
References: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
In-Reply-To: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2365;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=cBHlQoTL7QfKtBX+RSgFfmT7Du1gK+JZzhL+Bmh7tBY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxtsGqiiTB65T1HGZdbVmAGg2+0U9yTGlEFZe
 mLB5NRfDZOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbbAAKCRCLPIo+Aiko
 1eLDB/4ueEvkt0x2t8cXGyMIEq8huznGlcT++zftPmIYeoYSvo4M7TEu0v0ru0vSpIjLgh6K0rv
 JknpFRKa2LRs3bY/T8l9gkOxnEmX3X3Gcds/5X0VPAF6UivS5ArRqAZnMr3C2pe+mDBDvzejOgT
 bLjQgrzzeAN86n3yN2CdGPhtk6LXE1Cr5yLpgPr+s0iwLTaMJdX0EXJTya7ApReVdGkAi4/SzkS
 6CqcNYfbDEu3gXyws2rqcNyhEIyudA0iHu8aWiraFVeR5LNgrKRXYv4jBjbX1bsBOzBo4RgzoFD
 964SZOZc+BMCypTrygkLdI8VJQJ1ovUmEdbMCgievsCehCAj
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: iRCatZtHkFrSJdI1XLHzX8vr6zspFuMp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX7fhESR+Iuo0F
 i4tJ0VOzeBMWU1oSBmVQxspMlJtoU1XBY1J7btB7CMYUoHD0X4q9oVo1KrJ+A7HUvpQ1tXL8Ejt
 OksmXS/0VUAU7VYukoPGOZz8OLn+ku5pShkfZ9lQS357G4vLD/7JkNh+BSwWdzj839KonikXe8X
 UVP9JXrtYWMUAASkOJEHznsisxZNtJDa7PwF9K5LzPirlHu04e1qq1vd8WphI42Q9E+HMg0V2te
 LZXXiMzg3phUrvZsD7RjbVFyWkNWqTa3rmrNBMsDb7ZHx+ORomVR+AAsLUkqcOvEUwilHUWr5AY
 d/3cPK/KTpC5Ioiz/9oO3MNfYRjGQJTSgy0n6CrzFwOkyVfttcfd6hoPYJGOPsFqBReFwJnUjEV
 TeWb1m48gZl9mu2vrnjG+M7d0j2dRZcLbMK0yYSZ6L5TUESU11YjLWVnBmeuMfV00rXICUWkF+I
 LHs0Wt8FzgmnXFvtzrQ==
X-Proofpoint-GUID: iRCatZtHkFrSJdI1XLHzX8vr6zspFuMp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX9fmUiT3uxQ2X
 j86+3o6Bbdkncg6cyphgnkhwWcRVCWjsTbXtF/tKreitGDnoZ8fiuBeQht0kay9VBCpyn1OV5Zd
 MpqEcfuRum57NHT0r0iKv5SHpaybMoo=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b231b99 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=V_pYxTdN2Q6acdh5KlkA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

A stream iris refuses at the sequence change, 4:2:2, 4:4:4 or 12-bit
HEVC, or interlaced H.264, can leave the client waiting for frames that
never come. The firmware reports the stream properties, the driver logs
"unsupported content" and moves the instance to the error state, but
nothing of that reaches userspace: the source change event is sent as
usual and the queues keep working. FFmpeg then waits until it times
out, on RB1 for interlaced H.264 and on RB3 Gen2 with Gen1 firmware for
the HEVC RExt streams.

Mark both vb2 queues as failed, like the session error handler does,
so that the client gets -EIO and EPOLLERR right away. A player can then
fall back to another decoder instead of stalling.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 1 +
 drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index 7d034d71faed..f3a1efeb29d4 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -170,6 +170,7 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct = %x\n",
 			event.bit_depth, event.pic_struct);
 		iris_inst_change_state(inst, IRIS_INST_ERROR);
+		iris_vb2_queue_error(inst);
 	}
 }
 
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index fc02e1368860..30a73be9e2de 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -657,6 +657,7 @@ static void iris_hfi_gen2_read_input_subcr_params(struct iris_inst *inst)
 		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct = %x\n",
 			subsc_params.bit_depth, subsc_params.coded_frames);
 		iris_inst_change_state(inst, IRIS_INST_ERROR);
+		iris_vb2_queue_error(inst);
 	}
 
 	if (inst->codec == V4L2_PIX_FMT_AV1) {

-- 
2.47.3

