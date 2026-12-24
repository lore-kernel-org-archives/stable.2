Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099970;
	b=KCGNes0fK4tN8Llhlaq/Gtwkf/sRTuac+BeKabTePlQi9YtgoXI7+fYNlidKWc5D/0Pw
	 ghiP8U8PjX0LsMSJq4YRp8IV3WAZ43a+P3xShOMasV3EwwfyJ49tQYwgaCxc95KZSLNx5
	 +TofLkVBVYEXaU7d8jRRPYr02nYUFMAcaEmPWVYaV4Lfe5rPU5/JbU1SnIN3CS96MFCqm
	 fEXuUdcccC7v9xrbx23tgJTcIk7V7Sj7GJn9JJ6VPIErmCFZBu1RER0sUL5GF8GdFowH3
	 VnY7QxDGUvvolEcTVI8Kh2YsfX19Ut2DACdca5myYayXFagSy77eM5pYLBx9RhIhqrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099970;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=i9DiErJn1RyeHwoufkMQ/nTIApgGbZ9QkEf4KrFPgGA=;
	b=tWU/2JheUqGvZ30aU6z1TGsbVn/9gu5rEUD24XAszYBNSSJGAGsnMyQM/P3y/sJXWfxq
	 kETq2bDcENHantMgGXNOFdU1UlUdx6ZEMXoZpLDW/5DlTmhautTTCwuufF+8AqOnM0bE8
	 tUWPR5I/11VdAFIKxYHHWokQg1TnKUVgV4cebHr4xj3+sbm0fglmaoqEaQOXaPbhNWH0R
	 pNHZ4W791uHF8DZ7matfG1frqc/0IkDmJFqwHBjVuccvQr98Vgx9GUEmjIXesMakSMerm
	 BkVzWpf1iZrVpxo0p2Fbrk31cmoYlRq+kI+tMoyEqrAYwUeLyHkOBc70Xgj71jTpvtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c2GA7ffY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JN7XVGu2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A5A606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 08:12:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1A5A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c2GA7ffY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JN7XVGu2
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SjZM3860364
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 08:12:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	i9DiErJn1RyeHwoufkMQ/nTIApgGbZ9QkEf4KrFPgGA=; b=c2GA7ffYPL1DWR2O
	5NSfdWRc4TPQ8I7kPB1mY/CdKV2GNagvf7NogC6y9Nywg8d0LmoVvRAq+ijkDK/M
	ajxMPA0mO7qxW77ooyLCibZTKTsOLXmhOOJf9vg1t0tCxNQIngod0PihR9AtOthK
	QCt5jx+sQXJEK8ccW+ZOPuZSqXN8D3HknUTDKd8Lm0yIJVs6SaZlItdg07kluU+o
	AKvQoxj67eTAXhM/mm2mTMuMcRIaxBgGL3zJrl+OBb0QnYyAlsCAVqJXhUus3W8h
	k3MGV5YbO6KMxfyBx4opDoBR0qopLmwVOKxVXgGtUpLLx/QLqLj3VoxNE1Fkryld
	aJVz2g==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmb2hw9r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 08:12:48 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f79fd09dcdso12250615ad.2
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 00:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798099968; x=1798704768; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i9DiErJn1RyeHwoufkMQ/nTIApgGbZ9QkEf4KrFPgGA=;
        b=JN7XVGu2anzC2/3HX6NqpEwHMgKISteQWvHeW0JQ/kfe1DkXFoijLQRCLrQdTqYk2I
         XqfLBNGFAmt8LB+P/0FQKH1m53rwQcn4eijLP1BibdzWpPDqg2lTHqLh1GrbrBYkM+6z
         kRypl25CBwE6Nf7Ua7kxN4rHbou1eoucOo8NtRxQZlMLISgrhPRl9Qea4osUdI5kwOiO
         G5Ax9dIPhfra1o5AQpiLSkG++1fTJYBYxW9QanueLlDw1HJr0s2aN6P2EfYPdFYRTyVd
         D9886VT01MRLo/hJZF1Yus381exsBafb+zCl7aJBy72dTuHrWobTXdA/cI1/F/d2ANsB
         jw0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798099968; x=1798704768;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i9DiErJn1RyeHwoufkMQ/nTIApgGbZ9QkEf4KrFPgGA=;
        b=LRykJQ4qI/0kEIflnGwAeMGfF9Hhmo8Pz9pDzCwmi+HMnSlvcHtiVt1sJEft1zHMuh
         vU5Mo1nX0rat40TO0ll1GxcHwxYhFndi2EWQDyGkE72DyvQCBGY1kiNdoCnHQRt2AbIG
         GJtp7ozLUQt923pUFEMzi5KFTgd8SQ0U+9KUZ3cWsyBeSqzt9zOfS7xKyBCmkV+yaE8A
         hFIOsxkOXZwTTeuVoakG6gViHtRFjEA9vCjk5vj3pQ8dMkLXpsZSyvhdx0VtIboxLWGM
         70oSRCScUTqUPqOlNIjVEzCCoFl1Jvwjf/te0so7XTcEQIrKXp+YJKg2v0cuIT5qIrMX
         7MuQ==
