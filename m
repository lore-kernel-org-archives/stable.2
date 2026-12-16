Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415240;
	b=iKbMOtTYrplZn2TJDqDWsFbud/DSOe4GZYMMmRm+Z9JpDOyznNiJSdl0sa/fHk6cohhX
	 CG2PCNHnALc/EzylhzH9Zzxu19twZVfh+qVQOOT9i4GpcnNL2/Lk/Id49ybmHy1fG1M8g
	 0K16hECClIBEbnxx4u5f7SBdk8zG7x19o56UCJHwixFdwpDFg1mmt5q3tKiGPu828wgTL
	 8AuUNZg4QBjRtf/Ks8l1hKyTgqbi2bJEk0ZFXxrccOzXYRCMoBM8KjivgPOWlP5c7Dky3
	 3kcMX1kG/cRdoas5b+/QCZ6NWLeJgymjtUaN3wU+trZBPATfC3vy87GNxSduFgq3pzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415240;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ANhGxhZv4FLq0F//J9QKhER4R9Dt/lQmDiHfHwVOqBY=;
	b=KBoJxPZHyI14MtT4yKlZCFRvXfdwEo35IO8OLNEYibikn3vf+SHw7MwCrgPcNSGUsOSE
	 QENI+eT3EyUFyJzxG4i1FYLFE6CbOREZOAupofvC/mYnuZ6xav9nCgXA1AGROwhJgNaoB
	 7lURPcad3zN2UhffOn0mXXFcLCi4GyNIiqAq0doWCy2Rw3FWxqckNp3EkOHoN7P/P6OaH
	 OhdMHRiGdTGrfdz1h86jmqflTKfrVSPwXSUbmYLNA87GrrXBs6pJYIhSyTsWQOCN/aZr0
	 egmMujN4lJgyoBqUJqTldCqLD46rnRB3wJZHh9cTyhuIkszsBYLJLlQz2TH8h9zEe7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eBwK2SUR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y6xU8ubq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5601F606A329
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 10:00:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5601F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eBwK2SUR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y6xU8ubq
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8B50P3436840
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 10:00:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ANhGxhZv4FLq0F//J9QKhER4R9Dt/lQmDiHfHwVOqBY=; b=eBwK2SURUQe4H+0S
	cn2vMB42UsDOxWFI9rVqlVpo02VbNtCfSAIgBMxJ0CC5Il4NPmjwujvJ2U8VbY08
	bba1+fC6jc8tdP29nQUBlJNzT4ANa+PDnbSmj2fdyF/ZZroj7cPWdeYPGY5HvNTy
	0nkTUWfXQLVrZDfjwh4xz2ycc2nMI4SV8qjOwALe4gjpf4dWfbp8IVYRizFN0f/Y
	guLhetGnOHGLZWvQKSJoHr5dFx4k8MSPsluis3yVM9Zdt24cT78jN7m+lHjgMGEM
	BRR6hagfXCo/Zb4s1cFM7xBZvo4syv4EB/ayG+hHKeRZIKIA4vY3tFwTlf5HJuNx
	p0uuTw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh2183-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 10:00:39 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55eafd730b4so3255491cf.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:00:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797415238; x=1798020038; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ANhGxhZv4FLq0F//J9QKhER4R9Dt/lQmDiHfHwVOqBY=;
        b=Y6xU8ubqT9lQNHOY++5Gt7HRoSlYpQmuw4rTWbN7m9LfKBI3SRfTY5i9qoZNH7FwBz
         6T6DHD1bsJldDMTDYpfmM+1T1tpxwnxQRPuaq5eroFUrS7t6c2JffeMMwuLd2/18ruVe
         7FGblUM+c+S/EU6VmiMKVVdlFUaMKkckiaRIMmATo83eEVz3RYZxWvgT5rHPDWcReZpZ
         K9k9xwZJ37Avn4gabpTHGqt+U0hKqhItlBdQ8GF9u7u8awsq9/hXEfWauKc2p9m+V0dJ
         ge8w90gN2W7abjCfJegMKEM9ZiyWIMp5lP2YSd/jZrrncd8nWa/bjr3pfq1yEL2MSztD
         dhOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415238; x=1798020038;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ANhGxhZv4FLq0F//J9QKhER4R9Dt/lQmDiHfHwVOqBY=;
        b=lL04foWCovyhQKojdliQDOKJsYgGPpekAkyl2GhpF8yYBXSkEQAUyojPweTLCWFnyo
         iS6WxWUHGiVUSpuEBNJ3kDk3gVe0FA8md6HG27pSVp/L5UmnNO5YKAy1M9/k3KidUpbQ
         ykcArJ6uUcr2duOe23xrXYf1q4qGxdhJADyOdAPQTaEBVWjqhqFUSSgHwfqCuHfgf4hr
         0qZaQa1IiXJHa3zmgU4/oFLzknjI1qHDn9iuuy82sZwUmgNf6qUT290dueFtdBHYYVpq
         iygGSnRaG+9PNlenYvNGAPGvHVOkuqCx2yJ/0Y8m7dgx3G+m29iUvnUXAWyFOEP2OB5q
         eoYA==
