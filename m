Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587894;
	b=3XAa5zDxDPKv+TPlpaTALbDeoQ4QDuHeufUN2VA+cp9kl5Q3W7DdRKlbmX1EIm/7osqm
	 WzBzEKpEsEN3Gth0I9irFJ1OSGuQ1TdkP5SJuGQNYkjmwXAJNoINvWPV2DFxNp4GD4hwG
	 /jkljJEkyqQoXRt3SQOOeCl10WQpk+cHhn3G97pGdh5MkGddhbjY6OkRqUQmJGXIWN8Dr
	 iXkzfymiDKwdAo65hOfwqjm87/5wronBifsQX/fPF5vytVlpVE1d82b4KuBZuQI8zfWOf
	 xDoWxSmrj0XpMKh7JPsoBTRu6PgBh7H6vVSFXms6FrYlKCVEI0y1fnsKV35LYumDlIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587894;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LJuEcqKJMz6lK1OMeDgkv7reSmE7oU7meJs0D0AUnHA=;
	b=PYzC/2/JO0eEweUInZmGQXJ4XaI6Bd623ABKpO1dfurTm3OoVhDNOc97QK8AsEY3rk03
	 tMZWlmWWrhfLqj9Leo1zB2y+FENt3fAV3Ou4N2OOVK9y8jItnX1tyQrmdkIb77gdASP8Z
	 SafVz77+tjkOMw7WAK9xN+pezY+ologc5DgQMiwUr9tkk4mark6AS7YxC44P+/obGAfE7
	 BsmTSr5t/PhBklKOsZaFZpeORcoTIHjdEy4iyXZyhRpvaqlFZcgbPyeMi6gWTeWE5aKBT
	 OunYbLSJ5mNDy4mN7CUfZRSkEnY0RlUI1L/hW66I1m+YiHVunQ+Qt85MhiBBpmap7uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="MI8+/4wi";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kq0sSIhX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7852606A32F
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7852606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MI8+/4wi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kq0sSIhX
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Po9w4064034
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:58:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LJuEcqKJMz6lK1OMeDgkv7reSmE7oU7meJs0D0AUnHA=; b=MI8+/4wiQ+Cq2UGO
	Ox+Wjo7SwxQDIYmTytCPdXlr8eB8uQu96GcuCT7BIxeHjlgvTDt/dkz9sxQsnPwh
	TALS3+Ai8pnHYarAn9TU2TCLZp3LbCpUwBDu+ffgQy2yaU+VdZ9/OJQqvzs0gr0C
	n3bC3AKLUi528wYhuR4AVnMVvLeH5+KCp9z+8iFYdfqkTLIjzkQkPajgb31AjWjG
	gmPUgWxuY6a1+63C6PtSnhGlvDXe/9Pw/kn1YqwqS2J/xwzIaf6eo2JsI6K5PFsd
	E5P/RtW4T9y97X9do0G6+wU9i6/Cq6NzZ2d9aufQsv6UxlVlovZUxoDhx1bIE9v4
	UKf90g==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp9bfv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:58:12 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f55507df43so9619705ad.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 01:58:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587892; x=1798192692; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LJuEcqKJMz6lK1OMeDgkv7reSmE7oU7meJs0D0AUnHA=;
        b=Kq0sSIhX1G8+L/X8kUodkRQVYzQZnUNIa3+WudQe80GQVJxD72DxPvRhLgD6686bHq
         D6TATB2dTz/rLA+3mE6F3YddgqcMHWtXRo1RTVrVnNAE7PcypBbN5YFUOT6WJbJZRjs5
         INGXfJx0ZAWM//tyfvAkxoZaKm0Z/b/X7SxcoUSGagiDC7qpvdK1ceSSTLSOMB9paT5a
         35eJSaaR/o8hmJc/4mhc+MYjZIMxfDiPxj4p7kMQ6mcs0d1iLtTMGLTd4cDrDHZkBXwI
         xoEjVHL4xR4AXtPltC0tZlwT9Y7s7j0fRb9DpD01RTDHOgHRczR/XW54r7allM5b+jo7
         cQkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587892; x=1798192692;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LJuEcqKJMz6lK1OMeDgkv7reSmE7oU7meJs0D0AUnHA=;
        b=Dg1vmS3LZh8qQqLj6NlAoXiz4rrkl4TVB+pakV8PdTYExJpYrCGHdzlGRlh15pOq7A
         5KyHqo26qf4Ufx95wqzJ2+DfLunpaqY7g7cM6UDYx3Pc8bzPJk+rA8c37/kyRWlY3+80
         XfJuYTwixrptVfmdQEvfZ5N6tIxB0Qh91V9c9mzMflcPyZnSf6z1m18nHlfwAByq0o/E
         PraKPmQNfCeEMvT+dvJl2KuN+IIxrAS48GpjumD8Tyv1bdMrpqmFdlicDToy8sx20TIk
         a84bGwJPe2dadYMt+MMJ6kKTwyZF0HRcRE7SAyFNDJ50zV7lamRmkBeHQrgB+2LokcFg
         DyAw==
