Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594988;
	b=pB4S82LT5DTabrjsvgq2S2uDOhuBZJOPqN0tmsfaQrRQKD2bgvi20/rYk+Tc87HyRNbT
	 ZgrEiXXsQerpp4p3powMRpq63l+tmdvCIbytLzPdK9YBMb986i6xpqtqsk1suKt+Pkxox
	 cxBnEodJeOwj66KWdduuUEKCSv0aiwfFZ+79i6p1Zl5K3eEhxfPWKENFR+skySYhJsde5
	 Gz/d2P8poWlMJUGykLX5J/RSDWrXcjCF8nFKwiwjr5GQ+emx7NzYE0YV5RjVj0HL8Fmko
	 2ZPEf8QJi/E7gwu2roMaN0fqAPiMCaXnNf3nWMYtWagbddHi6vfryuzg6Fqo9bLm2zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594988;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=og9FIncxS1SHli3dOX1qo/mg9DK2QRPiV/JQqs6ZyYQ=;
	b=aiB5lJQBNM0HqtyMPyjRzoDTeuF/Qu+3joR4acuHY6z6bBP+Dgm5OFuFFFo+QT1wrgHK
	 kI2YwL4hYCA3v0ytr7h/qi3hHJDHxOXLUopNExCHvHPDRnNpepjUYK+UqdzmcuHElrryH
	 oB/zNaAsIYDG1BO+kXgMMI5K5woFxS/W2dlc105C0qsTLZ6WJtsDwsdtAB+nCbzbGPr2R
	 K/rXOBLJTjvpwVvRb46uUHNmGm4Ek9Lk7l3OLN/+uc9jcPma7QgkSfU4gMIkHxsj2L6n0
	 4gQPfPtyfA7ZswnyYNFrYChVFYc3TsjyZ3T0+g4zDEzyHC7Xj3Js3SjPWiiIPsGqPbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nBP7nZs0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=My99ajcE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A48A60A2610
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A48A60A2610
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nBP7nZs0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=My99ajcE
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg2lB173410
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:56:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	og9FIncxS1SHli3dOX1qo/mg9DK2QRPiV/JQqs6ZyYQ=; b=nBP7nZs0zkZ6vANR
	4FNmrVuYQ7Bq3Z9fHLJXPue8p4hGFavl42PcpN5jyZnqPW5tbvXUsiqsGIrUduMr
	eRwmmpwMksIWsJi4MVloMG2UDwyW7RkZnIAhbVLiyhnv8HgY0B/kk6fB/GZDdpYP
	0j+xaHd2ezKwkpa8yEZBkSFb+jYEHMWSA4vTNmzuSTISj3+5bJrj/x4y3r7Fw7XU
	79L5U3P3vYvqJkqh8TIXF19oVfa/sbfLhu/QrDnCcnVaXktTtU4XvUEJF1iahAvz
	PEcd4YIsBWfSsyT+cj1PG1zlfCcR2YUQl72iJfCbjpCSsV4a486CCWSTdVT3f0OJ
	BnJG7g==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90vmj3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:56:27 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94e82c0d587so339982885a.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 03:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594987; x=1798199787; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=og9FIncxS1SHli3dOX1qo/mg9DK2QRPiV/JQqs6ZyYQ=;
        b=My99ajcEhcJ712uIjf6WRMJR9ynePX+vsslRBJN75KRPJ+KTZyULLE6KhNEnr4bAIf
         bQmrLuPU4Lv5D/nh750/q6b/3mpYab+DnFP/1Jgi/u8plKQ4iNkKuhi+advjiO7ZK6kc
         YoDeiTkfZyC6hXzwg1irGYyMmdYLsmGX4VP3BOKRvCbtwjg7riYUMnnvR07NJl/W60Xt
         yR0Ex6CK1jh9wdKuAdd2kvU54o8oCt61rKvA9S5Vzghdy7/KFY3kByPTTG/nDxGgIvtb
         oAnhDOm39BBxj34FKS0+27O3sZc8wKK7hUyj3qRagBBo/ZxzaHIHPgBmiJysBeEwXj4W
         Qu7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594987; x=1798199787;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=og9FIncxS1SHli3dOX1qo/mg9DK2QRPiV/JQqs6ZyYQ=;
        b=KfIzaPPkb8mFUqJLDi8tlfCRt0k42FeJwimjIUjR73KhW0pSrcCOMvG2vxNNf5Ovd1
         httpjmgPlPC7hzP3hoVHmx8AtVjGKwEew9XkYJo3PVIA8PKeCBArhPWyGu6EJGG2Rwd3
         YrPXm1EgjsC1V6Zgz1jTNnQrQGllZ9CgbueofkJsIr6gDSHNht/Ydi9fNFuFjsU/Z3iQ
         flaxc1sl9Xf8mvT6j3MRqtws5sRNDMkZ1Q9ffmvFASlwCTqj0z3qOWw/mcWT6NvqrFVr
         eNJvRJZsxnpSR396lAIm5G18iT4Lrl/hxGmUbHtAT17noXvMnFyvXV8bhDXRtc8H7iYm
         IbJw==
