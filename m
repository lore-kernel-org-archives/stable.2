Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462910;
	b=qWF50ygifxWjy0fHuDJ5n7maoc2pyjihmGlGhkIswuOBWJ7+VKcRKwRLBZflBZ2xHEpU
	 AW8T+3vbUB0cm79qizEgvcvKVheVj2WcT0lIUxtP0lmXYihAOKoMax01IuO6X/YGTbVxR
	 RLcPSrb92WEZfCXbAfitxLt+SPZX5njwVFUBqS+sQm8eX7OqxuKspkIl8ePhvltPQxJTo
	 xqPzPA7TmpWcYGjBWibsAm/hlp5hkbqq/d/k8jMN8sR/R1+z8Dk/OwR2CmELV7rTR4kUg
	 PI1rhIUS56Zs8+lcdfgAwRvVTjpt4HFnifyNj2AMLZY+JSMW7f7ajWPRJYBBDFfnWaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462910;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wKP3ZjIOzzoEQdNuimOK058Ke/NcKTJjyaIZwRYNdqo=;
	b=EvC5QF+oxsJ609jVM1E9ictyi1DrqrEv4MQjX/ZM9v4mgoLPanM/sbUYpDpizMjdhIJw
	 +4/S1jgsbHl7kv47qcwNmodJXqspqlqEuC10HoU49gOrwYGqQcAojKdzXwDh//vENnbro
	 IvnA07OJcgmYi2k2ivbcC+uLUs5+N3X02b9RjRxPf2P0O5XPhlwfpHq2GB3Ybs3Spnas2
	 Nppkgg2yAK/cWY9wyHsm2hhpTgxLXivxWoVPzd9Yp1xjQal1P7z48Yyssll0P3FlKAi23
	 +pc9uSE3sXazwY41Q2ZDfb6ud2mdxWBrR+KEAXpdQfEOsxslOMel3gD50DyeJCKhQiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kpzwDtzo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="j7/JfKyh";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA96C606A337
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA96C606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kpzwDtzo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j7/JfKyh
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6mgh3166700
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wKP3ZjIOzzoEQdNuimOK058Ke/NcKTJjyaIZwRYNdqo=; b=kpzwDtzoHgQmQXtV
	cQC2B/D5u8C2c4FLcyKwuF5bU4jHnz1nFCp4GEU27IyM/OXBIo+cqceAP0J5W90L
	BQFM8N69mPhnr2TmqR3tDG5K77pmhVfzxthDDOPerJRhaotPBMGbWJ34AJ67Gqu2
	YLHKWvEleg8NVjC4wfjysgR9R+D4Pvdws+08oVf7AvdEzUoFg9pOtOu2QSDupLXK
	vzUTlcTJqPYajlvUT7vaBEtabh6xD8xKEYfj4E6H3G3JgSpFiCnbsAIC3pYrI8mx
	yOWQ12DSiSDbKWOiKhtpNF1qOSTAeil2+nxDcaWNMYggZxH0+4/SWFQkXezk1kGB
	6eWm4w==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn0t02-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:08 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94c91069873so38929485a.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:15:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462908; x=1798067708; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wKP3ZjIOzzoEQdNuimOK058Ke/NcKTJjyaIZwRYNdqo=;
        b=j7/JfKyh+qBBlGtnlP5qaKp2iwSee6D6Godrzm3TQqhuEMA28457LScDkEwo9V+ijr
         aHACzgBmzyKxvzXTLd1kErvkG2Dc3rgCMwFHGyiXpQj2gRrdVM++JxcahlkRBefNMTbU
         2EsPGxwC2NK6XzXsTTJ5SwX9ICU9qbHZQkcMftUGWIGFt7WMSBaL2vTyG1YXP2jb8Eyx
         vd6adevHUkCICA7uE/OOsE6NS7FsAn/CGcI/8a746ahcIkd137GBlj6A96mp9fpv0GCS
         ZvexuM2vYN42n+p0w72QddmxiFr78umKP17dPmTvtkLW0FcKTF1JMU/oW0ng0/DOn/DL
         S+8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462908; x=1798067708;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wKP3ZjIOzzoEQdNuimOK058Ke/NcKTJjyaIZwRYNdqo=;
        b=a974Ygg5Xez5Bi+mFoOebjF4XxG34131i9hPF4iYjr6L0Ozhpxv7VhUwgPamog/M2b
         hCB4RFxZKrg806yvlL0jmV9ARRvLZ7nRa7cF8cgc/aZBLVAsX5vagSZS5RBfMXLkPvoA
         F6sJJHPKUUcE+qUWBnyvM2Pd74JXAvsoEp3vRoA1YjvPeC57sL5GrmPZ5k6khXycYM6q
         o5K+8aV8Hpk5eYWcSWCZUTV0JSeV4RVMhGea/CKvpqb/ctNZG01BAL4ET1aJHzhzypIf
         2smrYf2g/0yYgigMuJ6gouBwEXjWvJ5QCVA5+mOTi/MezZ2aYU8/VBtsOvlnTL7Aa91C
         nuQw==
