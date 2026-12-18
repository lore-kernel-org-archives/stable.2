Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594949;
	b=EUQmTTy30sOJL9zCT0L8E92cYJEGsY4IdKjI0Yr97NlSvqDwQLsF3Bn2cCKVxFbt7pT3
	 UK2qzye0drdSbMnbikdQFOumtGQYvKwBNdCWaXnBle/BEHfQH3En4xEQprq6mT8MgEGJh
	 ZEoOo669BA90MdZ2mlr2NoyZdYXjN9QIiYKyM6+NCNgYmfWMvAtAt1NdLmwcYPLM/EaD7
	 oKsLApm6peUygucy81qhwIVLgobNkNBpdOf1GhvsQgSxusW5v1YW+WpVq+4KG9Z1+k9xR
	 H4LuZT7Np3VTBqGxJrvy0nSKoO700xHUHW+DUidHJz7JvvK6B74oudBYOPQ1+vyDTEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594949;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ATvWQlhcRcFpHVqXIw7ShuEf07OqJDsxNClzFllgOMA=;
	b=zDfui4ESleqwWfdBeEGiuWx7bO/uThanh3pQhmj1Lvy0RMLHCXPix+N+iCIHAd5v6SCG
	 c01lP5lqzMwoQGtcOUE7+KjBM6aDQa+OdVZFz9z0RsSJYohuankk4+Q/E2ytLy+V2fhfk
	 RYIDVf4yZl1cT5BkfhgTDBtlVFG+lkluQHI3cY1zlAIJd+eI3Pyhz1vhHdWl/XyHZmIcz
	 ER1hIWdmrTZ/KeTU7PeL02pHjjBQ1PELR9KfizIITnuThfZVKtZYtz46Qy1Md+daFJXEr
	 kj/+hXHNt8yUGYmKDmNUfyeWjg+D95iKhktdqyP8XpD0JNh8BUJ5y+WLA6JoS+kxKUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lvkEmWeu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YxYxe7J7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F5E5606A338
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:55:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F5E5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lvkEmWeu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YxYxe7J7
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfkfP3727355
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:55:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ATvWQlhcRcFpHVqXIw7ShuEf07OqJDsxNClzFllgOMA=; b=lvkEmWeukx50rU9n
	eNyBjeVuZf5VFQNCTVExI096QucdlAt6TrSjqoN4Sj5DZRdhbcUszb9uOSDijl3A
	6Avg77k0qPvSJOzaMkRAxWgDXavnnpaHlpxqT3WyIVzKWUx/tRCs/29ZFL8zmssZ
	+eogHkPXcJCMGqQtB+NhdecXNKxCylduJ+rqHXikOaEEN5+e6oYOO02aXcQrf7Ah
	QdfnBmSsrz6jJtHA5cayrNVU/DwPN3faIX+sushWE8rFGDcTTIONPPFfeaVWEApM
	WEGkgLU2zpA9LoMXH3yZW/y7oYel4MixnvpZzFISjn8SADCyw8ZrhABFqbXpvKQ/
	R1/UFw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9a00-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:55:47 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f1f2fafeaso288722485a.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 03:55:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594947; x=1798199747; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ATvWQlhcRcFpHVqXIw7ShuEf07OqJDsxNClzFllgOMA=;
        b=YxYxe7J75HBsguodhMsJS4zmQYilCpWAUIj9KVlAaoqL+9R6TOFCvWsfLLBb8iHPwq
         goQFFEztpsEKpJF+scohRyAhlV+EFb4ON77LAm7xm+del0RRCLWc7laneRz1pvpbnyTO
         ZQ6Zx8VkAvYJwN/lFmY0Z0JLkiiekOmhmnaY83KqOxXBvV6iVPR7ZCFOQxWiE1OdSdnS
         FZguqa6rnSLkglNrJXFfjV+xYfkDZ2GzABqTGpLSc9VS6FkCIElKB3D5Ymld8m1HPXZY
         r1e8ESceoITQqkH33MBVRmzQ/WKDVGwA7o5jMjn3kOT3OSkv6Kq69N9g19qUQDUmVHn8
         O1mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594947; x=1798199747;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ATvWQlhcRcFpHVqXIw7ShuEf07OqJDsxNClzFllgOMA=;
        b=fgWkNBcYIYFgjv6A9Ww8/42UF21zWaZfwW+E8pRNkbBHKPTPia7inkZmlKSOa2HMcC
         VKlnirBBGUCbPwApujUbpGltOM9J7saQLgHND2KZ8wQkUS1SXgC8kkDXqJfYlo30uALf
         TtHXjeDwbYoZbnZITP7b5bJu/KxPj+OsCwyon0Txs/W7LWKhnAkuXBvjFk2CZHTLNMu2
         4cTBZ/5/L8pfK4v4UIiF/nzuZJNZ0l4CGrOvMRqeCBmlAfWXEc3TLePNsa5T2isybSLa
         6pqmdrKS/KKKoO6aq/qb2t3jM3txTwYbILkIHFm/GcBhcY8Ufydk6rpOXnyqdMoRIlDQ
         yIeA==
