Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462945;
	b=4sx6gvOuq67HzUTdhSQjvjP/a9y899UCQxrF/6Siy+KbXWKKnnCeSKd+noR2/VI/ZFpT
	 7xaWr0tt21p4PBAo7UXKJxVv/PgVTi2Xih+EyICHMSkQY7hG16jyNMWV4PJAFRb6GUWBy
	 /G4tnijjH63Fhua3yjHyf/LTDBPRkSaMicJrTWGFBISjeclv4gpzN/2bCrMl1Fs48R6GH
	 +NQn53mG4jkiklB00MoFlNUMIGyiZVgEGtsHFreqPod8yhbEP5Aix0O/WGSppGh5kOGjC
	 +LVAVK8XeKLTu7uc7kKBwrk8xb4IYy1dRgXT1YxJuq+5lHKIan55GOm5/WaE+CDDwjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462945;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8shCp0ZsOV4ciMDHqmJ+dvs3xNtNFKGdl92Ur0xoRPc=;
	b=XGWQHAYais6TiWGT6D/tu8xJ38Gd9EF6wsLcQA5uEQ8LNXf+Yv5T7mtNgyYrE0DyDVJn
	 HXpE3RpXsPadPJ7rFNMElEAszaLVdzH0hC9mn1xQQmxynJaCJy0bd3ga7SUnakSA4TC6I
	 7Dx5hWsboOJg7w8BEN0Dqe5empDAa/hlCV/Ypg33HwZJ0FR1yagcWKgh5Q9qeDRo6Bd39
	 maub9f3muXvjO5v7Qb5+sRz8fQ0QKD1tPJ7cu3f8dyQtWuYLNX9sK/2ttcW/9xVElj8BE
	 ER+klgjT1O77VS6YZU+eGgUljxqWfJqcdHLMr1aaXhCjqyII11FPvkGa/YwWUfhcLJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bYd8Y6MP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h2YUUYAR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07123606A6B4
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07123606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bYd8Y6MP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h2YUUYAR
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6Vec3467090
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8shCp0ZsOV4ciMDHqmJ+dvs3xNtNFKGdl92Ur0xoRPc=; b=bYd8Y6MPaz6PJTBR
	Oll5p6iU7w/bjF9yyV4yl2dkuG+Q0cvb0VIcIcejqCOstwse313zlcVXa4vnceKd
	r7jgSon6oYO0EczHippq39C+5fEEev7Jwi9cC5y7RTDfQHIA+psITKv+oY0USpna
	wkQbF/2m1gWvrs9Yd6Ghq28fVzvKPnrtUWZ1kdlcyQ0QKcr+9Bi6YLt/MU9aQ8nx
	iwqoYIxkNiJ2dJWNSMtWnpIeqwQpHCuAK5fP3cCGQIFRWG2p4O4xRLucZg1Asv3W
	zr2BliqVCi5Lyn+JkSWktYKStnS+SfAy7Ew83GVlRkieMI2Af253e43zPBKMN8FP
	jWgJYw==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9ct65u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:44 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921dfb7ca12so1031866d6.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:15:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462943; x=1798067743; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8shCp0ZsOV4ciMDHqmJ+dvs3xNtNFKGdl92Ur0xoRPc=;
        b=h2YUUYAR9u5dyMEfJsK39N2Bi41vfea/PQGeViBHGWmPELDySSkRPtviecp1Zj13Zd
         WoMV1tQMX0lYC4xD0H4DIMaKLAlGzdMd5rOYkdc/7dslc6R6UQXBkMTirvIE2BxIfvml
         hT0S1+f33MHNtpRd9+61Qye7msWbAYryHbTDN8GUnZe3rQsROC/Fk1JD4KhAi1m6AgwP
         1AsZKMItqqke9Si5JMzO8Wn8u99bD2k7hj33EJTldPQVPf+I/QTEBA1T82J7PWs9T/HE
         TT0/fG+tA2Nqixy6gobk0ew/95kNGvn6Ftnqg33nfGbn8Td1XCGfanZuoBog+X/MqZHH
         H0OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462943; x=1798067743;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8shCp0ZsOV4ciMDHqmJ+dvs3xNtNFKGdl92Ur0xoRPc=;
        b=NpqoOLfVWAcd/nhIquRg7fC03+09/8CBeGh0NXq9/BS6+kzbWOwC9xqIMMOlHKg8cH
         VWBBEw2FjzkQOZXzyvuag2xhKEaNTXxNfXU/MqW1Dc10bCcSx+Z4gxE5OBpA5sCp5YnY
         kjiON8iuPrFRuGcs9cML16X3DnP/8W5uGskRYTc3IL8O+WtZQlRkn4Vkx0xsztbCVJns
         9nvidbzAQYohh3aGL+UOmwx4FcjlDcVFR2PQQYdveCS8yT7P79uQkZOKjNreQZi27Itg
         7p1KTgjL5g5NxJAskWwGhsAYgoNU2X6TrUHf5GW1v/bEprbSDH88357krR4b6lAMZWMU
         6/xw==
