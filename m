Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100011;
	b=OqgAAeJ8e5TOIWdT5Dvhqg+bm4m86jNFUWPgT+E8tSKa+vPCZD8C284QiBVkUTWNaJoU
	 QhHVe/atmOJOcE9/qem71MVfchLB8c+Lnu0OxU/QcWq67ct2XPcdqBT3J9iyyP8VguKbQ
	 GXqIU6ir9rM1Mv3sdmI+AMPVvMTgqjvdidRzZRCY9Th085fVHqGNoH0gVSvz9Fd5SNwTd
	 TLUWF4NXl6hFB8347geb59Nc8BiIJUuucNdy3ap5sz22RJAJ9Md4SWJZOh4scRo90TsJ6
	 x8CZ/XsKuf5vBgFex9ELOmfODIntiX9aKfMqELGSAMwaC5ViWtDopWWW9lVrpjrtAuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100011;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=udoicjDKayRJsOUxQcCCwfknkEfZyCDsmYdYGwJeLjg=;
	b=waXmfSFwLWf1PstNJzCR8fjxeKsaaAWR76cSpvOaKf/VUWdoJHwwS2SLSQZrb6cA+KT7
	 315VwYWCyj1hzgMaBw9INQdOfy2Ni13qMGld9Umikj+2mIfv4c4DqFkQ/UKuGpbEM2Mq/
	 dBTLrGFUFYk9MyrUzgQaM8vvC+TDlOPcrP01qwRTlqAkCyDnedIlag1VVmzS2C0yHH/OC
	 nMcsfclbxmbybBKUogmmZ34ZEtqJcGSGQKuq/OlX7wA1634oz7jjP31rq7hT0Wm72jYdR
	 AENwp59yyDokaeYPObF02ctON5dfaE0sBG9Wn9uh2p6hJDYvaBD5qGCShs+/rUw9gqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mYyR0KqF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VdBGOqrC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F3A1606A321
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 08:13:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F3A1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mYyR0KqF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VdBGOqrC
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SVEo742253
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 08:13:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	udoicjDKayRJsOUxQcCCwfknkEfZyCDsmYdYGwJeLjg=; b=mYyR0KqFe1aHcMA0
	NAjivRE8ZwlzW7Y6LNUeCzhVEOjdNyBIcfund1SyNAiqJC9zih+M06DadWz8C70l
	T9ROUa+t8R25Ky/DOE3zvTnu3SxP9tnvzbw1rdWQ+D4yAdLwmwjN9tuOGGaTmitA
	Hn4lWRzI6tjco+yk+ef/ap8tES0pkCjvyaOIFLm/1xgmGQilj8BKrWq3MVl1M3Kq
	4Sg8fQxR9ImQUF87BkoJJlSLDVtpbEzw2FHYgjQBJZ8baC6yCzQ76Sqs+ues6mXF
	G6Cm4eYS/6SeS90sly8R6vGxk6AZCxkCTNQCswAUhYL9niFcV32DleWpvyS0D8Ey
	qCnWFg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfxnjt73-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 08:13:29 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8f24b1c3349so1670422b3a.2
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 00:13:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798100009; x=1798704809; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=udoicjDKayRJsOUxQcCCwfknkEfZyCDsmYdYGwJeLjg=;
        b=VdBGOqrCUt7VfKsHpvV7NU2Sk2vqlfymQ408C3v6kTe+HZA/7bV78WUbx/YwDxpb8C
         X4RIqfaragth4yry3adoGznzHrd1hrWgXAyKYtf7PqdU2alZZOfC8NeU6I2IQGQMuCC3
         utUQIj34haRIyPFbK1KCqDKpM6yuBhqQauNz+FAe+KcBME6hBB7yaPze4LvsnOWZ/9St
         kKUmCAMAZi1F6KXsGs9xEbUy3fnZivddgryEky2tsFMkMAV+j1/fUtzjahQ9buD1TV7e
         R198Fw3dDUmCOu99S97xzlPCNJ0ndfhaJqnWxVb4UUSjYtTA6u6lK0PAqkA3USy5lnN2
         oNCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798100009; x=1798704809;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=udoicjDKayRJsOUxQcCCwfknkEfZyCDsmYdYGwJeLjg=;
        b=0KjNvw3BxBqI0Ew4Yutv3aTWWyoULRBgJv/gOSfiQcpCLyyKtrS7eUUR2thfKV5c7/
         BMN60b23q47QlD9smOzPHr/lxlpOJFJVvOMkedL6nOlAkfGrnAt1bYc+FpgZung5Xa2o
         UOHYaRT9vcapXPr6CKCd+jfo43PekhlvaPYxF8uF7K2QXFYN45IYY0bo5dhvq4J2znQS
         Ty06YQpPxPzCYTtpZPcyi9XD2e+8Vs9jHWM9TLqHEoUEZficlJbs73JVVkn1fTmmoldK
         SmVUhqMH8eq0nvhVSK8lzgzh9NgvsRP51wWVJSecVm2MiPl6h51IjI9xzVBjQ9CDuwio
         Iv4w==