X-Forwarded-Encrypted: i=1; AL+hErFtAAv3V9ZifIN5iXmAsWy+LdsMIXjIblUsXq37T+Tk6dtgqLzZ7PEfUDMPNYqSkzev+nYYMr8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZbUX/T98sV7+vJJ5TQHXJ+ncOb+ncDNuwAD8tgj3xfToA8oKV
	wIJHQv7/BySgDr7TDzuhiLjqfbyrwEUlAfeZhE8l8nZHbTShQ/bQGu/PdimTlawy/cypFNpfnx4
	aFZEGZVj7NYGYnRUJhBISKRxn26bPiQPaZuc7qq4nd4tMkTvfCKCWgXIPibc=
X-Gm-Gg: AZFdTZfDDHNcodgPzUBjkG+GgpREn0pRyGGvvvxP4LErf5nwQCNGXGhL5J2XF7XKBwZ
	02Wj+eYcabguqKSJFYjMRmomGtpkFchUx5tEtJJpDnN9C+T4uugaSISYsh0G15YfE8RFGEjKHUL
	ApQ1zyWSggCPbcPb0wkDHGLmNsss88cjd4bWZ2FT5nvkfSH5MoUEnD0ubTOGMBYrpomaBcOeWnj
	B81NmUIWEZnU+2tSLSqA0F1lJs+QdWxBA15eExuvhicsxrAHceZxOkiQizPcUOLsv8gfQOId0xs
	+ciyNBwzowfVA/QQdTBURIkbh6FI3Go5SwQLJu25RId7ZjVv39OJiarqrRTxSSREbiX7Q66lAcy
	FZ3H23yqE2y7lBpzO2nJBYKOitGSGOLXtKdLqufUmEOblk9RPUJl7djocey/68fTx3zvTDhpQ6M
	uzqcUCX82sL63XnHunzxJO1KqpM1RH7qx6ARE/a2Csxv1DqXQmK8HDkSQip7+Y4ARV3ZdU8u5C
X-Received: by 2002:a05:620a:17a9:b0:94c:6567:1f90 with SMTP id af79cd13be357-9504a9873bbmr371360785a.8.1797594946531;
        Fri, 18 Dec 2026 03:55:46 -0800 (PST)
X-Received: by 2002:a05:620a:17a9:b0:94c:6567:1f90 with SMTP id af79cd13be357-9504a9873bbmr371357585a.8.1797594946067;
        Fri, 18 Dec 2026 03:55:46 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.55.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:55:45 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:24 +0200
Subject: [PATCH v2 01/26] media: iris: defer Gen1 decoder capture set-up
 until the first sequence change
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
Message-Id: <20261218-iris-gen1-fixes-v2-1-5eaaf1d8b652@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=10987;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=RKSTLEgeA/wKdlbK0r69DgxHEeIGWpqac3g0nMRhlUE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR8x8GSW3CN+2bp26xKfqAmNpW3mL/oIoqfOv
 iPNkeLD/I2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfMQAKCRCLPIo+Aiko
 1YvyB/9+5ljeUXxh/vBSQnkKQS1FwSRomveqJ61pxfKJf0HroeD67EY3WcgWXuqzwfBoGVJsbYk
 GxxtQTm54hGiK5D8wQ9CsCLfis8UPEVM3PsMaqWXDurhUlQsPCpG0fM5Rqnhm9I1jMTEwmL45h2
 1Hll9haCUehHMjUerA+tFwiuVNsQrC+7Yg7FQzASgp7tt2Z+ogbeqBHibcksXPfkEYdEsXrOQot
 PvoNHr9oh5kI38D+upoSE05HBUszjCtnK2uvDalpDKYt6OCepILB9CWEuvcT5iSq5/66+cJQILd
 McrxyExG2QOWOhKAppF1IoVksZrSlfDWbUjCr9OkzcAFMg4O
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX6O0wdz5a4CCN
 5RfoTrcCt9j/mtflvIHTQiyG7INgui7UJwGvXkZx/cvMiP4KJ4JHEdTkWCI2ihjI2qVS4/t15ho
 qyvmkKrkdmRH79Sq+MHwEuqsu9qv+sIF55NCo+GflmY+s7ioi2jU94scghdxvkSrDL/QuL2tw8d
 k3LV6qW90Zu4ahLOV+Y+mXda9D8F16mZ44CoheQn4BAthzAACFtBArjTYtppk7KvKPn/DhM3wLb
 9bgcTILpSjfxf/s3B85Q1gBcAHamFwqAuUf6RZv7VpxTfeHwwaVeBUJ5KhvdxuQPP1nRxtg/G+P
 iYqdZpL8XifzImjwsJQW6EE8tJ1QHlbCMQOkRvvZoQdTu7eTpO3Zqx4Q/1007gtoPHeLzw/1EP3
 sJmOKh48V2561wB2o75/QbfHMynyD7aH4vcz8CGs9/1JCp2fgiD61e7PS3X6QL9CT+fpsYyf2dH
 9KvkSoao6i3D28p2Ntw==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b251f43 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=uwFl26jMqBl1L-4pjCEA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: NU1apu3pPw5uBQU4nJkWq_8LLvkeSTw6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXw5cxIorZ19rv
 gzOGWxz6J1jbYXB3OgEOgzMZs/pa7sMyUOQVEknCI45nMEYF6hxBE+/b1WtfOTipV8qlx3l/Yz+
 ZkkTDIX8CbKONed4uFyPXgcyFidj12Y=
