Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832998;
	b=o2yOS+ga8K+pCjN62bodbOu8us8KNyRb2SevHtzjJIlzu+6L5TptNiaw0f3oCA1vHkV5
	 EV9LEeDX0Fi8l8mzMJX0ZjpX60398J82ICchHgce+AcNoPzErO2XgXffAbuBX2YQ5X5RX
	 hcZOkXxtcDMNUd4yJbbrG0tzzANvod5DxaXpguolOQLjtwEn9wf2O+kfE2woqKQ4+aBoF
	 N+45pm4zzTwLIDcqBEYtoOzrlpMfs4cfoeeiz3vaJKr7BJfEx2Plu/CKOnEpc9UfNnm2z
	 yxrvzLxBWcNE+MfRYSkk5Z3Kp7pwshSPtc7bhyQx7pkDz1HR+YHaeftuCTEA16f8dLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832998;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GNhNg0hEv10FvujPtxtuJ5OiNJQj3ywejE4TXtqIM9s=;
	b=KwptmjhnLSaquvyYBnS+DUt0sL5rZWUcIfySnc2oYzVfv9Ex3q7ujNq9GR2DqQKli8gv
	 a1IPxA1iDwcXBIgr9T0Jp/fqrGw0t7nN+JSq3iA15lYKlZK+h+uQPC730vfyZBVTT5xOm
	 CGGJIcj632vCkCDZ0uk7S030Q/mXaKXobHdzZQ0XZdR7hoGPC5y1W++3BBMPlsLYdB8p9
	 Pb+hBhCnXh2qq5d+T+33Njcmsa1Zw2hxFj0kFWejGJH2svrTmRAaPNG1dBhfpJWlxjjaB
	 ackeqjopcFnw8yGSyNn+Qf1dJLmI7CSMfoLs4IY3iWwQoA+zPk/uM2YUMRSgIXOwyKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VGW2uw24;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=db4NUzzH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3AEA606A33E
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 16:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3AEA606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VGW2uw24;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=db4NUzzH
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9G29503665877
	for <stable@vger.kernel.org>; Wed, 9 Dec 2026 16:16:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GNhNg0hEv10FvujPtxtuJ5OiNJQj3ywejE4TXtqIM9s=; b=VGW2uw24qlvwWMWF
	ilsJMmx4oriwcUPZL2zDBEyRh98o/jN7wJ9fljU3zsjxBo5oMRdzoVONOHUpdENG
	JHfZa084D8Jd4+0LNf5OsPuvs1uSF0YuFV47fRyW9qzJVWHvtaluA9BORW2WnDXl
	ipDvEf7K6xMUVknpyre/5ynjbi+JqB+ONj2QOkC/7QtWHWsQeK/Whc4s1HtHZtti
	Kui5G5zIqSCxwieFOK5hnq0LsC7pxYfYwuEaooU6zWG2Kr9YvGtOP5ZjIwNDwarS
	c/z5YZFRZCdd87Nq4OEfT3IjwuxDJVVnYv/eorW8U6xtwyRWVozdupF1tvvbC1gB
	I2fLfQ==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9abnu1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 09 Dec 2026 16:16:36 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f04ab90a90so77167e0c.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 08:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796832996; x=1797437796; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GNhNg0hEv10FvujPtxtuJ5OiNJQj3ywejE4TXtqIM9s=;
        b=db4NUzzHc3T5Bjq9CGib4Cg5sScbRAsv44+gCKHGxZPmr9OP25Ko9e2hwYk/wFxNsc
         no1zRWZkV8tKZBy03Tj/GsnhnWWatTkA3FTDAwLtha9Gtxn0de72MWO3HB/0zM4TrT/1
         6iVN/cJzRfgAv+eMn3DEZQTPbaWgr3DGR2wsUaDAY22IbENlhwc9VpgXV8xasF82nxqg
         RMJCPUEvqV2vOyUFbXm/8+T5oPpKfN2ZMFpoaGTh+bosEXNZ5HRk3tgu7nQU+tLkmmEe
         9hVGP5OmQ4GqPhE7Mnxcxlyl7vwTFXTdcl8kgQkqRrs8z5ZOoyKoYaoJCSJA6CnBR9fS
         6FVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832996; x=1797437796;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GNhNg0hEv10FvujPtxtuJ5OiNJQj3ywejE4TXtqIM9s=;
        b=wHVcwkOjpS5HmHWhErM1AgD4XWi8jsT6Hhn5VFHy9uWpPRrRbPo8iuD6tokQZ0h8+O
         qiX649ckCJD+ku2qgGPKSh65rC5OIZwr4wcQUa/yqlRdfpIofLkn+5MsPiO4fbAQ/LG+
         0ZpK1aLtpZ857fXs2OVC5Nfj3P0gxJ/QViTdUc7EbC91Xd6BF0Up4kSZAV1A3044eREh
         fQ72cM4xw6ZqFmchn42Hb4CjU9tb0sqchHVzkebVnVeQbMRRElxQtu3nOx+ELSE9bJlw
         kvY/lXLuaaGqx5mfGZKPCG3f9lu8DzywS/dxcrHfIaSicONJrqO7CY3pyqoO2i4hZdvL
         jtig==