X-Forwarded-Encrypted: i=1; AL+hErHmXTn5KvrZjtp+LySffr6GABH4DULr6BUVGg018U5ZKmxUk35/WcaAHbi46wYFcaYynrndqPg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLM0sli5vkeRrwv7CxdAOXGPWISQoVPSrw1IsjDxaZs6oOa96m
	A8OiEOCKhsVVlyH1rFlc3Ty6vz2RbpFWoetJ3cC14t6+TMaIMcAIsIe4TED31/mitAqu4A3btNp
	1MqaDxGPe54UNC8es1LlOiWGqro//Ve6CeKZHlwCb7/yJ++GzfZAnQUFvHsc=
X-Gm-Gg: AZFdTZdozUSHsrALxFKvGSpbP0guD3HBcaMB+ad6zGfOu/IUFJoLksMZ73cb8wxJ6sK
	I1REgoC7Adi79nRXqk86hxE2y+28p0bHzr0Cb53CBey2VF2aiC9daM2FC7u4qPBjYL0f54MJaUw
	kopudEuaWqAdtlLQPkgHZ3RFSGTeLjNpk6R0D0EBt3WATvyGpf/94/E8OmQs/3bs9kGSmjOxkCy
	UzG0FZKUd1PLeB1KAONtXrbmeEmQoo1o7AqX6ayX91/V6jdLYJ5JUvmJFzxdBHeSHJBibFkPYDH
	+yHyTIZYktiTd/tHxIcWBstKxHaCymqwjDZGvf7BcQUt+NyJtTQeIAX9Xb4LtsXP6OMp29pfzvG
	KqUByq7kUxSqj22HAHRQdMVDAuoSAGxK5wrqota/pBti8PsUK2y4b+nNGVaoAeyC4OMB+5jXQu0
	mUvwigQva2I/Ad
X-Received: by 2002:a17:902:d58b:b0:2f7:653a:5d28 with SMTP id d9443c01a7336-2f7723261fbmr73786505ad.42.1798100009011;
        Thu, 24 Dec 2026 00:13:29 -0800 (PST)
X-Received: by 2002:a17:902:d58b:b0:2f7:653a:5d28 with SMTP id d9443c01a7336-2f7723261fbmr73786235ad.42.1798100008544;
        Thu, 24 Dec 2026 00:13:28 -0800 (PST)
