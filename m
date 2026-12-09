Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831453;
	b=r/hFJxVkK4nagqLt6DQ4bRj5apiyHE6tBPfFGCz48dRnOtMCkC62Nfk+Gqu2cp5mDDcr
	 u2aB3lcz5vw+VHySdwRQDaWiKiA64AUc/XxF4LYTZXVsxrmprb0j4gKdWpJPOznkjthTd
	 Ly9ceRci+VCaeIVkEM4CS0t+esJIviak3Lux6tft6VFjtaSJiKT4Gcu+d2Ch0kgR5YIJP
	 zSnAyjieo+r8UDucgPA86QLpmM4rbjL7CQdrBBQJik5XO2l6rVD7EHzdiwRbSx64EI3Vs
	 hCCOMjlhVPHJJ+wBnRrGeYAxQsz7Eg7em9SZvGKKoYS1zL/yMWsGf8NSFKJWF55r2cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831453;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uGxKWk24fAue+eMEgUM3DuRBCZb0OIkk3yX64KjgkgA=;
	b=TFAOirAinHimhzPeytUoatss7p2OKeccivETlOdiuKerERw5xGF6mkGx9E0AV1N6bFD/
	 SAppbaXEtFWQ3z1niedQQgd/BO4/UlT0j/7wK2iaLybjpKVJYOirRr9AC510XEfb/edhM
	 AM8v0ak3b7nzzRA2EKYdg84r0E7QtygIB1oi3gt0k+jA2TlCKgTOUuQyAIqJKT483U6yA
	 Wsm15ulyj+5AkNUQbb//4rBCBnNaHE8eLfcrrNyUPBIAYJA7DgSXs9lWFV2rIkvRhhIf/
	 9iupuJ+vy94lDw0dCkxnPvGNHK16I55dxhRQdAAcF+KjVkmU/a7wd+1dgDNvE/UohRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZAicxbLN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RXRoZnUN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFAE0606A682
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 15:50:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFAE0606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZAicxbLN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RXRoZnUN
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASR0j3665738
	for <stable@vger.kernel.org>; Wed, 9 Dec 2026 15:50:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uGxKWk24fAue+eMEgUM3DuRBCZb0OIkk3yX64KjgkgA=; b=ZAicxbLN8MnOWDS/
	QQoL33sxNtU3+hHfjaHfkbkLhbCvG3g7c+aJC1W7o1Lvz5I2nysPNTuaVl688XOM
	G9gqjcmzRW+aZdN6REURLhVzVZOCGRSq3K0CAcIvddCFp1GmPgYxTY4NVqIJgs40
	RTrXiFLmMJZUr1o3jemTdijBfbq6OSA7Y3r4HLhg9YTVL0S8Lr3AywmSOf768QJf
	SB4IBn89DBrP/1bHrmcb+55rvsQL2i3QxiHeEqD2+3PoE2KJVC1qvhP9ilBINkV9
	fC1VYrkyrZFPCHv7gNpsyn+vB1lp+tMJINIcrLvG2z5vJrNLbau3cvPO+SU/WcNI
	MKeE8g==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9abhan-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 09 Dec 2026 15:50:52 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e7c8ba388so2313301cf.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 07:50:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796831452; x=1797436252; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uGxKWk24fAue+eMEgUM3DuRBCZb0OIkk3yX64KjgkgA=;
        b=RXRoZnUNdi4dNOZpjCNcRmm/kJBxDCg+wj3WmWeISc+zgXneUQSBi4KUmiS3vy9hdb
         WIVZ54guHVEgB8OQv1VikK9pTN/W3tivKF0Y0B/CSuzpxi7WpJ9SUgORbboASdWHiDfy
         gEETAH55gMz6SQyWpSL0W37o85N5BPXzJUMjAZw4A/4Rj3B70CFOHldZGcniCKQBSPus
         VHNQuzDCsw++ht9E2esEuNbc/uf90NhMxqJ8rWl2m7NkPSyC4x/SPdElSHNbO/8FCAdc
         f1CAft5E+NXsWsjwQ590f56iieH+8DT+3AVWsH5LacasIpYXpJRnvmf9sLzg/ervVGtp
         XGpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831452; x=1797436252;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uGxKWk24fAue+eMEgUM3DuRBCZb0OIkk3yX64KjgkgA=;
        b=JPyyaibfllpYw6QTZwnAKOv1L35JUu55VrIqEHUW7lup1iAnZhKdn2KsNnOXojM+4O
         oCPYxt7KjNIrmTJIa7BGPCDyVdqXvo+J6Xk9BC0PohHZjiVWY7bezrkhsWh7e8PC50rf
         hjcckL5Py3vsEFJ7cLZ0FT1mDePEnjSxoMb64pkzHLLhn0F88wDfwNWRlXkqqpnp6AuQ
         viAlYY3GbpeBfGeqc6Nrq/o2aRCZg8EuOIcQZbqANaLNOR8UHV5DTHTcqkSNcSguX3Ec
         V+OZQCRfUJI9qCHheR5fLmXLs7hTxHb0xOCrB+uBbR/PN1ceNZkweGFLcodNV451sVis
         ujuw==
