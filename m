Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115361;
	b=0HGWIgnRShjKhG31CtWVZ5mBFioToWicwOnYWB1u6D7E8K37MiHK6B3+UyCf9yWWmVuw
	 A2k16C+eEGA2j3T3kC6v2w4aXW4B4iyjjseGIgeTEqfpH52lVRt9GS3ptCFFSqpxpq3D+
	 YekpWr8GSIXMl86uPun3w48ZbcNW3P/y3pHpjHhvd9ampcsgrlW5FIaoqLN71yjNjMVfT
	 jEMG2DuqBkNX14Ncx22ivOPYdNuTgUgfpQg6xn+xpmKE6/5zMyxphINWLShJ7gR2igT3d
	 18gO2rb2G5T4z1A4hmLSCAJAaERMQaMhrtHE6C+di1CXKLI7Pwb2wsH5h5pRxYQdnlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115361;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:Content-Language:To:Cc:
	 References:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9lTuGEUMxWbrxuzqC01ewCbe+DPeKQC0yVx1rmKMeK4=;
	b=BD0ne2BdCCLAjuqNRecz8nfBfSfPJOGpOATPtx0sBvfyGn1Ng6lQS2YjzeCtjFFVP1ch
	 08ROpoZDi3XjzOSN001m8AMWgzN+JZ+99Rv3F+WmotQgB95vjPrPBoo3n5APWXYdFhpLu
	 3fXQIcSH8Fgg4NGBHMGCqYHpbK9YqmkFXv4InuXnPzvEVMUpzCWHs6U8VyGgBK8ay+eN9
	 TREXVLPml1PnAp0oBorF+PXk0ZOfwnk0YuZZyUTYzLZjsKVpiTf88iSlmgkbXMdVHgtox
	 Q3svFPeAmvjuJXIs+OjiKfBlWlAKv9Ma/ItRfbb2NWpYPg9STyOzKjmA0ZxBInJ6Mbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iSRNYLxs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DEGzud7K;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE812606A320
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 08:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE812606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iSRNYLxs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DEGzud7K
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B18EuIb1240132
	for <stable@vger.kernel.org>; Tue, 1 Dec 2026 08:55:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9lTuGEUMxWbrxuzqC01ewCbe+DPeKQC0yVx1rmKMeK4=; b=iSRNYLxs2gieL55x
	hOlGY3QvyyHbpUM65v+e7JtTf7ul64S8ngye6ZWBH1BcrFS3Nh42mL+np3A8XQq8
	pepPBdrCOSPDypsKX3HOsMbvp50nzg1burv5FrEoF7oXsDetTYhJExSzIkF+2rCx
	p2z0QiMX9rCRoyZBqS1oZph7eemHw9ysftIUTraV3z/5NjOoSK+yfgvWREyn4p9L
	6ljMoUT7nAe7edgxulbzXJUDdBECf1Uv1aiaryoiR+REHAKkW7Fhy/NAcfzBou8X
	X80tmNF3wP87+Te6jFEBpAbZU2jI5NiTljEoLUmRHPt252bteYYC/Cm6I4qnP2RR
	IqJvfg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb61dgt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 01 Dec 2026 08:55:59 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3869865a304so12954300eec.0
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 00:55:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796115359; x=1796720159; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9lTuGEUMxWbrxuzqC01ewCbe+DPeKQC0yVx1rmKMeK4=;
        b=DEGzud7K+OIeq9t36sX2e0le/U3CDWxCnvpDOdy5JrQLFlw2eOjXSiC7aWp89Gze7O
         7JMq6NsQPkKdQPw+OnKL6Mh9N2KevUNjqVB5v69kTumvtC1l9S+6kvU8vrtlQcj2A0a4
         Bs9+8tjfX/tVL+BS/Ea+Rgo5oG33FWkfB7zlhfX5+E5p5gHkdHS7cYS11OoqX4xEIMhw
         cNpVS8CvaKk7R40Bdt5ZW/cKBN87BNssAH6U2yMHzoi2lKpZR72Tch7XSxPtQfvnvYLj
         W2DOxfIRtujy3UKg8UTJFe9VcifRqwXtpiLxqUvPSIIqwxFsSooAjqVykkqBC8VMWN/g
         SM3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796115359; x=1796720159;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9lTuGEUMxWbrxuzqC01ewCbe+DPeKQC0yVx1rmKMeK4=;
        b=R4IDuThqB1UrhFL9ecypplnAbJxT4Aedw3+YgnOl8gfSrZJAYUP36Kc8JQMzzwTpN9
         ZJi2VlC6/DaTtA3VUUZeCaOUk8qe/3Cqk9qiS2Vdc8pNwLH15tjNTBPsGhPwuhC5UxnX
         JB1WOa4XyvFMerj3tEhyLDgcMNbcG6aCOkZ8pVpHAIadnaEUlk3N49lPUK65w9eN4ASc
         TKA4VGbws276v/uSPZ9Z9feEaguTjs9ieJUMeq0npUfuCQGB0GgQQft93hizxVz3EdQZ
         e/nUrbnJ/PR8CaEOm31hsE/Ur7JLI7asTr5rMK5EE+f5wX/Lj8G2ynX0R5/EgaOujGXk
         T0bQ==