X-Forwarded-Encrypted: i=1; AL+hErFNL5ko1++Gv2JyPGNpWQSt8IybcSwntXLI9E145XEVMDnrSgzUXUEgILCtEuZdvHbXZrBqtbA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8YiITNxJLDuicE0eE2PVWWPGndzffhzFgkUZtGhAOp1ZN0cxr
	iVD2ib+DW4EXFx98mBYEhyv8332UvgSO4V3qJebXu7/5SGTcJ7GInqLdY4gvvEnm8aIHdRxLQHq
	X10TDcUQff366Jpc61HCHGMNwadxZB/dzCImqeGPV9fWmus/qsWiFonCYQP4=
X-Gm-Gg: AZFdTZc5T2Khc/WQ+Gk1dkWgzKbpodDnroSjYMXZAdsgDBS4aDZCkpuoU4V/q0cUyWu
	WneKo5hU5hqMxwaf7WoN+QfM4PnHrLt2x/Y2XAFIJFOMciO+zadv+zwsU9eAIr34iNXJq3iP03+
	Eo8gv93VQP6k+2VR9OSBSBN23BT3CQJVSQkesYyLA1uZXUypsAJSJPVZyjOqHlGPea+IX054Nu/
	x6tf1pRQSzDDxpMXNpzntCx86JR+uyrp4LfSTQrLt1WlQSprMT3tHrljyErIyY31YCShXZjsmJ/
	uiW2lb0tj7Um2TMm38tWcPplBUnlFLFyHgb9F14z5G0lt4xTa4+d6BxeZsC2aMdt9ZVkYwDrLq1
	YyhpT6NMJuaTQsTgqsrh3ZsPY++4X+kciKaFmXUenVO+Z88up2FCpwJDiTwXSZDLqSgpiiCt2ac
	+3tIE1oJSqQP5c
X-Received: by 2002:a17:903:948:b0:2f7:6f9b:7522 with SMTP id d9443c01a7336-2f772300486mr65711905ad.52.1798099967754;
        Thu, 24 Dec 2026 00:12:47 -0800 (PST)
X-Received: by 2002:a17:903:948:b0:2f7:6f9b:7522 with SMTP id d9443c01a7336-2f772300486mr65711645ad.52.1798099967264;
        Thu, 24 Dec 2026 00:12:47 -0800 (PST)
