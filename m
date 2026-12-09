Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832888;
	b=BoMxD77+LKyAylqHP1D9yFqAdcOC2SCVJOesZ2F3LTOEY0Yk8M9J99/4IT7hyy8Tt9Gq
	 W3G7oihpZEzrjgshiGNn8CnU0FZ3ndDi0YHZzREBmFrRCfPiNWRWyeOhoCYhK0o9jNDt0
	 4MzXF7iK0aQPYWzxF0nDZ/IIn2Ahi9/9JuvQKc9da9NP/FKaQZftkQ+m4KZzX36w1kvmk
	 ReI9PV8UFMGWma2FFPHPO4kMLbcmPYN3WgcrZ+l3Y5bHqKK0qArr8kqdYdYiLwf+uo1ya
	 QF7mceyh6rxAFUQWU6kdmk5fxWORtzwOPMAlL/AxCjrtjL9mdn5yY27o4DmR6cuaEbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832888;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KPcBdRa48kHE07gXk8wLFdWNH3K2+BKykHlrV7ul98E=;
	b=GL1SKhUSNGR5YJ0o88Cz/3TBNNTFNiPP3WxWzC7J6dEYjh1dHwLYEsXIfcc72r4MC4Zb
	 mp/6Hpzt/fLvb5j7mma4FYszHXi5zcQBjZ2firbgVtvP1sxKBRhL8k9GslJurYrjl9D4D
	 ZnYY1mz2AeHXwCU+8qZvKw8sBTxfQGzwUgRj03LbhlTnykXVt/XiAYOcN96rZeiNuie+7
	 KY8r5vAAsoueG+CwtMgHdwhkpvW7y/zRDZ1qRTB1NlQFz3fUXS+eL7qFTXJxUpcJJhwsN
	 nw+4L6xynv78EDDHFuL1HKg4t2tLRUE0BqZBWpUkOj4KYDPeTBFzRRPzW/aA+YbtXRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KmVdg3AL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SOL5rUEx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3179A606A330
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 16:14:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3179A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KmVdg3AL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SOL5rUEx
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Edm9N1658280
	for <stable@vger.kernel.org>; Wed, 9 Dec 2026 16:14:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KPcBdRa48kHE07gXk8wLFdWNH3K2+BKykHlrV7ul98E=; b=KmVdg3ALAEkG/mMB
	rachLe0KzpUwd3DAUF47xk+XVRwjPwCOSmEm8mQ8BZn9ETBG4oOX+E848eyGSL1d
	swUf9fKEQtRHl5+hYeelWPTkEm0jMVCw3CkGvOBq+yhJoXJf+XzVkqtMEzc/S93B
	omk4p15FqBIiudIoplAWdYgAkxOrEJOQrVkb9DcJZcM++ErQM1CI+TtQqkoPhLtK
	+6gf78uFgSmMdO9t2r34TXMLf0mQ5fT9Z2eGpGUnm5k9VJe0Mk+RZZyA5J6FCObY
	3FsmuofC/2CqWvfiJPeBSJoE9D70F8gMgIkvT72LUUax9qm/V5mYY9ENoWVpey62
	KIFfGg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv8hpr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 09 Dec 2026 16:14:47 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-77f133855b9so55566137.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 08:14:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796832886; x=1797437686; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KPcBdRa48kHE07gXk8wLFdWNH3K2+BKykHlrV7ul98E=;
        b=SOL5rUExujlIzaJ9Wkl1h22qpbd5trjbat6T1vKhHcFF4o4jdUgReYkPftnqGThC+C
         dnQwFlXrl74NSS3aX0Sblb7j1RMrVA4VJMo+5fXRAXxsFtG6y9XRZE5E+Baga2NEcn3c
         g0dvsyegKZJGG8d0jGuMsQXajXhUhR4uLgWqvBHgw5oKPXhqCBEbiVPIJR6A6kx72smr
         1Cq+WFrdC+p9ADbVkf42pxxBbeVBhLzp96QMrZb64Sd1bfTjas9mWnDgbNVDgvJo29i3
         3JHaZ08S0qJToHpGImpjz9iwNe0NmUUr7+QhSFxWI/isTq3wQOvuoE+ucF4m+BzlW3An
         FJBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832886; x=1797437686;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KPcBdRa48kHE07gXk8wLFdWNH3K2+BKykHlrV7ul98E=;
        b=YAV2lnJkdRkgVPwn2PFNsp0UInSvz6YqLqNr5u4Ux5sG8lfWsKJaGK7IOThcSfQOaV
         3gCY30OGEyC/xpmTPTWsAv3DbpjQAIFbWH7AgLYfGAUOX381i3XX37HkSdAY/ug4Uv3+
         zD1GWxamXZkc1plHwByPTalQAbRoSHmiU72GfZMyVwN+TPxo0u1vmPdAIhFT6xDXmrzv
         2C2wShh1JJzaLIFDYetDQBIwSCiC3UbWqWy3w7zDxwjEW/TnZ1zK/Zeqh4uZkxza/sFJ
         xKoBHBP+bGo9r1x1UAilJwSWJx6+L0OWDdi/bfWUtR7m5rmmrrknUqryUSsBWkVHKkUr
         izPA==
X-Forwarded-Encrypted: i=1; AL+hErGFQQc3z8pYViO8J3sSLwPu05g/ghsgwPVVZ0/27sB/LrZm4gqDG8mn7QSLpN1JpH370VioOAY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKftyFTq3JimB5qgkTJjlyfIsjCdFI03+Ho4tAOXsxl+bBHNPF
	3l6UPy/JtNsqNrBjspA/5/MktL/zYMoB/M5g/no3eH527HzCBWHrYiT4AclhUMbjCUWQCdcrXKF
	UukGUN/nHGO6TGOQgAilWEXyzoBrlazSmGyDlzecOJQdWY3DSVBvHxptNMg8=
