Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462912;
	b=vQB8KYMGa6+jFH1TKuZDb7cKRCNd7YuAM1ScxoCK7/yz9u0/Gn+0A5MTYCfjjJhhTxIv
	 pp33Gou2son41ofbhArVRHACSaSFZUq6UXVJGa4+lse5pHSRnWB8Nm1UBwyp9eQIYPUP2
	 Qd4iUlI9aEnVuBfeuwi+xxUclBmw07Vm9r4A2EM4ZdE2HTKYdhActFzmU/6HjII2XJNuh
	 A0cQDJ58TVqvuzt+tP/pOqKbSQ6NdkO08bV9yK0XgTxPLKowOIf6yBghwtBgMAPWRCP1c
	 f+1P9jBFXbsrnYW4IvHjOMeQSJA8ZD3NdL0ZPWihUIcoiJuMz2lS3WittBcHUcv0DyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462912;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KgCE6HdjvCXel/WHPHsM0yckeKovazJSKoQZBI0AmMs=;
	b=DgaUbeORBfX3TQQIGtmiEB6sPSwYCkkCWc71sQ3PYxPvY0ZVj0JktkVw+KvthgJAC1xy
	 2+aClefKOafUpppSS5IAL2RoenhCdl521Sna3F98LW0dEtm7vzrQ7xXGlEJt3W4MDxckL
	 uAtha3R2akckO2vYP3KsYrUN2Lx5HJDiCQeaHZ6xme3oQ1LvVUd++fJhlJ0imMkbbUtZD
	 8y+aV7R/lWzs6pK6kXV2V5+/Y7WbMvoEbhfzwh+pPTVRcekt2KgFOqvqM8H7e5VjaIIiS
	 aj2UB3YEw9QPkHGZMoV3GBsDkS55RtZCRXtDahsj+y4mZQ+6dgNlMQSTq4kWg8aF2fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nBQPPcgQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QUL2plfD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A28606A696
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23A28606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nBQPPcgQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QUL2plfD
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6nh3325341
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KgCE6HdjvCXel/WHPHsM0yckeKovazJSKoQZBI0AmMs=; b=nBQPPcgQTgP5/Oa0
	lQCzbA6hbrd9hgZUL6IQkD/avmEyVGLHCbvII8JBWLRUYP0z5lwArZd2RjRl0R00
	b+0886zjixH/Pt8dXjvU9G31u2WFt/el3JrRDbilOlHRx5uAj4Ta583C1RZYMQui
	G2h3aC2CLF7kD2mWuCvRiCAGIVYTZmStdDQJr9l6lSx0FUttH9po47EQZRJ0b8Ui
	MA5hPAAmN9e5ewgg2ZWb3w9RvszuaKKvgfBB8wHvHbKfzjGuzV6A8PBCfeNfOXgu
	8uFu/ZiIylpPuRxT68bN/lC+w2DyTFQzWV7XEwy0aS2t6Lai8rH4VL1+BNhex2+H
	re7Z0Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9abmvd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:11 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93909014c85so46102485a.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:15:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462910; x=1798067710; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KgCE6HdjvCXel/WHPHsM0yckeKovazJSKoQZBI0AmMs=;
        b=QUL2plfDMMs86Z8SM83AE7q73ja68m2oAP2aYvCGrBZzmOoN7hirH1193TRDJBnPMq
         K75LwhB9XKzAGx871707WU0NmmS2RhwtnK8d08v7etU4ePeUkIKYGDr2qfy4ooyKd5sX
         Z/8Kqd9Rc7BfhOPvX3Df+8ZCvSBFvbNceeh55h0OobAv+yr6kloVOIt4DypfQhsEXvpv
         gNJmkaSB5SNOm0cGnSPKORysJMZ/vVVSRvZjcbNhpXJTSkFsvt7q98u2PXhXzj2SjSbD
         xGJ/YonAcZs9YzBQXb23XFk+repBRBef3RNfUf+At+h/ekfRTqnnm7orWHZ5Te1L4Ebg
         X27g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462910; x=1798067710;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KgCE6HdjvCXel/WHPHsM0yckeKovazJSKoQZBI0AmMs=;
        b=SJi6Dx/GXpUhO1Cn7XL0OW5TtTK3LkC/F+gc1k2SDQU0SSBDATUxKWrw9yKdzVbz1F
         USEZgag8O5x7Eq1Akal972K8ooSWtTNY5OlNHu63ZFK1Orx6JdKSvaKnzwBjDZbNt3O+
         mPMEEkLGdWNLEFLR+skGhd0h7KJR4v4Bng8GTBQh1EMYiHWOIvBprKYd6ecLGFS/sy67
         uLAX5ocdIzvXJ5IeZQtNLE6m3Tf4dZyXginNpqY4eS1/ouqVjacP2FbMnUaELqRPdg9X
         VO8HevJBxOH314CSERDxD8LLOMnQERZey10Eo2yn8qZ5rX+aHgEptLOF4N7SOyWZNuNu
         WgzA==
