Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796876152;
	b=fN0gpMwysTX+GVt/wK3R4fwJZ3xA7Gep/jfOiT8e5iuNYZW0pmTB1QPEjGfxqOdXa/eQ
	 8FfutmHQa88Gv8cRdxF5s/qvplwaGUfzcnf6xXYMW7RQol1jaGvKSLUDjvB10lbmwCOLp
	 XEtszCcR5gDXsQcyzE74RYE7QISVa+3MEEM70pl8DeReSxVC4BBdpVulTpBguDnotie47
	 JC3leaKqCzVEvCikgRspPnNhpvixNszFYiwN9nDROvYAbuSzngRyjI6LM0C9MlLYuVkTv
	 voR7Ahg3tL0ToSAWW/AP05zPMZ51efBQHZmeQvG0dHTvy1Red9JYG6/cp4+H3R81W7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796876152;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NKSag86BKBIn5el5MMYzDVhRhQ8kYzfWqWUtN3GI2G0=;
	b=kyivB/oFx2BPqGPrJktdUWRCuHY+lOT4vg/39+u5aNQS7xAyovazWr79tLMdpIH3YLGN
	 KADjaz2JH3n1DhThQC3Q1ABBgU5o4IvdJp2DhrqiSgySMKo1qbzEymvKrFwDfmRvtAFJe
	 rddeyGFb85SfVRNkrnsZVy7hxOzRvF0pM4nzUAcDsHiuc/HcqgxOVge1RbcCEQDdj2P5Q
	 T7a9xN1m9uqb4sD5uB2NCViqLWdg+JZ4U7+l6moyo82a+nwwhk/8p4Nktvg0DADeWQf1k
	 OuBWrMihKtDQggHx+XRLjAApcIGU3pOZWydV9Nf3R8mEAWYqtDzV7vV9mJd//m3ANAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YLIMqnTd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HVt1du4O;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5D23606A323
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 04:15:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5D23606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YLIMqnTd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HVt1du4O
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9LlSDC217749
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 04:15:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NKSag86BKBIn5el5MMYzDVhRhQ8kYzfWqWUtN3GI2G0=; b=YLIMqnTdQL6P6Xhg
	Ik4qmXAh/+1O68EleSpwhLFl3jkQ5T7ExXK5uQxuVcREFbA1e2HgHFJhtcQ1A28/
	BDXDdMFGp/x6Y20NPn0d3iDsVlnqgVvufb27SOE8b+1HFUquMJ0Fb/sDN+tPpaIB
	JFy57YHa7X7+xp0X2YYj5yYNoMdAy2FZTkVQxfdckK5h2LZvX39Zujgm9JFzuxcQ
	bLA/XP3bq5x/mAH+giR2lQMxWB/8oHV89qKmvPpYKAtdcDJdhVFFX60MbcGgiiHU
	0ZIqAp/HPKFCLFiyRlQ8bCTDXw6ii2gEgmE6BWgCQCd6swx94qCfC56EpzdMx+on
	uWvxiA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pqjxxw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 04:15:51 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so235841a91.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 20:15:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796876150; x=1797480950; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NKSag86BKBIn5el5MMYzDVhRhQ8kYzfWqWUtN3GI2G0=;
        b=HVt1du4OvfjzVt2etkY+N6NGx7R+7AXNadUmgi2oVxavBoSYFk4CxlQ87esVRP9eNP
         a03CAwfBu5mVOtx+DlwdACJqaV0XnE4ngxACxYBH4kGSdQWTlFDpcGUiROxc6h2wiJy4
         L+KOljiiax0VkfJQDzGeY9bPT+BYaIFZ8730b9fuyIch79rjK9Z84uMzeDEb23R9TLJa
         yES6xjxjmS8I7WV5QNbsNz8Q12Rg86PSNpSkStzAcV6hsjXROx2u0HpKO7sThuFKT+g7
         6ApKFVRJ1eZJt1X9ccIyPg7wkpRSSSGW41BG/3blEHduWfO756/VLS2siDeKwhOL8O5G
         V5ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796876150; x=1797480950;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NKSag86BKBIn5el5MMYzDVhRhQ8kYzfWqWUtN3GI2G0=;
        b=NPrMMdnXVxFCtOi6n/ruIcx0aW+8P8X04DN7ZZo80aTSj/jfL5ihCsOSmgbmkkKKss
         0yeyI8BeiGsA2sSTpEhu3cTUpepaLbIGXllMQx+Z1WHbtqVfDLi68RWHjHDLpbddsNzp
         paktyjWGNGCUPoDWyAqMWGmF+018BaYYjCaHaEWipP4saQ05XVq/Jwq9t4RInpcHX1FA
         SGBVVvWGHt0/fN28wZuj7BwlJvHNDfpfy4Pq4+lk9BN8elhusZ8I8resohY6Zqu3F55l
         QTzDptzgn12+DNSXF86o9dPcKcCA81NycgiXXg4g5LloEQ2m/6EQyuQAoWA25DnwVTLf
         ZoHw==
