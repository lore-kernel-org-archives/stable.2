Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462947;
	b=ND/eNn4bocRk9fsf5iCts6/FTwqMwarG5wSLTRexk9HjZDMSllbJVzYwQ+9jQE89r2UQ
	 bWYcvddfxATPfGjZuIZ+J2bqRVDuaF9p9NeUJEnBDAalf8QP0YMXkdFr3NnaSBgM61k8Y
	 0Ws3PZ22eQ+3Tokxtg3Vg3EYi+GFK0X4oDj5S41xN0f8APqmwPlnrJH6tdNx6JJ+xSBv2
	 F/pJH2HtKWbZFnMbrWj72bD/7ctO0n/k85smfTAoypZepZBCKOh0fzKK0nnhN0ykbVNbG
	 CKmOsyNRYKyvb+GuVGputI2++MmVkRk1S71b2owNjVYTnj+nWRpuwYkHi2N5PkpzAEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462947;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7yzKgcFKOIDzehmJKtpvDSURUq1s81N2EhNVJ5hzDJc=;
	b=DN7hlxLCiBUw3MsD9ek+aQ309Dt7Yio/PqHCnvn6GfCuhD9Xf5Wc9fx2KqnhPwVWPfGa
	 Un4tXNai57ZnncZDdAT8qK2dJRPUJjrHB/THTzM61qEWeS5SJfrTrngrPesfzHaeXV6EW
	 TbozW2y3qaY1/pxzsav6dveHQKPErmgKNSA/2v2w1P6V/2YSDu/Zno/zMOc8m5Iiaw1zo
	 ig2RRc2eiTpgqX/u2CJXD+8ZGujoKMDi8a3UvyaYmKdxbMUJH7jCQOM9VGFt7x87FGwiY
	 fYxooQfATefcjmMEOI0KBozI8HKm4XNHheiG/IgKx54w8cVSXB0ZGrxqGcCvTHIB73Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WdH0dQCk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FdBifqEl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E215D60A2620
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E215D60A2620
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WdH0dQCk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FdBifqEl
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6wEl3167136
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7yzKgcFKOIDzehmJKtpvDSURUq1s81N2EhNVJ5hzDJc=; b=WdH0dQCkS9jNyMhj
	piDXg9SJI8ZohvitmW/2hmsooekzD/x1h+QUo86T+jE9QjMXJK4IZ3phD5FLtUQv
	pjcpyfNHdAlAPAWdyV/GS5i+efuUuCjTibyDCL9wj31KW8UxgId0JCG/Y6FwP1po
	QVnqmQZzPi63PW7dqifUhUUPOnQ21MnDM3tTzpepdYkSVRJSrvtA9u9tDR4U7GvU
	dF0j5q2ZLAvES9UmGrVs/eByt7dUbgC0zUGngKEMx2SRWhUPB5IBIS5BOEABZwMB
	V6v8FuxwiWj7ZRmcqW0CBgqY5a3dEhKKaEH07Y1d2dGmvJ+tOREyOCWq4rI1CIA9
	pl2ZkA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn0t3n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:46 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9210bbc04abso884846d6.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:15:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462945; x=1798067745; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7yzKgcFKOIDzehmJKtpvDSURUq1s81N2EhNVJ5hzDJc=;
        b=FdBifqElbDO7kRouyJ4ITS5DwfuVOpKc7ADI83lk8VNlzmr5zcYtzGfOoEM8T5Lbpx
         xGZiVMwq4VyeE8wplw+eUdXXKR0UnTJu8ShsUToduPieO/hU2nv/SK0KQlNttmv/f1Kl
         Q6yBKVDbtQHRBwWE/hSAMAuB2CzjNaKM1Axo7jDX0Gs7k0OfmpGfyi+s+j4bCYXhVzPM
         RKQ4y9aUrhqPDXGK5MCxUPaVeld2tff06DxtE0kMMpocBzeENOJX2ITKI3LwJX1WG494
         F9W+yj2iHY6qEPjhl383/8uauQRlfzHV7lQ2hcRXE+SoLdBlOBBxvveXGJ4fpKnvAvAc
         awCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462945; x=1798067745;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7yzKgcFKOIDzehmJKtpvDSURUq1s81N2EhNVJ5hzDJc=;
        b=LCQrPemlCwo+BnKzgtK1owdppwp2t744ZQkU5ZXepR7e0vVOO+Dus91U71P72ZZuIm
         UBMbnf7+d30LwCHKzsqP0bMk2g5awrycfBM2cXXyo9TD3Fba9v5ST7LTQIxBp9WdUPQ2
         ii0E/fSe7etRXNPuBqHVOKgFfTsCZuh7dcRUYkyNOVbm1o158DBPtAKUDTVO0s3U/6K2
         XIm15H0F1FUl+7htuLGLPKRcqFcPgW39WAsLaz34H2SjjSJt8z2jpWRSpQJ6vAI+DN2W
         KIZ8mDp9U214CTe2J345aRVk9H8xXC7cived5gAYgvuSKEiuPElZ9+13O6BIHdkDmJKS
         +k5g==