X-Forwarded-Encrypted: i=1; AL+hErEalmI7viRApLMafNBbDuKdDOkU6DhNlBnJbrSXUT7SNphYM4gG8BjVunpmuZHgCFEydDhq0t4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/QokVlSJN47lyQuB/gzXlJx00ZBWCCGiTw7xgsb19fShhrLdN
	R1xPvjwOtTL8rehSyYE2/FN8r3MDve6q1bQn+GqyW21odvAlT6dcH/Z2lqx3GcIe2RPc5s7ezju
	DKVAs1ss15Wowuy66rZyeSHJsupTBzsyVewG8cgTJ8P2dgSBjqIRyG+sg2M8=
X-Gm-Gg: AZFdTZeI+vV18PKYUSmEk7capUQ96FHgLz6v4J354s6VZW3spvUNvoIQAircwG2J/75
	bXvWeOGfdrhSxGpeWyKd52mcHITQuE07WIbFJwmYy7xgFdxIlIlBbakLM9jzmUQ+OKD4x3CkxOT
	4Kj3CbL6ZNmF2ILC+vux1yAlRv1pvIaTY83iZsZmpkXvMJz/dV17ySsMShZqGFm8bUIjW/L6KmE
	BssayYiymuMm6I4pURNxhbdhTAtdDh3MSEU5oROsnixO31cO1FR+FD8hxoTqcNCryushE/5w2dE
	aVL/u0JlDmqLC59sN9+ep5sdGLajnhW/lXk0vscGDfG/ug2uxAe/GaSYd3kvSd/dcOj/HNlan2N
	wbQv9s0oBmTmBIpCszkuh78BV0e7kXQkT21FSY74s9CdvBaWDL4Cq8WMkY9d3Y5wr+iXkcXDDvD
	KLyhJtxcpNlEHA8akgPavtcC9RgoXvG4tB6TNv1DyiCL467gd6SmAAuO08lKcQUn2oGTlZ+T74
X-Received: by 2002:a05:620a:a8c4:20b0:949:9cf0:badd with SMTP id af79cd13be357-94d48d70449mr617607485a.73.1797462906704;
        Wed, 16 Dec 2026 15:15:06 -0800 (PST)
X-Received: by 2002:a05:620a:a8c4:20b0:949:9cf0:badd with SMTP id af79cd13be357-94d48d70449mr617600485a.73.1797462906086;
        Wed, 16 Dec 2026 15:15:06 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:05 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:32 +0200
Subject: [PATCH 01/27] media: iris: defer Gen1 decoder capture set-up until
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
Message-Id: <20261217-iris-gen1-fixes-v1-1-8ee658176c5f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6831;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=4IpM0tUODUpTqlDpPDNA4LONQRP7mkporoW54i4DcSY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxteHs2cl7/lZIeubklmyvuQUbJ8+/bKeHkkJ
 YQnrBuSfdiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbXgAKCRCLPIo+Aiko
 1bvHB/0YRwtUUkfIGakWo/zUxl+p6wLeZ1NKP+133SheLBe1kDFu9JGrc5GKNuTXn+UiQxd+Lq4
 0Uj6sKLORRtIlonbq7WC3OC0i1u576/n1XgPNSO/28/1R4Xm590pMgH6mn8gwB3TrsewJ0ghlou
 FYcW6/BP56w37TaVJQXlZkc/p7kyWH9KlR1T3aX+s3X2IZaphgrOF6ADqyrs9tbNvx6cE29JgS/
 wI37+Il0v1iYkJFktVSagSYsBwYVyvsDz36qbCmzTA+Y7tnhg6KfWvNrLmCq0QYFpR1tckiX4f1
 xl9ZeRiLesXi4Nior/KUIDudPy7778JUcMOW3csVRW4NTykv
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: b7lAbdR7NyrcBgIL18Y--Va-IjNS_Zsw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXydZkZW9leLrd
 VcvnPdL3Qj7719TRs48ioRRCmSy/dMna6I/mae17syprviDceFTcLD1IoK/qWx3sMxIGUoAeYFR
 ZjZ6BS/2TVs8n/aHM/P9EDqzBxArZgDP5gLRrOEoPHgt4zJBiD2r8nq2etGx7xmgoBYFP6eRtHE
 Hy6JrcgSHIwcoMSC69QULwMkOf0H1pUj7Q7pWZZD+h3N4MVdYKrvjrYGk0heq2kEuhQnYbqWsQ6
 lE5xwrfEEonwm2YkNZTp67EpRExz348pp40HF+O+yhX+FpoeuxRjYmH4hX5RmCHemvo3PmKJUzy
 MVH6nrWVa9GjC69Mr4TG3fT+gme8jIP+Lx69uXAHy+ii2GthsBLAJUPco6i4RyofEYbmLBWEDX2
 R/upxDurWZT76s7F7V4ds7VAS8ylljTTd3Vq2z4+7yJvMNmXshuvat7koeXFBnxRRjgOWlcQcVo
 QFmlLAAIgPuapay3gxA==