X-Forwarded-Encrypted: i=1; AL+hErFPM+Sk/6BgvPSYk+Nw071KVhv3Hpl1PmBRPN9dBOjHz67Puz4yN0Fi6v5o/SF+tf2x5MScago=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaEjVt7uGHWzY59zOAKEpmldd/qbL1CeTxHLvUpdK4fnX3E8OA
	oE7Gbf4ouXAs+eXh3Q2KWzTYNqqqjbTX8cxMY589auPCrULU+s6tomuXK1SRQjBrtD3T+H2vIOD
	j3/y+w4AVKrZI88LwxR+ybyEhyEgvc6YVBZK9pnw0hF/XLrp1Y4lyLvrAETk=
X-Gm-Gg: AZFdTZfmfX7bUal+MllIPM3ZWRu+uwJpAXQQsP4SIhKmBT6uQP6KNEeIT15YklNaihx
	shUpvUZiWdiVupPheXizrJXu6BIAGvlxwfEFdK54OSRgNXX9vfSJoew+1c2lp/yE6VK1MdIoAde
	D6zQdXAoZVBr+xKwKdOSD80CqS0UmjVhC4+7ztacFr2n2ap6VClTPgsppCj3m5aIh1OrWId/vDF
	lj6z/hUnN+5NHUNJcJ1gb7R2P/oN5QdQ0a6IE3JvQDJI99r9nGw6M7yoHeveZiv71Yu4dmn5Xzo
	zNw/6OSQvW8OA9piq1usp1sGLlvMW7opUpNDvs6J0YCeXGbmxPD/BjRBIaJmXzDUCD3GOXvz+/h
	iz0GA68pI7gnXyqrM3KcHwAf+vLAgFpDpnKCLGGgi7VFPSBMetVw8s11trmRbjFTdU5i7Ojy2dD
	dOrBe6Ny5qa0okjgMFBqCqXSIc5iW8lSZ+xkqsjaQC4Fr51zD73v2JWlNBi60=
X-Received: by 2002:a17:90a:d10:b0:3b5:c67f:1aaf with SMTP id 98e67ed59e1d1-3b877307c5amr2739333a91.13.1796876150400;
        Wed, 09 Dec 2026 20:15:50 -0800 (PST)
X-Received: by 2002:a17:90a:d10:b0:3b5:c67f:1aaf with SMTP id 98e67ed59e1d1-3b877307c5amr2739322a91.13.1796876149946;
        Wed, 09 Dec 2026 20:15:49 -0800 (PST)
Received: from [10.149.35.245] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a0543f16sm1288014a91.9.2026.12.09.20.15.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 20:15:49 -0800 (PST)
Message-ID: <49ec4719-4f6a-46b2-b773-76a6cfa5a5a4@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 09:45:44 +0530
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
Subject: Re: [PATCH] perf/arm_brbe: fix shift-out-of-bounds in
 brbinf_get_cycles()