X-Forwarded-Encrypted: i=1; AL+hErHHsRFU9dfbdSLwsJF+EYtIEl+57DC/qK8vD9TmOxGQhZGsHI17oFr3sij648lcDav2qQTiles=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpxIP4EEdYbcK0NJKFhzkPRRh3bx9oc8FGyUgkEG3jvMomP6QC
	vZ0h4hr+98EQ1rAmE3fLyLNxLckl1W7+QcIKb1sXrP2DszKSWbpEDBO93prJlnnMb7cXAeL+gVu
	5T9y3+MI/QU0Fjpa+It/Xm3ElN2i6QGpkUpPW5gqQTAy/aiT8jR9zeqxbsx0=
X-Gm-Gg: AZFdTZddNVzKP2PS+zhetgmgGJDFtjCpme230GL9QG7R0Pc8wU7Le+wzVj8P4y3BvUr
	v8p+Am5Scgt59czDnB/4NkaPG+otABWUT0BrEv+9hdYRjvloYcYHik5ivR+9gceMdJhuIkrYrKI
	8tz/7rzsZ+VRboR3WokxejdqCeCwxHnsdkTj0RVpN/TWXYrnozJgcoLDsq5PlB0pmTrdCwRX8z6
	qMul2/oIsftXNUqW46hp3rx/8B3HRCsA60+off2/uWaSJ2+S7KFI+DZAJC5cofC+lHbn25hybXq
	tuJOgpgGjy/gkO3N0C0IIFGiMkQ4B5iRrKx1pd2pJZ9AhZ/wfFzkBNXd33CLHKTtyzLu55uUYza
	L4WGc0dSztwr4/CeDQXBtxPd7Zu6jI0LETYsqdSROeXafbyOXXX4/zhE8BpB4fXJeD/2clD7nrd
	YuCGIWDLuV57g3q7NdpP19abwy0sVS3QGONqtxQNOXO9KQH0IgTWSp8UOzY8wSEA3ZOW8QbHw8
X-Received: by 2002:a05:620a:6f07:b0:949:6a4f:bd35 with SMTP id af79cd13be357-94f125ce995mr768311985a.51.1797594986649;
        Fri, 18 Dec 2026 03:56:26 -0800 (PST)
X-Received: by 2002:a05:620a:6f07:b0:949:6a4f:bd35 with SMTP id af79cd13be357-94f125ce995mr768307485a.51.1797594985960;
        Fri, 18 Dec 2026 03:56:25 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:24 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:42 +0200
