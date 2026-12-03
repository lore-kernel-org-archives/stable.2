Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADCF8606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 07:25:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADCF8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SXUA7Wp4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IeCDZiQz
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36jnjh3478783
	for <stable@vger.kernel.org>; Thu, 3 Dec 2026 07:25:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8OtS4mpt2xUUnTQgV1yWNDlAHUGnG4zCvYiA86/8d5s=; b=SXUA7Wp40RCr3yv7
	wFXjyt/dXfyH83fHbdb9rAZbPOvSaVeEWhKpj8gKwra2c3BOnoWE65khhFEPmY/Q
	hIwRIzqZG2EENwm9+FITIB0vAXBkm3WDrh5xg99OH4hEky3DIRazMX/ANp+N9tr3
	KcMWo8s8WGZTW33QqK4/uqZAsQry1LCMxsHqBA8tPBe5+uXe4lmVlR4XhHWw3Bjj
	Vs9Z6WvBeCP73gsoPrw6gFCmiE5rs3wS4bYbn/CWrzW0Hoj4zocoq6ESkcXPOZf3
	TEjjReku3/yY8edjubbVHLtP6YJyZwwWti9POiIsBTL6NtYa2JTf18HNXYORO+0E
	HE1zMA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395g6ej-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 03 Dec 2026 07:25:03 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so5584957a91.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 23:25:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796282703; x=1796887503; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8OtS4mpt2xUUnTQgV1yWNDlAHUGnG4zCvYiA86/8d5s=;
        b=IeCDZiQzWEmAmf27XZIm9cALiPByteaI5D3PQga4fB3jyGNH7AaZ6EKF1UGSt4ncOg
         DRRcL8clUHeDc75qZ9Ha4WeIjOVSBCrF6A4+C1u8aZqv8HpaUnoXSIybh1CO8C+EMaTn
         FeAtLH0lsLhpp+piyqoPLSz0fVxa3q71PLxCqVRgTeN9FSiC31nkSHxjVmMsGK1fKGCs
         zd+tGs2Z/VqiO1javrQr1BFBvkI9cKOxHj3OwJBlOQjsZGvc9++j8mRmJQ/ffFPFCvNG
         dxU1hrxy1HuEPQFvrJWCItf+NvjAe5G4IQcXvRrLm7BrfqLAhKBh5k1Pno4QJCWl+1P5
         TpDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796282703; x=1796887503;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8OtS4mpt2xUUnTQgV1yWNDlAHUGnG4zCvYiA86/8d5s=;
        b=GVRomQixOur7xJBK/GiReO3HS7+pupf2Jt+cnPm2fh3zstrCZmcqqSa8pZ1TGq7ZWP
         t/0k8XwadRhNiH7o9dMknebv1zbYAX3ZEkESA4Q0ELbDcfsQr6VyDpIYMC+YZS2R5QOY
         yHyUW+pL8qEqn//HMBmwKMyLlqH4jggszm1dfF10Yi1cCvvCQe9ZbqXZG4Dpevzp7llF
         fIKLc0XS2ACdRAO54ma/0zmg24F/k4ntTS6s6CWtH+i3MFdFnsiEtq/bHIBiNJ2pJsMR
         5/rUIX//KFW03G6WX8EjRaQ9V9mdyJcvHccKt+TflsEl6Oz1wCY+NwqR3jmkpLHE2ZjH
         LUvQ==
X-Forwarded-Encrypted: i=1; AL+hErE4r53tMEppAW5S4Pmw1rDqLELn6LRCeXAhV/ujJc8471mKSgBoMGXQwlVqY3FgpVrbNKMtRc8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/XsaHzNRQcCRh29b53xthELJJ8w2F2Yz30iUCa6n3g+op2ky2R
	UMqVQovOBLqATxQlsotAHXzHC/b0A0zaliq0T94LcmJ620Vyy5vRos0+aRvrUSJJT3LgI/K3C0p
	WWoTB/nBPjm2qTfnVbMF1nTEmhzgeCBOdGa/w752VsIUHALFnp7m0r/RxJTU=
X-Gm-Gg: AZFdTZeai34vZZw78no9LOJUrWa6Ge4LgPfEcqs1dJvRz8q/nxYUxAm3XBzm6bBOeNd
	milu6Xz+AuZ4OyWVxpNz9SwObv3D+CYhnS4fOrHvwbw0W93dbYlW7BLTSdfdvtTbcFAbQzSIUPI
	zVSYBUgNh1xj3VOsrydKxtLz59J77kIhIfNB4kROzhxPoVJwM/oFmgguUmMN+43QhGhroSwmPYe
	7k9kQNvpMTStcDJfhwMmFIBkk/fFf6dO5pCe9SAG6J9DZDsNirhTvvcWiSUoa1kROglSNHF1i/i
	Hjofxhx9bFNqV1Sb3ny4hQ5jRl01N2GHO1zLxBfzbvP1idWOpgfdz7ZCcdSMqp8/XMmPhfX/n3I
	BEp49Qhp9S2gPKnFGI+Y74K0cAEEaGg2nz1eWDjIyhouG1VOUsbB8S1I9Gw59HVvyI/vlXEEfg2
	6Iv8o=
