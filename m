Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597642;
	b=Un+ps54quyrINS/RsdOnto3IPUe0eisE3Tpi+87GCE/iN60H36RLgHhA2qmtYI2jucgV
	 ILgJVdvD7VtBPcjTGy1Tr0ROTs4ALGIwUplhwfB42vULRAE9rlRo2Rf6h9YHubFvLOyQ2
	 5AlrDwdFS7SQf1N0O7pAWrUkOOprbjbpwrAwP4Kka4ot7N6MWnPMPwg5h8MoJAiCw2B4i
	 HNPqV3utVd0wA5GKxxXxw1ylR6q+TKMuYdC2aJ+8qVYom9C2xzauejqdNjRg2U5NnDsbI
	 Bbcb+c5X/obo60i2pCiscMn1A+AnZxfr5aobK5oH0kFElnVQ09p2UGLap0WSH9oNPOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597642;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=P9WOJYTQU5aslpLmAlgEufItfhniSIFis38rW3DHju0=;
	b=0fp/MnC862/tf16ZGK1BZQsc/REnnQoIRUz+D+JnZALXfXFRWOD9PXt0RmBv9/EH2NOA
	 i/ghZpPy3aUXMz7olsvIISZw2JSfr1DuJE9KFF9vv5v9BWxoye5qKqfYnkS+iX8OA02Sd
	 n0yEc5yjarz0Tm2ZXqb1b/qJcIjc5l+a4pMwkTPnKoCCpasyRhL41tbF4sS0d7gvwI+ed
	 lkd1UhqVDvwR12ereOaS1xKQHX/q5d4Todco350hHKpTBbG1rtgrtDHQso1ycQ9JFH9hD
	 ph7Tsdr4jh9QWpqvQ+ZoEZg5xUIslIEJlV9RqGV/hpKWcXRLSlhsA63lZFwMZ/2sutw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P0seG2WG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=evgU03zE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53881606A6A7
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:40:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53881606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P0seG2WG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=evgU03zE
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICS3JE1633324
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:40:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	P9WOJYTQU5aslpLmAlgEufItfhniSIFis38rW3DHju0=; b=P0seG2WGcCicZHU3
	vmDly1H+f5cOPGfO2UYiRGhSiLtcTS3CqprywxBeEmhje2iuOKF/ZCbQeXbBn2nP
	bkG4oYyDu44aJJwl0mtZvflWVTU4ZUReGecY53sgPNJdJbFRJO+mjPU1Kvprqs6x
	Vc/6jg5+Lvs97+pON5Sm5rPqkB2V8TvPjDip9C/8Ek47Ih8SiwExqrHRbp04Wrko
	qqg7Mvl3aZR+noxNdSH0zI2U3KSYgj3BAaq6BwanMzde+CvbcYQKh8jUe1Aw1L7q
	ncVeMlAabsGdeko0DTnKY+z+EYfnkDJYxy0chg7X5l4btdO3+/IOJv7joC2DMheU
	EV1Qag==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn4v3r1wg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:40:41 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b3ed724ecso56694785a.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:40:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597641; x=1798202441; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P9WOJYTQU5aslpLmAlgEufItfhniSIFis38rW3DHju0=;
        b=evgU03zEZAB+CAcMM+YuxgC3qLfnM2kry7W+Qo2I3KaqgwTTF09J/iQFSldeRHQdzv
         Z4lD0S+lfuyGlplmQVko/BiA1shr+JJh3Eep7dAuxXI+LQecW6fD3Ufs0HSThkA2s2JQ
         RdpI9MUJjMX0M/us6j67dL+7/Q24+Vj+3fJQiBOdqgbQd9B+VYj0/hDwb+QS1pvAYeyM
         /eIapGyFu1T5sPxdfG3MHhnQTe2Fe/c0NKCXxO/OxF/b/+cPUPkm85l72K597u6cgIYw
         xmOHCB+ZT9gzJSESBDMBzPNLb0JWy2z5u3D+QkV/0wJpk326duAgQqlzKaQLX2rOdeWG
         wgqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597641; x=1798202441;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P9WOJYTQU5aslpLmAlgEufItfhniSIFis38rW3DHju0=;
        b=quJOI48pVIFIOeN2Sx/tPmMO03ZAJ9t1Pp6tI639YZf1g+ZiHWaQx5U0dmTQKRGuFD
         L8sGWADwaaRU6itLIyhrcm/PmWncBJ9T5AoauP+ddE2GdD//ZmRvDT1X4yJcrprhwNu5
         s/upY6F+BB7JRTZmJs58aKJr8BR/P1Lq3fKq2WQGKZId+LE2HUFa+rtyxnhxTQR2ZyXT
         3fsihNqcc1B4egLzXKjK3vUgsMdCxZ/7dh6PmqS7Jb0UXn0SCn7WU4y/j7CbGvvUqNe3
         weEylwqpiyTESKjNTf4oBblqCYTW0PM9A2ZMPc/5X6lRzCVz/V0h0sQCI8C97630DKEr
         /IQA==
X-Forwarded-Encrypted: i=1; AL+hErG7B4Wrc9bo3bTk+E1Sm6j1Sa3rnU4GUmhHc9EeHh3aYLehpRQK5jR7mo0ssgabMqDX8svk9vQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXAgiqd//VXI32oMWd8heFpL32Gu+avxDZEOgM5IcoILQWNrwk
	iaH3l9Sf27kPAy88QN0p3WXxatL0NciVClHEGjyFpqR9ps5TK13zbNbsAP9ZCduBknnvMtQJMaC
	8Ew79e/amVwzp4jzJhQJiMCsKj6joB3vXIXhmIiqRXKlN6YIstxRFpfqFnOQ=
