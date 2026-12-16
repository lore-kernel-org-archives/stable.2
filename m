Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462921;
	b=Ntb8vGo/131wved1oN2rG40nwQc2Qxx+A9ODrNsxNPZ4BctPCQBOhB3rhSsgcpW+n7rz
	 Is9nJhpqFdIYGMCAX2tISEpVJ15JpXNUW33SjYrVY7Oikb/1a16/TlZ5OeHGyJXkYxZ4t
	 5qSCktcmSXgTSW2CA1m6/evH15u2Iy2UqTxRe9YtnA9k+VW6OubKqXAA6ognWTDbEHQFK
	 2t+FMNySNm82ayg2FMfwkA0ZVNAgzQk4qNuZ5++DqMiYjCdeNgXMsH/eHhIYOHhkszOie
	 8e6RpWZQcoHQs6+CADMlsUw+C5STTch58DWFpNHiE1x07XGJ2PkEQnL0XufIws/jAAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462921;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BBIZJATCxUC4JDI6ny9y+lhoTb4FoQpFdNfePyeaP4Y=;
	b=ak0g/aNuPvmYvTWZtgVt1dXndW05BXp/fwJj/mDoGG2U/3r716jkKTcgpclPrhlTo86k
	 ZzxdmjZKnxk7emkP9ZflHaoVVf6kt10HTqAsiyXyVOwdL1CWeM/4sFLs6rckFdYSOw5QT
	 aNfoFuIbbCNT9a2mg+tSK25PWx/4ZSH+Ik3RNeTc9vk/aC6Lb4OGsMXp1Wii254LJQDvT
	 zW2Q7aApMQk9SM+/eVNc+2lGZVMGvCKX0HW1Io6NKDcEiizzSEK433Vy4mrOkBOXMOn5o
	 WLBlu3EUC/QVWIj6RdFnSJ1EPid/1VqNGrBseAG1yFr9mouTtcAC+tVgrCTmiwsIlVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XWXDC1Tj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E2Q6Obmi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60ECE606A32C
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60ECE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XWXDC1Tj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E2Q6Obmi
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6im42540305
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BBIZJATCxUC4JDI6ny9y+lhoTb4FoQpFdNfePyeaP4Y=; b=XWXDC1TjLkeVj5eL
	vBlY3csLT7FlxFmpgL+FW6wnwyDzceETlvFWc8FmeLfWAofh4fdZS4rGJePtBG33
	gPg+P2pn3cyUaADe+OEwbWNWj+uJKDa1Tqt5SQs8PhNiTD2N+s97ztvljAr/cXR/
	EA70t9j7lfl5YuOifH7TKhwyirmf5tNKsqfq8CrbqHRTfHppsCrIJ8BNi5q5hYRI
	pxo57XVNKj9YlFM4Qv5qRH6MrLZM3QAfWwTzPgRKeIxgkwjZVgrYaaPualbZKQW1
	qZE41f4X4Q6E5pZhGF8a1+TA5R+425vzzcSptWa9THPnF4dJdwyK9oucSP2WwuUr
	lBmF2A==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h25cj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:20 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-923f23c7782so1237146d6.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:15:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462920; x=1798067720; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BBIZJATCxUC4JDI6ny9y+lhoTb4FoQpFdNfePyeaP4Y=;
        b=E2Q6Obmi47KyC/j0OjTUukihplUVTzN6Yh3/QJ2O1XF++xlESA8yGJUL44/ZAK3WIH
         MreQMZvRCm6DMc293oUU6N2camK4yniiSLlKM5zJARsov8CyW5ZqozdAuZf1qvPjZ3rV
         tzw+GzUYH4WxzSr3lqtOkFTECnXyMQy6MQqWiT5PS/DRbeVCxh0+cY/Tq2pL1ukuMKCj
         gTNWL0IX0Rt2XCs6evH+UpC1AvNUQL+tiE5dAnj3W7PT8N6EjE0MlOP++UHY+E8YewE7
         sW6b6jj7T8HXMuS25v7LKntGavjD2WYd7RXi3VlXKyYnVr3RfO0JGlWUjQ6mYfYKxTph
         JhSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462920; x=1798067720;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BBIZJATCxUC4JDI6ny9y+lhoTb4FoQpFdNfePyeaP4Y=;
        b=Nu6F9Z1enRDvx3afutgAIUsKA4ZNDRBmtqU7CorbewHfpDJC+W3Q27c0R6ctFyCjfw
         x9KnU+keBq6sUDj+aNJ7zBkQpUFLg8950zCUoA3gLxiOVUE1ytf/Jwux7Duy7C3rSEfK
         PLFX+X242HrB/iXKYqjYofjidDzFetjXsZX4SiyD5JGR9tvNo2PdiIlzPpdbx+ZaLh2e
         EVzl91/sYxfzWnfRMrTQHNk4IdoDkjHNx2vVU2p1cprRawsGeukxcTO66MvyXv+9OYhX
         /CZRhMg6DZK48iEI1AHoK3h+CBh74i95T50RWz5RF6Mj6j2M5d9u/6u+bqyRaVKi5dHH
         M3JA==
