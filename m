Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035547;
	b=wkB/y3x3WCpTzTqD0EGXsb/pfEJADmyBNaT4N8FwSyh4EprRgwVR1ScMX3/MoR/ahfdS
	 zDAXscfKzeuizremnGF7KuO3XSjkEfZ2tZXMN7IhULu+B96c8OCrgcHrJfQDgng7V1m9X
	 kR+w6o0X79mJQPE7GI7OUhhrYyjTR9t5/RDprAL/9Xovnhp3Aj0sT+nk+1r/dCAqJTxSY
	 R3wn4xg6qUaEYz+QYwqrN6oBjBZlOtKk6B7ehU27eGg9CrG7Uk677B3Tgk68IfwuvZdyG
	 OA1ML2/vmYhf08wFgnbtTg6cN/7pMaoRaCxmVLeOq1tzF05T0HI/nKQ+RPcevtkC7QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035547;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nOPwGLCXqX9LRAFPU2+ORy7Rz7P+bvzHVnFQMeLUsZI=;
	b=Ht67ACnmIhawiNBtVZO3PSMXTqJ3+JddjEIN9NUl8YeKGaZIvDbkmrbbTWGRsqUX5a7C
	 6roATRdUu+TXdyrnU3/V41xSbouWGK6GssmIcfrgizHpYNDOlDQLcVrpkkszAyTaqsGr/
	 KQZgbjZh2ArDSOThdDM7KqxTZ6o6PyeqNMRfex73NvJVlM0GLgBW7/9Y2Tu8GlTnMRdtr
	 Xi3OdT6zk2Qa49KI9rz9qfj4pZT83uk3QR96394DoAOZfLoPfmclhLCSd6z6SHbAPLDgX
	 wWl62Fdqy4+ldlFacaQSckQWKTs1LWiG5b1R3cvXP1zFqdyZW+oF7VKy0/uBaLVJd/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="md2G024/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Z/Z+jLT1";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25005606A329
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 10:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25005606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=md2G024/;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z/Z+jLT1
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UvBl576154
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 10:45:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=nOPwGLCXqX9LRAFPU2+ORy
	7Rz7P+bvzHVnFQMeLUsZI=; b=md2G024/6352vwGzX1IZD3iQzfVKYTtf+TFnbV
	OhqBj8Wfpev+V+VR2huDm2BYXUbYgUDEjxbFVNLHQgZMyeht6OuE79U2gzZD3c3z
	Gph54gHzzsgnap8kMi73AHYV1o+Za/lpddgbYdPD5WX9Wfg8teWOrghuoI89ablT
	eSy8/+SUDCszbwgrLzj7JcKjyPIYiQr+nK4DCGTZ6Tn5aSwOJOu5BOUyc09ggE/I
	2OBHmWgNPnxI5avqlynICrGuzKDrYh/QzweLnNMW8kWFeXL7EtMVnfFv963guCCk
	OkpYir8n4TABGXMD8jCyEyEzUVNx6mQyLvEuBvxmHRBeMjfw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrgu3x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 10:45:46 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8a06750c74fso7580015b3a.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 02:45:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035545; x=1796640345; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nOPwGLCXqX9LRAFPU2+ORy7Rz7P+bvzHVnFQMeLUsZI=;
        b=Z/Z+jLT1mTzvjE/ds4rMDyVdvHa0MtRscN1VH83s0FAiA35bkggtuRUgzwEOVcDKzQ
         0fqnew/pnMJkrBaae94NXcD9ovm5yyqfBC4ZFUyE6mUUm3yJ47NXwMEY4XEjTeBh9VpS
         M+QJY8g56KzkFb66QLvT12D1NhCvBH5dJI1XotObfKTbW1UuXIodse7qvra4U3O784gA
         fvPdY9YnuDTnCjd4Jl+tnPJGKdSpZ5tU/Wt6ZQdLh4EyosPDiXxbGDfSFBelYg6Ns9D9
         EKSw6hvZdSgpteiyHfp+k0o6+KSvwVlDu7beWsGZs5FgatxvuVAC5FkwMnCW+DmZ4UVg
         W0ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035545; x=1796640345;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nOPwGLCXqX9LRAFPU2+ORy7Rz7P+bvzHVnFQMeLUsZI=;
        b=VlIRRkxAewOFO0pEIGXcqEZQqFT8ATRORjv1G8i+2s6fj7GQDrIPuyHeF7iMTvrjNw
         GRFqQ+Zy7y/hAhdIhyxmghpE9XYWc6HGGh/2dztPIeGUrZ13jTaM/u612Lydv0uMffcf
         cnPcI/TiReds7oydWRp0iszK2iz1Kvfbcu/zIYn1LVEZPhIvkpzEEQYb+/uRgQ515/LQ
         /7xLMvkb/0DaPUjc3bJJUGsMu8Uts3iJe2HDOFNBP5OVCnAnx/0XMfnb5McmJJUtMkfQ
         YDo8zV1vvkxyrMVN8X2VWgCblXGhXVbPCraE3VshN8sholTZ1OObgx+pn2VPcdY0cI82
         cJVw==