X-Forwarded-Encrypted: i=1; AL+hErEqNqHw8mM2mkd6uFpfgCI7UgSZ7qSJs3FEO0Ld2Aj2Qpi2bSsHSRMp5I83yRc/Z1WkQ6ZLchg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHr3+CC12nII/o93Xka6Ew8nQI+zco5C4oBH/MNfiRxyN5CkSjo
	wXhwI3yhjhJLHzy7+nDx9tNrMMo/ygNHaSRFgvzF2ZuGsji4YFcG7CW8XQ2iFIj/wQrdSjCD9PJ
	KAqIkyCM0mAsixnMNvRCK/fNlmS/NTkUYyCHxGYBHP7uPNItOq1zdF1ynNvk=
X-Gm-Gg: AZFdTZchh3IQ/TTVbH41ekLP4OYqIU2hkufNNfzY4m5SG/Z3Bj0O+yiGQPTvHrVKOcv
	GUVHzkcypgHk4rC+hgA/JBVyEw4EQkH9qPMdL7xgdgk2Ua/XYyt9deP7h6WB8GMs6fC+Z5oXOR/
	NEkfm28K51npgl4oCngVNO9VBe9IPafUwGjRX/VdPOV4gKv8EwPPy4CuNanTqEdfjogsOJl/Tim
	keMvaQuU00l+aKonOMonsnFLoRX9IRb3xlz/VnGAJc6jerVr+ZvkZK4fGEgvpGM8jeIBkghzhls
	6hGXEIt13vX9bZenOzQA9Kc06iFumm6C+HCRiv6uQt/YDf7z4mVYotp+Z/wDCIyqPOuDn7lUq+/
	NeEXNPOXwV38Oj3QzMvvU/7rZH+L5xHZORqQqhm3zUiKzuzcDYKOBlLOiHZYv4qUEUIv9vFWoNq
	81EFctH1ZfZj3Mib523LFPPUVWwTM3BcnrMB+IyWnjeB5UEbF9rxGoXNPnJfxZtmabF4REnu+q
X-Received: by 2002:a05:620a:28ce:b0:93e:f0b9:505a with SMTP id af79cd13be357-94d4879eb44mr826180285a.58.1797462909803;
        Wed, 16 Dec 2026 15:15:09 -0800 (PST)
X-Received: by 2002:a05:620a:28ce:b0:93e:f0b9:505a with SMTP id af79cd13be357-94d4879eb44mr826171885a.58.1797462909100;
        Wed, 16 Dec 2026 15:15:09 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:07 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:33 +0200
Subject: [PATCH 02/27] media: iris: defer Gen2 decoder capture set-up until
 the first sequence change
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
Message-Id: <20261217-iris-gen1-fixes-v1-2-8ee658176c5f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7085;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=OF6wTRnEQkKeGHiBjxjsexgifEKXn/dDqB3hYpQ76b0=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7aydLzi5/imIoHSzJQ52b7rThm8f1ZQNDXu0tFI9ZZV2
 4UqpuZ2MhqzMDByMciKKbL4FLRMjdmUHPZhx9R6mEGsTCBTGLg4BWAi1ws4GKZxfN7SEeHtE1S+
 5AOfmP65Gd73go5fkda98ZxZ6YahoVmo5imtd09k/EKTrJpdVnZKbnQ6/25Le7FITlmHj7Zr5qS
 4JsNM56PFF5nCp6QLRxbZTP95yjtrifbMdz57ss2WNxkn68zpdvawidft/Kdg93NV5kKlMxUO/0
 uLGAvvNDhcDjzpllbx1L9dgunGmZe5DabON1fGHeRv3MV7Q5T1se5X81kJhxubf77qs1FYomFtu
 UbpjsS23OPdT81fOwQrznl/507UnhcRh8tOfdqglybCfVb3+UHhs+m+ySe0rQ9O6f7XN/evhEEJ
 a0LhK4ldnA7/L3oFv+RxNWlfonTd4cA1+euX7rM7PfcCAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b231b7f cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=VoM6XmOkzUtmpHbIHDsA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: 6Ys8gVcJDLMuNEr12y7Wf9-B802PzS2p