X-Forwarded-Encrypted: i=1; AL+hErFiUJ2S0nXxSMJoX+ImmwNOGZLSf201A6D2sJoYFzsQpt8D7Xz7ZHFUxYAUEsm+NIsMGJyOO1U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEn16hLh1tZsQq5ZaXM6x7dMfeQ17A2SewGFTRLRh1VyN25BiAz
	xxHM99WSIv01BLlc48R3LPqsd+GojJXacLrpJicNxOaeSNz4GfYiWHGbW2Du9lBNU6E3j0CHfo4
	jE2K7GVkDPiMiW810ZCe59eO75/pHK0KesKIBwjtg9ALE+Zn8OwNo1noWDJQ=
X-Gm-Gg: AZFdTZdI7Iiilhpe+jBN+foia0t+E53q44d0Sx21Jbuv8k/hGNHJkiXDLH35VX2Dc2M
	MDk52PBInU5ZAGyUtx4oYGnOt7VapsW5uA+H/WZhF2Yrl/iFOleyJf8VREidWW9p1sTj2wveopZ
	I+Z36M6rfVmj5etdF0SeX+rNlcTT5wuHGxTTd4ogsooyYzGtvH627x4jC8jPnCTPCkWtT0PBZNh
	sJsN5lvsfxU5IJxkH0zARlz/1w155qqWnHkGTOACwTxKGr0X2/9GwUPFiQMmUHY7zQLTAUoqnq1
	ztIotViimJT4n5VAkrSEnCnhgwOyN5i6rypCJW5mjcXrdz3qLcovW9RaYNlbnFaMH6gxIp4D1XG
	+hPaHk3PsFiRfUiXg0EibRoTZ33McH8T/ssDoQHmjVB+NyHlTK8YDmJhXMOoPTBxsPMXDs/92hu
	8VjnFm7VVh1S19mqbCx6SyCOYxeuo9JbSsPRN4obsCJC7F6/Zs9urb3XDGU53o+unVFf3QlNq/
X-Received: by 2002:a05:620a:2993:b0:94c:1c17:d6a7 with SMTP id af79cd13be357-94d80ee68a4mr703838885a.69.1797462917678;
        Wed, 16 Dec 2026 15:15:17 -0800 (PST)
X-Received: by 2002:a05:620a:2993:b0:94c:1c17:d6a7 with SMTP id af79cd13be357-94d80ee68a4mr703832585a.69.1797462917100;
        Wed, 16 Dec 2026 15:15:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:15 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:38 +0200
Subject: [PATCH 07/27] media: iris: recover from a watchdog interrupt on
 Gen1 firmware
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
Message-Id: <20261217-iris-gen1-fixes-v1-7-8ee658176c5f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3323;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=AuZYnc76+8f3uiGY+zwoWbLtwWYPr5AA9hMsi0PI3+w=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxtkFJbk3eoz2L0PvxYdlmnj3XSlP4g8t64tW
 wDCUjC4jxGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbZAAKCRCLPIo+Aiko
 1a4lB/0eshgKiZVDQRgKYu3qzkBa76o1nv9zd2JsIgogJB07F659KaeJfvBz60cEUEeIT+9rEEB
 hj9pkx1bxBX1pgR5r3Zdan6i4ID6dzbyTCgvrRaBKeSABgI2p7VUFBG2RpAr6iwqVd/W6M8omEg
 N1E3kfG0yEqr2H+H9Wt2kPX4kj/vC8Dkmq1U4dCbCjKVmI6uV5c5Ms+1cCt9LHQskSaJkm1I6gg
 ZbwkAVLNTTm958n2vy13KtTSSPeE/Lr7FGRu/n5M/4Ejvr3iyOsuFnJOsF+R3Lf75tDak+BOCbk
 2ZJpb8D1fo1XpLus10xBDJAl4CFpG2ZE9uT4vRparcuxdsvo
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX55z8/CWvVQmP
 fslxymzRH8+xF2nCIXMb6HCAWkia0kgnwqeZ/2ajtvD2/82HH4uE8reMNWGYG35LqlMC25mSMtp
 eA6gLVIMl968PWXoIOkFQ01qasBV8BiNGwV3jsD5UyzFb4sPRzthtUtBPoHVRDFHNP/TWXQUeLo
 WTdY5ytVMY3akekcGP7Z20Ud5kYjnszI9Mk8+69c5mNw2y7l6m0MzhMhhwnSSYbzKypwsIKIUZj
 RPBNAgFFvjz7t7YxAQ9wHXDKLA7HFeRQojWneNDBcP2WPVtg+espZMfy6TdgkuIKq40YrPbXeQu
 WnMFLHCrLp6OLsg6HoJ7kMP3EVX+BRsVlYkdivA7nueYnfQJ+KskohpODMrsXXIHJ+ChVpm04A5
 CfSvEHJTDmQpEWghd9ogtB6uPU3cJkAZ+vQBTdxaEjowE1VcNzDOVnqsEVHUgZQF+UaMcDXE/Ar
 jz1TcwoHUsPx0UaakLg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX13L/NcO2yaQQ
 LWU7SoIWhaanIjpQ7eUqxfHWqDkP9jaJCYzU9LX2jkflgNpOjsqRclWMNI5tQP9qqLd1hbtss+a
 Ym14TkqZ4dx06E4ObMbb6NrNTdTaltA=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b231b88 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=DiARUoLsgK0PuNdNKKwA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-ORIG-GUID: 2hFkdJp3M058tGpprsE-lXS0-CF3M3dI
