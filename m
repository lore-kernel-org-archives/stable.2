Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025654;
	b=fTg8CNRKSoXP4L7g1GuoHtLFcSVgaoIwtjRuXa/raWbJVob6mg9spil9vLJ43s3YDil9
	 h9UW1iRqa5808D1Wq9SHMyWHikvNQ6DM2HQJ1cpNWL/yeBeqcYS2awUQfLl4f3DgYm1HY
	 TQ62B4fHAvXwjiaYox46T4KzsMQEtGfaIIVLLeTC7WwUivyt1PoUR8KhklVmUvDIRlcb8
	 vN41OxvOTgLb2rdfcjFqrBi5zYRzScBmNFKdKF8V8HINCo7BTW2nK0/FsuvmxHA0vPfQC
	 0UKKqNmxVIXcxlWMpJ3sJasrsZRtJATb2Wn+ZZuDQaeaaDcM1rAApPS5t9pZDEFQvww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025654;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mIM4LL8KnRiLUv6n8QMgVF9QinPTXPCzGEp5J6m8v3Y=;
	b=Qqqzma/ogv63m10qtWuCCvovzsSsWtvy7YZicGTmcH5z6HxdQmNJv92C9pQl4x9iQ2//
	 /+2sgoPip6E6for4vjpKTXBVSOQT6/mKwRhgMbESVbelcXJp892oMcSb7qfpgp+fqPacv
	 S6ldpMovLuMyTB/4AddAguaaRwY0VG11S7Dx5jsYELSr6BI2nuKd7KM+87GsmMBcdaNQn
	 a311TOPvtav4Q5PcTjdvm7+zQFjhnR3jDD7AJmV01OHBSgV765BcwvJXLHuymVpO9fiZS
	 rgo1hFG+nK1uvfSpLBTBKXKpI2LoQJtuxQ8syVxERI4zf9wIIlOw/9PNfQzXUm/uwCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IzLEPpF1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XXLGECtn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A808D606A32A
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A808D606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IzLEPpF1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XXLGECtn
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GOxg3992387
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:00:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mIM4LL8KnRiLUv6n8QMgVF9QinPTXPCzGEp5J6m8v3Y=; b=IzLEPpF13qSfmA3E
	71rAmWRib7NESBLmBSFW22nnpLULGnJ6wqYI5/VC7vzo6lx3A8CGWsBW47jpGl2g
	T39ubepjvVbD3UhDpEHuPSgAY1xGvoP6IZJ/QU1/6M6uMKycUA3UVtqk9jm6uqPp
	4W7ZSHnPYulnz/m08OXSzzSizguwUI59hMlky9nMlg13ZST1uLjHkSmAOvXaZVpp
	OExKTdCyzgxCvKlYCtARlzD9lh/KotgJri+ZLR7WXjz3fmA+Ez8sg2eVvmJMQPIT
	scjacjm6HL7D40nFYxlqM7qxW3XDKdy83RIW9wOPydsMG1KKeccyctrDvg5aJfts
	XtzjlA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1s0cf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:00:51 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949d87937d8so44913385a.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 00:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796025651; x=1796630451; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mIM4LL8KnRiLUv6n8QMgVF9QinPTXPCzGEp5J6m8v3Y=;
        b=XXLGECtnnweFeDYVavQ42oLp7ZaUKoSerMSz/XJVMUCmSMic2KB40PrsYwGWa6n0Ry
         +8v1qsjhDszGoF6ABfnnaGsiwAVfhSFDHpNd9Hb2o/X+owFTw+muzkofoBL13D9NlbBA
         6wWdKmoultOP1QbNKF2DZ07IRVyCl0dx1uKYUmDSycil7Adq3FenS6KmYpBqWqBncJZo
         hC+OHUe0WFUDXR7KgTZBXObWXryq+igueYaCDhOjSpBq+/qiPP99cjYACKOWnVjkkljG
         FWvJLcpq5X1f+bSsysarIZTSBPqtQ8JwZQHciHaNfreGyvsID7BSxnAmtAW2BlM+b4hi
         COIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025651; x=1796630451;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mIM4LL8KnRiLUv6n8QMgVF9QinPTXPCzGEp5J6m8v3Y=;
        b=iMDaW6voAYd5IiE5VtFXZ4C+tsz/O6m6x0V+gsQO8xVFZ+9W2cCzibuIaNEUoEwZoo
         lEGBzFsX9K6/HlgWfjweskjxUBJkuvmdH3NjR7zctC75qsA/heil5f5A8AyoZ05hwMLU
         PLbbG0QYJ+BGPT48HoVht7wUA/GbbJRtUkXH9YhjapVAGyOdqvLAp+mgjFshzBunENgl
         eT8VTRvhk7y+Kr599NA1z2svMSNTEbLNk6G3HrZ3vcX3HNee98YicMzHTCEQiP0KLGy6
         /OW6Ee8HThPG8QLCcRMBzSL3xjmTT5oKdbK1zWLhcu7X9V1uKyWngBL8cfuGqEGGsHQG
         flmg==
X-Forwarded-Encrypted: i=1; AL+hErETcVRHAMwJYnX8fvauNJte/elgy0x1QA8HYsrOS0SUsNw2MFdHLUCpAMe/hgmZt8y5SaxuFmo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zdYChgS+sZ7Kt9lgGsJ9LLctz1KXZFQt/WV9IsKeLLjkQZeXn
	YbcYJ1qXJFE7tZwmnBDhRSew4HEXpNeHXue+EHu6HtkXAZAOpTkpcvegap6c5HthrMcXhdp2jW8
	WIBbjo9rUNleCahhEE4fjhbevK3/Q+tuVugKT6vUWmF0sBMhzldGpeBbUyEY=