X-Forwarded-Encrypted: i=1; AL+hErH3U7d4uRcXvoviGZT3W+o2En+5XQxXC+8Hctd+S0ZzLxvp1WiA7dR4+QT1/Mgt/UKPZuF5zqE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDHef4kq/buNtlGzobvfvifI2nEPeRJwVG3Yx7qLqg3slV8RyA
	OVo6L5NqeLrBFbZPto8qyY3+yzrb1Ko8BJfdSPWymG/L1zEGObear6yHr+PBj5Vn7ChijGBFvo/
	HrNaIOVXF+ou4aVywgjofsZYHVjuIpJtz8r6NLlBCeT+BB4Pa5jDINqg9hCQ=
X-Gm-Gg: AZFdTZefCSvYdKKs1IxKPkau4e8xMot8MxCSE+AWptA2On+aF5fn2b/kJ4ROQ9X5Hwb
	yhJY+cdrTNFnsx6OlmptF/m8ljNnV33foR+NOnON1LRlcgiy6yz9uFCqvAYz/AnI4A3hPTbGhLR
	ypXcX7ZtoGTGdzi5oizyTUUCsSPfhD2yLpKsIMaSRl9Oy1pwMEK0VN39/93uMRCVtUd8RxEcSIn
	cVLaPzPGa5Tn7StWvqFkAVlEHUI/q3RqRXoxVRA1eolSVmcYAg2PpgFZxko567T5ZEs9aywfpkD
	TnYTLrODR0p/zwOdaMfZ2toAQ/SGKg6VmNrVNnBH/4B0Pt4SjB/wgHFcVaVe/fXFntQgYJ/w/7x
	bgEn0aqcE/t1Ha72lfcwXjKEWakYs0jzdAmIGDWDaTZUdUy8zv2tYGv0VCgFTsxIIs4eUXg==
X-Received: by 2002:a05:622a:e116:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e7d93bc91mr40990891cf.1.1796831451451;
        Wed, 09 Dec 2026 07:50:51 -0800 (PST)
X-Received: by 2002:a05:622a:e116:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e7d93bc91mr40990381cf.1.1796831450914;
        Wed, 09 Dec 2026 07:50:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7c25sm90932866b.33.2026.12.09.07.50.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 07:50:50 -0800 (PST)
Message-ID: <f6e937f7-89f6-42c3-917b-eea5bf989936@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 16:50:47 +0100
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
Subject: Re: [PATCH] soc: qcom: llcc-qcom: reset global drv_data on IRQ lookup
 failure
To: Elkin Cruz <elkin@google.com>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        llvm@lists.linux.dev, irogers@google.com, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
References: <20261208234604.1914264-1-elkin@google.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208234604.1914264-1-elkin@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b1978dc cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=1XWaLZrsAAAA:8 a=EUspDBNiAAAA:8 a=kGLJNCJRpUMKqb5lr-sA:9
 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: OHEHH1ZDtJe5FJ1CcS79l1nk5NCAvzQJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfX5+jTZIWckrhf
 0mY3d+2jXHtVKpgP21F0IacrMLxeScGURUgDGz8EIXsC0E2uQnsmbKbb6brTegkBCit46LGrgcZ
 fmZLtGzP7MJWNa117Va1cXx569ciUENQJNa+r/SgFVtF7nUr/ifB64eu2iKvU84SQGwnNURmloh
 wwuV/FvSZfmIwV/30U3A8wuyiz9Ghox5UExNbRbRSmoowVd3t1zsScehwzavmr5Lha7eHxz4m7d
 +3B2Wy5suz18bCGQvPZI1O0Tk+/PqyC/IIDxRx2lir9JaOb1Xopak8DALvVKvVlosDXbuvQPyqR
 q6RR5AuUNAc3hjldizuzJ8Da+ADogTULLFuZV98vL/qgV5uQIP7bfx0LSu+9HPP6t7+paWktldu
 0TPFIGuFFifINArbd8zn3EdDAfZ6Dw==