X-Proofpoint-GUID: 2hFkdJp3M058tGpprsE-lXS0-CF3M3dI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

After a firmware crash on QRB2210 RB1 that raised the watchdog interrupt
instead of a system error message, every later session failed to open.
The interrupt thread leaves the interrupt disabled after a watchdog,
expecting the firmware to be restarted, but only the Gen2 response
handler checks for the watchdog and starts the system error handling.
On Gen1 the core stays in the INIT state with its interrupt off, so the
firmware is never restarted and every command times out.

Check for the watchdog in the Gen1 response handler as well and handle
it like a system error event.

Fixes: fb583a214337 ("media: iris: introduce host firmware interface with necessary hooks")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../platform/qcom/iris/iris_hfi_gen1_response.c    | 28 +++++++++++++++-------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index d384d4a5c28b..ed1b818adfea 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -11,6 +11,7 @@
 #include "iris_instance.h"
 #include "iris_vdec.h"
 #include "iris_vpu_buffer.h"
+#include "iris_vpu_common.h"
 
 static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 					      struct hfi_msg_event_notify_pkt *pkt)
@@ -216,17 +217,10 @@ static void iris_hfi_gen1_event_seq_changed(struct iris_inst *inst,
 	iris_inst_sub_state_change_drc_last(inst);
 }
 
-static void
-iris_hfi_gen1_sys_event_notify(struct iris_core *core, void *packet)
+static void iris_hfi_gen1_sys_error(struct iris_core *core)
 {
-	struct hfi_msg_event_notify_pkt *pkt = packet;
 	struct iris_inst *instance;
 
-	if (pkt->event_id == HFI_EVENT_SYS_ERROR)
-		dev_err(core->dev, "sys error (type: %x, session id:%x, data1:%x, data2:%x)\n",
-			pkt->event_id, pkt->shdr.session_id, pkt->event_data1,
-			pkt->event_data2);
-
 	core->state = IRIS_CORE_ERROR;
 
 	mutex_lock(&core->lock);
@@ -237,6 +231,19 @@ iris_hfi_gen1_sys_event_notify(struct iris_core *core, void *packet)
 	schedule_delayed_work(&core->sys_error_handler, msecs_to_jiffies(10));
 }
 
+static void
+iris_hfi_gen1_sys_event_notify(struct iris_core *core, void *packet)
+{
+	struct hfi_msg_event_notify_pkt *pkt = packet;
+
+	if (pkt->event_id == HFI_EVENT_SYS_ERROR)
+		dev_err(core->dev, "sys error (type: %x, session id:%x, data1:%x, data2:%x)\n",
+			pkt->event_id, pkt->shdr.session_id, pkt->event_data1,
+			pkt->event_data2);
+
+	iris_hfi_gen1_sys_error(core);
+}
+
 static void
 iris_hfi_gen1_event_session_error(struct iris_inst *inst, struct hfi_msg_event_notify_pkt *pkt)
 {
@@ -779,6 +786,11 @@ static void iris_hfi_gen1_flush_debug_queue(struct iris_core *core, u8 *packet)
 
 void iris_hfi_gen1_response_handler(struct iris_core *core)
 {
+	if (iris_vpu_watchdog(core, core->intr_status)) {
+		iris_hfi_gen1_sys_error(core);
+		return;
+	}
+
 	memset(core->response_packet, 0, sizeof(struct hfi_pkt_hdr));
 	while (!iris_hfi_queue_msg_read(core, core->response_packet)) {
 		iris_hfi_gen1_handle_response(core, core->response_packet);

-- 
2.47.3

