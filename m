Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587885;
	b=xn43bWBA0JLw/R5tvMupukF7EaSw78qNuxcE5gy3AVCIFvZ339i8qmKWILqjgZh2lIAV
	 2sYUuOkrSvUUEJm9jI4fNPmyHmwOUPGUNxDt5YNco4R2IrLZwYI+zVm1Wf1j66tUOqTMz
	 Lpzd2nqXOJsRKkjrHjBoxiEj+boJ2vaektM/ldtmScG0HNA56HUzq5e04Sl7hOQciZbHd
	 XtuViJbiWOLLv6FZJWidpQMQ13r6VefTxWYFKZ2i/OACETyaBLmhXQJhQgPwmr9MArXgE
	 HZS+zQ5ZeOsCJrGPx88yerWIiGYlWsXqZgY26SjcEXHVEaoe/y2TBo2tBsZz52DAmeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587885;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=W+Uz6Vr8leB9+VkIG2qgR/x4OQJjG7znksAC/k1lOh4=;
	b=eYZ7WZ/nmr4uXuoWjCNfalv4rCR6TyZ5RqAufDNqI3g1p/HLu4BiBvAHjZxat68mGxGf
	 nCVcniflvreUHxJyM14P/2NHVSGTvOyN+ouRa/iQFc/aCPpW41xj/sGTqiGXynMwAHqvz
	 TZjRhCjL7IzEg3cQbf/Z8rhYkr1FS/BcB6vAsPhIPJ6/oQano7rK8uz8KViozG0sotThO
	 V9RlVLPSsZ2IDz/Oi3XDeypTorTqadmeS08k4jooKTP0oifxxWTkUJjtdz6TYYLSNh1wz
	 iHcpQHy3l0rZ8CAfjf3zahs7bq6s1Sk2AHZMDAH7vAWwZnP2rI1JWQzsXmuVyxPc65A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cMbsNMju;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YeB8chHI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14F88606A33A
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:58:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14F88606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cMbsNMju;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YeB8chHI
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q1t31844679
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:58:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	W+Uz6Vr8leB9+VkIG2qgR/x4OQJjG7znksAC/k1lOh4=; b=cMbsNMju+3AnWPgi
	QOisxhT6WvD4qLPw68cxJDp6Fuuud9XQZ2hYc4BH0WGk02PSdZvIhoWHkfQI9xM7
	Nf5RpSxCXpJpCKtDiekCieJ57rkmQOezLguphnO+8hzK+wP09igwUnoqVTMAd8uu
	QLP4uYuYZaq2QF0RUvtSAOhfODwNYoE80pfmZal5/f+cU+QQSa9L5Y+h1VcNqn/X
	iUJLsKVvRm3fTCDHM8sBqbr+dYOohG02akz1kRGqQzZIoXMQs6UKEY7itDlFSTze
	rwjO6Pt4RjPBtBJ2+4ybvXOmnpfWOlhyMMX/hbYwJ9uAMJFutWciMuoCzheE6YU6
	JbwEKQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0vt7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:58:03 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso1670969a91.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 01:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587882; x=1798192682; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W+Uz6Vr8leB9+VkIG2qgR/x4OQJjG7znksAC/k1lOh4=;
        b=YeB8chHIGou9+t6VoQdClJGvvGtB+ZAhen47Im5bgj5cfVr+5maatC7jvGvd2F876g
         krthQtrOjSTmgqXlTL++4Km1wt6uczkgixR6tQkdzrvSxirKxaeMkj9KdQ/Mig39IWNh
         NC4qhMuZkm3NhBeeiyk9qEXzzB1NaNuHjHDiuax+WNkObE0gjgvLH/+6q04lRLtjXwCJ
         bxh6m9ldJuE6pvFQaRYbl2p5BS3Bib+Cw4pLNryxxrfKdY3XPTp75XRsmVN9nBwNx43E
         wj7TOFtm2iy4+LYefj7zr2EEFdS72E72LAXmUCFfnFM+Zt+4gl+cR5ZSu8AHGTdG/Gjz
         9/wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587882; x=1798192682;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W+Uz6Vr8leB9+VkIG2qgR/x4OQJjG7znksAC/k1lOh4=;
        b=s+pUu429jAe2u3b7o7HMOJOfU8qfQ1hQSYCNPiEobVH7eYfTRDOhQBnrfmM74BpgXH
         39j4z1r2HOqDKt4gTKvsN6WupHTCnvK9EMQAhZNpG0Bd1IDOc1lqqrPLEFmxpIlJrdF1
         /3CHNQPcNZhSHbb8vFh1Xq1qq2xOZIIxRV8IJAk/NRmDwY7bWWKAgFY5VOZ0AMQur/eW
         vUgusWlpIRKIR00IDCYf6YiR/tytkQQBM1TG1FKFnZ0fQhsvNdTnUz9U/8ft2pgZ277j
         ZgsvbrtqO4W7QhSI9jHW1lnGufsGKIhJ0V8LqL7qpGVrRYPYGr6zuCU5wMwC1A9OhF74
         aCug==