X-Proofpoint-GUID: NU1apu3pPw5uBQU4nJkWq_8LLvkeSTw6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180047

When a client starts streaming on the capture queue before the first
sequence change event, as FFmpeg does, the driver programs the output
port and queues output buffers before the firmware has parsed the stream
headers. Gen1 firmware then crashes right after reporting the sequence
change (Err_Fatal in video_decoder_utils.c), and the client waits forever.
On SC7280 this turns most FFmpeg H.264 decodes into timeouts.

Venus never sends the output configuration before the first event, and
the same firmware is fine with it. Do the same for Gen1: keep the
capture queue streaming but hold its buffers until the event. The client
then either restarts the capture queue, which takes the normal path, or
resumes with V4L2_DEC_CMD_START, which now performs the deferred set-up.

The held buffers were allocated for the format set before the stream was
parsed. If they are too small for the actual one, fail both queues instead
of handing them to the firmware, which would write past their end. Failing
the command alone is not enough, as FFmpeg ignores its result. The client
can still recover by restarting the queues with larger buffers.

Fixes: 11712ce70f8e ("media: iris: implement vb2 streaming ops")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../platform/qcom/iris/iris_hfi_gen1_command.c     |  1 +
 .../platform/qcom/iris/iris_hfi_gen1_response.c    |  2 +
 drivers/media/platform/qcom/iris/iris_instance.h   |  6 ++
 drivers/media/platform/qcom/iris/iris_state.c      |  3 +
 drivers/media/platform/qcom/iris/iris_vb2.c        | 22 +++++-
 drivers/media/platform/qcom/iris/iris_vb2.h        |  1 +
 drivers/media/platform/qcom/iris/iris_vdec.c       | 92 +++++++++++++++++++---
 7 files changed, 111 insertions(+), 16 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index 47e9147a9b6d..0dc2951dab69 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -1172,6 +1172,7 @@ static struct iris_inst *iris_hfi_gen1_get_instance(void)
 		return NULL;
 
 	out->hfi_session_ops = &iris_hfi_gen1_session_ops;