X-Forwarded-Encrypted: i=1; AL+hErHQL76BP7Jv4n9QINQaJvufOg/8RpKzYJGYNYOxrdyKr6YQw8ydRoB9V98BRWA+p/q6/EZ0oc0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/xOp5frkYf+HWOkkO+h1F0h0tO4rcRtkDd1njvSAN9TLZcmB9W
	0XwiHMone8QWimCit6GE+opVDu1Ke//cupy9A4m8iyKnzJeEpuUlX02cBsUsMROj5JbySeQXf9X
	IHekPFB7UJy9W2KYj6jThtBfNjNIUK3dDnw1K9OOOnEFY2e5y+uGrWHS1JpM=
X-Gm-Gg: AZFdTZdqcTj03SAoT+9bnrk8B6T8dvuJ7enVuQGaR8tH5ahNBStWSgXDA8Tavg4i1S8
	ddwCxlHNQ2Thn0P8faSKiTmdkbxXnbc85zo2nOxbrz7Pziudg6Hih9RHT2/eg/p+0adQbXU5tIE
	dpoPBjkIwSJsBjIfiRR8gLKMi8VsmoMoDgscoE1YvT10Z5Ktl5F9fJFQP1S9FZFpwE+xCr8r6GQ
	8Z3SQPX7v+P5i0KtLkC478A6vDUDCj/N25pysjjko5F/s8DUxurFdlPeBuv3psUWUnbWKPGBmni
	UhneCPzrXUdM4z9F28zV16iK7vMIBIJsAvdt85ix1A7zQnee3ggxRu+tExZXzjNXynxGDGYVwP6
	xHq3u1VMGXx55JGFurs+0ZJ6Mf3oWk/qxf1qeVoNHBHhmcb4Juz8ybLCtxXJx/N9fBjCG/H8UIJ
	tZRNg=
X-Received: by 2002:a05:7300:f797:b0:386:95e7:848c with SMTP id 5a478bee46e88-38695e79009mr32167362eec.7.1796115358543;
        Tue, 01 Dec 2026 00:55:58 -0800 (PST)
X-Received: by 2002:a05:7300:f797:b0:386:95e7:848c with SMTP id 5a478bee46e88-38695e79009mr32167345eec.7.1796115358040;
        Tue, 01 Dec 2026 00:55:58 -0800 (PST)
Received: from [10.204.100.41] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672ce402sm101101329eec.16.2026.12.01.00.55.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 00:55:57 -0800 (PST)
Message-ID: <ae6f35d3-03e3-82d9-3645-6bfe4cdd065b@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:25:51 +0530
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:102.0) Gecko/20100101
 Thunderbird/102.8.0
Subject: Re: [PATCH v5 1/2] media: venus: hfi: disable IRQ before freeing HFI
 device
Content-Language: en-US
To: Myeonghun Pak <mhun512@gmail.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
        stable@vger.kernel.org, Ijae Kim <ae878000@gmail.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