X-Gm-Gg: AZFdTZf1WdFe0fOM7J/qyrNa1LJc9g3LvgZc/2DtVqYOt6qO75qOlv7ZVI1DbFCcgor
	xoWp+vUIlOJRWmdJUIK1N+zMONFU2K0GApFWTicM/fwAQraWjxYvQe0Yl6ICNfhsu+NWfymCvwT
	R0zSQ7tFQY+Y5PuU2+ieFnYlN78+2hN0/T9H3QPLqckRQ81AJpToT6Atg9Q65Yr0mhTzRxw82e1
	xWkUDSJ6C1lVr9LGUQJHRUhVWkT3lk1LaVZrr6xAxGKKX5EKArVQH7zo9YUUecY58wgNGsdOhnX
	LqTYM94wBYH5PvVqmXPtleRF+rvGurCfDba//xWssEHtRul7PwubN40TkhSM3q+T6g8mmt0ZYZL
	7NqreWn82JY1/1cP9JCzsjO35ZoLVPTVIN7NXx/D3ZKPNcD1JoXmxkIMRCHbgQUIYNETRRCg=
X-Received: by 2002:a05:620a:6f8a:20b0:945:ede4:d247 with SMTP id af79cd13be357-949ba82824dmr5432546885a.1.1796025650735;
        Mon, 30 Nov 2026 00:00:50 -0800 (PST)
X-Received: by 2002:a05:620a:6f8a:20b0:945:ede4:d247 with SMTP id af79cd13be357-949ba82824dmr5432537785a.1.1796025650230;
        Mon, 30 Nov 2026 00:00:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afca58asm1100500166b.65.2026.11.30.00.00.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:00:49 -0800 (PST)
Message-ID: <fb9072e2-f82b-4c7c-be45-726454f4e858@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:00:46 +0100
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
Subject: Re: [PATCH 4/9] drm/msm/a6xx: don't leak the SQE vmap in
 a6xx_ucode_check_version()
To: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>, robin.clark@oss.qualcomm.com,
        lumag@kernel.org, abhinav.kumar@linux.dev, jesszhan0024@gmail.com,
        sean@poorly.run, marijn.suijten@somainline.org, airlied@gmail.com,
        simona@ffwll.ch, quic_kalyant@quicinc.com, quic_vpolimer@quicinc.com,
        quic_khsieh@quicinc.com, jordan@cosmicpenguin.net,
        konradybcio@kernel.org, akhilpo@oss.qualcomm.com,
        antomani103@gmail.com, smasetty@codeaurora.org
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, tingwei.zhang@oss.qualcomm.com,
        stable@vger.kernel.org
References: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
 <20261130-dpu_unbind_rebind_display-v1-4-c335387de1bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-dpu_unbind_rebind_display-v1-4-c335387de1bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d2d33 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bKV3sHEed1lmoEAmaOwA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: sJjVb7rH-nDLvDjKjxoFI4bRiSmgdlZ9
X-Proofpoint-GUID: sJjVb7rH-nDLvDjKjxoFI4bRiSmgdlZ9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMSBTYWx0ZWRfX5wdtCYATYNxp
 FNJ4ZX8lFYqbsZLxcrb0EHrsaCziVUTooI2vWFtN0s+jIeZhYsiTGwhtfWtEbYU8H7CFGNKjWVb
 Cgr2Kv2sNENtWXby6XujkcS88N48nWk7aBbkTr2rWDh8Au2Z9cA33lwm1W1GiRW46ZZ9vRWxzIa
 B3jpkdMbqFOhguUzvLxIDzjFzlo25gMvJ8zCjaaHHeKWGHmHOclX6UDGdjWEd+LRdaIppyB7lTF
 wku6m4SXAgI90ddvaaO3x1M29Doh7crgEwOvHM9QsY/q3UEBhnwBr7q8QTt+CxEF44wSBI0h9/d
 mC4XCFnHKjfoRQj/wfYR4TnsLSjV1ukVUnOkfzetFbSsj3oaRP9HmsN/daKg0OK4eUfKnlWZLFx
 MsDTezaX9EZ+eRvAMYAmMyQ0fylhpZ9uNm6qgNARNLtMq3gEHela//33PCWPimpZFvQpCcfGZWh
 +IFeO9nlOwNCpwm+LxQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMSBTYWx0ZWRfX9W/OwWR7Ci1K
 4UF0LUsI9+EUmVDUKYnsNE2PgfPZ56eLN1zUSbyWNkUUIJ2arRJpXJ7ox2/r6/eaIzlUwW3IsgW
 tQxYL48RTzh+FdaOCFnYxwX5JTNVtRU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300031

On 11/30/26 7:55 AM, Yuanjie Yang wrote:
> a6xx_ucode_check_version() maps the SQE firmware BO with
> msm_gem_get_vaddr(), but returns early for a7xx, a702 and a8xx without
> the matching msm_gem_put_vaddr(). The BO then reaches a6xx_destroy()
> still vmapped, and freeing it warns:
> 
>   WARNING: drivers/gpu/drm/msm/msm_gem.c:912 at msm_gem_vunmap+0x78/0x88
>   WARNING: drivers/gpu/drm/msm/msm_gem.c:173 at update_lru_locked+0x98/0xa8
> 
> Go through the common exit path instead.
> 
> Fixes: af66706accdf ("drm/msm/a6xx: Add skeleton A7xx support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
