Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901133;
	b=ecgOS8Juf1/JrH5VvyqhrPBB8ZPyYudBb0t06H9r4+GC9HDlrIFqWP3WBOTPR9eyq5Gk
	 SvZZqrFgTISdTP2huMSHXODqmmMwEoUuw8Ehr+jFb4jreCEyCQMnvIsWmGQf1YvaPXrLy
	 o16gjChaHZd7Hk21cSGYpjpu4GAJLNjUf1A+GT2q32Z922j9WqaTVGr1vIvFBmbscQ7Sj
	 emameBFS8lzY+Zif+Y1DpCCYMJhCvHRLt3WpXAShC1RSsfXBgcRf0g5wX4pYrIMN1zTBX
	 jkk+i5EZYIA9eUxQdI8J5VVL3focwJHacz/QknFuJ3LyFd2n9aXgzsMfT0j81xk+JNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901133;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=c4aHuoVaNw77/qfz2cEES0b6ATrPzPm0qNuFLP1M85M=;
	b=txhZW1PFyG+dAzkxcsI0eZl6m1c5OvWGfRC4jX7K9iJl1uU7FH+AAaO+cAAghBqzeeJu
	 GMFzxZIS5FlhRuTmbKuTSB7U5YDq/g/hE+kSZZ7ORE1N+bzqVLaHMeBWvytM7IGV7CsKK
	 2My2PWpkxmLDzmRVeLjr+E+mSDJPQTQTy92qt3vJwuw6Paq2XPrpYWt9lZyqdZEKoReIL
	 CprGlRD5AVj+nyLurxH+NAJIet0T+h/swR4dkGhbPE46M0iobvZipAY7qi+2i2p0OQgk3
	 PGy9CjEZ+dy/HlE88wvDH8+v1w2luZuUXX2rdr9OjGWq6atPQJdLyEo4oBPJauPhSBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H47gcl1R;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HNYeXpRn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A9DA606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 11:12:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A9DA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H47gcl1R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HNYeXpRn
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7NsFL098037
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 11:12:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	c4aHuoVaNw77/qfz2cEES0b6ATrPzPm0qNuFLP1M85M=; b=H47gcl1RHZAWxXOV
	RIvJS/WI/n8vjw4nxjQj5/cbmLYVPGqeOWG5T3P8QOe0/IU5gici9HUK5NPlH9Ts
	dxZghCaY40fjg04wx5QzJlugNH4r6aBUoDhQX6rnmoBRAYzR4eTKbtM1DddLj1ZI
	Xr368LZl087tg3dKiNEdX2KVuhXXty5Dx8Via6vsLiowqx6GTyGf6tn883l/9WgP
	jR5cV/LPeMMsXum7ZPS7I4FIV2wfuuTPp58oGs8G9tCEMLegimdMxFww6G/tZzt+
	N4rMc48fi0BziKufgtaEEb2g50H4SIXNrWV0QJymAQKSkypefZBW9Z9y6YYT/P4k
	AaEe6w==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnggvv5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 11:12:11 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e7c8ba388so4350781cf.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 03:12:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796901130; x=1797505930; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c4aHuoVaNw77/qfz2cEES0b6ATrPzPm0qNuFLP1M85M=;
        b=HNYeXpRnA0iBR3IHtTHm+FRH3nZhpThLAAVrvxUDLzFoGofiOyfsDS/jr49S1+HAnZ
         7hCRoAYF8nycmw2+vFKeQL1E3J339oSyU8S3wsp5vzl4k4ao+5uth5NoovMNNJv3GOME
         AhgUOCwCGeCBwn7MhK6WzoYfZYzltpW13BKOc8ET8pkW69+WG5L3DFywXuwQkztrvgoB
         CW39gUfk5VpS7LSQIgHA+YDwImg8opObszX3x4raVv2X2ccI//vjNa9qlP35Ab7n9rvl
         75MeH4IXdNcI1+tzn794dMpkxtw2JbYIn7CV2Oz+vGfFB+UTRlUl/mdZYSkCxj/sVQJW
         VOdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901130; x=1797505930;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c4aHuoVaNw77/qfz2cEES0b6ATrPzPm0qNuFLP1M85M=;
        b=MzmPAuchGxp4bsSpAQiQIUIXuNL8jVRMlt2+lBDkOdHjOn4xwnp6lrASptCBDZwgFH
         40pyKQMH3RKzdNmknVzmvxrxrS/U1E6k6WZ9iwdwv0/ar6M+Ba/gJ0rcdAeuyY7CC5uv
         S7o7coSJ1L6SZpk8a2sa8hJDTBz4vHTgDaf6TnUsA/YSTbh55VxSFZD5IOVxfHhgnWlt
         swtpdRJW+kiB9viSjPTVGaZuYf+F7opghMSQ0c4rV4NIWf+/2xbzX9vSh+mYkK+NqHt1
         wHr/06456yO2cGzKJBGfIOSq0xShmfKUFZ5Ff69um79VEfly+Phg3iSJ0iqIA7E3AmDf
         0BRQ==