X-Forwarded-Encrypted: i=1; AL+hErHJkfHz0uGUVGMQN+wYm4Red7mtc+BnteZJBX/8dLiPVnrfGGmWAA8ugxtqBkHepJlT5D1isBY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVTdWpJPjVPbuKlXtxwTG/v+HYiN3Cf/gTJ9jcYQlHLdvTG8I3
	wniRUK2/IRsLLHqxX8vLosb+xgO6TXlk8ifj5z8cRWmHOfmM8ALTh+PcSSfPt/uVE7e1iOhPzu1
	0ximuaxW+snyVbvcgYQdL3F1J3zV9kVqKibj9IekmZw9VeFvBriEnON1Mjvs=
X-Gm-Gg: AZFdTZc9OyzrCU36oZWbwjFx0AEpGvg0F6oZSDJj18rvWuCrX8k1PfMLxrCSkfnSMyc
	V6PTgoqFbdPG28WJ7VbqEKDDPhBCMjXOsAElUBHGjJAGghXhvUYDWSGaLivQ1uS/CD9jbHZaJgY
	OiDgsgu0a6h+VvW1qUvWc/cMuZ1lJDmmKoTwCeALBSxZJ9lotAQWoIf6xkHddsa/o62XD+Z5ihp
	uE0c0vhSkhf/sM+JkHkP0zOk8wqsnj8gH6Z1t9pH+bbeNwJF+7I+Oyof9EjG+sgYsXkuepka0qY
	93ja/2TpmYwu5uB4l7UoEabAkyEMqqYWRvnUmO41PuM73rGjBN6HnF2mEqkPPQHygPxDoE6tM4k
	99xi6HPLbB+26yo9agxEUfV4QYLWVD27/kUbiO/jk1jgHDsPjNFUAhxdj6FncmscvQAg2P/I5LM
	8tBOdR+3+0N67AiOs/hw==
X-Received: by 2002:a17:90b:4d0b:b0:3b9:48e7:ddb8 with SMTP id 98e67ed59e1d1-3b9702163cbmr3531451a91.65.1797587881832;
        Fri, 18 Dec 2026 01:58:01 -0800 (PST)
X-Received: by 2002:a17:90b:4d0b:b0:3b9:48e7:ddb8 with SMTP id 98e67ed59e1d1-3b9702163cbmr3531434a91.65.1797587881266;
        Fri, 18 Dec 2026 01:58:01 -0800 (PST)
Received: from hu-bvisredd-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4ccbsm20569323a91.8.2026.12.18.01.57.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:58:00 -0800 (PST)
From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:27:30 +0530
Subject: [PATCH v4 1/3] media: iris: Skip redundant decoder input config
 params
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
Message-Id: <20261218-fix_dec_seek-v4-1-e05542fc5440@oss.qualcomm.com>
References: <20261218-fix_dec_seek-v4-0-e05542fc5440@oss.qualcomm.com>
In-Reply-To: <20261218-fix_dec_seek-v4-0-e05542fc5440@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>,
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>, stable@vger.kernel.org,
        Shigeaki Asai <asai.6265@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587870; l=2936;
 i=busanna.reddy@oss.qualcomm.com; s=20260216; h=from:subject:message-id;
 bh=rBJrWn/M443zz6IlAmwhImyAzNWOmChYI54G+tisnxU=;
 b=xDp9Ru1kjgy/mL5uvZC5RswgDO8unNW4noVhYza3ztMJknzxb8olevghKI+b30KPO/m5bPXnp
 be7t4Xxj70RAinZaunBziBJeZ3kSICMFJ9H7+4btp+G8qRWwBHHfAoV