X-Forwarded-Encrypted: i=1; AL+hErE8LQ9kq+J79/8tBuIqC1VYB6JfJwwV4C4XIcr90pmU9K8Pwy9guLQHf7CiSleO2iEf/wTM6XE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+CPEBRtyh/XCgHmBAHJ1649kubWrzjDYOIHXOb2yvagjGCmxu
	0WmRSslEE4gCYiLfGNiqXWljEkHP6nHocbhp983hlQGdiCNQ7peeIvcox3uMYvJEFY7MV5bR29y
	LQcJwM+ebH9sSHRtpKUogi0JM/WX1s86CdckryLssb9zjM49JJYYSLpg/EVQ=
X-Gm-Gg: AZFdTZc1T4r0kif67XwX1fdtL29qw4GzimNABkF/EsgHI5Dm9/v4rDC5LKRNu2fMYHM
	DgFvX6aZbTJs4rIBcaDxmKZW5211I1tlmqVYerPNhM85buqSdTasiyLTqJClO/vGWetjjJ8tEjI
	i7cb61WTfqGHP1DJ8W7+w2p8V13P8HhTWXXrPMLqihAb7i+zei8u8MgFqoyA/Nvc6srjTHcDR4n
	s1TfVWc0AzsOYPgkzmzbkaHFGNg98Xa6/4YfPmvl9VmcwGmEV3IiqfQM/xf9vQnv4eLVwD4OuRO
	+rUiYz2vx2wVqBH0BiLt8/r+p9B0eZbOYzNnPzwclWwyFi18kZg7CTCWvLyIRna+OUkUgaJEOxQ
	5KTk6sC+e7Fzkl+POrnmq0ZM3x0tYkY1UMNvdTYGHMbslNhJf/7pko8aTqLzK0Kcw1hribMMcl5
	80N4qmjsSBDnQ+22wxoOY8YYG7LEiPTekjT/sl1xMNd3GHrVzjOIzX9bEtOBzY6DZkl5/6t022
X-Received: by 2002:a05:620a:1709:b0:949:698f:8bea with SMTP id af79cd13be357-94d8013a3dbmr713181585a.34.1797462943259;
        Wed, 16 Dec 2026 15:15:43 -0800 (PST)
X-Received: by 2002:a05:620a:1709:b0:949:698f:8bea with SMTP id af79cd13be357-94d8013a3dbmr713174785a.34.1797462942594;
        Wed, 16 Dec 2026 15:15:42 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:41 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:49 +0200