References: <20261023223635.3c895c4752c4-1-mhun512@gmail.com>
 <20261023223635.3c895c4752c4-2-mhun512@gmail.com>
From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
In-Reply-To: <20261023223635.3c895c4752c4-2-mhun512@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNSBTYWx0ZWRfX4QNbaF+oeUXh
 UzuLonf0uNrzIoruLqc4RNGKDnWBtS6PsMnUREyY2j2EcxFyw+kOTemXynp9gsGuyhaPY76N7Gn
 KYh5Pp7gB0nrIQKTkv8SCqC43ig0W34=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNSBTYWx0ZWRfX5lVmIMSmkuZt
 mwN8sCj9iFg0pmwkidlwkZlM7RlZQw7YrPOaNStxB+3uTVanJkh+6BrAX7okQIhe56ADZvmXOK8
 22FPbCbjBRIK243bsjYymcAC0eRtGnSfG7sLY0YSrbFo3KOwU8ZUeph9hWECavOmFQmcMyTq5jk
 449D+npnd3wdV7lgt5uVgtp0JXqd+0PCkNzrIdt746QySZ6N2sNbSmkHBqMQ6B8AJyXvSIEDN9M
 P2IZj3KvOdeFi7jKsdTX2VhLYg9LpjJ5oKdUHHzUGsJkkeBNCeuBgIWFtZ2loJtB8kCi00niv4c
 2GAMOxxwTQqrAtGhbg9FrSFP7hQzm+xWDDda1CotJfFsacYUwjRMxYAKDw69tWZd/haxCag4X1D
 lIhmdSW3ykYuh7fHnfySGEualOvUIeprkUij+lEMuXasLuFyaySQCvA/qYruaSrC5IEtu2PjpTw
 WJdWzRblcSwNPYok8Lg==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0e8b9f cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=KKAkSRfTAAAA:8 a=oHauYeV7cRVRJoA7zsUA:9
 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: 37PAzsvdczGDMbLtQfeElO7B4YWBpFGU
X-Proofpoint-GUID: 37PAzsvdczGDMbLtQfeElO7B4YWBpFGU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010035


On 10/24/2026 8:10 AM, Myeonghun Pak wrote:
> venus_hfi_destroy() frees hdev and its interface queues before disabling
> the IRQ. A handler that already loaded core->priv can therefore access
> freed state even after core->priv is cleared.
>
> Move disable_irq() before clearing core->priv and releasing HFI state so
> both the hard and threaded handlers have completed before teardown.
>
> Fixes: d96d3f30c0f2 ("[media] media: venus: hfi: add Venus HFI files")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/20260612103333.5585D1F000E9@smtp.kernel.org/
> Cc: stable@vger.kernel.org
> Assisted-by: LLM

Checkpatch reports an error for the Assisted-by: LLM tag:

WARNING: Non-standard signature: Assisted-by:
#18:
Assisted-by: LLM
ERROR: Unrecognized email address: 'LLM'
#18:
Assisted-by: LLM
total: 1 errors, 1 warnings, 0 checks, 12 lines checked

> Co-developed-by: Ijae Kim <ae878000@gmail.com>
> Signed-off-by: Ijae Kim <ae878000@gmail.com>
> Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
> Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> ---
>  drivers/media/platform/qcom/venus/hfi_venus.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/media/platform/qcom/venus/hfi_venus.c b/drivers/media/platform/qcom/venus/hfi_venus.c
> index bd82066bb6e77f68ac3fe1440a8b5429ad62a192..e7e4e78a186adaa7fd80deeb094ed53d54f27ba6 100644
> --- a/drivers/media/platform/qcom/venus/hfi_venus.c
> +++ b/drivers/media/platform/qcom/venus/hfi_venus.c
> @@ -1689,11 +1689,11 @@ void venus_hfi_destroy(struct venus_core *core)
>  {
>  	struct venus_hfi_device *hdev = to_hfi_priv(core);
>  
> +	disable_irq(core->irq);
>  	core->priv = NULL;
>  	venus_interface_queues_release(hdev);
>  	mutex_destroy(&hdev->lock);
>  	kfree(hdev);
> -	disable_irq(core->irq);
>  	core->ops = NULL;
>  }
>  
