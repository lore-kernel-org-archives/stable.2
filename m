Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832992;
	b=AedSxpny6GqlLg6QeDPTmXWcbo9G8ZOdrklLfEVuZbw1fviT8v4I72bPsC8skNdnU25J
	 ArOuAavmlKuOYqT0R1DuNVqLiTy+o5ikSjsmByUBXfXuob8hw1B09Hzj3LEwdr9Jj9p69
	 azaSZSlwoXUy88IC83S5Z6MsEqcaktNwel3omeD90KWjSVTBJxzA57X88fWCigACr/FRi
	 HbMzWlJ89X4iVfWRcWHDVFTl7cP12hoQ91QTUKBN7kGVufJ2U1vymQHBdiqfhXm61imfj
	 Uum0plMfD6SzQEfpthqycu1br7GJfW0+eQtIaXc3Al1KqtWuhjWlMVEPxaVCCfMCfXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832992;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MoFT7kYrwmc1rbyP29dMF4Al8/Swb7rXmIjdgApaUkk=;
	b=bYZFC3iHwV29DSPOdVtbiNCQeuT3T+0MBdxprxzgwchgOJEU4GMyCgl7VGa5I2V9hoFQ
	 qvrNrrcyN+boQ4yVO8+cIi/oDkGvt1M2WRoUjDowTEf0xorMrTZZET84bpq/U2UYK+ljG
	 G6Tup1FjBmn/I+G0eJO59OIfOlPpB6srXGPbrj3KWWiy2grnB3FuZ4nLGdop+slu65guM
	 B8CJwgdes+1gU63+O6Wg/LVmUS0yWflMnDyv4HBfAdVvuwBxCsRepU5k1Ch+JsuoHR037
	 LRZW+2MqagQHZuIDxjFDWO9m2YeJx2L8aRU0jWf/mg59uBIDXYtk6bt5EgpycsmVJCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=khOp2BHo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ftokImUK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F70606A32D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 16:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02F70606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=khOp2BHo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ftokImUK
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EMGR22019488
	for <stable@vger.kernel.org>; Wed, 9 Dec 2026 16:16:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MoFT7kYrwmc1rbyP29dMF4Al8/Swb7rXmIjdgApaUkk=; b=khOp2BHoBm5mQrRh
	F2T4rVED3bAkKgzqOCOp5UMr+Jh2r5iMxf91NbAtp1jHrKbEtOrMqNVmUaq8TIlv
	9GERcUU8vBLS+S2EKgHnptT+onpvGGaWbW2zgneqaZ0pJkA+ZGr4aUsYqiRx9BVZ
	xY8urhOIhzHK5oWc31Rr6VlKcgIIdtioWuERTl4qYZPilvdWV8yAr13RwXbO7dCQ
	ylkdyknQMe4iUDGJR2PI6B9YA7G2Zk4c2swY5k/tr9YvwEGYdk4iexNBHZm9gyyQ
	kVmHgq4EVPOjBJy9rMJBkWqHvccT4kCALwdWUtxGS0gnFJhEFIN8QzyROCrzgxwP
	cSzisw==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pn8mmh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 09 Dec 2026 16:16:30 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-77f133855b9so55757137.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 08:16:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796832990; x=1797437790; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MoFT7kYrwmc1rbyP29dMF4Al8/Swb7rXmIjdgApaUkk=;
        b=ftokImUKJVpRme2TKaZuqSXsj3TQMgfEt9pyVkXq8pjgt7+1kiTwFdA1iRCC2qIxSx
         BHQgja92rraW8cStEtQ+LFUmNPR6zTqLMral2D/pNWFqmwm/AtYWuW7h2hkiwP8hbN9s
         VXScU6UiQOt2102FFOwtnRs8QPNmDOsQHYCpC4mTXSYBZt1K2hED2FBlN+lbIYquSkpq
         65jgBPr8qR/BEmOoSGj8scTomFKH/eagrawfPJZprB19xxUKKDVm5GrEKYSz3WcApNrM
         XuGTYyqGSfO82E+Fx5WGIe+s1RE19Gd9xNw+8oUCWrSWLAjQguPw84NxAX3BgLXYPwaL
         Sm1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832990; x=1797437790;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MoFT7kYrwmc1rbyP29dMF4Al8/Swb7rXmIjdgApaUkk=;
        b=SYxy+7RJ3aDZEE818dQ+K78J7AMyxwZn8k96p5/u8aUwtXbF7sZoN0cfdIyjDUxGcS
         0OAISKlpljK1WCGaf3bgPM+6zLN8sjSSWii/K2GpZ79qLhT87sur8pJ1bjdXzTnaO7dW
         WZlHW/0tDsew8xz1hlzx8Cq58/iqYHV9mqyEDSbf6pFcCz69wx7RYyY0lvLJWFdgC0Tk
         enbnFSpgYKRAUgw5oGl6wL5j4jcLZyzd3lI5LT9cBtz055aMh/5xz6tDpVTBPs96BgrK
         QLEEELM3bu8PDmWlo4VoMA3X7UqVBk+sfOPLWE95DZR4R49ZtqXzR/Nd0kW0mPmr6Ale
         DMxg==
X-Forwarded-Encrypted: i=1; AL+hErG/zz6FEsCgQ8Tc0alcZ9ZO/VngTHlykBpsFMfcVP1Plv78z1Ed6GHHhHByOJYJW+YaJM6FT0I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFBR0/0NQlYJeBqtEtJwqe0lqDmS4Z/pcMzxVmhF9iMxNsUb9K
	b2EVOYgI3wRXrqUO3qwj2QsAynFGgw6Kyb6BdaHc9TVMUbuwi7gFJ3q/V9Jtt7Qo2RluL/BHf+o
	ujZQ0/dF+UFyoH61cxMCsBqOT2sFoWnhlFLQLND5P2mPY2L0T3ONcW+bpqdI=
