Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037316;
	b=IG9v/pYrt0oOASHTgyhahqxNJqMZqz2J+f/ISaKwA5Yow5AIVVNVY2rvESyuu4lXyLVS
	 4+EKkqPtPF4sfIA1y84Hl6kNA11bmt/uSNIw5uNc9hSq7j79y8cdgrQIjjo9EvvqOsoDk
	 tQ+XU7JxCoAh3oMZmhAyRNdLvSD0oJV2VxpV5LgQ6ywV1/R/Gp2exRB/2fDHiZ4wizc0V
	 Iux5AysW37knpvBai2DUR6GrTNa/fyWZMBi1ikjWKLgq+2E9Axr3xAPTMwjqP+eV0/0wA
	 DISyePhbeTwFzp9LDjU3lgTXO/hO3jQ9dPmwN7ZPOzaazA0ghKa90yUezDPZa79fKSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037316;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gAJ6nXJF7vZfbSGiNobzTZs96T6p1xk6ZWWKbfPaPCE=;
	b=WEJ6757Uv2wANS+6pppm6/aKejzGCH5U/xcDJ2+x2jeAlp47Y7xB5N0Nhmfjhv4vJVtk
	 Ijwd9oToCuKK1yAFY4y0/FLPgA0K9QNwRSQ7rm4bTHgXSVekWl7fXP/0p/a/6Ggjtgnrw
	 jPwusQJIp50rGT4rjS2p78qjGLJQTzdNBJy4xrr3a016VVUCrFiMSqLC9esW0Z4M/CHe7
	 ye+71U1dGKFHG5RSrfjK4N/vjt1YJSjEmuLqF/FRTDKuIDalRCp87RaQVjftEkcMQzWam
	 HBu7HVzA4c6LlhmgOPWn9KvdLsEWriWGklAQTxLGJ09SLSLguVVl5UJLsi2emZERvpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XIbqvYX4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WwqIqjcl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C2A0606A32C
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 11:15:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C2A0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XIbqvYX4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WwqIqjcl
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9XfNf3935104
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 11:15:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gAJ6nXJF7vZfbSGiNobzTZs96T6p1xk6ZWWKbfPaPCE=; b=XIbqvYX4T9ygyMye
	QKx/mrJoblTowJEgjIlU2DBauj/U70Q8K8hSvFUe1a5e+HEonCvqIPsO/exIz/tG
	1BdKSRhoLHZkMxZXm8W+OT4SolfyUBWNWSbQ2MSunkp2SaAyYCsY1RiyfHG7lGo9
	9dIBP7TuOV4U/9p6g85vtIfIIQQCMQostwSrE7iWC3eIRAIowupmtjvzuJVUJYfd
	r5LueCliry94O4lGY2IO2Xe0G4HAXVGHeqaR4tW3jCMwY6ggqMLdlg1xkS4AECgo
	WM8zYfxeoaTWPcAXKfVlLoeqhaBmBOTUmGWt0QclZbiFkPDo6bw4pQCqwNfYo0Bz
	smcqxw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyjh01-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 11:15:14 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2d1f86515so363437137.3
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 03:15:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796037314; x=1796642114; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gAJ6nXJF7vZfbSGiNobzTZs96T6p1xk6ZWWKbfPaPCE=;
        b=WwqIqjcll7XGXZsk3U0YYoD3Au/3Y4PbqcMXHv6yNqnU0+iIwGyVkyiV2XPoIHN7wz
         j5nDdmO+VjWRFdPvQMLH3kyaAxJhvg+V5+GFl0S9IcV35yLARPj801Ax/MJFEv/LlbOO
         SLnOdpjfIa0HNPmGb52qwvNOy42dU48scF0F/A7VAOdk1KXG95TaNtGTmUj9xgP0nX7L
         3ShyMAnrhF5Yt4VB7r2ZSNDsasKv5QkMS5tuTzpaXRs0fDEzxGLoPA3Ca6umgLPQvigS
         p61KMv0+zsTdVMEWFB8JUS0fAVFQKlYJ97jCHBZKVRd+JxazD8ca3vjrvSAdoX9XS/jB
         bDow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037314; x=1796642114;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gAJ6nXJF7vZfbSGiNobzTZs96T6p1xk6ZWWKbfPaPCE=;
        b=nBfX0613UcKCFGuGioPbCmK0RbKKmtDPD9Y3f747nc1Ehcqf0PUwE34sx3c4D4bAQu
         jJ5xGyhX/E6DQ0HO1SUSJ2++UMuEHddkel9Rgb7UOKvtYa8iatcqQpneHu3XR3xcG0BN
         ijU9Phd1+0LLmy9zd4lZIVnI37EywUFRp7rGRNAZlSZpWJEIqqhFLVbrQHOZuxoSEiN0
         0jYgW1WeykGdecD49baqcKwZYqCJt76KTi8egQTurUNa0+vML3iiFbaMaRqgQrsUfn74
         Yh3zGuAIaHwaZjaMxNImPhgUYhSKUzGtOd7JevPqeKEvqS7WdO6D0bIFmOZsezLaqEpw
         AKug==
