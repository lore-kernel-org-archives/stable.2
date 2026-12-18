Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587889;
	b=Targ/HKiFp5xZbfV5U57tmfujq9fbY7D5f9kAXV9sByg35kbsdkZMvVKWGCrV+GI5jm3
	 PMUrWPqfy/lAypcWyes3S3JdW9fos2PtuzpxABPoqhXi+DDcZ0ZRlstMyuwRHXxXnsy/p
	 rwfCVXK3ZxQb8XtyRHrs4a+sdzjyvqAdvB2JVfTv5xRbaVVcEmYPOTPoU8C+5MwrlP0rk
	 ROjk0r0yEB2C0rF4HvavtStlW9v/hUwH9yTiX828MUREKOyTiMEA9bYUZyjyNexzGzKhs
	 f5rglC3yAxmC0ejhYvxxJd08md34DLIfMivMADo+fs86exkKswUufSOp5hiZHWuYV8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587889;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pGFUl0Fb3zIWyEGatwV15xyTR+6Vmri/W4/hVuMJKDY=;
	b=Bkrrtj7wTL9uFWMJAwFxt5OWIfbKcR7HSwSoj+51cbSMIPDdceAX7+HEpsthrpjzOoTB
	 mvsEdZ4uStUFEJzBj/nMrS6zhbJTGOdyPlSjuQLVSYtwe5pdkm5XqW6UJmPJLKZQP+hSZ
	 TXoSVCp9i4hLV0TXaScUkSs7n/Tb8tl4emUlk5hMvWR/usb073UVlJWIhI393o7hOUujS
	 VCjzwW76zMcXQVlYd4+lHvoKCgK3m+rPzTPbScEhQX+SsqulJWk7T7e2BeIK0OWcohSWr
	 05fbJk7u8IyztHOFQI7mismtynpVfy1Uozs4Umr40ucK8tuKaMfTH9ODFCWORL0kUpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gI4qpjNX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RJSQPHTM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C5F6606A336
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C5F6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gI4qpjNX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RJSQPHTM
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PtOG2852081
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:58:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pGFUl0Fb3zIWyEGatwV15xyTR+6Vmri/W4/hVuMJKDY=; b=gI4qpjNXa81wP8Zt
	RAVN1fbVkCW5lzVlnes3PgPbl79otSpa2JyEeiYkGB11iZAK5igbk19uq0qyLoq8
	rOAlRHopaGNPcV7cOkBiKTxNj9wRAaXcnatJWr4GDq5GxZcVJV4FA56PLXdK52Un
	AHfEgKk9GuzwLhGH6kvErwSoM5DGtiUmxuQ85wi3S/7S1rb6hM1i416za88Zyj8Q
	qJp3kkSLRIFbrPvbvT7eI12c1Lse0Nxwn4x1O2WMMk6Pnqm91ESIIkCR6YjRGpp1
	E/YEtN2nAU7Fp9nDUotTW0cZryJAv/XT8Pe7ldJzBhnOSoeflOlsV37o4i4vwm6x
	x4+fwQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8ufc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:58:08 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so2573008a91.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 01:58:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587887; x=1798192687; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pGFUl0Fb3zIWyEGatwV15xyTR+6Vmri/W4/hVuMJKDY=;
        b=RJSQPHTMd3Go39vPWc/rRBCr9adkTWwbG66N03iJrC/uIfXH8cnvJbzT51nTK3Ury9
         xOEi5q1+VSy8HGvfXnISmr6sQePePgNTIziIFUuK6dCz2am43Pk+dHy5dxIWO7yUuCof
         bh6H2KB59vdG+rXcKMWfRwXBbXl7upDOg1VKWNHB8VFaa7vckT/xyoHrA7xg+YH8YWVK
         di/vv3zpfAx22Ar2EkRg5GxpMZetUCA3HP/8Xhc2u0LObHdT9zIL2usArlcvDXY8X+G5
         0PQW6qb+9uBMeCYsilc3oDRBNqAHDp0+gTrsfaiImtxrsP3ysSeYPzlBcXbNp9piUbQd
         3jKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587887; x=1798192687;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pGFUl0Fb3zIWyEGatwV15xyTR+6Vmri/W4/hVuMJKDY=;
        b=IV2vH94KP0TzsJ361XTeuv9o8VjWHVykrFI21QpDLK2c5WZZAJgS2qzOCR1Fd0cW8Y
         Kygur6c5nWnKm0sO8dCyYbO0kZIeb8cybtvsAlDfYLBOOyYgHXBa39WvZBEkCz0ha48q
         5kizdvSa/QknH6iLW64Oh0k9ghN+0E+0Kc1r/+qAv+XfVKPy749/6ngeW6UoyuautFwa
         t0DQOdi/Cdbal0hp7J9YTVEjkCJZ4UTbZGH1JHA5DcZdRO1iweWL11PpYq/GsuV48RSi
         AZulfLsFJPmDxCNfSpJPWmt+B4Z+lEvhoOKADrY7/QzrDU5DV/UhwnUSeMLkV2vkrZo6
         Y8pg==
