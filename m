Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343414;
	b=XZ7TAOBj1bg3eaphJqYNcF39RYMDVmJMSub27RO8vwkh8B8NIO6b7SRT0NBnzZwLxIW5
	 +LK/VGJRE6zr2+TmmZPlBFTPwvDBYspR0RGVHtJKMCaXpIBt3PNXQ6yhnSwpPCF5Wfkt3
	 +Fa4wOZSh/AHWafp5rzk+QxAR3AI9HjlccoN5cxaVpkzW86Du8H5tFxqEFaIEboL6dfhp
	 b2K1YzIdIZRWklGgmiKkSNtpclvXgQ3FnvQVa+FeegF35GL0mCCLEwkU/Fl7QqkCH41Dy
	 dP5tAxXBKvijyzBzqqSKZuJg8U9BrKyRwqEq6c587NqnMNsh1N5Rvi0zeahMVQDY2HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343414;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=T9d5EOYou3Q0sWJcU0m/mKRVTwWYHWxUJ5bPBSJbe00=;
	b=4Y6fWAQJcM1Dao/p6lvVL+rFDH2hCbydJtpAe3uuNnT8zJjivLxVrxxVPQzrLS03DshE
	 hjjGu7C5k2QccqBM4e1Gmr6GMfJcWsbzoPAGgJRBDYv7434o+xGbqXAvfWLjuZXBb5Cdk
	 M/WZV/n3KSpyqXBNYaLFOhzaG03Y/MZgRgHmNw3R/9TJg8OJGa1aKzfedIH9DUzwyeuRW
	 EGobl73l19T9WNfIvWC4+XhueYc0vko1GRkKe/gSMh45vf3yN1BIWZoW7gK6TgQqO8dyT
	 fkRfKo71b8QtbpYDQgW18xKs+t0ixnrBQl7glFfHIut0pMbeh3VblRgylzhV1PkUL0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="gyBrPL/i";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hj2OHlm9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2959606A332
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 00:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2959606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gyBrPL/i;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hj2OHlm9
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3L6LpC605784
	for <stable@vger.kernel.org>; Fri, 4 Dec 2026 00:16:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T9d5EOYou3Q0sWJcU0m/mKRVTwWYHWxUJ5bPBSJbe00=; b=gyBrPL/iDEQjd4eG
	J8ywhP9pjLMlfXf2bwgbMMKgWx2gjGsxa54o7MC61wvOAiMji5h2clFOYacugtMj
	J12lzkZaRnLs04HYqQBDLoU679I9Val86RMIW3jJp54NMsrea/GguPDULeOjC5QL
	BeSoKFgWbeON93XtpZ1n3tRDQFmYLNs4fKUJMu+4UZUsW7YFMIAEun6HUcz7VV/a
	nlsyNoGsDXzEGfL2ZHKFo39TfbbyUPVyNQMPJxmmwmyK4LtXWhEh7BVR+ajRqjfi
	GeggkNoNR9GMbx1WgN8m0lleqNW6Xojc1Vtr09acHjtbtfWo4FPfMdo580SieTet
	b7KktQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg20gqwk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 04 Dec 2026 00:16:52 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3847a8f4e77so71536eec.1
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 16:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796343412; x=1796948212; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T9d5EOYou3Q0sWJcU0m/mKRVTwWYHWxUJ5bPBSJbe00=;
        b=Hj2OHlm9lTEhKSbXX1Gg3PzYIryb4U6lbEE7ImYqBacDg8qHyI1uGuHFtFpJLj12BP
         bADr/U/IOrxz7mGj2wgMaNDc7B0RVac5BWsJblVMHtIegcU/Nl5yhGIs8/1hV8mLrf/1
         b+7HTD73mQ7QZYYEGrsGl7H8VaXKnEc2+y7YeokTOLZkbuA/mQZ/ja9URtOM7j9ZitOU
         dymv3oM+cMAGckU8n4I6RwXOg31pA/VUOB1F3nsD58KMe4nci9SNkgQNkcwbkRdkYXHH
         Fy0s0nP8J8oI6WOazGRRLKruKtiU64S+w+5RbXMgtydanwuseKpQb3mKeQzjZhsHrUdu
         w1jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796343412; x=1796948212;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T9d5EOYou3Q0sWJcU0m/mKRVTwWYHWxUJ5bPBSJbe00=;
        b=tp2mfc2EuSv6ygCN6wYibFTICfVCn7PN+Fg4/5+5/1wPESSOpDFuymcWf+IcWVvgaq
         a7LO52JFF3E6TDVEav+PJ8R1a1UcF/a3daYPaAZay8z4HoA9S5Rkwum7fNnU6iBXiraR
         j+/IYzhIt9hhWVUI4s8xyegIs3oPS0xavE9bSDUjeFqZiy32nwpbZqRcq2vde6aF86AS
         tVR0SLBrTMOThuSWzgpYKrEsSP/QPr0wN0DKtbVXCFiAKzlhM3b+s7phwPPpfFvt01xe
         doG0EB5O9RssQeYkmxZlZcdRuC/rEnaHgv3JhgDWrQHhvZyPS/p8YGTmEdjOuh76K5xM
         InHw==