X-Forwarded-Encrypted: i=1; AL+hErELahw5HkvDVGEE+ABnT4aTS4uwX7asSdIpB3711n8/ZttaCDee4PVUX0hpx6acl38IiPAlcqM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9SITbMTz3HqMSmku0wGfd6Xbb3ZvbfEMPBQ413jI6sQx/zTsG
	OOOllRxdVsyofVlqifangNWAS0sRvb2Zo5+a6RCFfUviwGXeIH7Nxp8i4S4pUfxQEdnJwNMWszc
	akNQPFrcnqQCeHt+5Rx22ienGzAKgNgHFAzMYf4u4jHb1wuFzo5WZAj2Lscg=
X-Gm-Gg: AZFdTZcXDuAyPQQ+1SNIzi9/fg39dziaMlZeC3W57f7uBNW8dx7kvPNcNO/dGzhyunc
	IDnHeqv/X2T2APHJI7sAaNPWmX3x28SDaOvdIMSAoOb3rjGXUJXzNj+JjV89K6zXhspGdpbAWGj
	TkyEuFEnJ2RH0137QmIvjgEt9RZ0TAlVfK0q4sdajooauK7lB9xhd5CtN2Q+wQ02COTRS91S6f/
	iCORN1mUaTywfOdRd2lbv2c99p+Rue3xIRB1ohiabD00XV8TsW7Y6nzT7hZH70o4EJhw73oYZTN
	4KG4yWRcjfQ1Ns8BC1HMEVb0T64yt0Ld63h1htL8G1QYdulznVfWgZbPcIfWf8SEEIYDIBr1yce
	tR0ggGr3Rn0euwwxRf3k12IszxjT1ZDBnEIPp3PI6zEepMnUma0gZdawlmHXkewv+BbUg1KM=
X-Received: by 2002:a05:6122:c2c2:10b0:5ec:b706:37e0 with SMTP id 71dfb90a1353d-5ee8ae3e277mr21982454e0c.1.1796037314226;
        Mon, 30 Nov 2026 03:15:14 -0800 (PST)
X-Received: by 2002:a05:6122:c2c2:10b0:5ec:b706:37e0 with SMTP id 71dfb90a1353d-5ee8ae3e277mr21982439e0c.1.1796037313782;
        Mon, 30 Nov 2026 03:15:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc42easm1139115566b.60.2026.11.30.03.15.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:15:13 -0800 (PST)
Message-ID: <9b728dd9-d20d-47b2-bac8-491c90e1e8d7@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:15:10 +0100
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
Subject: Re: [PATCH] thermal: qcom: tsens: Fix potential repeated removal of
 shared debugfs root
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261120173533.3924126-1-liguangshuo@mail.sdu.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120173533.3924126-1-liguangshuo@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NCBTYWx0ZWRfX5AH76LjpvL+/
 L5GW/P7cm60mUDbeqi77HUkiqKlMl8fH3WKZ+CyyePv/ZYir6/nq2fN56t+zI4WEA4fzAPO+Xwk
 jRG4N9jVTFuOfPV/4l9d50PbibBV/Bcl0HH/q8Vk4YwztDof+liVz9VX21eadzQF3CwMk4daxtC
 kgE8TpIp5PrIV437Uy50IgCZFh+rWvApkEa+RxiZ6KslUelsYq1lJVBvxcQ8kwzf2RuUwhEqJ2U
 GdUHeYqq2nFSxPDDwFhY4n3dSZBjrvg5uUdbUImTACwU5TPuFVSByYaQ/OdX+x7D7vmK25bhXJE
 z1lZl/2FngK06uOV0kb5AV3AeU+8UkM0tyDnk1scl/NNPR/thdAj2s42ZVtczDMbH/B8UtewM5V
 GuermisexefZKLjXGlfOc8C0Il8kFvHePk0feARrIEMOUC9CvuLXBTdUgSWSZdgPP4CSv18HIaA
 hzE4nAIsefDzt7kfF8g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NCBTYWx0ZWRfX32FIZWkwbCiM
 hHD7AJluTDPmgRWRmUwqTfvBGs3NjCN237U0i6SgdfCG4ifpuWxJi3f5tKMz4YVp3c3Fyv6ZVRc
 Ud1xlEV8u5pI/RtbyaWwuzB1gqjhyek=
X-Proofpoint-ORIG-GUID: Bg1wk9pm1GP_8tC79lFJcZVJsc88VW_Q
X-Proofpoint-GUID: Bg1wk9pm1GP_8tC79lFJcZVJsc88VW_Q
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d5ac2 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=AFDIIiyOeM0HI59_YTIA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300044

On 11/20/26 6:35 PM, Guangshuo Li wrote:
> Each TSENS instance stores the same debugfs root and removes it during
> teardown. Removing one instance therefore removes the files of its
> peers, and subsequent removal operates on the same root again.
> 
> Own the root at driver initialization and exit. Each instance only
> removes its own directory, leaving the shared root to the driver.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 7c938f4837ab ("drivers: thermal: tsens: Add debugfs support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