Subject: [PATCH v2 19/26] media: iris: hold back a Gen2 resolution change
 until the old sequence ends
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
Message-Id: <20261218-iris-gen1-fixes-v2-19-5eaaf1d8b652@oss.qualcomm.com>
References: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
In-Reply-To: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5708;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=DRItVaQ7wAzzXMoKgqIevBiHfHw3750Sn3TTaIuVKuY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR87vCjb4SFNJO8iTk9651rTj33kF9tYhjeGB
 OZXFPnlgx+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfOwAKCRCLPIo+Aiko
 1X/ZB/48yL6SOKKwrbCuPwmhN438v6c5Xa1nuc9RNp1ehQmQ3y5Myfpmkqwx7PBzZ7G3uXXWX38
 YOAo/+xYFdeE7PfSaqN4eiDZR+NqZwZaxr8z3gwuq4BHPC6hS2DUUUK4V2looBVDqSY7JxLjrlV
 92xWaMN0kAS5+XB/smRmZuPzOKrYOYFHByR90qbtNysb8Zw+v5iylieMg3LaKLu2wW2bZL8uDNy
 e9pUJljfdge3sCaINmJic4Rb0v1mHFtbeq7tYz6ZazYAXHFQfO7Oh1Au6LTw3nJkkcOC2+V5jpV
 kLU+LQ4w2HkMJdG8nFZGtMIMKryPkmG1xiSkkHEwhEuht4Rv
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: 4u8jUDjrPr-jLECCYp0cCf12QqzcGv4c
X-Proofpoint-GUID: 4u8jUDjrPr-jLECCYp0cCf12QqzcGv4c
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX1IYpsdri7dZ8
 2eBAHipycpkxygdB70bN3wa0CCqg9uuxhmt+4SgS9p7gh6HCaR/D3kUh/oze59wWklqUmO7V9mO
 GNCbljIT1NVQt7c700Aktm2x/HpM4Y/mlUfSegrW3yDM30rxasxXI9ymBI/NOIlkm/Yi+gQduCA
 dIEHOXsvu/RWlpFZK2qk/BqrlofPfz/KeJGEy/66PJNasumHUrwFIPbNeglZNr6wdCTO2rlzV4k
 /7yz7DO29FALN82AA0FLg5DMytGPi9Ajq+ww91S2NWvEpaAUnHzaOXu35ph5kSr+ct/tOlr2ptb
 Jds+La0KhpZMVNHmrOduT6nR0222l1Sy67IhuQdPNdoLq/z6wwgxCeE6Z+ZlnzJen0bUWSX5yN8
 TewIJ4Ge9FIDqJXsdfxI+8wIqmth7oEpD7YojDJUWGWjwSeH8/HqnNyvmLHH07jA4xGmuU0B+CI
 iRiqBSXxewnQ4YJi6pQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX+H0iu2BYtNyD
 I5XuBze/6/phf2ooJ/GnktqbuwfQw2drQovUKO6LJp0kuq6E76VxF3aAxWcHmEoGX/xMgspim8e
 Tfa0cJy7Blj/ukhIqWJClpav8rODO1g=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b251f6b cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=gol0PnM8UlzWhcK_Ic8A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180047

FFmpeg hangs on most VP9 resize vectors with Gen2 firmware. iris sends
the source change event as soon as the firmware reports the new
resolution, while the firmware is still returning the frames of the old
sequence. FFmpeg reacts to the event by stopping and restarting the
capture queue before the firmware has sent the buffer that ends the old
sequence. The restart then runs as an ordinary capture start, and the
resolution change is never completed on the firmware side: the decoder
stops producing frames and FFmpeg waits for them forever.

Send the source change event once the firmware ends the old sequence,
when either queue is stopped, or straight away if the instance isn't
streaming. Unless it stops a queue, the client then sees the event
together with the LAST buffer, which is the order the stateful decoder
interface describes.

A client can still stop the capture queue before the old sequence has
ended, for a seek for example. No LAST buffer will come after that, so
treat the stop as the end of the old sequence, for the next capture start
to complete the resolution change.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen2.h   |  2 ++
 .../platform/qcom/iris/iris_hfi_gen2_command.c     | 16 ++++++++++---
 .../platform/qcom/iris/iris_hfi_gen2_response.c    | 26 ++++++++++++++++++++--
 3 files changed, 39 insertions(+), 5 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2.h b/drivers/media/platform/qcom/iris/iris_hfi_gen2.h
index 21ab58e0aa84..43e27f8d0fa5 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2.h
@@ -23,6 +23,7 @@ struct iris_core;
  * @hfi_frame_info: structure of frame info
  * @src_subcr_params: subscription params to fw on input port
  * @dst_subcr_params: subscription params to fw on output port