X-Proofpoint-GUID: 6Ys8gVcJDLMuNEr12y7Wf9-B802PzS2p
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXx3iS+YrWKDSU
 RCcrJgjNzds2Az7CYnHUq5AQU85SMDh6wNAhIjoMPWOdR4dInSu9TZCj86oQkuHHOfGqtFz5SQ8
 MgY0zGAHaOXZS6+F+WQWe4EzXf0ihOo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXyKIc3RgScetN
 V2tHGUBz5toq4u1ORLwoAEX6UpUtGR/LNCV9QdJZzO1B8FHmL0d7YpduHTOSGr9kvkYLN4CmSPM
 jGPfVS2fx7uAYFC5gLvX0BU6jWslt4oyGtEu0D5yug2T0VuEBvZAUkRa3oFB7VtH6nq8j0PBrOC
 mFyKf/FvipLFUyXcTVWegmYbnwacvk6/zPOdNco5EjJNt5SB+kyRHOptv2UqIT4crc0jw1hoM4L
 /DSv/Mf+2GJmMrYh6GkT1dRlizpCHLc0kzXmmdnqnFGElHdK7E2ZV/dgnSPLDQZjILTGoo7Yhdw
 xZNrc6+VzJSAjzS137vcHLOKAfezVlPOXXeZPbhqwTL5h/rouZAHqyBnUDVR/IPSdHC8bUUlMWA
 LcJQ7qXEHk1S8N41yd2CtHmCYqhgSHiGY7wr13HFYfNyW4Kq61d2JQUpmgeaso8vmlJ6oUsfVgP
 ffxAEO9EVw+RzFFyvnw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

FFmpeg starts streaming on the capture queue right after queueing the
first bitstream buffer, before the firmware has parsed the stream. The
driver then configures the raw port and queues the DPBs from the
defaults, racing the firmware's own parsing of the first sequence.
Depending on which side wins, the firmware either fails the session
with a fatal error straight away, or pauses both ports on the sequence
it parsed, which the driver turns into a resolution change: a source
change event plus an empty capture buffer marked LAST. FFmpeg sees the
same format it already set, takes that buffer as the end of the stream
and stops after a frame or two. On SC7280 this breaks most of the H.264
conformance vectors with FFmpeg and a varying set of HEVC ones.

Gen1 already waits for the first sequence change before setting up the
capture port. Do the same for Gen2. When the sequence change arrives
and the format, crop, colorimetry and buffer count the client set up
still fit, set capture up from the parsed parameters and keep decoding.
Otherwise report a resolution change as before. The coded size is
compared after the S_FMT alignment, as the firmware reports it
unaligned.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../platform/qcom/iris/iris_hfi_gen2_command.c     |  1 +
 .../platform/qcom/iris/iris_hfi_gen2_response.c    | 36 ++++++++++++++++++++++
 drivers/media/platform/qcom/iris/iris_vdec.c       | 32 +++++++++++--------
 drivers/media/platform/qcom/iris/iris_vdec.h       |  1 +
 4 files changed, 57 insertions(+), 13 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
index a43a9d7687ad..73c705e562e1 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
@@ -1385,6 +1385,7 @@ static struct iris_inst *iris_hfi_gen2_get_instance(void)
 		return NULL;
 
 	out->inst.hfi_session_ops = &iris_hfi_gen2_session_ops;
+	out->inst.defer_capture_setup = true;
 
 	return &out->inst;
 }
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index 0c4ee6361e40..e836628f4fec 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -666,19 +666,55 @@ static void iris_hfi_gen2_read_input_subcr_params(struct iris_inst *inst)
 	dst_q->min_reqbufs_allocation = inst->buffers[BUF_OUTPUT].min_count;
 }
 