X-Forwarded-Encrypted: i=1; AL+hErH9CRJ+AlpNG7VHDzUNVN8PrRtK3Vcdnw+LvpqnwPvvx8OE4vZ1sLxmvS6+qz6zVxe+rtD0N7c=@vger.kernel.org
X-Gm-Message-State: APuU4Z8GozmabYGehWyOiq+lFjHlGBwHpyu9rSsza3277ccl/qhpWu+I
	bI2vRW+yP4hKxm1E29U2RUMSAeAh/n/2YgqknNOH7TiRaNL1+He0/Wxg/gFDg9HHY+rkSTmOIyE
	dnBz9pWOJ2MG9fV9KJT20n5jkKj9X6bzDQxaOpWdGDMfH8SpKUiBNZF+2+Fw=
X-Gm-Gg: AZFdTZdYjsiFMy+9KLOOiaB5Op84KxGOWeYzFmvMaPMYMZH6kFoLA9ooIKUMID45W8Y
	r2uQnuEvDoRVARam3DNnXoA4ijjcAaovmR/ncJSRHYNHg8cmVh26CseLtKjRzRXY55LKMmkCFLx
	cct5ufOF/DQG2ccF+dXy7QycQcpOkB9ZT+2oJz4fU86VY2QHWaVUlTh01wgpeRQ3vrLwRwLQV4D
	tn9pJyHXfrPZt6Df90NZZi60EN/YSytFQmtIoysZEvZyzajCUysCTEHBE9GTb4EDDkagjCijT0L
	CfkjWPE+CZgfTL2pTlvnEpBrJB43ST01MzZRjftIk/V99Vga7Mz0Yxvl1SijzxwQvEqETwFHoEB
	VZX9kt7uzKhrJEPPDo1fJHSy/Z72CLr1dhixMooyYsBAOa+HgZQTtD2rtDxbkevKocex+R85jAq
	f4xYgtXZGnaD6sMEc6TKcvgOBLNZBoxPuiWg==
X-Received: by 2002:a05:7022:b19c:10b0:1b5:d170:5b5a with SMTP id a92af1059eb24-1b5d70b8b70mr679336c88.2.1796343411691;
        Thu, 03 Dec 2026 16:16:51 -0800 (PST)
X-Received: by 2002:a05:7022:b19c:10b0:1b5:d170:5b5a with SMTP id a92af1059eb24-1b5d70b8b70mr679302c88.2.1796343410817;
        Thu, 03 Dec 2026 16:16:50 -0800 (PST)
Received: from [10.110.118.8] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d643dbd2sm1818487c88.6.2026.12.03.16.16.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 16:16:50 -0800 (PST)
Message-ID: <96b13037-296c-4408-a6ab-4070c51351ea@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 16:16:48 -0800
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
Subject: Re: [PATCH v3 2/3] media: iris: Skip redundant HFI_PROP_TIER updates
To: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>, stable@vger.kernel.org
References: <20261125-fix_dec_seek-v3-0-66c9889def2a@oss.qualcomm.com>
 <20261125-fix_dec_seek-v3-2-66c9889def2a@oss.qualcomm.com>
Content-Language: en-US
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
In-Reply-To: <20261125-fix_dec_seek-v3-2-66c9889def2a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=KfpHIgYD c=1 sm=1 tr=0 ts=6b120674 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=TdMb-4CGHAFORaJU8_IA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: W1oKbIqbJ6BwclR5ZelO9kctU2w_zKUw
X-Proofpoint-GUID: W1oKbIqbJ6BwclR5ZelO9kctU2w_zKUw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAwMCBTYWx0ZWRfX0Rx43NqeMWYT
 KHEnnxDJTyeKqeiPNbWSZj8PHbILPiPYgdclJ2UfX6L+WXBfHnS6KV/q26/uTYZUfXv/bfSGhSO
 7Ju0v1W05KGX3rhFuOcRro0yQQwIEFc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAwMCBTYWx0ZWRfX08fQB2eOgDlg
 ir0jOf4FFOxT8c6Sk6NfbBY5p6u2WwCKlMV6hvb7tQYpq00cSUsFLsX0JqsMknhc0/E+hqfMg5G
 GOmYFWuYp2weVMZD0bMlSsrAYvZSbrDsZoAiBpi8vfmALxw8JYUjile8XrYH51OrjYD+Cw/9Q6y
 dSbORWzwjUZxzqS4yyYZlt9gQZdx4tfcWo0ka/NFtAJ/2gBi3Xmys6eHxYQYx/qfRzQMezjs9Nn
 ENltSdI0O12VfrjzadxWKPeR+9Vnw+hvyYgLyeolF2ZBunHvYpSJsucg7OpyEwSAuBrjlgqTkuw
 UDWKAtdylGVyB2MgqqpNebV4YthLxvfqlxr+2iT91TMw1eBJVgaRkHPomMXuz7QarEoiMNuyU8T
 C4wZVNqHqxZuDOmKZTSoRfi6iQSoEcYPHQC8h2N97TumzGfomG+xaNTma5IPMPPaY6uVHB2Zs0a
 xh3An7Zlssd+WNE2Z4Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 bulkscore=0 suspectscore=0 adultscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612040000