X-Received: by 2002:a17:90b:3e81:b0:3b0:a9de:9884 with SMTP id 98e67ed59e1d1-3b41c92a389mr38713809a91.40.1796282703305;
        Wed, 02 Dec 2026 23:25:03 -0800 (PST)
X-Received: by 2002:a17:90b:3e81:b0:3b0:a9de:9884 with SMTP id 98e67ed59e1d1-3b41c92a389mr38713787a91.40.1796282702765;
        Wed, 02 Dec 2026 23:25:02 -0800 (PST)
Received: from [10.204.101.118] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d5e934sm2903758a91.10.2026.12.02.23.24.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 23:25:02 -0800 (PST)
Message-ID: <3244ebab-fc08-4dff-a3f1-07a8ef21f7f5@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 12:54:58 +0530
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
Subject: Re: [PATCH] media: iris: fix ltr count rc_type validity check in gen2
To: Wangao Wang <wangao.wang@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261029-gen2_ltr_fix-v1-1-6d5518d59b9c@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261029-gen2_ltr_fix-v1-1-6d5518d59b9c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b111950 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=1iADyuvmqGcoUNTKeQ0A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyOSBTYWx0ZWRfX3+QyxpNXzcdB
 tyFOY1/x/LZTfZ4FV6I9ovtj3CfuBGsSRoWwqU6OpbIIBYd0LM+kxmY5AQzmn+6IfRwf9tmbWiA
 6zqhjtfkdSSCEf012I6KpiqPLGcCm3t8yvrG+AsElbLnOOAJrl2JofnGIZFjFnwmVVm6n7/ZxNx
 K9+y3h0Ez3nVua2vvYbIM25E66gWY6BAGLxR80DOkYPx3kNa7sJ2QPC8ctadDCi7YqSMiTSWBnZ
 tTHEuPFzrhVlUl+7/vGJxfaBP8MNbJbrAfGhgo7gOnGEw0LiCDJ2BQ8baOpVqSZassrgdXgqVF6
 IYPL+mNPQhEf8w2ae07ccqP2KHm2iasSuqaLq1c+qdhS8h9YqhOMAg/ZGyabQJr0QBzraKrhagZ
 gB/6m+KYHw+xcOjhKa1QTSI5OBY+28D81ympsZMloe1KX3zOAxJt6VDqhh/sxK3IgUKy8Uerq1i
 yf1eT5AjTvo/gpec1wQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyOSBTYWx0ZWRfX5OQXdFpn+1Rc
 kj9tyxGMld8Gla2XT0Drq2HK2JtMq37E/qKi573V2roaDboWoyj1ckqr3MxX5BrbSPCmIVc1qjG
 ok48lCVHmEFUJ553sd4lhUe/O27QzZU=
X-Proofpoint-ORIG-GUID: LoYVaN6KAdpxyBZG6FB9f8pxS77YnL0a
X-Proofpoint-GUID: LoYVaN6KAdpxyBZG6FB9f8pxS77YnL0a
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1011 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030029

On 10/29/2026 8:42 AM, Wangao Wang wrote:
> The condition was inverted: CBR_VFR, CBR_CFR and RC_OFF are the valid
> rc_types for LTR, so reject anything that does NOT match these types.
> 
> Fixes: 6870381285b8 ("media: qcom: iris: Add Long-Term Reference support for encoder")
> Signed-off-by: Wangao Wang <wangao.wang@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_ctrls.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_ctrls.c b/drivers/media/platform/qcom/iris/iris_ctrls.c
> index 4f2633bbb49f81f080ffbe91569d38e954ad15a1..2fd5cec16faebeabe69b836679db8cdbf89b4fac 100644
> --- a/drivers/media/platform/qcom/iris/iris_ctrls.c
> +++ b/drivers/media/platform/qcom/iris/iris_ctrls.c
> @@ -1279,9 +1279,9 @@ int iris_set_ltr_count_gen2(struct iris_inst *inst, enum platform_inst_fw_cap_ty
>  	if (!ltr_count)
>  		return -EINVAL;
>  
> -	if (inst->hfi_rc_type == HFI_RC_CBR_VFR ||
> -	    inst->hfi_rc_type == HFI_RC_CBR_CFR ||
> -	    inst->hfi_rc_type == HFI_RC_OFF) {
> +	if (inst->hfi_rc_type != HFI_RC_CBR_VFR &&
> +	    inst->hfi_rc_type != HFI_RC_CBR_CFR &&
> +	    inst->hfi_rc_type != HFI_RC_OFF) {
>  		inst->fw_caps[LTR_COUNT].value = 0;
>  		return -EINVAL;
>  	}
> 
> ---
> base-commit: 6d0933ae9d46674a6ea63a87e9e9ab4e662670c9
> change-id: 20261029-gen2_ltr_fix-0a9b18cbe94c
> 
> Best regards,

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