X-Gm-Gg: AZFdTZf89+X8WrZcnoG7F8ykzr0yUw01PUYrbVm/d7VNHzoS/W5ogbxisSW9RsU7iKz
	NWDqlrgLOQFIyvQtPo4YciBW+dslsLaYibKYe53zZSMvFB6ViOBnpL++XkKmJckvyH2semA+TFz
	uDJ7q+M/1oOQ5rZbrkYebs7Uikl/IWd6Z7mnnnn76Mex+68AQXcz0RtzlIEBI4TS2ecMWmZGdM1
	tuGKU9ZYOLYq4BF2+2DpXJg1+2sXhyc7xxwegaub3ufwu4wzlpZFTATNgtPD2vGIHtlT8aR7bM5
	yubHsEPd7Mf565ua7F5sab0xgsyT6plnGIbJyOOxUX/vIOOWDS1ua4DkGwsq00Jvv7Ij6xSsqn3
	q8sUmycWj7Sl5v0jrIovpfDjukChsoyfbNJI/cQGMy0a2zNczsA70fsV8cOax5lpx91E/R6kuZ3
	2LhW2nbA==
X-Received: by 2002:a05:620a:a705:b0:94a:fdd6:11c0 with SMTP id af79cd13be357-94f139420b8mr862400385a.6.1797597640613;
        Fri, 18 Dec 2026 04:40:40 -0800 (PST)
X-Received: by 2002:a05:620a:a705:b0:94a:fdd6:11c0 with SMTP id af79cd13be357-94f139420b8mr862396885a.6.1797597640210;
        Fri, 18 Dec 2026 04:40:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d8d15sm3944740a12.34.2026.12.18.04.40.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:40:38 -0800 (PST)
Message-ID: <6f4ca9a0-28d2-480d-bfd7-715db553496c@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:40:36 +0100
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
Subject: Re: [PATCH v2 1/2] mmc: sdhci-msm: Enable ICE before enabling crypto
 support
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Eric Biggers <ebiggers@google.com>
Cc: linux-mmc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-scsi@vger.kernel.org,
        stable@vger.kernel.org
References: <20261112-qcom_ice_pm_enable-v2-0-177e454d6f22@oss.qualcomm.com>
 <20261112-qcom_ice_pm_enable-v2-1-177e454d6f22@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112-qcom_ice_pm_enable-v2-1-177e454d6f22@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: -KkWEKMGyZc_Zr18aM9z55SwpU0ZTzxd
X-Proofpoint-GUID: -KkWEKMGyZc_Zr18aM9z55SwpU0ZTzxd
X-Authority-Analysis: v=2.4 cv=dZYVTnXe c=1 sm=1 tr=0 ts=6b2529c9 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=1FDPRvMq4MgV5h9ZZ7oA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfXxGm09oaPHi30
 w5M7UKFg3AgC21KDmo8n5BG35xzV+6+lbjm+IvjJOk6FSKSggyNUiwtMgqOqcXkG7w7vcu2EPCf
 /Ft3+OyVjgZFL6Sv546dmz6JUGHrlhNCqshdCq6Gfe9YzRPmSuzmSTNDAYZJzYY3OOF4QO/D6/X
 KQ8XBMLgUshIqTxBG070PjKGbZ47Ivi1FST3MYUmLH1jtgbGYlPhfLOYrWrJKDNTk0BognyrD3t
 xQnSkwz+awQvGfaOiWFU5Gs5F3UbzLLC2LXuSBuOZb5LOqHWF+D318aRuzoPGdJBm+99jJPMTGF
 3L4iZpWahY5agL5lo85Ruk1eR/C/BBtu935KMYUic27eQCSQ2mkZYlUsg7BsYeO/gaPQqds6Gla
 kA4ltE2Ox+Hqg0QjYPjA7mN/07mFfuVLah7dQtmC3EExyicGlQiDXymf04Qk+WZ9+XfPROZeJ2A
 Ks8IpVqTEkIUisYDv/A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX1/bWaQ+w1Mde
 oI/dHoawkJOI4ZvoaoWUv0f93ENSPxReNZ/dZ+500SKo2+FXrypwQb0RDU5CWs2XLCBoa6VIaG8
 HF6kar5qKEtANin6YODqtoykApNwR/Y=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180050

On 11/12/26 2:18 PM, Kuldeep Singh wrote:
> sdhci-msm currently exposes MMC crypto profile and sets MMC_CAP2_CRYPTO
> before enabling ICE. This leaves a window where blk-crypto can issue
> keyslot programming calls before sdhci-msm has explicitly enabled ICE.
> 
> Enable ICE during the sdhci-msm crypto early init path which ensures ICE
> is ready before blk-crypto can issue key programming calls.
> 
> Remove ICE enable call from CQE path, since ICE is now enabled
> during SDHCI crypto initialization only.
> 
> Fixes: c7eed31e235c ("mmc: sdhci-msm: Switch to the new ICE API")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
> ---

[...]




>  static void sdhci_msm_cqe_enable(struct mmc_host *mmc)
>  {
> -	struct sdhci_host *host = mmc_priv(mmc);
> -	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
> -	struct sdhci_msm_host *msm_host = sdhci_pltfm_priv(pltfm_host);
> -
>  	sdhci_cqe_enable(mmc);
> -	sdhci_msm_ice_enable(msm_host);
>  }

We can now just set .enable = sdhci_cqe_enable

Konrad