On 11/24/2026 9:40 PM, Vishnu Reddy wrote:
> HFI_PROP_TIER is applicable only to HEVC decoding. For HEVC, the driver
> programs it more than once while setting up the session, and the value
> that ends up in the firmware is wrong.
>
> First, iris_hfi_gen2_set_tier(), called from session_set_config_params(),
> sends the tier selected through V4L2_CID_MPEG_VIDEO_HEVC_TIER on
> HFI_PORT_BITSTREAM. After that, iris_set_properties() walks fw_caps[] in
> cap id order. TIER_AV1 comes before TIER there, and both caps map to
> HFI_PROP_TIER and define a .set callback. TIER_AV1.set sends its default
> value of 0 on HFI_PORT_BITSTREAM and overwrites the tier sent earlier.
> TIER.set then sends the tier on HFI_PORT_RAW, which does not restore the
> value on HFI_PORT_BITSTREAM. The firmware is left with tier 0 on the
> bitstream port instead of the selected tier.
>
> AV1 does not use the tier property. Drop the TIER_AV1 cap and its enum,
> and make iris_hfi_gen2_set_tier() read the value from the TIER cap. Also
> drop HFI_PROP_TIER from the AV1 input config params.
>
> Fixes: 2af481a459a4 ("media: iris: Define AV1-specific platform capabilities and properties")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> ---
>   drivers/media/platform/qcom/iris/iris_hfi_gen2.c         | 11 -----------
>   drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c |  3 +--
>   drivers/media/platform/qcom/iris/iris_platform_common.h  |  1 -
>   3 files changed, 1 insertion(+), 14 deletions(-)
>
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
> index 79bbd06ef8d2..3990e6562617 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
> @@ -999,16 +999,6 @@ static const struct platform_inst_fw_cap inst_fw_cap_sm8550_dec[] = {
>   		.flags = CAP_FLAG_OUTPUT_PORT | CAP_FLAG_MENU,
>   		.set = iris_set_u32_enum,
>   	},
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
>   	{
>   		.cap_id = DRAP,
>   		.min = 0,
> @@ -1856,7 +1846,6 @@ static const u32 sm8550_vdec_input_config_param_av1[] = {
>   	HFI_PROP_BUFFER_FW_MIN_OUTPUT_COUNT,
>   	HFI_PROP_PROFILE,
>   	HFI_PROP_LEVEL,
> -	HFI_PROP_TIER,
>   	HFI_PROP_AV1_FILM_GRAIN_PRESENT,
>   	HFI_PROP_AV1_SUPER_BLOCK_ENABLED,
>   	HFI_PROP_SIGNAL_COLOR_INFO,
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
> index fac61ece177e..9464543836c0 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
> @@ -603,8 +603,7 @@ static int iris_hfi_gen2_set_tier(struct iris_inst *inst, u32 plane)
>   {
>   	u32 port = iris_hfi_gen2_get_port(inst, V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE);
>   	struct iris_inst_hfi_gen2 *inst_hfi_gen2 = to_iris_inst_hfi_gen2(inst);
> -	u32 tier_cap = (inst->codec == V4L2_PIX_FMT_AV1) ? TIER_AV1 : TIER;
> -	u32 tier = inst->fw_caps[tier_cap].value;
> +	u32 tier = inst->fw_caps[TIER].value;
>   
>   	inst_hfi_gen2->src_subcr_params.tier = tier;
>   
> diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
> index cddab9a9c375..973a6f91a49b 100644
> --- a/drivers/media/platform/qcom/iris/iris_platform_common.h
> +++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
> @@ -135,7 +135,6 @@ enum platform_inst_fw_cap_type {
>   	LEVEL_VP9,
>   	PROFILE_AV1,
>   	LEVEL_AV1,
> -	TIER_AV1,
>   	DRAP,
>   	FILM_GRAIN,
>   	SUPER_BLOCK,

Reviewed-by: Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>