Received: from [192.168.0.6] ([183.82.187.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212744sm110868885ad.22.2026.12.24.00.12.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 00:12:46 -0800 (PST)
Message-ID: <053bf508-9791-4e22-a5d4-2a556cb29866@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 13:42:40 +0530
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/3] media: iris: Skip redundant HFI_PROP_TIER updates
To: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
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
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>, stable@vger.kernel.org,
        Shigeaki Asai <asai.6265@gmail.com>
References: <20261218-fix_dec_seek-v4-0-e05542fc5440@oss.qualcomm.com>
 <20261218-fix_dec_seek-v4-2-e05542fc5440@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261218-fix_dec_seek-v4-2-e05542fc5440@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzMiBTYWx0ZWRfXxWA8xLdBq99l
 4uhh5mbFqBeo+vXB6VH4cehZTx0txk7o2Jr1+rfp4LtyaQFUa3c5VE1/tXJCMxPssXWp/i/tfzq
 ar0fwtM5PfiUsabVW6fnr74dU554YNkSJHS7nMDvGuuE9MY/Wkf/uvVN5u3n+Yn88rsBCB/Y5oW
 lx1JMQzA2fywhD1p5ytly4i5nbsp0Ej9ds+mgFhuAJ028K4nwNYViHcL2fY1D4sWdHUpEPdMOZQ
 IX3UzARi/ZUDhFf1EjLf9E5wTK6lM08aEyo2eONiJ8LcmmFwoKngYBUoKSOJtfbPswuP9CBKr6B
 rY5vrELYz1tX7Cj25PWSEDzdcke9QGLTcI8j5STz4qTnzW+8sH8enCUvrPJyGIgex4x8CgI4ufk
 IKwOFMGKSektmcjXLHyi5DqQIUhEVlSMDbkoi6M5FA229oX3hHNDaTUDaZmIHT0BQSl85kSwKFj
 HrnesrIr13/ynXcDWaQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzMiBTYWx0ZWRfX8GjYJq37Melv
 6KK5LSqB3N4P1IPOX+UqUSJfiz/Pg/tKzz7Eu5c5nLJNXS/SxSvIa+B0EOJ0Wx6rAowxKVW9am3
 5cfIRAEzKUb6sw6WaPBIlREC52LU5Pg=
X-Proofpoint-GUID: mM-_dvMpM-AzJVQYhkq8W92sgwTzjgrU
X-Authority-Analysis: v=2.4 cv=P5ivFSAu c=1 sm=1 tr=0 ts=6b2cd400 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Kw8OHdQ2vmpEK0yXMDyT3g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8
 a=TdMb-4CGHAFORaJU8_IA:9 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: mM-_dvMpM-AzJVQYhkq8W92sgwTzjgrU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240032

On 12/18/2026 3:27 PM, Vishnu Reddy wrote:
> V4L2_CID_MPEG_VIDEO_HEVC_TIER is stored in fw_caps[TIER].value. The
> TIER cap has hfi_id HFI_PROP_TIER, so the tier reaches the firmware as
> HFI_PROP_TIER. The TIER_AV1 cap also has hfi_id HFI_PROP_TIER.
> 
> For HEVC decode, HFI_PROP_TIER is sent three times during session
> setup:
> 
> - iris_hfi_gen2_set_tier() sends fw_caps[TIER].value on
>   HFI_PORT_BITSTREAM.
> - iris_set_properties() then calls .set of every cap in cap id order.
>   TIER_AV1 comes before TIER, so TIER_AV1.set sends its default of 0
>   on HFI_PORT_BITSTREAM, which overwrites the value set by
>   iris_hfi_gen2_set_tier().
> - TIER.set then sends fw_caps[TIER].value on HFI_PORT_RAW.
> 
> The firmware is left with tier 0 on HFI_PORT_BITSTREAM.
> 
> AV1 has no tier. Drop the TIER_AV1 cap, read the tier from TIER in
> iris_hfi_gen2_set_tier(), and remove HFI_PROP_TIER from the AV1 input
> config params.
> 
> Fixes: 2af481a459a4 ("media: iris: Define AV1-specific platform capabilities and properties")
> Cc: stable@vger.kernel.org
> Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> Reviewed-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
> Tested-by: Shigeaki Asai <asai.6265@gmail.com>
> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_hfi_gen2.c         | 11 -----------
>  drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c |  3 +--
>  drivers/media/platform/qcom/iris/iris_platform_common.h  |  1 -
>  3 files changed, 1 insertion(+), 14 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
> index 79bbd06ef8d2..3990e6562617 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
> @@ -999,16 +999,6 @@ static const struct platform_inst_fw_cap inst_fw_cap_sm8550_dec[] = {
>  		.flags = CAP_FLAG_OUTPUT_PORT | CAP_FLAG_MENU,
>  		.set = iris_set_u32_enum,
>  	},
> -	{
> -		.cap_id = TIER_AV1,
> -		.min = 0,
> -		.max = 1,
> -		.step_or_mask = 1,
> -		.value = 0,
> -		.hfi_id = HFI_PROP_TIER,
> -		.flags = CAP_FLAG_INPUT_PORT,
> -		.set = iris_set_u32,
> -	},
>  	{
>  		.cap_id = DRAP,
>  		.min = 0,
> @@ -1856,7 +1846,6 @@ static const u32 sm8550_vdec_input_config_param_av1[] = {
>  	HFI_PROP_BUFFER_FW_MIN_OUTPUT_COUNT,
>  	HFI_PROP_PROFILE,
>  	HFI_PROP_LEVEL,
> -	HFI_PROP_TIER,
>  	HFI_PROP_AV1_FILM_GRAIN_PRESENT,
>  	HFI_PROP_AV1_SUPER_BLOCK_ENABLED,
>  	HFI_PROP_SIGNAL_COLOR_INFO,
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
> index 638324f5fc8a..90d198764d75 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
> @@ -603,8 +603,7 @@ static int iris_hfi_gen2_set_tier(struct iris_inst *inst, u32 plane)
>  {
>  	u32 port = iris_hfi_gen2_get_port(inst, V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE);
>  	struct iris_inst_hfi_gen2 *inst_hfi_gen2 = to_iris_inst_hfi_gen2(inst);
> -	u32 tier_cap = (inst->codec == V4L2_PIX_FMT_AV1) ? TIER_AV1 : TIER;
> -	u32 tier = inst->fw_caps[tier_cap].value;
> +	u32 tier = inst->fw_caps[TIER].value;
>  
>  	inst_hfi_gen2->src_subcr_params.tier = tier;
>  
> diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
> index cddab9a9c375..973a6f91a49b 100644
> --- a/drivers/media/platform/qcom/iris/iris_platform_common.h
> +++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
> @@ -135,7 +135,6 @@ enum platform_inst_fw_cap_type {
>  	LEVEL_VP9,
>  	PROFILE_AV1,
>  	LEVEL_AV1,
> -	TIER_AV1,
>  	DRAP,
>  	FILM_GRAIN,
>  	SUPER_BLOCK,
> 

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