X-Forwarded-Encrypted: i=1; AL+hErG+bSUI9oyJDZVDYX6B59dutWBYdDeTplrHojE0R+lYbc4GuWO5cYU7xwtLEZ/ppf3AG5oes3w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrlUrtLgsEETFTr3/mBTjVP+qxaBeBwVc3knk6k4041x/Ercve
	n2+bZpdkBIup02UYYxC1kNzh1moPIP1xt/CWJv0ZieVFu1HYoqG3gcujJlgRJaG6fEqh8ZL2nQj
	EVFtcUvbLQHWb+Gdr60k/hOzJ50Z6eujR6a3x8JbJkdq44gMqzBSz4IM2I3Y=
X-Gm-Gg: AZFdTZetqkhfxCxVyPg9Tq4dqk4ifrr3BPdkfvlL7C6iDG6KGyU13Tpwj33NxNi22Yf
	x21WH77EDLdll7ab5HvFY8vs4PspHuFQTgzdVLo5ZLuBlGIIqoWTnLHFcSxoU4oPjO+E7BUZkbj
	LiuK+oyCkuQVWh3yo86dwBu4thSSRUZTP4TX0bYeD/DEcA1R6hTNnmrb+9Qvr1/oX1/lUuayu/u
	Q2KJmyqj5/EqpfImy93gBtSg+m1ud1UFFBi52vvya5aiYjz01o8sGuIqCkIgS4EDG8tNWBzyMo/
	YlZN3ZTGkAnGboXxU4e4YoTSpzJ+G5zDhrL5C9UX5pjDz/PCjswSfXudlpcLRnoreTNYoHnWZaQ
	YqmF9MmqrVY0JAyul4ERegomxd+Ta6LzDFpnbOhacBnxGLi1bapP5t/1sh4OajrH/ViWhZ287Pi
	7Tlm29WLSOjIOZx9gkppORHVB6pzwakD8qfINnMOMsRHFjNgMi2aBlpo22ojN+e0RKog5/UyXI
X-Received: by 2002:a05:620a:a883:20b0:94e:49e3:a01b with SMTP id af79cd13be357-94ed761a54bmr65658785a.5.1797462944856;
        Wed, 16 Dec 2026 15:15:44 -0800 (PST)
X-Received: by 2002:a05:620a:a883:20b0:94e:49e3:a01b with SMTP id af79cd13be357-94ed761a54bmr65653885a.5.1797462944330;
        Wed, 16 Dec 2026 15:15:44 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:43 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:50 +0200
Subject: [PATCH 19/27] media: iris: hold back a Gen2 resolution change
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
Message-Id: <20261217-iris-gen1-fixes-v1-19-8ee658176c5f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5082;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=KbMXFK6EV6CanAvpSlNNPp0jry7YOo/yGnHl5e+swtU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxtvTGxlfRsCrekHTG2GTpwrpHiFqOCGUbWlm
 i0UHhe8F+CJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbbwAKCRCLPIo+Aiko
 1W22B/0TxXjQpXzjxfzoosEXuiEglA/GQ6fUagzZFZ4nVC7+HlSxDsmmXln0z0m9CsYaocStqLw
 GurLfyWmWtmuUB9rPmV/ClPUC66s30osQM0rOraD8LYuTxlYYbrDnlFzw6P+jqb4LaWm/JSkYIk
 TxncrrFRrUg5F6hgXb1XMO9pzPP4OwfRARykzW9+epVAqt8jEaKbyASFpHj0wyqaM89E+OdpJ54
 PX1B1dxHk5nlX9XqBw7F/veRfetygiZ246Ek+d/CcD7/IJwgvvwu73QBjJJgEaMR+poa07c9klJ
 KrGLQFw6BpQhEK+NgTWJJXe3nVYWBaWdZSZ+B+azSXTflVRa
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: 6xvG0Bt55ZHP_GjedWHtvWDkjxzsGIQv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXxckbZbBVYjCU
 28KEnCppellTl3rd5Zhak1Osht+rk0I1TKvjBpIfpahqxypDkM2QcRWOqvSxn5E0mlYMcw7+SLA
 eJFFCvYXwqjbqAKZKDamcVgT5gudUOG6C1v25CmsJZykYQ9LIbSsyIml569y/KzZODPinHOZfsM
 SxCaekvU//Yqt54TVsJ9Qa7Yb7tMKg1Ibg7l4KEnKftr2Iy6Uyqcw2K+tRExKd5kDNQHooh9BUm
 nhp9UmekEjcqROcry2wJPi/kK4hrHVfm9dy1HiIaPevfZXYzM2bpSN1ZT82rfAeqTuauZ6Smwp9
 grDIsL9vDsxm9aSJwEkPqyBXfoYLbjh62kHWaLMO68ocPUwZDZwwoQ5aX5NqtwsZNrPegi5ttO7
 nNZFiTLdNOMkSNs6VPO+b7a61/qf85f62oYtIBrABH5UUq8fo2g3PzlZSCBl6ClFmyR+iO9GPv9
 876ZE3Ay3O9iB9tjtEg==
