Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797169687;
	b=MQvk34XgSOUrUVrtlvt9yU4Yw3En2h4MU0rwZD9R5z8f16GaGA+S4g7gar/0oICfQDPE
	 +9iy7YqDglHWLZzQ3vAJjJ1DGehtedqbEjY+B5GFdGtNAyvJKv8WZxez8t+cQGKU8MFei
	 JqC43HVbFeTjVQPRaWX494Z36B0mAvvrvSi3yZdMpGj47BCyV/PlldjmQdmWLLorHX4rQ
	 AtoUagXRll+pTOFPLvYUT7EdVy9UBZF4j/b+MAkeS445p8jTnV0AmMiK76BjNzXFuZ5uW
	 c8c1OKJbYmpYMs0F2G7UPjdAPaO5vCEEgEaYS9J7tCmTtly0WeyWP4UMS3TeRhnUIaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797169687;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GaBZXQaeu9e9hide2b2A1V0VtWYI+ek9DrEa2mZt16Q=;
	b=sxKWfkzq3uTKM3ZtWxYnAPztRewVuJ2V2yoVUJiGcns6dTkCVwcFpown5dh4CUxZ7p+8
	 Un7UhuQM9Hv0hUPPdf4bALN+Z0ttaHByiR0NCPK4VWd16PJL4lEjV2059Kk7UCXkSdVNu
	 cHNEjFp+Ta8ZXhP0Fcoy/DCPT8reE/o1wA9/y/BBMX9/V2sBGtqGBXKYzcsdxuiQDS0QE
	 gA0rbMS0TD6zh6JfrsxjvJhgWKDvR3+bHeIl/wKoVXwDUwq38v3SFg/v9/owfStVWi8bG
	 T0+SRkBcmMe4w1Fne47e3Or3L7ZvAHn1IZUk14jmD5osedXAfhs4xdOeFlXUX63PEIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SfLcFaUh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NTD3jdjd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8314606A32F
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 13:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8314606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SfLcFaUh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NTD3jdjd
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BD5jkfC3783052
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 13:48:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GaBZXQaeu9e9hide2b2A1V0VtWYI+ek9DrEa2mZt16Q=; b=SfLcFaUhOqFmkwhI
	Od8JL33IMP5UAnO6rXxKaGhEIj6fY0mBmS/du/0L8jE+s9+aF1Jmx9U3p1YfShNY
	eMW2lxgwvyB41xobenXYAymX8NMMrPoi0FicaUjIVArMSjZniEkehjPTp3AAW71k
	BOSu7WnL0FavsnXC1b2CAnDjxwzL1lpAEs+4ht0WTmYIi+F7b1CMkVtyOUh8qD52
	JtS25SOZSIQJUedEjlLyQUIN8x68hioieO3ABR/7HolfDViPzcCX2u+5GDhx6QBT
	oo5cWcfjkZg+3Vk3GMtfbzI080uOVbw9S1AcW9JapsvPFJYja/XPv4bwAdvjAqn1
	T6oFIA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrjs65-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 13:48:05 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so944695a91.2
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 05:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797169685; x=1797774485; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GaBZXQaeu9e9hide2b2A1V0VtWYI+ek9DrEa2mZt16Q=;
        b=NTD3jdjdP2V/3GFcPdZ6hto1PtGM8dsIShQgcevrXF14s7fUmRm2TE9es11ZF5xIAh
         45kJLuiRb4kmTAEqR6Bme9FCzzwH0mQAUGw+CqLkRe/SbX4mh3D9CQtd3WH74yd0ageQ
         PbBQaI0BqRud2rbKJAkLXyOihrpJqp7TbzADITU+WPBxmSJLDhtevWSVYnqeAIzP+cZr
         MUqZP/e+em+y09klPiqEN8Nv1l/WZoE9O6MyKOHEWptvPtBB3jC0vqVrlhtEKoKLQJHu
         1KCd1I48zVdkAQpBPgwbwE+2SMSxNhY5yt0C7hfgdqefjMngwv+sy2n88ctoUkb9fdih
         dB6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797169685; x=1797774485;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GaBZXQaeu9e9hide2b2A1V0VtWYI+ek9DrEa2mZt16Q=;
        b=T9e6X0h7fSQZPNhW+Jok7FlE+QQk0yXjZywyn4Hl1OcLwjlt36bRmKeLsWJla4bFwt
         Kx3568dJn7y17EkU8nqF1/ft9+Y8fZR7CtsVU4vhOTQdJ3E0oIWd61ATQizP0idNzmIQ
         hOpcelWg6J0uRmWzN0pgFhI/CSErU6nQ3r483/ZbDVqx955xOpwM4UMwk9v/Vu6hqsOn
         dAoGDvFdOMa0FEqklaQIqxVhorAwSpDid4wmoKBqRtxaaTdiyqr1URd6pTIbHHsEzObe
         uJ/R2tRPWtmWS5r6lW0tqUNVJqSHGSEKHNcobm/oWa5Y0KOy06XpVAa3FyG1UdToE4vT
         BrDw==