X-Forwarded-Encrypted: i=1; AL+hErHGQ6+1g6obEHQbe8BbAsiSOIDBhKq/8BaSNf4kFZUFQJj9HUsEv/hgCUCpswIuWQPVkq+iJ8c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIAtJ0NxEXJs0AaMZXl55yMcMGo+gWWcdMLAKKeJirgEP9lnnQ
	g64suQpvtJ0fQ8bYRNRkyGJwRlKO7rZPe/A7ULOO1emwo0qQFMDyMBNrCT/vLVxP2OhPXU+4GJG
	x6cseXFsPceFGYKxVaj094reqfSkeQBaPE5rQKXPdjaS0MsHR+u8MPws0toM=
X-Gm-Gg: AZFdTZdICygJeAYXet06J4U7IrIzsB3hc9tVnfN8TISWslpqHJKYSusd31bpkR4Gkqn
	eVoXXMVqKNQjQzTowzgLMNrzp2UHZAiaORFjNyMeQad5dioJSwDhuIsZnDEc0MFZZdeyaeH6oh3
	EuwAcj3adMYDQFbIfigsNOvUYQcucGUr9e0EdFdgJWcsc+pKnB4sETXwkdxWjXovBt8bX+668Rd
	RoJhDiOExP2nQZu21VndwJJLtTRpzFlcH/3QafVrc8KxVu5UmOw1ICQS1XAIEUl/czC5RmVKdyd
	jgp7EMt6/mWI69XvSHdYk735hJ9qvFl1WkNWS6e42mbRBbGvSu5rLiZPMWT0YZ1eqjhFkRMSghN
	7csNOwZU6ffM2iIZ7ckwGBkDQbsiyQNtXCCuDso0CzCj9Lf0xrw7sQh7nIHqO1ne6l5JOkA==
X-Received: by 2002:a05:6102:6818:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7db4fd0d665mr1057043137.0.1796832996008;
        Wed, 09 Dec 2026 08:16:36 -0800 (PST)
X-Received: by 2002:a05:6102:6818:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7db4fd0d665mr1056991137.0.1796832995482;
        Wed, 09 Dec 2026 08:16:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be65e250cdsm803268a12.4.2026.12.09.08.16.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:16:34 -0800 (PST)
Message-ID: <2cf67d82-7823-43b7-bcf5-57351b6a4b95@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 17:16:31 +0100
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
Subject: Re: [PATCH 4/4] remoteproc: qcom: Fix bounds check in
 wcnss_da_to_va()
To: Atul Akella <atul.akella@gmail.com>, andersson@kernel.org,
        mathieu.poirier@linaro.org, sibi.sankar@oss.qualcomm.com,
        quic_srichara@quicinc.com
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261106184312.100-1-atul.akella@gmail.com>
 <20261106184312.100-5-atul.akella@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261106184312.100-5-atul.akella@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b197ee4 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=E4ycadI1TCjYcBWHacUA:9
 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-ORIG-GUID: nmMo-7czEMfEPADpRtKC0XuiQ6LdNGgv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfX8vukVDqAkuSU
 TyzrmacLznk6SvLOZTg+ICSvNJ4o+EGvQ4tbQ4ztitO+A3TMijavsxbKPbzJiWw9Ul2kuohVek6
 geUzzGL/GefGmUfNrlTMuiu/qxs0XdYcHSPnMJjz1+WmvI95K9g7r61WqlayXt0FvZ4j2cpv3Lu
 xEzm/WGHI1xWzlGpOpll7kWjXa1hjeoPNtIG3OL3vc6c0yP3GWw8GDM4iJxchCN6JWcdf34qc6h
 wzA4yGCGKIKz2Y9VVGu4pOF+6ClkHRR/J9Yhkr1uRQJyF3KwmHz77gLqIbtyiv1HKpyCnsoENA1
 xUSMzzuPKw47Wgw6sVwxe1BnsIqeGkaIhVzmpPgaZMCNK0/o2Yko8Xtu2V1jqv7P+yzMO2Y1rxq
 B7XEBbQBg6Q40lsDT/0JDT/QHrLnzZWvpRcJ0HjmfX8poGAguBQDxy5+LFKgu7+9aQ+PrgA2PNn
 lPCC2Z3OmWuBnfpw3sw==
X-Proofpoint-GUID: nmMo-7czEMfEPADpRtKC0XuiQ6LdNGgv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfX3qkfSXVDMFeF
 2yzV8ZjCucCsL6IjJXqGFFZW2I/UImbz5pTkBokEun6xXKevOaolwGV17JVqMpcyk+Pm0lwub+r
 067xGmNrq5xiItdweUOaOMcspkUqt/I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090060

On 11/6/26 7:43 PM, Atul Akella wrote:
> offset is calculated as da - wcnss->mem_reloc and stored in a
> 32 bit signed int, while da and wcnss->mem_reloc are both u64.
> For a sufficiently small da, the 64bit difference is truncated
> into the 32 bit int, bypassing the offset < 0 underflow check
> with a small positive value. Additionally, offset + len >
> wcnss->mem_size can itself overflow when offset and len are both
> large, providing a second bypass.
> 
> da and len come from firmware's ELF program headers via
> rproc_da_to_va(), and the result is used by the ELF loader
> to write firmware segments, so a malformed firmware image can
> cause writes outside the carveout.
> 
> Rewrite the bounds check entirely in u64 arithmetic. Reject
> underflow before computing offset (da < wcnss->mem_reloc).
> Replace the addition based overflow check with a
> subtraction based one (len > wcnss->mem_size - offset) so no
> intermediate sum can wrap.
> 
> Fixes: aed361adca9f ("remoteproc: qcom: Introduce WCNSS peripheral image loader")
> Cc: stable@vger.kernel.org
> Signed-off-by: Atul Akella <atul.akella@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