X-Forwarded-Encrypted: i=1; AL+hErHBWj5nHxL4yICVjjc6SljaO6JfMSwRWTFpyRs5QMtucN6wqwVoqt4HMBhksplZ9Y4eTGKts2g=@vger.kernel.org
X-Gm-Message-State: APuU4Z/X87V3wevFz7fZ320n4ieDtbFP+lSdVkNeky5nnpHx2vt04F6W
	2KYXZARyELCBdpYmBokcLwsUek3o6+vi4l1TCpeC5Scet73NNaaKScXyvtge7AL3JeugHJHMskM
	AXl1ksyvgEbnfSgOb0mhw5+4jBlBziasAl3fw8gXsYak6qRlqtIh8Q0nrjZM=
X-Gm-Gg: AZFdTZd0WqPK7JrxFv2GtaUnPLXUDMtZfTRmRwpPxCeOOegG+YiVe6ZR38v64hw+jWP
	5z2OyFEv6UHGO9mgxdjRFu+wUmbQabHgBMk/in3VA8emXHDURLrU8FQrpBmy7X9AR2gHmJPa4mR
	mjTqecZy7dSq/HtN+aMv3uw93BbZUhjq1D2DA3a/EgCnXchPO1Namcd0kpwLTiA+L1WokuzapNv
	GKnlktIhRC/7XtVWudQE9QCANf0VvWFC40pA1Hiipny3yXYcHS4vZ1E9Ivod+TgzTzT/BC6hAN1
	ZtZ7PGwtsr7KhTaL3b/ds7CYmv1upj50SZV3+8mJdO11pz5flm0kG+G2HKgSVat0j7GSOe3ghzz
	yfwfZSietUD6EKIYMUdXsaoPBeoqjMGUMO96Fd+wqJ6zcmW/NlUis1Etai7rdxjhm3UFvjdYQeW
	hkrRPKzzM=
X-Received: by 2002:a05:6a00:bb8b:b0:886:281c:98dd with SMTP id d2e1a72fcca58-8c87c09e5edmr27980574b3a.26.1796035544606;
        Mon, 30 Nov 2026 02:45:44 -0800 (PST)
X-Received: by 2002:a05:6a00:bb8b:b0:886:281c:98dd with SMTP id d2e1a72fcca58-8c87c09e5edmr27980562b3a.26.1796035544152;
        Mon, 30 Nov 2026 02:45:44 -0800 (PST)
Received: from hu-bvisredd-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4af1fsm17707924b3a.28.2026.11.30.02.45.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:45:43 -0800 (PST)
From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:15:29 +0530
Subject: [PATCH v3] media: iris: Retain firmware confirmed video_format
 across GOP restarts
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
Message-Id: <20261130-read_video_format_from_firmware-v3-1-338b8067b54d@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAMhTDWsC/yXNQQrCMBBA0auUWRsIqS3oVUTCJJnREdLIpFah9
 O6Nunyb/1eopEIVzt0KSotUKVNDf+gg3nG6kZHUDM660Z7sYJQw+UUSFc9FM86etWTPovmNSoZ
 iCL1zOHI6Qqs8lVg+v8Pl+nd9hQfF+ZuFbdsBrgsR84MAAAA=
X-Change-ID: 20260905-read_video_format_from_firmware-ecbb322a6fd4
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org, Gourav Kumar <gourav.kumar@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796035540; l=4697;
 i=busanna.reddy@oss.qualcomm.com; s=20260216; h=from:subject:message-id;
 bh=vpCFXqXXLWw5w4kKqPDi9gk6ThCV2yrFkxO4mEYs1P4=;
 b=Zgqsz9Sgiwggn6rO8Mq4vcTV0P19gJUUnjMrcuzYTlswFXT2ov+r2lXyXwec2ANAt3Fr8aCg6
 u7OKkfVOB8lDd2aCZJDQAmk52ZR3HkME0QXJ5jEA6pJB2wZMEJ43YCX
X-Developer-Key: i=busanna.reddy@oss.qualcomm.com; a=ed25519;
 pk=9vmy9HahBKVAa+GBFj1yHVbz0ey/ucIs1hrlfx+qtok=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX1r4u1hjH2wQP
 HtWjDptWgMV08rD02FTrWPFugnonDSKsxv5+pdfwr/nTmF4nkBGYmq9VocawcBYDwPoVrOCTBnD
 OZtiO38/F5jUcImoOfTlXBLOW2j76L2ifdU1NjqcUcyAxhPldwdpIwFCx0c+peQEX6Kxqpzf5JZ
 R1wLkxjzNIry7Z3latVNvVH5s46Wy8ri8TAwMuveNTdg6hTBc2dze9hKx6graaEiO5o9N+qygBs
 Z3X/J/ULiJk2nZUwep58jHCjMGfLX1H82EhZZH1jVM/5XXk/mzmTe4mt1mVf0oxWSBvKruzhLjM
 sRdHzsOdwDmrVPgnEh5jcVCulBC4hQPat3D68AQyxR3PA7zrqOIMxKuARNJN13PDaV0RJl2LEJt
 8s4f+gBwqxCXh3AAZG2OyKK85miGB1f5qv2irrw41z9Wy5Q755Rb7ttXnCXNB8CfxFWiQghvFX8
 KP6n2ikkm9xZ3mSnYRA==