X-Proofpoint-GUID: OHEHH1ZDtJe5FJ1CcS79l1nk5NCAvzQJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfXwzUqDe3ecGp4
 GItlm/G0XJXbqBPn+ViBQbJvihuaaxRn6vBFGiMSyVgV1C2sX4tCRvEPDuNg2HafvDNRXaUSUpr
 inY73WIuobPmghSOIxOM4h+IIHvw6hI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 adultscore=0 suspectscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612090058

On 12/9/26 12:46 AM, Elkin Cruz wrote:
> In qcom_llcc_probe(), if platform_get_irq_optional() fails with an error
> other than -ENXIO (for example -EPROBE_DEFER), probe returns directly
> instead of jumping to the err label. Because devres frees the allocated
> llcc_drv_data on probe failure, the global drv_data pointer is left
> dangling at freed memory: subsequent llcc_slice_getd() calls hit a
> use-after-free, and deferred probe retries fail immediately with -EBUSY
> at the if (!IS_ERR(drv_data)) guard.
> 
> Additionally, resetting drv_data unconditionally to ERR_PTR(-ENODEV) at
> the err label turns a deferred probe into a permanent -ENODEV error for
> concurrent consumers calling llcc_slice_getd() before probe retries.
> 
> Jump to err on platform_get_irq_optional() failure and restore drv_data
> to ERR_PTR(-EPROBE_DEFER) when ret == -EPROBE_DEFER.
> 
> Fixes: c708b7141c6a ("soc: qcom: llcc-qcom: Handle errors from optional IRQ lookup")
> Fixes: 72d1cd033154 ("qcom: soc: llcc-slice: Clear the global drv_data pointer on error")
> Cc: stable@vger.kernel.org
> Signed-off-by: Elkin Cruz <elkin@google.com>
> ---
> 
> I am trying out new Clang static analysis checks for kernel bug
> classes, and they flagged this code as possibly buggy. The findings
> were triaged/fixed and commit descriptions were drafted with help of AI,
> then checked against linux-next (not runtime-tested on hardware).
> 
> Thanks,
> Elkin
> 
>  drivers/soc/qcom/llcc-qcom.c | 10 ++++++----
>  1 file changed, 6 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/soc/qcom/llcc-qcom.c b/drivers/soc/qcom/llcc-qcom.c
> index d0d83a317adf..74ff016e9cd0 100644
> --- a/drivers/soc/qcom/llcc-qcom.c
> +++ b/drivers/soc/qcom/llcc-qcom.c
> @@ -5877,9 +5877,11 @@ static int qcom_llcc_probe(struct platform_device *pdev)
>  	}
>  
>  	drv_data->ecc_irq = platform_get_irq_optional(pdev, 0);
> -	if (drv_data->ecc_irq < 0 && drv_data->ecc_irq != -ENXIO)
> -		return dev_err_probe(&pdev->dev, drv_data->ecc_irq,
> -				     "failed to get IRQ resource\n");
> +	if (drv_data->ecc_irq < 0 && drv_data->ecc_irq != -ENXIO) {
> +		ret = dev_err_probe(&pdev->dev, drv_data->ecc_irq,
> +				    "failed to get IRQ resource\n");
> +		goto err;
> +	}
>  
>  	drv_data->edac_reg_offset = cfg->edac_reg_offset;
>  	drv_data->ecc_irq_configured = cfg->irq_configured;
> @@ -5909,7 +5911,7 @@ static int qcom_llcc_probe(struct platform_device *pdev)
>  
>  	return 0;
>  err:
> -	drv_data = ERR_PTR(-ENODEV);
> +	drv_data = ERR_PTR(ret == -EPROBE_DEFER ? -EPROBE_DEFER : -ENODEV);

nit:

foo ? foo : bar

can be written as

foo ?: bar

otherwise

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