X-Forwarded-Encrypted: i=1; AL+hErF5ezu3V1fy7RwGIyHPWsJ96owAPTVAh4i3TEEPuae884dL7qtbViwZpT1P3BIrr2dGXdXek84=@vger.kernel.org
X-Gm-Message-State: AB4q+uED2gpstpP0jgzCpiNcABdMM7yfeGesilWRxQWNt9LcqX4c3S9E
	aFoywSQxxlcfkqs96ZjUIs8E8cx7WmTGLqpraQgsB+0r35Tk/UAwkqa4XhrlNzcHF/Uh5cgzHC9
	y4BKC+AY6D33GAnH+EU57F/eXs93yXp/NL1DyPdpQDSASBO/RpHU43/nGts4=
X-Gm-Gg: AZFdTZeWNk+tpNvI+/C3QSf3rsbgftJGypMFKMuLiXtxGkiRJtFZqYD/k7omrKeeo+q
	67rVE3x2pqid1ka9I7mUOGkes7GqFjYzx9ZXGxuG2fb1Lh9ywmcPo0B5Lo7i9ty9Gzyn9H1RzpO
	u+3oTpnBpw5sFHChEI3EvzQ5oB60JlfRqfnQzIw43S/pXHAv9erBOKj3pFjkQ1Y/q0p++MfxvgJ
	qN/Pk3RBZ10veGFg9CUXdqzmIpngp/s48av35GvQVSjuUODBJRy71YsneCEXO/7Z01Y8qgpk+KC
	89Ktnwct5CjJbKqGXt1tjRehNewqIzloqOfHZRPTuMBYMOKjSEyqe72B42Dp78PTeAtOSp/eqyY
	QHMDt5WMz5PNZTQMTQvl6Oo0eua04xDSFFpT3xUzjQqIf/Y8tn+3wn779g/3t4lhUpVIS4RvWLS
	X8FZddlw==
X-Received: by 2002:a05:622a:4c8a:b0:54d:abe1:b2bb with SMTP id d75a77b69052e-5603de29513mr34330521cf.4.1797415237848;
        Wed, 16 Dec 2026 02:00:37 -0800 (PST)
X-Received: by 2002:a05:622a:4c8a:b0:54d:abe1:b2bb with SMTP id d75a77b69052e-5603de29513mr34329771cf.4.1797415237125;
        Wed, 16 Dec 2026 02:00:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9def7e246sm5046791fa.35.2026.12.16.02.00.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:00:35 -0800 (PST)
Message-ID: <74775cd2-27b7-4b3b-9dd8-29fc68911522@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:00:33 +0100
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
Subject: Re: [PATCH] mmc: sdhci-msm: resume the controller before removing the
 host
To: arapaille@atlr-engineering.com, Adrian Hunter <adrian.hunter@intel.com>,
        Ulf Hansson <ulfh@kernel.org>
Cc: Pramod Gurav <pramod.gurav@linaro.org>, Georgi Djakov
 <djakov@kernel.org>,
        linux-mmc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org