X-Forwarded-Encrypted: i=1; AL+hErHnYwTrZc3JiVX+6wcelxdFv0mOVzNIhy4TveGawwRZxcbIpACOqEni/pXYB8ExRXUa20+oiZc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuI2acoZ540zd7zuY5B60ze7SJUgnIinfXyCt8kB0D9hMdErUV
	D2tCnO/SAy5/ush90CpaUlB/aQslzvwVqHZf1gSpoffAahbC3rzPz8JkYTDHg3HzTvYK6ygDHUk
	zoEjoYEAFoRTYaaEMWKhoDd99oKlRP2fG5X4CiG9YMEoBrdSd7Y6uzCtyjgE=
X-Gm-Gg: AZFdTZd2q2/8YXTpWmvDlodWlg+Mqn8ktOwUGnYX8thO8PTkMxy8rX/31vSk+yH7uZ9
	cypKt6JSCryh1Kwzrd+H8pZ3DFG05Z4OJDmOSqmvGHnQv7NM0WpE/RjnnsFz+caSCyH7kQCdL6V
	Cw9tKxTzfbVxz01TrYKBoHFQ8jYDzCfwaDv+XW9KtxkQH9fR7zND4Xg4i+s5uytEQ1zJqwODc3z
	NIVGaVsYo6rtrGJ5J5gPN5JlM1Z23tjC5XP9Jwy44PyNqtChE5kuQCAo3/l0rjS3qfce9Gt8ANz
	jZ348KyAaS8oqoutZBeKXbf//8EkGKWninlANsd1nKj9EjmDOmcv6cIIxI0keHFFyKJKD5fIjap
	eFZ4RMAXw84AV+Ze1BPp3SBer6vI1WxaZ7iMbmAe2C8dpD7S/RrpfTJfzSSY5yLLowf5WRAJf6Y
	1IjIsDsbWIg4KjZMiZ2A==
X-Received: by 2002:a17:90b:3986:b0:3b0:968f:fdef with SMTP id 98e67ed59e1d1-3b97029eb05mr4388122a91.49.1797587887074;
        Fri, 18 Dec 2026 01:58:07 -0800 (PST)
X-Received: by 2002:a17:90b:3986:b0:3b0:968f:fdef with SMTP id 98e67ed59e1d1-3b97029eb05mr4388081a91.49.1797587886554;
        Fri, 18 Dec 2026 01:58:06 -0800 (PST)
Received: from hu-bvisredd-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4ccbsm20569323a91.8.2026.12.18.01.58.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:58:06 -0800 (PST)
From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:27:31 +0530
Subject: [PATCH v4 2/3] media: iris: Skip redundant HFI_PROP_TIER updates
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
Message-Id: <20261218-fix_dec_seek-v4-2-e05542fc5440@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587870; l=3687;
 i=busanna.reddy@oss.qualcomm.com; s=20260216; h=from:subject:message-id;
 bh=fYlPfiydZofWeuIOJGQbtOx9Xp1cLBt1rmfUL+nojqE=;
 b=vhl+2lfxvKv0ipokw8rHqTJU+4nxsnWWOKxXpoe9C5k32d29j8EISZY448yZujY1XsmfbHNIm
 2hKzVZsIzLQDieF1McQtUd1khW18/04XZr/28T0mwtF721BZW0Uz554
X-Developer-Key: i=busanna.reddy@oss.qualcomm.com; a=ed25519;
 pk=9vmy9HahBKVAa+GBFj1yHVbz0ey/ucIs1hrlfx+qtok=
X-Proofpoint-GUID: HibhtailNpvynGPNdyK5LcmSs1gRacdB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX/PDboSaJH0f+
 HtOew1LjUzD3qCr+WvsjJrR9bx0KV4DdZe/0fb6KOhzX0kRFgAaCBbeNZYcNaLeKRWfpfivwiKI
 beBJ5hKoEbnz73a4B7pPs1jQH27p8EQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX7B38rJ4uGZ6z
 S5cDTQUOVhlwMqmF5KSBS9Y2rlRjgIwy731jQSQ42BuhyVLrGBPdvL5K3NxBdEuf2qoQb291tDy
 ew065bqlcyluvsEYedu+Yax3yW/vqpgGk62ZcWkyTg06XikrCbPGgmyqrOAawAOz2q89TWGgN+E
 qeVFDRTphiFB59JOjh2oELrECyhPY5JJxEs7KYC9jQzCFVRB87U4RUUroDmyiPco6VI6j3ni7sp
 aL47n3hG1Q+9zqdgu7DCIzL0KfEQBNzhLkRlxKbICjU3OGfVKyqThxzotno7KlruvRsCOG/vPXu
 V9Dz+BkrZR6UzIFhXDfxewv73/1BQMjKl3p53Jfzvacu0KpR+26u4rCa5G5Uds1lLJbcFKL1Bcr
 1ptLmLrVJAAAty1sDZDhOm/brHmQwNq4iqiBMN8rDu32mz9cHJV3r9XQ87OCc4AYbaqg80ylWZH
 q6TkZYlJWdVJsUK0ELA==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b2503b0 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8
 a=gy7Or5v-rkSGZgkmUG0A:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: HibhtailNpvynGPNdyK5LcmSs1gRacdB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039