X-Proofpoint-ORIG-GUID: uyT6barZ5lteiqjBUa_eQIS6o1nD6fwQ
X-Proofpoint-GUID: uyT6barZ5lteiqjBUa_eQIS6o1nD6fwQ
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d53da cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=UrH_bzIhgnSsKCIZztAA:9
 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX+ERO2fy5U+s3
 KbJ3fLWLnufBPY3UlYWwNkn2CubDbjwfqumOtQb+1qLlxFhCy9oEsGzDl+EycSgkNq8uBR9WGzY
 ocWne1sO/oWrf43YszTmGwY3shKXjdA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300042

During speed-based rewind, the client restarts the decoder queues once per
group of pictures (GOP). This is because playing a GOP-based stream in
reverse requires decoding each group forward first and then showing its
frames in reverse order. Each restart makes the driver resend the colour
info property on the bitstream port, which firmware always treats as a
sign that the stream's properties may have changed. The driver never
stored the video_format value that firmware had last confirmed, so it
resent colour info with a fixed unspecified value instead of the real one,
and the value firmware received kept differing from what it already had.

On every restart during rewind, this looked to firmware like a real change
on the bitstream port, so firmware sent a settings-change notification,
and the driver treated it as a dynamic resolution change and paused the
port. The client then removed its buffers and built new ones for a
resolution that had not actually changed, stalling playback once per GOP.

Store and send back the same video_format value firmware already confirmed
so both sides stay in agreement across every restart, avoiding the false
settings-change notification.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Cc: stable@vger.kernel.org
Tested-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
---
Changes in v3:
- Added fixes in commit description (Bryan)
- Link to v2: https://patch.msgid.link/20260905-read_video_format_from_firmware-v2-1-21a606cdd288@oss.qualcomm.com

Changes in v2:
- Updated the commit description (Konrad)
- Link to v1: https://patch.msgid.link/20260901-read_video_format_from_firmware-v1-1-499edea4d200@oss.qualcomm.com
---
 drivers/media/platform/qcom/iris/iris_hfi_common.h        | 1 +
 drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c  | 3 ++-
 drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c | 2 ++
 3 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_common.h b/drivers/media/platform/qcom/iris/iris_hfi_common.h
index 16099f9a25b65..9bc5221bd0a97 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_common.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_common.h
@@ -142,6 +142,7 @@ struct hfi_subscription_params {
 	u32	fw_min_count;
 	u32	pic_order_cnt;
 	u32	color_info;
+	u32	video_format;
 	u32	profile;
 	u32	level;
 	u32	tier;
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
index 388a36ff2b07b..a43a9d7687ad7 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
@@ -358,7 +358,7 @@ static int iris_hfi_gen2_set_colorspace(struct iris_inst *inst, u32 plane)
 	struct v4l2_pix_format_mplane *pixmp = &inst->fmt_src->fmt.pix_mp;
 	u32 video_signal_type_present_flag = 0, color_info;
 	u32 matrix_coeff = HFI_MATRIX_COEFF_RESERVED;
-	u32 video_format = UNSPECIFIED_COLOR_FORMAT;
+	u32 video_format = inst_hfi_gen2->src_subcr_params.video_format;
 	u32 full_range = V4L2_QUANTIZATION_DEFAULT;
 	u32 transfer_char = HFI_TRANSFER_RESERVED;
 	u32 port = iris_hfi_gen2_get_port(inst, plane);
@@ -806,6 +806,7 @@ static int iris_hfi_gen2_session_open(struct iris_inst *inst)
 
 	inst_hfi_gen2->ipsc_properties_set = false;
 	inst_hfi_gen2->opsc_properties_set = false;
+	inst_hfi_gen2->src_subcr_params.video_format = UNSPECIFIED_COLOR_FORMAT;
 
 	inst_hfi_gen2->packet = kzalloc(4096, GFP_KERNEL);
 	if (!inst_hfi_gen2->packet)
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index f0782c4b1e6e8..0c4ee6361e403 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -581,6 +581,8 @@ static void iris_hfi_gen2_read_input_subcr_params(struct iris_inst *inst)
 	full_range = (subsc_params.color_info & 0x2000000) >> 25;
 	video_signal_type_present_flag =
 		(subsc_params.color_info & 0x20000000) >> 29;
+	inst_hfi_gen2->src_subcr_params.video_format =
+		(subsc_params.color_info & 0x1C000000) >> 26;
 
 	pixmp_op->colorspace = V4L2_COLORSPACE_DEFAULT;
 	pixmp_op->xfer_func = V4L2_XFER_FUNC_DEFAULT;

---
base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
change-id: 20260905-read_video_format_from_firmware-ecbb322a6fd4

Best regards,
--  
Vishnu Reddy <busanna.reddy@oss.qualcomm.com>