References: <20261216-sdhci-msm-remove-rpm-v1-1-57d8069574a4@atlr-engineering.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-sdhci-msm-remove-rpm-v1-1-57d8069574a4@atlr-engineering.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: UUH62bYAeDTcDFyN8OQyIC_AMpyLHE-Q
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b226147 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=Knk3v0qlAAAA:8 a=VwQbUJbxAAAA:8 a=fd4saZVfZm9wnyv43DEA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=L2g3GqtBoyQv0ocsUjqh:22
X-Proofpoint-ORIG-GUID: UUH62bYAeDTcDFyN8OQyIC_AMpyLHE-Q
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfX2qNPMyn6y9Bd
 +tYOBioW+AagYH4ckpPJZrEM/7TTD4tXSfKJgxhGwGTtMx093FgfxhS9HXSW/EQknTQWwfxemz9
 7OBnsHmCWcjtlDTKjaaXLgta+qY4/r8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfX2LsbZQgK1tJ6
 YUtzMSoT9HIKj6BJAJawPJGaqCQSaQGXsantS6+lxquTwMjWmCfs9ln8QMz5YeJSMAqNtjwV/pR
 rw0Bbm7xyO4hMjPyr6XBvIRWK4AGzAirisGTXqNrRzpBiSMat3ZEjObiPQ7C4UF3WGmN072QzrI
 sZTfGdX1iOnhZuCQ3N4P6zaTTbT+bzZ35ZF9Cf5xjlphmr/Dhd7ygBir/sqC5FuX6gHZ+KRANH+
 4r2ldLc+eAAAdOE95OecHPtcmATJmGDjAdkDw+quYji4G5x4jBjZJbnzj50nPHWw5rau02pn80B
 w4XEMYmV0vwnR8rI+ecE/qT9CZa9sQYUokiurJjLUvQygA+6vToYkUrcsCFKSloOhmZZbQOB9gO
 QWGefX/jPUjVQcC5fboRmdNEXKAdgyYgIq55yWSRlR9CsaEVKZ0p/nK6e+0niLdYqZ6jUo/nRYL
 Ud6vdQLPmvCYyuZKhkg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160039

On 12/16/26 7:37 AM, Alexandre Rapaille via B4 Relay wrote:
> From: Alexandre Rapaille <arapaille@atlr-engineering.com>
> 
> The driver core drops its runtime PM reference before ->remove(), so an
> idle host can be suspended, clocks off, when sdhci_msm_remove() reads
> SDHCI_INT_STATUS and resets the controller. On msm8974 this unclocked
> access warm-resets the SoC.
> 
> Take the runtime PM reference first.
> 
> Fixes: 67e6db113c90 ("mmc: sdhci-msm: Add pm_runtime and system PM support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
> ---
> Tested on a Fairphone 2 (msm8974) with next-20261127, whose sdhci-msm.c
> is identical to next-20261214. The test unbinds and rebinds the driver
> of the empty, polled SD slot every 0.5 s: without the patch the board
> reset within 5 s in 3 runs out of 3; with it, 3 runs of 10 minutes
> (1574 cycles) completed with no reset and no warning.
> ---
>  drivers/mmc/host/sdhci-msm.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.c
> index 32b1bcba47d6..58c7aa52165a 100644
> --- a/drivers/mmc/host/sdhci-msm.c
> +++ b/drivers/mmc/host/sdhci-msm.c
> @@ -2925,12 +2925,13 @@ static void sdhci_msm_remove(struct platform_device *pdev)
>  	struct sdhci_host *host = platform_get_drvdata(pdev);
>  	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
>  	struct sdhci_msm_host *msm_host = sdhci_pltfm_priv(pltfm_host);
> -	int dead = (readl_relaxed(host->ioaddr + SDHCI_INT_STATUS) ==
> -		    0xffffffff);
> +	int dead;
>  
> +	pm_runtime_get_sync(&pdev->dev);

This can fail, but if it does we're sort of dead in the water..
we should at least skip the read if it does

Konrad