Subject: [PATCH 18/27] media: iris: don't return a LAST buffer while the
 capture queue starts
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
Message-Id: <20261217-iris-gen1-fixes-v1-18-8ee658176c5f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1753;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=q6GqbHJpsz6An/RMEu0pER7Sd4+zQ2ZN059UVXp/lZ4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxtuj2ZqE2ATiP8ohAare+9ZTH+fCr5zo8rNp
 4PPKNO4KFeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbbgAKCRCLPIo+Aiko
 1UfnB/4zgAp+dchxvcH4pAjZm7RpxO6nYSQGPWnc62r25SCk3oqGfTxlNJq/Qt5gruR8bb7a/EI
 vU/o55Ib6+lHCE2DRo/drqFMHoATSrcAQJxru1zbcXXE7HNb9OUg0bStnsJLxjXrEhsgcw7aFI1
 u4PoLHBYlIVZ5S49VDBVcneihoyw6Vj0ccSUYOlv5yNKXSC3oly7ZTP+JxYl41viW+GT4eUnYWO
 Wyl3cbi3d+o0gbKB4DqTtgAIBvle12/Z7zcahnR9ASr/8ixpfgUB1VAV9xiZ6NwC5d01u3DF3BL
 tonQQVYJsXWIl0FLmAhNffmyLxbe57y2TcLbbO7gtXQVpyMZ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b231ba0 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=RlkS5Wjw0XufI0C43dAA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX8B3D99XHyA3y
 XoufI2aAtXOFhrW6ULky/+dpa1wgg8nUbwarc+HqGPJtwmdBpRYHugVkOhc76EvI4om1p9mk4qR
 gLXJnPlSO5V7Q+nNRrcMkqvqQsTumlY=
X-Proofpoint-ORIG-GUID: Zbuttr7Tq1FZusQsjrGmJSQtsbY4z7oj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX39Q/TGSCMhHI
 BGo8NruRVk+TJkOVRqFj2TEldKoZbJfp7JiZDKMRROgE5IWFjULD+Jnrr7AVXc30Hted/KPqhPi
 yg0s9LD+ijVMxZMYh6J6yku/Pynwtj1s9mQH6Iwjp4VyuX8yG9iNkigkdKcTTBrLveMkxh8cTaX
 Vmghbot66fEATOZTcddhn4ZFNoQ8Y3L8eQCeTZGZD96hmmRp/NPMN8s2wYbm7rHiuBjpO0mJaQs
 pEIhv50kb1XWY80OCcET7RZv1WuBWQBFhw4IEC64+4bwR9RR0BB/zffllKHYQJwiurPihsDsDrJ
 4iWdPLSsjascKTEasHH/V1KLCn2TMMz1gyBWQvMWnqsHo4ygR1fM5gETnO7vV6VTDErdS8eXUXJ
 keIsFBlH86LAvY2m1a0RVq77P2s/WcYnDD2g/9pV6Oz3Dl1LH5X1YagyW8c8kHXeNRblBqtxcmk
 cOvzs/e3k2V2Z8cIKsg==
X-Proofpoint-GUID: Zbuttr7Tq1FZusQsjrGmJSQtsbY4z7oj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160092

FFmpeg ends a VP9 stream early after a resolution change on Gen2
firmware. FFmpeg stops the capture queue as soon as it gets the source
change event, so it never dequeues the LAST buffer of the old sequence
and last_buffer_dequeued stays false. When it then restarts the capture
queue, vb2 hands the queued buffers to buf_queue() before calling
start_streaming(). The resolution change is still marked as pending at
that point, so buf_queue() completes the first buffer as an empty LAST
buffer, and FFmpeg reads it as the end of the stream.

A LAST buffer only makes sense while the queue is streaming:
start_streaming() finishes the resolution change. Return the LAST buffer
from buf_queue() only once the capture queue is streaming.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_vb2.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index 1ad0826da1ec..6e0a09bc756b 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -333,7 +333,8 @@ void iris_vb2_buf_queue(struct vb2_buffer *vb2)
 		goto exit;
 	}
 
-	if (!inst->last_buffer_dequeued && V4L2_TYPE_IS_CAPTURE(vb2->vb2_queue->type)) {
+	if (!inst->last_buffer_dequeued && V4L2_TYPE_IS_CAPTURE(vb2->vb2_queue->type) &&
+	    vb2_is_streaming(vb2->vb2_queue)) {
 		if ((inst->sub_state & IRIS_INST_SUB_DRC &&
 		     inst->sub_state & IRIS_INST_SUB_DRC_LAST) ||
 		    (inst->sub_state & IRIS_INST_SUB_DRAIN &&

-- 
2.47.3