X-Gm-Gg: AZFdTZeidua9yVA13wVAQG4zUnZaAfMYTn3y/YwKPWuyGjsZwC7CGEoDL28ddVGk2r/
	dwVqGPCfV9YDa/twXDMzSvYn+6Crxf6vFr+OVXMOgxulrkL6M4wtKvcVgnxZpfMzZZX/6sMXCfc
	OaH5dsuptG+1JRD+MCKQTLzk0v3lb4tWyiC9xmfZu7thE72HK8XsidhE6I1c0CgmacTls4DqnyU
	cCa/Pnpl0bKUFRxsXyloPkf4MB+EMLH5kdcNcFf49RZ6YK6zHA5fSYc5C3MCZESl5VBq7Lcmm8U
	gAJsLdkLLybE/86TEmJpZNhz3n3uCKyyC+5pO19f/z+cKH6lTvHvpzgTcrCbpjrY3JNoW3j+5Wp
	SYvX03S6hEYRBIO6c/nBCQVSzL2KNEUzdBHa67kN34DdV7lpimVhLHXHdyu9bF1hpMtTryQ==
X-Received: by 2002:a05:6102:8381:10b0:7db:3a85:7ce0 with SMTP id ada2fe7eead31-7db50155984mr996976137.3.1796832990262;
        Wed, 09 Dec 2026 08:16:30 -0800 (PST)
X-Received: by 2002:a05:6102:8381:10b0:7db:3a85:7ce0 with SMTP id ada2fe7eead31-7db50155984mr996918137.3.1796832989716;
        Wed, 09 Dec 2026 08:16:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be65e250cdsm803268a12.4.2026.12.09.08.16.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:16:29 -0800 (PST)
Message-ID: <42c6055a-5eac-4927-84f9-e1ca497b9b84@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 17:16:26 +0100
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
Subject: Re: [PATCH 3/4] remoteproc: qcom: Fix bounds check in
 q6v5_wcss_da_to_va()
To: Atul Akella <atul.akella@gmail.com>, andersson@kernel.org,
        mathieu.poirier@linaro.org, sibi.sankar@oss.qualcomm.com,
        quic_srichara@quicinc.com
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261106184312.100-1-atul.akella@gmail.com>
 <20261106184312.100-4-atul.akella@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261106184312.100-4-atul.akella@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: fWev_MlMu3fDw9EdrHDDp4WZbNCDc6jz
X-Proofpoint-ORIG-GUID: fWev_MlMu3fDw9EdrHDDp4WZbNCDc6jz
X-Authority-Analysis: v=2.4 cv=W+etxhWk c=1 sm=1 tr=0 ts=6b197edf cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=E4ycadI1TCjYcBWHacUA:9
 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfX5m91fG8MmWCX
 WBNJ2lCj6fAi4o8hY64njGWxHEwvTPPX/3NcGFEXss64vk21/jnC/AmJfFjJ3dTyw6RV5KQg+gD
 e+6adGbdc/DzPd09SbHkOYyDjki4qhQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfXwjvRQhNXv8k5
 ZH/vDK3GpNZRk3CbREBGicha6yUXfN2xrCPBssBTSF1djYXQzvdfJ4ucSkYQ3CxKBVl4QRAbjwu
 z1PkVvR6AL/jo+hGBmMX3L2tLjcAw5lx2xfyeaaGtcbKCZfb0dvY1gwhWFw0BfK3tqyJxPzgJI8
 Il8AAQlmKcYspXc/Hq0CPRDiucj2CeZTuixvFJmZGExV7ikW+L1/aLSC5XKa5dn4ptwR63a5GIU
 UMglqg3uyal1UV1fYE3hwJNkQpV6ELXt9SaanT6ycWVDlQ0TrSwdi/Svuih8+5cuewztat6l6i5
 79RysjXOHqJjj7s6fFRIBH4xvBaGvdGFJfN9a52RusHZMsB3uh4ud+lzj5m28ZJVrOsgVFHc/AY
 /x1l5m2tn4jrMrls+NlYklddVL7KYr/9FRpiyAB/uzG+mFnAa4slu3u2rEOdJskPWZLFxqi3QXg
 ULgBG759P/dZb1NLdVA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0
 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090060

On 11/6/26 7:43 PM, Atul Akella wrote:
> offset is calculated as da - wcss->mem_reloc and stored in a
> 32 bit signed int, while da and wcss->mem_reloc are both u64.
> For a sufficiently small da, the 64bit difference is truncated
> into the 32 bit int, bypassing the offset < 0 underflow check
> with a small positive value. Additionally, offset + len >
> wcss->mem_size can itself overflow when offset and len are both
> large, providing a second bypass.
> 
> da and len come from firmware's ELF program headers via
> rproc_da_to_va(), and the result is used by the ELF loader
> to write firmware segments, so a malformed firmware image can
> cause writes outside the carveout.
> 
> Rewrite the bounds check entirely in u64 arithmetic. Reject
> underflow before computing offset (da < wcss->mem_reloc).
> Replace the addition based overflow check with a
> subtraction based one (len > wcss->mem_size - offset) so no
> intermediate sum can wrap.
> 
> Fixes: 3a3d4163e0bf ("remoteproc: qcom: Introduce Hexagon V5 based WCSS driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Atul Akella <atul.akella@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