X-Forwarded-Encrypted: i=1; AL+hErGWQvxkNhEjcUFNDA4jSXjSYXvJ6GLu2Ycl5++S9N8CJj79Kh+xiLr6Q9ZVA83PmFAt0/q83mI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ua/AQv6zqa0DIiU3DhA2oTjglSNyGCY8y8nEvXmZs+vuaXl2o
	GNBEji03qqZ6d0PDsgUnWkPmthP6c40WWqraCd8/Exfjj3l2JGy+N2BTAxL73tb9WfvBFUed6w8
	d98MAFoeWZQuf/4MvIPZE0jQ1WBjK2wm/uYKDEaklE5a1ZXVHMEJEGUzNe7Y=
X-Gm-Gg: AZFdTZfJ2+TcAy3zlMKceFyijzxUtHx5qaG6116Jx2AQp3xZsF3xCzZ/TIRVMoJSPl7
	DPv87Pjpl/atQXGTS1JWTeTtjz+OGw6/t0VaMB0zJKKwZogNZm7pu7/GHOPqsVmogBO2BS4HgtN
	mcW+pOOMP8X/xzaOmZYDIkY/33VyqxBi85x+uFdawSi1qaco3pXKMd8TXE0UMMCAlZu2GKkn8g0
	sVFB9Z8euyrRA4wJMNa0RPuENcxmFBO1PmX+u0P6auo4uBEhmKv+de6wfzLpRBWXq4cTy1Mx0DE
	oe8blhFtNfGiIiaBGooxfqAlTqdKjC8nqCKhjgrcYByahNUXXW3iFsOfBM5lvvuC6D7JDuiyUQ8
	IWXHIjvqBhJKRPqvY5TX2eeuzBwpp5JYZcKFW6R+DuEm6xn3E902LUxjgFI+7FRRU2nsIsWE=
X-Received: by 2002:ac8:5d8b:0:b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e7da49c41mr106628881cf.3.1796901130229;
        Thu, 10 Dec 2026 03:12:10 -0800 (PST)
X-Received: by 2002:ac8:5d8b:0:b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e7da49c41mr106628391cf.3.1796901129698;
        Thu, 10 Dec 2026 03:12:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c47a2bsm178882266b.56.2026.12.10.03.12.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:12:08 -0800 (PST)
Message-ID: <715f97f4-a05f-4dff-b21a-8b72baeeccef@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:12:06 +0100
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
Subject: Re: [PATCH] rpmsg: glink: Hold back requested intents until the
 endpoint can receive
To: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        chris.lew@oss.qualcomm.com, stable@vger.kernel.org,
        Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