+	out->defer_capture_setup = true;
 
 	return out;
 }
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index ffa98139f0eb..66992c1a212b 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -179,6 +179,8 @@ static void iris_hfi_gen1_event_seq_changed(struct iris_inst *inst,
 	u32 num_properties_changed;
 	int ret;
 
+	inst->first_ipsc_received = true;
+
 	ret = iris_inst_sub_state_change_drc(inst);
 	if (ret)
 		return;
diff --git a/drivers/media/platform/qcom/iris/iris_instance.h b/drivers/media/platform/qcom/iris/iris_instance.h
index 771269e705d9..92c05dc6a152 100644
--- a/drivers/media/platform/qcom/iris/iris_instance.h
+++ b/drivers/media/platform/qcom/iris/iris_instance.h
@@ -45,6 +45,9 @@ struct iris_hfi_session_ops;
  * @state: instance state
  * @sub_state: instance sub state
  * @once_per_session_set: boolean to set once per session property
+ * @defer_capture_setup: wait for the first sequence change before setting up capture
+ * @first_ipsc_received: the first sequence change event has been received
+ * @capture_setup_pending: capture is streaming, but not set up in the firmware yet
  * @max_input_data_size: max size of input data
  * @power: structure of power info
  * @icc_data: structure of interconnect data
@@ -93,6 +96,9 @@ struct iris_inst {
 	enum iris_inst_state		state;
 	enum iris_inst_sub_state	sub_state;
 	bool				once_per_session_set;
+	bool				defer_capture_setup;
+	bool				first_ipsc_received;
+	bool				capture_setup_pending;
 	size_t				max_input_data_size;
 	struct iris_inst_power		power;
 	struct icc_vote_data		icc_data;
diff --git a/drivers/media/platform/qcom/iris/iris_state.c b/drivers/media/platform/qcom/iris/iris_state.c
index 5552725c614e..32a6a9184039 100644
--- a/drivers/media/platform/qcom/iris/iris_state.c
+++ b/drivers/media/platform/qcom/iris/iris_state.c
@@ -264,6 +264,9 @@ bool iris_allow_cmd(struct iris_inst *inst, u32 cmd)
 	struct vb2_queue *dst_q = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
 
 	if (cmd == V4L2_DEC_CMD_START || cmd == V4L2_ENC_CMD_START) {
+		if (inst->capture_setup_pending &&
+		    inst->sub_state & IRIS_INST_SUB_FIRST_IPSC)
+			return vb2_is_streaming(src_q);
 		if (vb2_is_streaming(src_q) || vb2_is_streaming(dst_q))
 			if (iris_drc_pending(inst) || iris_drain_pending(inst))
 				return true;
diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index 8faf709c26c1..8b8d5799fc43 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -49,7 +49,7 @@ static int iris_check_resolution_supported(struct iris_inst *inst)
 	return 0;
 }
 
-static int iris_check_session_supported(struct iris_inst *inst)
+int iris_check_session_supported(struct iris_inst *inst)
 {
 	struct iris_core *core = inst->core;
 	struct iris_inst *instance = NULL;
@@ -186,6 +186,13 @@ int iris_vb2_start_streaming(struct vb2_queue *q, unsigned int count)
 		else
 			ret = iris_venc_streamon_input(inst);
 	} else if (V4L2_TYPE_IS_CAPTURE(q->type)) {
+		if (inst->domain == DECODER && inst->defer_capture_setup &&
+		    !inst->first_ipsc_received) {
+			inst->capture_setup_pending = true;
+			mutex_unlock(&inst->lock);
+			return 0;
+		}
+
 		if (inst->domain == DECODER)
 			ret = iris_vdec_streamon_output(inst);
 		else
@@ -235,11 +242,18 @@ void iris_vb2_stop_streaming(struct vb2_queue *q)
 
 	inst = vb2_get_drv_priv(q);
 
-	if (V4L2_TYPE_IS_CAPTURE(q->type) && inst->state == IRIS_INST_INIT)
-		return;
-
 	mutex_lock(&inst->lock);
 
+	if (V4L2_TYPE_IS_CAPTURE(q->type) && inst->capture_setup_pending) {
+		inst->capture_setup_pending = false;
+		goto exit;
+	}
+
+	if (V4L2_TYPE_IS_CAPTURE(q->type) && inst->state == IRIS_INST_INIT) {
+		mutex_unlock(&inst->lock);
+		return;
+	}
+
 	if (!V4L2_TYPE_IS_OUTPUT(q->type) &&
 	    !V4L2_TYPE_IS_CAPTURE(q->type))
 		goto exit;
diff --git a/drivers/media/platform/qcom/iris/iris_vb2.h b/drivers/media/platform/qcom/iris/iris_vb2.h
index a88565fdd3e4..1c52f94a1689 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.h
+++ b/drivers/media/platform/qcom/iris/iris_vb2.h
@@ -6,6 +6,7 @@
 #ifndef __IRIS_VB2_H__
 #define __IRIS_VB2_H__
 
+int iris_check_session_supported(struct iris_inst *inst);
 int iris_vb2_buf_init(struct vb2_buffer *vb2);
 int iris_vb2_queue_setup(struct vb2_queue *q,
 			 unsigned int *num_buffers, unsigned int *num_planes,
diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
index 0dd33ff447bb..075535109318 100644
--- a/drivers/media/platform/qcom/iris/iris_vdec.c
+++ b/drivers/media/platform/qcom/iris/iris_vdec.c
@@ -12,6 +12,7 @@
 #include "iris_ctrls.h"
 #include "iris_instance.h"
 #include "iris_power.h"
+#include "iris_vb2.h"
 #include "iris_vdec.h"
 #include "iris_vpu_buffer.h"
 
@@ -397,7 +398,7 @@ int iris_vdec_streamon_input(struct iris_inst *inst)
 	return iris_process_streamon_input(inst);
 }
 
-int iris_vdec_streamon_output(struct iris_inst *inst)
+static int iris_vdec_prepare_output(struct iris_inst *inst)
 {
 	const struct iris_hfi_session_ops *hfi_ops = inst->hfi_session_ops;
 	int ret;
@@ -412,22 +413,31 @@ int iris_vdec_streamon_output(struct iris_inst *inst)
 	if (ret)
 		return ret;
 
-	ret = iris_create_internal_buffers(inst, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
-	if (ret)
-		return ret;
+	return iris_create_internal_buffers(inst, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
+}
+
+static int iris_vdec_start_output(struct iris_inst *inst)
+{
+	int ret;
 
 	ret = iris_process_streamon_output(inst);
 	if (ret)
-		goto error;
+		return ret;
 
-	ret = iris_queue_internal_buffers(inst, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
-	if (ret)
-		goto error;
+	return iris_queue_internal_buffers(inst, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
+}
 
-	return ret;
+int iris_vdec_streamon_output(struct iris_inst *inst)
+{
+	int ret;
 
-error:
-	iris_session_streamoff(inst, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
+	ret = iris_vdec_prepare_output(inst);
+	if (ret)
+		return ret;
+
+	ret = iris_vdec_start_output(inst);
+	if (ret)
+		iris_session_streamoff(inst, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
 
 	return ret;
 }
@@ -448,7 +458,8 @@ int iris_vdec_qbuf(struct iris_inst *inst, struct vb2_v4l2_buffer *vbuf)
 		iris_set_ts_metadata(inst, vbuf);
 
 	q = v4l2_m2m_get_vq(inst->m2m_ctx, vb2->type);
-	if (!vb2_is_streaming(q)) {
+	if (!vb2_is_streaming(q) ||
+	    (buf->type == BUF_OUTPUT && inst->capture_setup_pending)) {
 		buf->attr |= BUF_ATTR_DEFERRED;
 		return 0;
 	}
@@ -474,6 +485,59 @@ int iris_vdec_qbuf(struct iris_inst *inst, struct vb2_v4l2_buffer *vbuf)
 	return iris_queue_buffer(inst, buf);
 }
 
+static bool iris_vdec_held_buffers_fit(struct iris_inst *inst)
+{
+	u32 size = inst->fmt_dst->fmt.pix_mp.plane_fmt[0].sizeimage;
+	struct v4l2_m2m_buffer *buffer;
+
+	v4l2_m2m_for_each_dst_buf(inst->m2m_ctx, buffer)
+		if (vb2_plane_size(&buffer->vb.vb2_buf, 0) < size)
+			return false;
+
+	return true;
+}
+
+static int iris_vdec_setup_pending_capture(struct iris_inst *inst)
+{
+	int ret;
+
+	if (!iris_vdec_held_buffers_fit(inst)) {
+		dev_err(inst->core->dev, "capture buffers too small for the stream\n");
+		iris_vb2_queue_error(inst);
+		return -EINVAL;
+	}
+
+	inst->capture_setup_pending = false;
+
+	ret = iris_check_session_supported(inst);
+	if (ret)
+		goto error;
+
+	ret = iris_vdec_prepare_output(inst);
+	if (ret)
+		goto error;
+
+	ret = iris_vdec_start_output(inst);
+	if (ret)
+		goto error;
+
+	ret = iris_queue_internal_deferred_buffers(inst, BUF_DPB);
+	if (ret)
+		goto error;
+
+	ret = iris_queue_deferred_buffers(inst, BUF_OUTPUT);
+	if (ret)
+		goto error;
+
+	return 0;
+
+error:
+	iris_vb2_queue_error(inst);
+	iris_inst_change_state(inst, IRIS_INST_ERROR);
+
+	return ret;
+}
+
 int iris_vdec_start_cmd(struct iris_inst *inst)
 {
 	const struct iris_hfi_session_ops *hfi_ops = inst->hfi_session_ops;
@@ -483,6 +547,10 @@ int iris_vdec_start_cmd(struct iris_inst *inst)
 
 	dst_vq = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
 
+	if (inst->capture_setup_pending &&
+	    inst->sub_state & IRIS_INST_SUB_FIRST_IPSC)
+		return iris_vdec_setup_pending_capture(inst);
+
 	if (inst->sub_state & IRIS_INST_SUB_DRC &&
 	    inst->sub_state & IRIS_INST_SUB_DRC_LAST) {
 		vb2_clear_last_buffer_dequeued(dst_vq);

-- 
2.47.3