X-Forwarded-Encrypted: i=1; AL+hErGMmGwwgmUOODIZhTdcKEbPthcylzVPYiKf74zYf5oxCY+gVQONfKvto+M6ZoTN9AT/3wSLceI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtjpstomEQ1X1z6wkmtd3XERJ7ALCteIbTzlwwtLQbLsjyv+8U
	jFb8kqvlLYh8mGrlpNfScELpC317B5cdeKBIhrMTZee0Hx1pwukBOjz/d5TNNxBKNzNgaanAUcY
	yjOefprlG87abJFxmBTnFUX9tVg4PDPq3VLf/nbgaDFQNZUNB3FhG14v3XZ4=
X-Gm-Gg: AZFdTZdhr7vl05KUg9VpF1ntPEMPNhHQOyNgeUefb0b3W9EtLl9ZxoIg+hmlfzX+N1b
	BDUZA7iCN8n2tE06GE9K23+atubT9aZsHwrH7be7ZEk8Hy97gSPEpzia/WHtGuQQtIVX2VTcJM2
	D7/LI08x1SrKCEbvbcj5XYyRGdDWVHE7ZC7jIgdWGP1vYRgXTiFJ1UB28wkilbdjYePvBKd26Tt
	pnDF7nDsELlmPbg4f+TN5b+9KPRGDGefvEPJgHYGp/kSsR/Td07BnTaM+JtUStfA0ZQTrLOLPE6
	F6cQBu4bp96IHq4Ic787703x37jdJ3fmi2b/8Ck208MKkepADI9tMk+U2cBjH9SL7oak96OrIud
	+g2ydZ4kf2sTRWvWROiiZVkDS1g878GYbj/UWz3S1E5+IRBmXAjrjLuZ63/dV3Qcb/161ESD1F+
	5X1xzBQNzbVpGlRJJcng==
X-Received: by 2002:a17:90b:180c:b0:3b9:5ed3:f549 with SMTP id 98e67ed59e1d1-3b96fad3d25mr3775296a91.5.1797587892281;
        Fri, 18 Dec 2026 01:58:12 -0800 (PST)
X-Received: by 2002:a17:90b:180c:b0:3b9:5ed3:f549 with SMTP id 98e67ed59e1d1-3b96fad3d25mr3775274a91.5.1797587891771;
        Fri, 18 Dec 2026 01:58:11 -0800 (PST)