+static bool iris_hfi_gen2_capture_fits(struct iris_inst *inst,
+				       const struct v4l2_pix_format_mplane *old_ip,
+				       const struct v4l2_pix_format_mplane *old_op,
+				       const struct iris_hfi_rect_desc *old_crop)
+{
+	const struct v4l2_pix_format_mplane *ip = &inst->fmt_src->fmt.pix_mp;
+	const struct v4l2_pix_format_mplane *op = &inst->fmt_dst->fmt.pix_mp;
+	struct vb2_queue *dst_q = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
+	u32 align = inst->codec == V4L2_PIX_FMT_HEVC ? 32 : 16;
+
+	return inst->state != IRIS_INST_ERROR &&
+		ALIGN(ip->width, align) == ALIGN(old_ip->width, align) &&
+		ALIGN(ip->height, align) == ALIGN(old_ip->height, align) &&
+		op->pixelformat == old_op->pixelformat &&
+		op->width == old_op->width && op->height == old_op->height &&
+		op->plane_fmt[0].bytesperline == old_op->plane_fmt[0].bytesperline &&
+		op->plane_fmt[0].sizeimage <= old_op->plane_fmt[0].sizeimage &&
+		op->colorspace == old_op->colorspace &&
+		op->xfer_func == old_op->xfer_func &&
+		op->ycbcr_enc == old_op->ycbcr_enc &&
+		op->quantization == old_op->quantization &&
+		inst->crop.left == old_crop->left && inst->crop.top == old_crop->top &&
+		inst->crop.width == old_crop->width && inst->crop.height == old_crop->height &&
+		vb2_get_num_buffers(dst_q) >= inst->buffers[BUF_OUTPUT].min_count;
+}
+
 static int iris_hfi_gen2_handle_src_change(struct iris_inst *inst,
 					   struct iris_hfi_packet *pkt)
 {
+	struct v4l2_pix_format_mplane old_ip = inst->fmt_src->fmt.pix_mp;
+	struct v4l2_pix_format_mplane old_op = inst->fmt_dst->fmt.pix_mp;
+	struct iris_hfi_rect_desc old_crop = inst->crop;
 	int ret;
 
 	if (pkt->port != HFI_PORT_BITSTREAM)
 		return 0;
 
+	inst->first_ipsc_received = true;
+
 	ret = iris_inst_sub_state_change_drc(inst);
 	if (ret)
 		return ret;
 
 	iris_hfi_gen2_read_input_subcr_params(inst);
+
+	if (inst->capture_setup_pending &&
+	    iris_hfi_gen2_capture_fits(inst, &old_ip, &old_op, &old_crop))
+		return iris_vdec_setup_pending_capture(inst);
+
 	iris_vdec_src_change(inst);
 
 	return 0;
diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
index 71304fceb146..a71724344142 100644
--- a/drivers/media/platform/qcom/iris/iris_vdec.c
+++ b/drivers/media/platform/qcom/iris/iris_vdec.c
@@ -475,6 +475,23 @@ int iris_vdec_qbuf(struct iris_inst *inst, struct vb2_v4l2_buffer *vbuf)
 	return iris_queue_buffer(inst, buf);
 }
 
+int iris_vdec_setup_pending_capture(struct iris_inst *inst)
+{
+	int ret;
+
+	inst->capture_setup_pending = false;
+
+	ret = iris_vdec_streamon_output(inst);
+	if (ret)
+		return ret;
+
+	ret = iris_queue_internal_deferred_buffers(inst, BUF_DPB);
+	if (ret)
+		return ret;
+
+	return iris_queue_deferred_buffers(inst, BUF_OUTPUT);
+}
+
 int iris_vdec_start_cmd(struct iris_inst *inst)
 {
 	const struct iris_hfi_session_ops *hfi_ops = inst->hfi_session_ops;
@@ -485,19 +502,8 @@ int iris_vdec_start_cmd(struct iris_inst *inst)
 	dst_vq = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
 
 	if (inst->capture_setup_pending &&
-	    inst->sub_state & IRIS_INST_SUB_FIRST_IPSC) {
-		inst->capture_setup_pending = false;
-
-		ret = iris_vdec_streamon_output(inst);
-		if (ret)
-			return ret;
-
-		ret = iris_queue_internal_deferred_buffers(inst, BUF_DPB);
-		if (ret)
-			return ret;
-
-		return iris_queue_deferred_buffers(inst, BUF_OUTPUT);
-	}
+	    inst->sub_state & IRIS_INST_SUB_FIRST_IPSC)
+		return iris_vdec_setup_pending_capture(inst);
 
 	if (inst->sub_state & IRIS_INST_SUB_DRC &&
 	    inst->sub_state & IRIS_INST_SUB_DRC_LAST) {
diff --git a/drivers/media/platform/qcom/iris/iris_vdec.h b/drivers/media/platform/qcom/iris/iris_vdec.h
index 5123d2a340e1..ceb0d9133a5c 100644
--- a/drivers/media/platform/qcom/iris/iris_vdec.h
+++ b/drivers/media/platform/qcom/iris/iris_vdec.h
@@ -18,6 +18,7 @@ void iris_vdec_src_change(struct iris_inst *inst);
 int iris_vdec_streamon_input(struct iris_inst *inst);
 int iris_vdec_streamon_output(struct iris_inst *inst);
 int iris_vdec_qbuf(struct iris_inst *inst, struct vb2_v4l2_buffer *vbuf);
+int iris_vdec_setup_pending_capture(struct iris_inst *inst);
 int iris_vdec_start_cmd(struct iris_inst *inst);
 int iris_vdec_stop_cmd(struct iris_inst *inst);
 

-- 
2.47.3