+ * @src_change_pending: a resolution change waits for the firmware to end the old sequence
  */
 struct iris_inst_hfi_gen2 {
 	struct iris_inst		inst;
@@ -32,6 +33,7 @@ struct iris_inst_hfi_gen2 {
 	struct iris_hfi_frame_info	hfi_frame_info;
 	struct hfi_subscription_params	src_subcr_params;
 	struct hfi_subscription_params	dst_subcr_params;
+	bool				src_change_pending;
 };
 
 void iris_hfi_gen2_sys_ops_init(struct iris_core *core);
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
index 759aeea44cc0..b621815afac7 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
@@ -7,6 +7,7 @@
 
 #include "iris_hfi_gen2.h"
 #include "iris_hfi_gen2_packet.h"
+#include "iris_vdec.h"
 
 #define UNSPECIFIED_COLOR_FORMAT 5
 #define NUM_SYS_INIT_PACKETS 8
@@ -1157,9 +1158,18 @@ static int iris_hfi_gen2_session_stop(struct iris_inst *inst, u32 plane)
 
 	ret = iris_wait_for_session_response(inst, false);
 
-	if (!ret && inst->state != IRIS_INST_ERROR &&
-	    (V4L2_TYPE_IS_OUTPUT(plane) || inst->state == IRIS_INST_OUTPUT_STREAMING))
-		iris_free_retired_dpbs(inst);
+	if (!ret && inst->state != IRIS_INST_ERROR) {
+		if (V4L2_TYPE_IS_OUTPUT(plane) || inst->state == IRIS_INST_OUTPUT_STREAMING)
+			iris_free_retired_dpbs(inst);
+
+		if (V4L2_TYPE_IS_CAPTURE(plane) && inst->sub_state & IRIS_INST_SUB_DRC)
+			iris_inst_sub_state_change_drc_last(inst);
+
+		if (inst_hfi_gen2->src_change_pending)
+			iris_vdec_src_change(inst);
+	}
+
+	inst_hfi_gen2->src_change_pending = false;
 
 	return ret;
 }
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index 45440cd288e3..ebc25a9af60c 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -120,6 +120,23 @@ static int iris_hfi_gen2_get_driver_buffer_flags(struct iris_inst *inst, u32 hfi
 	return driver_flags;
 }
 
+static int iris_hfi_gen2_drc_last(struct iris_inst *inst)
+{
+	struct iris_inst_hfi_gen2 *inst_hfi_gen2 = to_iris_inst_hfi_gen2(inst);
+	int ret;
+
+	ret = iris_inst_sub_state_change_drc_last(inst);
+	if (ret)
+		return ret;
+
+	if (inst_hfi_gen2->src_change_pending) {
+		inst_hfi_gen2->src_change_pending = false;
+		iris_vdec_src_change(inst);
+	}
+
+	return 0;
+}
+
 static bool iris_hfi_gen2_validate_packet_payload(struct iris_hfi_packet *pkt)
 {
 	u32 payload_size = 0;
@@ -219,7 +236,7 @@ static int iris_hfi_gen2_handle_session_info(struct iris_inst *inst,
 		break;
 	case HFI_INFO_HFI_FLAG_PSC_LAST:
 		info = "drc last flag";
-		ret = iris_inst_sub_state_change_drc_last(inst);
+		ret = iris_hfi_gen2_drc_last(inst);
 		break;
 	default:
 		info = "unknown";
@@ -352,7 +369,7 @@ static int iris_hfi_gen2_handle_output_buffer(struct iris_inst *inst,
 	}
 
 	if (hfi_buffer->flags & HFI_BUF_FW_FLAG_PSC_LAST) {
-		ret = iris_inst_sub_state_change_drc_last(inst);
+		ret = iris_hfi_gen2_drc_last(inst);
 		if (ret)
 			return ret;
 	}
@@ -717,6 +734,11 @@ static int iris_hfi_gen2_handle_src_change(struct iris_inst *inst,
 	    iris_hfi_gen2_capture_fits(inst, &old_ip, &old_op, &old_crop))
 		return iris_vdec_setup_pending_capture(inst);
 
+	if (inst->sub_state & IRIS_INST_SUB_DRC && inst->state == IRIS_INST_STREAMING) {
+		to_iris_inst_hfi_gen2(inst)->src_change_pending = true;
+		return 0;
+	}
+
 	iris_vdec_src_change(inst);
 
 	return 0;

-- 
2.47.3