X-Forwarded-Encrypted: i=1; AL+hErGRN7c8d9RJKO0eDGsWcd7mMkXAN6WPofSxlX/L/JEziBidHdJlAJmWGDlNuaSW4ajng6bmzjU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGah+6fX5ggj1M94OewY5gLjMc7W30CuqyDeyulgqYC04JDQtRH
	yy0BWCuLb6fCK8tfsyC9B7oz2s76Gbq6AJw/ZUyY21J1XnwGX8AepRlrYocxSiVjYdr+oVPMJoJ
	Y7wim4+Riq+gV9hkeFyWf4dPW3BkYmO9XgqMUdA9OXNBeVhuOs46B107cE9k=
X-Gm-Gg: AZFdTZeHQAKHrOJSPcv7/hjpSmjHWy3PKItLcWsgeeorfyx2HSWS/0jVdPFa6GwMlj0
	Nlz/tjRlAgDfbaoUnh7Aq1dF7S7/yyvFIYQm+vVhJTbTiXkxPH0bWngsKAiGIR2BGPFtKt0Cuqy
	aaW9gtXmrnHWoGcPrMvJEK192KFpM5PUSJBtPbl+fFmCs5lJIZl7hWcgUeop8RXElZ5QBZhpohT
	Gr4ro3kDm+0Q37m8qJIqLk6Smwz8d5nefDH4SceZsR1LrjQdKCamcQwAjZtpl0AlPkGSNE/ypCA
	sXb7th6DR+ZyusxA/e4Rj23d+TKGiHLj7xsKUWMVexZNYvbxqBk4Wg8fuGNHpjb8y9TE4tkSY+q
	5BugwunOiDtk5BI0XJhbq4vI3FOvB6QghSVfCn/z9+CNSOSP7M6pKFNyuyG3iuJWocH8bZ3GRvY
	BX5W7B7yZjN0FPUd94qxujaKSIJCpcWNg=
X-Received: by 2002:a17:90b:33c5:b0:3b4:eb3:a34e with SMTP id 98e67ed59e1d1-3b8ea00fa36mr2527386a91.21.1797169684771;
        Sun, 13 Dec 2026 05:48:04 -0800 (PST)
X-Received: by 2002:a17:90b:33c5:b0:3b4:eb3:a34e with SMTP id 98e67ed59e1d1-3b8ea00fa36mr2527361a91.21.1797169684283;
        Sun, 13 Dec 2026 05:48:04 -0800 (PST)
Received: from [10.133.33.27] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf508c5dsm12169409a91.15.2026.12.13.05.48.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 05:48:03 -0800 (PST)
Message-ID: <43677024-a156-4aab-a069-0b058302f02f@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 21:47:58 +0800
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
Subject: Re: [PATCH] cpufreq: apple-soc: release args.np after of_iomap()
To: Junlin Li <junlin_0118@163.com>, Sven Peter <sven@kernel.org>,
        Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>