X-Proofpoint-GUID: 6xvG0Bt55ZHP_GjedWHtvWDkjxzsGIQv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX/kzydKy830W2
 QdxyzukMI1mSQLpUC048+HQ2p5NrbB2B2EmHhEerUq0DlH+bSzxkk46i9yieApwDE8BS429kCYT
 XCg1ZZfDfJGZrWUPRl9eOZHK8aIBW3w=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b231ba2 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=W5yuNUrLCKzWGy2SXmAA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

FFmpeg hangs on most VP9 resize vectors with Gen2 firmware. iris sends
the source change event as soon as the firmware reports the new
resolution, while the firmware is still returning the frames of the old
sequence. FFmpeg reacts to the event by stopping and restarting the
capture queue before the firmware has sent the buffer that ends the old
sequence. The restart then runs as an ordinary capture start, and the
resolution change is never completed on the firmware side: the decoder
stops producing frames and FFmpeg waits for them forever.

Send the source change event once the firmware ends the old sequence,
when the capture queue is stopped, or straight away if it isn't
streaming. The client then always sees the event together with the LAST
buffer, which is the order the stateful decoder interface describes.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen2.h   |  2 ++
 .../platform/qcom/iris/iris_hfi_gen2_command.c     |  6 +++++
 .../platform/qcom/iris/iris_hfi_gen2_response.c    | 27 ++++++++++++++++++++--
 3 files changed, 33 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2.h b/drivers/media/platform/qcom/iris/iris_hfi_gen2.h
index 681d085b6e16..a6104e5278ba 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2.h
@@ -23,6 +23,7 @@ struct iris_core;
  * @hfi_frame_info: structure of frame info
  * @src_subcr_params: subscription params to fw on input port
  * @dst_subcr_params: subscription params to fw on output port
+ * @src_change_pending: a resolution change waits for the firmware to end the old sequence
  * @retired_dpbs: DPBs returned by the firmware that it may still read as references
  */
 struct iris_inst_hfi_gen2 {
@@ -33,6 +34,7 @@ struct iris_inst_hfi_gen2 {
 	struct iris_hfi_frame_info	hfi_frame_info;
 	struct hfi_subscription_params	src_subcr_params;
 	struct hfi_subscription_params	dst_subcr_params;
+	bool				src_change_pending;
 	struct list_head		retired_dpbs;
 };
 
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
index 509adc434c2c..f14bceabbffb 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
@@ -7,6 +7,7 @@
 
 #include "iris_hfi_gen2.h"
 #include "iris_hfi_gen2_packet.h"
+#include "iris_vdec.h"
 
 #define UNSPECIFIED_COLOR_FORMAT 5
 #define NUM_SYS_INIT_PACKETS 8
@@ -1171,6 +1172,11 @@ static int iris_hfi_gen2_session_stop(struct iris_inst *inst, u32 plane)
 	if (!ret && V4L2_TYPE_IS_OUTPUT(plane))
 		iris_hfi_gen2_free_retired_dpbs(inst);
 
+	if (V4L2_TYPE_IS_CAPTURE(plane) && inst_hfi_gen2->src_change_pending) {
+		inst_hfi_gen2->src_change_pending = false;
+		iris_vdec_src_change(inst);
+	}
+
 	return ret;
 }
 
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index 30a73be9e2de..07e9811d7d96 100644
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
@@ -361,7 +378,7 @@ static int iris_hfi_gen2_handle_output_buffer(struct iris_inst *inst,
 	}
 
 	if (hfi_buffer->flags & HFI_BUF_FW_FLAG_PSC_LAST) {
-		ret = iris_inst_sub_state_change_drc_last(inst);
+		ret = iris_hfi_gen2_drc_last(inst);
 		if (ret)
 			return ret;
 	}
@@ -725,6 +742,12 @@ static int iris_hfi_gen2_handle_src_change(struct iris_inst *inst,
 	    iris_hfi_gen2_capture_fits(inst, &old_ip, &old_op, &old_crop))
 		return iris_vdec_setup_pending_capture(inst);
 
+	if (inst->sub_state & IRIS_INST_SUB_DRC &&
+	    vb2_is_streaming(v4l2_m2m_get_dst_vq(inst->m2m_ctx))) {
+		to_iris_inst_hfi_gen2(inst)->src_change_pending = true;
+		return 0;
+	}
+
 	iris_vdec_src_change(inst);
 
 	return 0;

-- 
2.47.3