Received: from [192.168.0.6] ([183.82.187.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f72cf31eaesm85477545ad.17.2026.12.24.00.13.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 00:13:28 -0800 (PST)
Message-ID: <8a1a0056-a433-4f69-b305-093805f396f5@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 13:43:21 +0530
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
Subject: Re: [PATCH v4 3/3] media: iris: Use firmware reported count for
 output buffers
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
 <20261218-fix_dec_seek-v4-3-e05542fc5440@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261218-fix_dec_seek-v4-3-e05542fc5440@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: I0Z9UxYGBk6wNbJaRFWyxdK6wObGB0yV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzMiBTYWx0ZWRfX94xnvH1KY+vL
 Joy6QR0CPe0QjzCyROS9moCgeLSVzg0HmVtohSxD2UBFeb7a8Cqe3Kdv+wDNqbnz7yQLUBugs86
 XIaIrpwa/M2/qxOT3DEKUAt/zNL4hlHrBj18D2KofCe6BI4Vlo9CJqaF1kl0/eVtcmm6D7FRMoP
 gFfiEZrKoaqwgpWqoEl/DaLu9w9DfYu5sdvHnnOtLVBI7u9OPbugZaMZYxwX8ohLzqPVlsWpuX/
 j5VCX4m+dU7uJkPakLwTvwkIwQE6JNveGDSoHdo6ztYovhnppglf+MUz47kJHJYPVoX1ntGan1P
 0Whr1rDfILK5t/xIShdQq0+Bxh31HSO1ltlPyExPL3CkXasf6HmaJWiGAxzLIS4jQHNqBXboIoe
 Ko1F48YkVLDejjq8dyYfdRCMubQEuW0FHSDT7Je7Y076KlMNl2fFesxH3eCrvi7B9mwLX66Yg8B
 FFCMJe0RTXy8GIq+Pcw==
X-Proofpoint-ORIG-GUID: I0Z9UxYGBk6wNbJaRFWyxdK6wObGB0yV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzMiBTYWx0ZWRfX9xPEWmjEPrDL
 4lvz1uIr5sEHjiv3V7tCofhriE+xRLqMaPsC7ZcNQn0YZZ7a8C3oE6ZnSBHV9IGFkR0aI2OWnsr
 jVaLHGmzi6QIHzT4b8kRZfD6oq5oOTo=
X-Authority-Analysis: v=2.4 cv=J4U/fwnS c=1 sm=1 tr=0 ts=6b2cd429 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Kw8OHdQ2vmpEK0yXMDyT3g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=9EQrpMpjZpN_LU763MwA:9
 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240032

On 12/18/2026 3:27 PM, Vishnu Reddy wrote:
> Once the firmware reports its minimum output buffer count, the driver
> caps it at 4 for VP9 and AV1. The firmware reported count can be
> greater than 4 after a seek. The driver then reports a lower minimum
> output buffer count than the firmware needs, the firmware reports
> insufficient output buffers and the seek fails.
> 
> Use the firmware reported minimum count without capping it.
> 
> Fixes: e1f5d32608ec ("media: iris: Add internal buffer calculation for HEVC and VP9 decoders")
> Cc: stable@vger.kernel.org
> Tested-by: Shigeaki Asai <asai.6265@gmail.com>
> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_vpu_buffer.c | 10 ++--------
>  1 file changed, 2 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> index 574df1b8e62c..9845d18978c4 100644
> --- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> +++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> @@ -2374,14 +2374,8 @@ static int output_min_count(struct iris_inst *inst)
>  	int output_min_count = 4;
>  
>  	/* fw_min_count > 0 indicates reconfig event has already arrived */
> -	if (inst->fw_min_count) {
> -		if (iris_split_mode_enabled(inst) &&
> -		    (inst->codec == V4L2_PIX_FMT_VP9 ||
> -		     inst->codec == V4L2_PIX_FMT_AV1))
> -			return min_t(u32, 4, inst->fw_min_count);
> -		else
> -			return inst->fw_min_count;
> -	}
> +	if (inst->fw_min_count)
> +		return inst->fw_min_count;
>  
>  	if (inst->codec == V4L2_PIX_FMT_VP9)
>  		output_min_count = 9;
> 

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