Cc: asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261212105501.82997-1-junlin_0118@163.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261212105501.82997-1-junlin_0118@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA1MyBTYWx0ZWRfXwJxoW4nyNwRa
 PEvVVxdZVJeAYvB8N4TSvPaWk3Y1KYeH+Dvy0yuEzzE37WHH7vMMIaK4mYmLi3As721htR1tYxT
 wiTCkqVd3B8lOEvPCobX9EFf51pOtHahvWsmHfXyLEB2iFekwMM41KG7zB6GPYzdnM+nDkbGCn5
 /v8p1BQsJLFHG6qeSu67FIWPJUaJzh0A15t+7YsqU6tTF6hSlUeuJCa5x4d4x35b3de5XAW5wkw
 x2eFHcRoFSJ+P4LHMk/G3izA33GTs6cu39zgQYxeo4POxp+tj3kP9R5zrZU5RCewOcyEqGgp1aw
 3oD+IMBRFK8vQo1aNoUvd0MyCQdlCTWFx0XSP7Dl8nggcdOC7nJGIsE3LLjphc6EAJCffH42AS7
 3ZR8eELSu0AXikbYxxDgNJmtxErmCwE9CI8CdGV18YXQ4t8speaasGvoKwl2JIp7IH0IOG4CbCq
 JkfzZvE25F/80fAiv4w==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1ea215 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=Byx-y9mGAAAA:8 a=EUspDBNiAAAA:8 a=exTuIojHiOOF71P7otcA:9
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: 1MlBvKzcPTyaaB3pFX3AsTjCwGBefjZ5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA1MyBTYWx0ZWRfX5iitTb7bbwXc
 6WRg9dv38Bw+9SGtqxsRUtiREpPWE6qkpB2go0ayYLKujGywuQu7wywD2pIj36cgBfMsEtjlLAQ
 3u/2oVY72gaeckfqGuzxWO2gTicVSgI=
X-Proofpoint-ORIG-GUID: 1MlBvKzcPTyaaB3pFX3AsTjCwGBefjZ5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130053

On 12/12/2026 6:55 PM, Junlin Li wrote:
> apple_soc_cpufreq_find_cluster() drops its reference to args.np via
> of_node_put() right after of_match_node(), then passes the same node
> pointer to of_iomap(args.np, 0).
> 
> Keep the reference until after of_iomap() returns, releasing it on both
> the !match error path and after mapping.
> 
> LLM assistance was used for code review.
> Runtime testing was not performed due to lack of the required hardware.
> 
> Fixes: 6286bbb40576 ("cpufreq: apple-soc: Add new driver to control Apple SoC CPU P-states")
> Cc: stable@vger.kernel.org
> Signed-off-by: Junlin Li <junlin_0118@163.com>

Looks right to me.

Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

Just a note:
The node should come from the boot DT and stay in
the live tree, so the early put cannot free it and there is no
user-visible effect today.


> ---
>   drivers/cpufreq/apple-soc-cpufreq.c | 6 ++++--
>   1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/cpufreq/apple-soc-cpufreq.c b/drivers/cpufreq/apple-soc-cpufreq.c
> index 7c50ce74f..63332f8bf 100644
> --- a/drivers/cpufreq/apple-soc-cpufreq.c
> +++ b/drivers/cpufreq/apple-soc-cpufreq.c
> @@ -220,13 +220,15 @@ static int apple_soc_cpufreq_find_cluster(struct cpufreq_policy *policy,
>   		return ret;
>   
>   	match = of_match_node(apple_soc_cpufreq_of_match, args.np);
> -	of_node_put(args.np);
> -	if (!match)
> +	if (!match) {
> +		of_node_put(args.np);
>   		return -ENODEV;
> +	}
>   
>   	*info = match->data;
>   
>   	*reg_base = of_iomap(args.np, 0);
> +	of_node_put(args.np);
>   	if (!*reg_base)
>   		return -ENOMEM;
>   
> 
> base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa


-- 
Thx and BRs,
Zhongqiu Han