X-Proofpoint-GUID: b7lAbdR7NyrcBgIL18Y--Va-IjNS_Zsw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX5VAxwWRGgppF
 M8lbRAxJCQGc+228URtdXgVfAOruUzKl4/pRfTuEmHeAGU5XQyaHgboAFzGnczN5FwFa+/ql4SY
 36/2hd/gPY7pFMcl2CXARrNF1Z0H//0=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b231b7c cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=H5NDBPxk3ZhI_NWMHYAA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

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

Fixes: 11712ce70f8e ("media: iris: implement vb2 streaming ops")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../media/platform/qcom/iris/iris_hfi_gen1_command.c   |  1 +
 .../media/platform/qcom/iris/iris_hfi_gen1_response.c  |  2 ++
 drivers/media/platform/qcom/iris/iris_instance.h       |  6 ++++++
 drivers/media/platform/qcom/iris/iris_state.c          |  3 +++
 drivers/media/platform/qcom/iris/iris_vb2.c            | 15 +++++++++++++++
 drivers/media/platform/qcom/iris/iris_vdec.c           | 18 +++++++++++++++++-
 6 files changed, 44 insertions(+), 1 deletion(-)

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
index 5552725c614e..d768ac5eba02 100644
--- a/drivers/media/platform/qcom/iris/iris_state.c
+++ b/drivers/media/platform/qcom/iris/iris_state.c
@@ -264,6 +264,9 @@ bool iris_allow_cmd(struct iris_inst *inst, u32 cmd)
 	struct vb2_queue *dst_q = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
 
 	if (cmd == V4L2_DEC_CMD_START || cmd == V4L2_ENC_CMD_START) {
+		if (inst->capture_setup_pending &&
+		    inst->sub_state & IRIS_INST_SUB_FIRST_IPSC)
+			return true;
 		if (vb2_is_streaming(src_q) || vb2_is_streaming(dst_q))
 			if (iris_drc_pending(inst) || iris_drain_pending(inst))
 				return true;
diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index 8faf709c26c1..be45e7ea7a9c 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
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
@@ -235,6 +242,14 @@ void iris_vb2_stop_streaming(struct vb2_queue *q)
 
 	inst = vb2_get_drv_priv(q);
 
+	if (V4L2_TYPE_IS_CAPTURE(q->type) && inst->capture_setup_pending) {
+		mutex_lock(&inst->lock);
+		inst->capture_setup_pending = false;
+		iris_helper_buffers_done(inst, q->type, VB2_BUF_STATE_ERROR);
+		mutex_unlock(&inst->lock);
+		return;
+	}
+
 	if (V4L2_TYPE_IS_CAPTURE(q->type) && inst->state == IRIS_INST_INIT)
 		return;
 
diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
index 0dd33ff447bb..71304fceb146 100644
--- a/drivers/media/platform/qcom/iris/iris_vdec.c
+++ b/drivers/media/platform/qcom/iris/iris_vdec.c
@@ -448,7 +448,8 @@ int iris_vdec_qbuf(struct iris_inst *inst, struct vb2_v4l2_buffer *vbuf)
 		iris_set_ts_metadata(inst, vbuf);
 
 	q = v4l2_m2m_get_vq(inst->m2m_ctx, vb2->type);
-	if (!vb2_is_streaming(q)) {
+	if (!vb2_is_streaming(q) ||
+	    (buf->type == BUF_OUTPUT && inst->capture_setup_pending)) {
 		buf->attr |= BUF_ATTR_DEFERRED;
 		return 0;
 	}
@@ -483,6 +484,21 @@ int iris_vdec_start_cmd(struct iris_inst *inst)
 
 	dst_vq = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
 
+	if (inst->capture_setup_pending &&
+	    inst->sub_state & IRIS_INST_SUB_FIRST_IPSC) {
+		inst->capture_setup_pending = false;
+
+		ret = iris_vdec_streamon_output(inst);
+		if (ret)
+			return ret;
+
+		ret = iris_queue_internal_deferred_buffers(inst, BUF_DPB);
+		if (ret)
+			return ret;
+
+		return iris_queue_deferred_buffers(inst, BUF_OUTPUT);
+	}
+
 	if (inst->sub_state & IRIS_INST_SUB_DRC &&
 	    inst->sub_state & IRIS_INST_SUB_DRC_LAST) {
 		vb2_clear_last_buffer_dequeued(dst_vq);

-- 
2.47.3