X-Gm-Gg: AZFdTZesA466HWsxWaAEgaLaNrYVp+m87uvHgOJmVal4zzz1a5YMeJLNIzj55opjwiU
	tFWSOfrazN1xiXtj1Vk9N3oZFc7BqkifFy7O6dgvzL5Y3P1vLreYCbMjjrLRMEmiWYkGrmtojmg
	swBU99yfFG7VcJltEqqnHql2yiEIl555IeEuoHVGBcFhAaq8AcuZVa1eKjFTA0FrG3j5n4/kgHX
	BLtyKVXv+Pr5qJKM0XbnPsZaSboDrE5aqOTk8XmHJReycs1n3vbaefWLjpYOzrIqLPr9nb44Puj
	ZyZMhB42DEOZNaa6VipuVoyIwLCoUfAvSbLIJTHQbgV3PZDCmosnzYR0zUnflAWbVbF4nQsuXz0
	ZLI5zFKdw0QcZQWH7tGhVmV3jD6dhALVp4sWSFuBiS6lB/RpFV16wDGZrPf67QoMfSzO4Pw==
X-Received: by 2002:a05:6122:290e:b0:5f0:4bdf:8088 with SMTP id 71dfb90a1353d-5f0566112bbmr1108624e0c.2.1796832886256;
        Wed, 09 Dec 2026 08:14:46 -0800 (PST)
X-Received: by 2002:a05:6122:290e:b0:5f0:4bdf:8088 with SMTP id 71dfb90a1353d-5f0566112bbmr1108579e0c.2.1796832885817;
        Wed, 09 Dec 2026 08:14:45 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7ce1sm91426266b.39.2026.12.09.08.14.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:14:45 -0800 (PST)
Message-ID: <4e5a3fbf-0056-4645-af2c-da32afb54aec@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 17:14:43 +0100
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
Subject: Re: [PATCH 2/4] remoteproc: qcom: Fix bounds check in
 qcom_pas_da_to_va()
To: Atul Akella <atul.akella@gmail.com>, andersson@kernel.org,
        mathieu.poirier@linaro.org, sibi.sankar@oss.qualcomm.com,
        quic_srichara@quicinc.com
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261106184312.100-1-atul.akella@gmail.com>
 <20261106184312.100-3-atul.akella@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261106184312.100-3-atul.akella@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfX1dO9yBxSUfaU
 rKRBMZn0To+HEVtH2aW3MF/41E09JeYAh88AaaFRcyAQ6bf3J7nX23kpQd6d0XFBKN7TJHX82Z/
 NETQ/Gsn4N34QujZSdT02TQwFCKTzx8=
X-Proofpoint-ORIG-GUID: QKMVP4pVpAKcdD4tqRGE3BHapcxEr_3I
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b197e77 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=E4ycadI1TCjYcBWHacUA:9
 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-GUID: QKMVP4pVpAKcdD4tqRGE3BHapcxEr_3I
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfX7oi2UUjHy1QQ
 ZQAXQ0CMC/rwvHNdj1UzdnJ/zcR+ruasx/utdLjVN/CEbTCdT+JYXu+113hGY8ezF7TM/qdogWA
 ovLOjxw0udcSUm/gwbfhDxHeoWr0HxvBzmSkk8kIDl4oiJXtr3Z3HP8hTNQOmcYGSfzOaW9hhGi
 tgBDwCx0DF5rGQlFJ1gLYJr4MoGhCEhciGt8+U3Cf3Lc8UW9g4VNsmAz6mf7UeGyKHSLRGPIIVq
 eaztDicPB2x6CdLC4q1xJCbErfsBzJJteA6DwyOXnNhKF+PDEQKRjdsIUYe1aqJNBuN2YUQY3Wc
 2MfduZOekluNA9ki+IPzmWtPl4Mi/iF3PJJ93YXfq4bE7DDHv1T1hdPWzv0ccrOJiINiDnJjucw
 mZT99wt799azat8qSHsFtUWoi/BQxVD2L4apMP+uMJjwyFmEgddPKCShZZNjNfdJe7JqDpvAsMt
 uDo10rqimqcWlj82VfA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090060

On 11/6/26 7:43 PM, Atul Akella wrote:
> offset is calculated as da - pas->mem_reloc and stored in a
> 32 bit signed int, while da and pas->mem_reloc are both u64.
> For a sufficiently small da, the 64bit difference is truncated
> into the 32 bit int, bypassing the offset < 0 underflow check
> with a small positive value. Additionally, offset + len >
> pas->mem_size can itself overflow when offset and len are both
> large, providing a second bypass.
> 
> da and len come from firmware's ELF program headers via
> rproc_da_to_va(), and the result is used by the ELF loader
> to write firmware segments, so a malformed firmware image can
> cause writes outside the carveout.
> 
> Rewrite the bounds check entirely in u64 arithmetic. Reject
> underflow before computing offset (da < pas->mem_reloc).
> Replace the addition based overflow check with a
> subtraction based one (len > pas->mem_size - offset) so no
> intermediate sum can wrap.
> 
> Fixes: b9e718e950c3 ("remoteproc: Introduce Qualcomm ADSP PIL")
> Cc: stable@vger.kernel.org
> Signed-off-by: Atul Akella <atul.akella@gmail.com>
> ---

https://lore.kernel.org/linux-arm-msm/20260921-b4-q6v5_address_truncation_fixes_upstream-v1-1-f19b4b947bba@oss.qualcomm.com/

Konrad