Received: from hu-bvisredd-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4ccbsm20569323a91.8.2026.12.18.01.58.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:58:11 -0800 (PST)
From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:27:32 +0530
Subject: [PATCH v4 3/3] media: iris: Use firmware reported count for output
 buffers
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
Message-Id: <20261218-fix_dec_seek-v4-3-e05542fc5440@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587870; l=1594;
 i=busanna.reddy@oss.qualcomm.com; s=20260216; h=from:subject:message-id;
 bh=VJsHY/r3qlt04oAJxoRVZR+Qq82SmRAqQm7MypxH+/E=;
 b=KwhxPtGRV4o0lXQ27phXzxA9j6OlHYm2PprBN7qFsTjFwv2hnN1bK5cL5MpnVIb9cfSeGZNNR
 Dn4FSYK/X7BCFaexpMZqb3eToik4U+Yr8+UPyFrV278/KshTOFyEHKD
X-Developer-Key: i=busanna.reddy@oss.qualcomm.com; a=ed25519;
 pk=9vmy9HahBKVAa+GBFj1yHVbz0ey/ucIs1hrlfx+qtok=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX+C0IWw9ex+HB
 fHeN3CPoYXE6sSdKxC5DDXCmA2rOPMTo8x0zyqVyh1o6mk1LlsCHEnOj7VbD/BVdMM4n2x0C0w6
 +onH1W5Tvr84dPHBS+lPc7r65e/a17Y=
X-Proofpoint-GUID: T-6eG0QpfnMPSvlskYu8eT-6WT5bk2ia
X-Proofpoint-ORIG-GUID: T-6eG0QpfnMPSvlskYu8eT-6WT5bk2ia
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b2503b5 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=ngQ_FiyG7nPeVDEeuhEA:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX8l2zwyFaT0IR
 iufHX4dru20LbGcT3MClD53o3YBpDsI2S32fj8rB+5zUyaVvcc5jJcIGEULeozsTlvtEcTVcUqk
 HOvp035/r39VYpZj6V0JXMZXXO2V9gYcJRTL7lmJeJGYpLuLM01Hlk/CVTf+YkSp8phnFoGaQYG
 pGv0wP79GfeWyJ6CcRPiuMwRvU3xmVaCtjTXVESDN9eu0oOdHZdIMpZ+JQLUvc7TYURXyov+J4C
 uZhYtrHRPOIKmII0K0bigiF5MDoXQdVhb1o9L4uq7ZcQVExxFNgorkIeDu/DtFUbPpO71ZLP9xb
 TSirwI95RuK5qLobDQja5Gwl6ZkWir5/sjDCLsT7wufBcjn1PT+s4/Tga0eznJhu9mpmvlRo2ZN
 N+De/qGGSLJgSS7esXSUxbz7ZPO/ym1c5E4aY6RxI38nMD/2FbvJ0G1ULQJL1i1voORJZDTqy8i
 wmNV+jS4TzW93nPyMQQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039

Once the firmware reports its minimum output buffer count, the driver
caps it at 4 for VP9 and AV1. The firmware reported count can be
greater than 4 after a seek. The driver then reports a lower minimum
output buffer count than the firmware needs, the firmware reports
insufficient output buffers and the seek fails.

Use the firmware reported minimum count without capping it.

Fixes: e1f5d32608ec ("media: iris: Add internal buffer calculation for HEVC and VP9 decoders")
Cc: stable@vger.kernel.org
Tested-by: Shigeaki Asai <asai.6265@gmail.com>
Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_vpu_buffer.c | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
index 574df1b8e62c..9845d18978c4 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
@@ -2374,14 +2374,8 @@ static int output_min_count(struct iris_inst *inst)
 	int output_min_count = 4;
 
 	/* fw_min_count > 0 indicates reconfig event has already arrived */
-	if (inst->fw_min_count) {
-		if (iris_split_mode_enabled(inst) &&
-		    (inst->codec == V4L2_PIX_FMT_VP9 ||
-		     inst->codec == V4L2_PIX_FMT_AV1))
-			return min_t(u32, 4, inst->fw_min_count);
-		else
-			return inst->fw_min_count;
-	}
+	if (inst->fw_min_count)
+		return inst->fw_min_count;
 
 	if (inst->codec == V4L2_PIX_FMT_VP9)
 		output_min_count = 9;

-- 
2.34.1