V4L2_CID_MPEG_VIDEO_HEVC_TIER is stored in fw_caps[TIER].value. The
TIER cap has hfi_id HFI_PROP_TIER, so the tier reaches the firmware as
HFI_PROP_TIER. The TIER_AV1 cap also has hfi_id HFI_PROP_TIER.

For HEVC decode, HFI_PROP_TIER is sent three times during session
setup:

- iris_hfi_gen2_set_tier() sends fw_caps[TIER].value on
  HFI_PORT_BITSTREAM.
- iris_set_properties() then calls .set of every cap in cap id order.
  TIER_AV1 comes before TIER, so TIER_AV1.set sends its default of 0
  on HFI_PORT_BITSTREAM, which overwrites the value set by
  iris_hfi_gen2_set_tier().
- TIER.set then sends fw_caps[TIER].value on HFI_PORT_RAW.

The firmware is left with tier 0 on HFI_PORT_BITSTREAM.

AV1 has no tier. Drop the TIER_AV1 cap, read the tier from TIER in
iris_hfi_gen2_set_tier(), and remove HFI_PROP_TIER from the AV1 input
config params.

Fixes: 2af481a459a4 ("media: iris: Define AV1-specific platform capabilities and properties")
Cc: stable@vger.kernel.org
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Tested-by: Shigeaki Asai <asai.6265@gmail.com>
Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen2.c         | 11 -----------
 drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c |  3 +--
 drivers/media/platform/qcom/iris/iris_platform_common.h  |  1 -
 3 files changed, 1 insertion(+), 14 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
index 79bbd06ef8d2..3990e6562617 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
@@ -999,16 +999,6 @@ static const struct platform_inst_fw_cap inst_fw_cap_sm8550_dec[] = {
 		.flags = CAP_FLAG_OUTPUT_PORT | CAP_FLAG_MENU,
 		.set = iris_set_u32_enum,
 	},
-	{
-		.cap_id = TIER_AV1,
-		.min = 0,
-		.max = 1,
-		.step_or_mask = 1,
-		.value = 0,
-		.hfi_id = HFI_PROP_TIER,
-		.flags = CAP_FLAG_INPUT_PORT,
-		.set = iris_set_u32,
-	},
 	{
 		.cap_id = DRAP,
 		.min = 0,
@@ -1856,7 +1846,6 @@ static const u32 sm8550_vdec_input_config_param_av1[] = {
 	HFI_PROP_BUFFER_FW_MIN_OUTPUT_COUNT,
 	HFI_PROP_PROFILE,
 	HFI_PROP_LEVEL,
-	HFI_PROP_TIER,
 	HFI_PROP_AV1_FILM_GRAIN_PRESENT,
 	HFI_PROP_AV1_SUPER_BLOCK_ENABLED,
 	HFI_PROP_SIGNAL_COLOR_INFO,
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
index 638324f5fc8a..90d198764d75 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
@@ -603,8 +603,7 @@ static int iris_hfi_gen2_set_tier(struct iris_inst *inst, u32 plane)
 {
 	u32 port = iris_hfi_gen2_get_port(inst, V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE);
 	struct iris_inst_hfi_gen2 *inst_hfi_gen2 = to_iris_inst_hfi_gen2(inst);
-	u32 tier_cap = (inst->codec == V4L2_PIX_FMT_AV1) ? TIER_AV1 : TIER;
-	u32 tier = inst->fw_caps[tier_cap].value;
+	u32 tier = inst->fw_caps[TIER].value;
 
 	inst_hfi_gen2->src_subcr_params.tier = tier;
 
diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
index cddab9a9c375..973a6f91a49b 100644
--- a/drivers/media/platform/qcom/iris/iris_platform_common.h
+++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
@@ -135,7 +135,6 @@ enum platform_inst_fw_cap_type {
 	LEVEL_VP9,
 	PROFILE_AV1,
 	LEVEL_AV1,
-	TIER_AV1,
 	DRAP,
 	FILM_GRAIN,
 	SUPER_BLOCK,

-- 
2.34.1