References: <20261209-rpmsg-glink-hold-back-intents-v1-1-f0afa8ef3ebb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-rpmsg-glink-hold-back-intents-v1-1-f0afa8ef3ebb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: uoZforX0dE0m5gw6DBye7dCdAEdpa4fM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfX3KGF6Pxamybf
 KO6a4EDCOH+bIsM03yVKJ65MTtiy0vTXY0uXxOkGmbMVEL7VTtIFhPfHZlzNHghKPvJnnQXfhga
 RaOY3mYuK0aRAoCCnTcgWLzZRMKpGWi1HhAGNtpwoUWULwvFBMLRcHcw8wWasrNuD/pXLE3CC6d
 CAWhOTMJVts/Sm9FlW0DbMYMQSFTrgYnxZWBwUjSEnPR1dBsR1XN3LUgiA7Zxxv6uQMvZYI9uEp
 HXOjm3F6l83mLMZ4VDtbv4fOpQz7EI8yuID0uKIcm4MmAzWsZ6HpFHQfEf1akCmIa+vQRHk80lm
 xzzUYNToaw3vjFAxApj8VyRdRhWg6h6UYE36f+zofroKiOO/SnpqrLUnk2B0943CIqnzfzcJgU5
 TDDSeQlX1A/dm1qGv9UZYhu4ccJJLBaV6xXAwiPRREQlGnPOYfHZ+W2KSDvZ5jH3Fjtowiru+Gf
 v5p8yMUvYnndh7jq2cg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfX1tRAIhlZI0K6
 sWTyc88Y+YxI16biercR8vLBMk0NKZEeI1dIMP4seX2SvqTz+PC/uG+rxMjFYomY6rAp+C6S3J6
 Ba8GIB29MmxRdPeb4bI472UAdLwgZgE=
X-Proofpoint-GUID: uoZforX0dE0m5gw6DBye7dCdAEdpa4fM
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1a890b cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=PZLW29WKujEDMAFm7QYA:9
 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100044

On 12/9/26 7:32 AM, Vishnu Santhosh wrote:
> On X1E80100 the USB Type-C ports are sometimes missing after a warm
> reboot. GLINK drops the QRTR HELLO packet from the ADSP before the
> IPCRTR receive callback is set, so the QRTR handshake never completes
> and no ADSP services are registered. Without them, pmic_glink never
> learns that the ADSP charger firmware (msm/adsp/charger_pd) is up, and
> never initializes the Type-C ports.
> 
> When the remote opens a channel first, qcom_glink_create_ept() sets the
> receive callback only after the channel is fully open. Before that, the
> remote can ask for an intent (a receive buffer), get one at once, and
> send data. qcom_glink_rx_data() then drops the data but still tells the
> remote it was received, so it is never resent.
> 
> Trace of a failing boot. The packet is marked received 36 us after it
> arrives, and qcom_smd_qrtr_probe() runs 0.3 ms later:
> 
>   15.141864: qcom_glink_cmd_tx_data: rx remote: lpass
>       channel: IPCRTR[4/2] iid: 1 chunk_size: 52 left_size: 0 cont: 0
>   15.141900: qcom_glink_cmd_rx_done: tx remote: lpass
>       channel: IPCRTR[4/2] iid: 1 reuse: 0
> 
> To fix this, keep granting intent requests, but send the intents to
> the remote only once the endpoint can receive. For the endpoint that
> the rpmsg core creates for a driver, that is after the driver's probe()
> returns. For any other endpoint, it is as soon as its callback is set.
> Hold the intents back again when the endpoint is destroyed.
> 
> Add a mutex, ready_lock, so that a new intent request cannot race with
> sending the held intents.
> 
> Fixes: 27b9c5b66b23 ("rpmsg: glink: Request for intents when unavailable")
> Cc: stable@vger.kernel.org
> Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
> Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
> Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
> ---

Please take a look at Sashiko comments

https://sashiko.dev/#/patchset/20261209-rpmsg-glink-hold-back-intents-v1-1-f0afa8ef3ebb@oss.qualcomm.com

Konrad