To: Leo Yan <leo.yan@arm.com>
Cc: will@kernel.org, mark.rutland@arm.com, anshuman.khandual@arm.com,
        robh@kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
        ganapatrao.kulkarni@oss.qualcomm.com, trilok.soni@oss.qualcomm.com,
        ashok.raj@oss.qualcomm.com, jonathan.cameron@oss.qualcomm.com,
        stable@vger.kernel.org
References: <20261129200217.3193798-1-sawan.n@oss.qualcomm.com>
 <20261209100326.GA8500@e132581.arm.com>
Content-Language: en-US
From: Sawan H N <sawan.n@oss.qualcomm.com>
In-Reply-To: <20261209100326.GA8500@e132581.arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=N+68hG9B c=1 sm=1 tr=0 ts=6b1a2777 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=7CQSdrXTAAAA:8 a=Q8kNWXnoHPTqEvdzy20A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-GUID: v0gOsHQ6bwrkZLRm7zr4apm1E9RUoJm0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxNiBTYWx0ZWRfX7VAy5XyEiHOf
 RswP9knW19fZPouscUZ3l3+X1SdecFRoKr7pgYIhrAFm+qS3iaYlFQwNTKHc6zSMh8F3XArFsnb
 o5w9YHeqGL7xonR8mYIWi5UdGnj9VEw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxNiBTYWx0ZWRfX4zxVzMxUCO/C
 oBTY+GboZUWeEgLH6YEb4aQMXUTZO4NhP6JPbhH6Cxk0TGNqCRambyPaEnP+P+IDLU/BQgwsy5l
 NDz5n0EhRjwoO8ovuXpuQ1aW/CwDWSQ92wQca+ru0UCdk50UyeMrW/IaKLS4cPCvm+PpIbeMfut
 xA0cQoywEoopkDXwdIdTu+yViwtxLY9ld6TaiyMumcLPSaTfkUPmzWUdFBYvHOoDvC0H6U9MTPj
 rw6Z1uQDgB2Bfbbfud9PU8Y8E90hWXJaqWTiIw0nEDA/pvXA+HfjTMQH6UXAZU/EEd/f/UGnoMl
 Q8fQCVCkEyU7HNqCYVg5MyFPzAdEVp7jHCchQlZMQpRQG1CKeJdQg1X4y4nto5UWc3fezzRoMn1
 dqe8r0vb0DCF8Wp0M4fI+JEYLfuRrWRzd3q3dh4T28pV4WWrVvNkBwucWmkvth0FMJlwy4Nk3im
 Lzd7Owy0MOHESEI5QEw==
X-Proofpoint-ORIG-GUID: v0gOsHQ6bwrkZLRm7zr4apm1E9RUoJm0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 phishscore=0 bulkscore=0
 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100016


On 09-12-2026 15:33, Leo Yan wrote:
> On Mon, Nov 30, 2026 at 01:32:17AM +0530, Sawan H N wrote:
>
>> @@ -187,9 +187,13 @@ static u16 brbinf_get_cycles(u64 brbinf)
>>   	if (!exp)
>>   		return mant;
>>   
>> +	/* (mant | 0x100) << (exp - 1) exceeds U16_MAX from exp == 9 */
>> +	if (exp >= 9)
>> +		return U16_MAX;
>> +
> I'd use exp > 8 here because 8 is the largest exponent for which
> the decoded count fits in u16.
>
>      /*
>       * Bit layout: [ 1 : M (8 bits) : (exp - 1) zero bits ].
>       * It takes exp + 8 bits, so exp > 8 exceeds U16_MAX.
>       */
>      if (exp > 8)
>          return U16_MAX;
>
> Otherwise, LGTM:
>
> Reviewed-by: Leo Yan <leo.yan@arm.com>
  It seems more appropriate to use exp > 8 here. I'll make the changes 
accordingly.

Thanks for the review.

Regards,
Sawan H N