X-Developer-Key: i=busanna.reddy@oss.qualcomm.com; a=ed25519;
 pk=9vmy9HahBKVAa+GBFj1yHVbz0ey/ucIs1hrlfx+qtok=
X-Proofpoint-GUID: q41rtENVyBU_Q0cnToebPdgeFyVNh15W
X-Proofpoint-ORIG-GUID: q41rtENVyBU_Q0cnToebPdgeFyVNh15W
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX4V+9quljFPU4
 n3yfnmZLnnL9es3gKzeGpPmq0eJ06IEeuRfa9ZO708wb1BIzhEB8MPGB/F7xrLo4XNpoJEyXWl8
 dgjrmADX6fvjKa/0TtHCa7VN7XBDAV/Ez7Oz7VsLHuUnOQmJ0QfK50xT2Kl/+0nKhBZtX9WShgy
 7VHIs1Ornvjne37IqKJic/HHE2zOeK64metD0siIjrgYgiW1dEffZdWgHIefaE1zpSACsDP5xqo
 U1uYuwQLbG3szs6v/jSLNRRS/NIBfMnbcHcSdtY/lyDKTNqLWV35eeDuNQ/JENWGe7WVKfiV5tp
 dAFicaYzNE9Zq/pmNMzBzAe4MlLG5Qi3RJHCsu/nSeGosntnpWR7or/AmEeSpsr5BdDfHBXPwV3
 novfuOubkM+xB1li2x8gDQR20nbc9LI56t4rzR7RAv2SnvL9+47jJX4POavlFc6O3UPp7UEyKW7
 Dc6xhg3NS57DJVK8c1w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX7Y1sVYrg6Znh
 aJfwmxnr6V+ubvg4IzvH2xf/+0tfHI24vGhPDZARxPvioJ/voday9jFYrO25Tj7Hm6VsW28UsJ+
 RCSmbYWa+wqOJa6ZDe1AKwBfSTE8jG4=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b2503ab cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8
 a=cPfzbt1C_6B9HWAkqhEA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039

When a decoder session starts, the driver sends the input configuration
to the firmware on streamon of the output plane. This includes the
aligned frame size and the default property settings. The firmware
parses the frames and raises an input port settings change (IPSC) event
if the stream properties differ from the programmed values. The capture
port is not started at this stage. The driver forwards the event to the
client as V4L2_EVENT_SOURCE_CHANGE. When the client then streams on the
capture port, the driver resumes the input port, starts the capture port
and decoding begins.

On a seek, the client stops and restarts the output plane. The driver
sends the same aligned input configuration and the other input
properties again on the same session, and the firmware raises another
IPSC event. No PSC last flag is sent after this, as the stream
properties are the same as the ones already running. The client keeps
waiting for the last flag and hangs.

As per the firmware, the input configuration parameters must be set only
once per session, and not on every stop and start of the input port. Skip
sending the decoder input configuration once the input port properties
have been programmed, reusing the existing ipsc_properties_set state.

Fixes: 025398e9121c ("media: iris: subscribe parameters and properties to firmware for hfi_gen2")
Cc: stable@vger.kernel.org
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Tested-by: Shigeaki Asai <asai.6265@gmail.com>
Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
index a43a9d7687ad..638324f5fc8a 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
@@ -668,6 +668,7 @@ static int iris_hfi_gen2_set_super_block(struct iris_inst *inst, u32 plane)
 static int iris_hfi_gen2_session_set_config_params(struct iris_inst *inst, u32 plane)
 {
 	const struct iris_firmware_data *fdata = inst->core->iris_firmware_data;
+	struct iris_inst_hfi_gen2 *inst_hfi_gen2 = to_iris_inst_hfi_gen2(inst);
 	u32 config_params_size = 0, i, j;
 	const u32 *config_params = NULL;
 	int ret;
@@ -693,6 +694,10 @@ static int iris_hfi_gen2_session_set_config_params(struct iris_inst *inst, u32 p
 		{HFI_PROP_AV1_SUPER_BLOCK_ENABLED,    iris_hfi_gen2_set_super_block            },
 	};
 
+	if (inst->domain == DECODER && V4L2_TYPE_IS_OUTPUT(plane) &&
+	    inst_hfi_gen2->ipsc_properties_set)
+		return 0;
+
 	if (inst->domain == DECODER) {
 		if (V4L2_TYPE_IS_OUTPUT(plane)) {
 			if (inst->codec == V4L2_PIX_FMT_H264) {

-- 
2.34.1

