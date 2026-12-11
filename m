Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796947627;
	b=S+xHGF2ZYXs1gbGiztVBTh/jyyQ95KL/vw9Lt4fV2XbgxeDHjmQqCYqutSZQ5Yz9oRKl
	 1tpHOdU/4lMXha7s+OMWFXFr0RwaLJVvJOl4OsP6LcKFiBc1VokpUCXZsQVjsFK5t50XH
	 oWICg1gaZR0LSjQAG9Xssh9AkRQ57jRjjJpayq+Fih6tmJ5c28Zg7bYQZb3qgEotOuDRR
	 +KZRtHuqzoLMdvRT9y1l0fkWJ/82FCHj3XSyggZePVb53aFBoJWUzY1U35Ad/bM+2QaEW
	 m9UQOkDJyyohntsyYR9tpgwoC4/QePn0W0saIoAQvQfFXSJM5k9Z3U2Tr0uHhuyt8KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947627;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hyUiCu7L7rWBxJvChUEJs/W7wLkS+F4bQtGkCQnHO3s=;
	b=DyhS6akBHIsFM+3fHiZuC7Pyl5b8ebc1t5T5T6hdISDCWZiftWsHba+Qc7oXGTYuzvFi
	 bTxjFBYDkP7C/enmCUNBALkxNNY1dtnYNDTfCcVbEt/sFu88ptodXC8hbpFoxgXNPkIKw
	 F7e09poT9/SSmIDmdc9UOyzCwkxo1191tAojPG0oqfjc9re18FEqG/NFyx6+UoQYFZJ9v
	 pN/TZdK/xtq/tP1dL0nQSGbU3bNBwjBeQC3IOViXP6kgam4NnwixsoLyYi9W3lGjFEI+D
	 BFBgII05dvri4fgU3KLuvEbESeevnJXymw+C80QfIc1eJ+KcVOuMuorkKbv2YX+5N3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f8AlDN+d;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SKXENR1c;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A71EA606A330
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 00:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A71EA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f8AlDN+d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SKXENR1c
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB06qgK3930302
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 00:07:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hyUiCu7L7rWBxJvChUEJs/W7wLkS+F4bQtGkCQnHO3s=; b=f8AlDN+dCBEVGLWW
	w3bPkMC4YetvYOjEIXcyGMkp/CnsSetQas4HLUeoc1PWeUhCrH0mmdVSICp7njmR
	1VtKKWnWb22l4wv09sivzQ5eWUnCyWB0HoS6GM5rM0rBX9SW0GBGT9ZyiMRi0a8P
	7re84veyD4Ww4EA3fGkmnis5dldzcmWaGlCs8XSTNSP7s4nxnlMIO3LwdkG+9HfJ
	gtgCYtcRTCPCd1SE/9G5e/fJ8lLVOt9VcyehG971GyZLjogurgvhQAMjMgs+HoLN
	P3b2n/Z2kTLEoIMCfVBP0y/3N2NRar5nPnerZchs9+NU4tIqkGUvuad4QZQ56q0k
	CFUKNg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bp801d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 00:07:05 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a603517dso31489eec.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:07:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796947624; x=1797552424; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hyUiCu7L7rWBxJvChUEJs/W7wLkS+F4bQtGkCQnHO3s=;
        b=SKXENR1cfcVyqM3peBlZ6+kwoZQMd91Qp51+m6uDeKkNubDrQM/9rPfbfprXTd/Qzs
         gQUujaaZLk9BFNHvYEab8nUi4Ujg+iVHVBspFcvvWNZQxrBq7zxXP22sC8Z9nghSgM+F
         R6b8KGibYNgVRnDeWZaqVWljn7VU0WLVMgPQPqu9zpN7H3Azh9IgSj8lVY/B+NbkueqP
         C+G23sRmRwWirMt/rHVCCiJUbMTErIrwK3gXRnPCXUou3MLTT69GGRydwA6+PCCu6Y17
         1KWIH/W17KjBvqLtIGBjobRPbC55RNikb7VAad8ExfOnjZJDhz5jmpwAiwgbL01RVVH9
         etfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796947624; x=1797552424;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hyUiCu7L7rWBxJvChUEJs/W7wLkS+F4bQtGkCQnHO3s=;
        b=TDWwScMGJyHzAD+s0a6bv2PMYkK6C2sAA0mmnYICiy1g2BdELUGVHfP7tRUo6NFzfD
         etWNqivHO56KkFlCSOfqQlJkHIQosHG3yTZwdt0lin3Mn1O6w/OfU3wvoma69aV17967
         sUA42tU1jKbEGfAmfpeEg4QprSqNpgTOWfCaXXOpPAf7p8fqcqilM+I/AUeY5TgW9ORn
         wAP+03mltUO9e9uv1ohDxsC+ZuLi1kVXT6P37RIjoSIchek11qpCR7LTY2QWXsEGX/C/
         1/ITluUoRbHgByd0eLchc09VCd31QSw86mkvD5ejtzXg5foGD1cVv2NrlOUklAQ6kjG0
         q55g==
X-Forwarded-Encrypted: i=1; AL+hErGlEkF5FVJ/j1SPutuE/pAQ2neCsSCNiatrr/XxKtDyYNUJ3RU+zIrDoPVR7fIMcJmfo1kj1Zk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/7KCVZh5YYql73xXIK0eh1nruJgbsD6pmLXbpO8UXaYs13ZcU
	2hX1pZBbRxij0RB20qan8IRYzT5zfTij7z8c3CDTRrIBUI35rG962kRF5B0Xbz9cniY8p1ub5h9
	6J1k2lB+PB6WvZRkrtvBFt5Xnd4RumrMCkwGRy9m6ionZJimMCpCAxAYZ6pE=
X-Gm-Gg: AZFdTZcbTrzbeBPglCYdRGM17RAsK+dQbXsXAJZSmJLT/uyDQ9ruEXkj05I0h8CVNQd
	TyYguDjoNfQ0s3AdjAynKoTGmeuhDMU3RqZzvR1CHfe4ifIhvDSSqcgWOVlHwFxyMcheE/W8Y7P
	wmJ/EmQxce2E2Av0SN8/PqIQGnY3ur+Z4pt9OtYU0TRVOmHPe5hY3croDRyJT5O7J0+1nu5DAya
	aEAvaiPAkxH0dZJC985QdbjpLiK4nIEyC+ToLB0gG0Fs43W+m/GwCzq2X/8ngOP9A2YRX99pH+2
	y0Ey3RwKy5qKil3s9gsW3QcdwRHCc5UPiKuMrbuVNtK3TI6kcSngHzmxxpsM6l+o39tAgGk+hz7
	OvvMnSKsnXc7LPPkD8PWLAt1/w5dp9bXoCpw0Em9uymGD0qITmysMH2bW7K1bizAyMJDOO3EGvn
	2nWdiS09REisbh+eNrwYEWLtW7eHVygijga0Y=
X-Received: by 2002:a05:7301:144c:b0:385:1a45:47b3 with SMTP id 5a478bee46e88-389e35d0af1mr974326eec.1.1796947624197;
        Thu, 10 Dec 2026 16:07:04 -0800 (PST)
X-Received: by 2002:a05:7301:144c:b0:385:1a45:47b3 with SMTP id 5a478bee46e88-389e35d0af1mr974300eec.1.1796947623668;
        Thu, 10 Dec 2026 16:07:03 -0800 (PST)
Received: from [10.110.98.17] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e44bb067sm1225614eec.3.2026.12.10.16.07.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:07:03 -0800 (PST)
Message-ID: <d09221e9-9190-48f5-b1cb-4fecd3028113@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:07:02 -0800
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
Subject: Re: [PATCH 2/4] media: iris: Fix NULL dereference and leaks in the
 iris_open error handling
To: Gourav Kumar <gourav.kumar@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>, stable@vger.kernel.org
References: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
 <20261203-iris-core-open-error-fixes-v1-2-c932ddcee73a@oss.qualcomm.com>
Content-Language: en-US
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
In-Reply-To: <20261203-iris-core-open-error-fixes-v1-2-c932ddcee73a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAwMCBTYWx0ZWRfX0KB8oH6gT/tV
 cuD0uZSykh8+qIJA0dyqLeimrybLqCkcWYXCd1i/NXKj/PjGOKo+xFTtPizkzfhKzXKdarmeaxh
 Ue+w0qb6x5+1sKOhL3WXUgv3UtN6EdQ=
X-Proofpoint-GUID: vQAItL7VDDfAEm2_iq23t1d0uW7zfKAR
X-Proofpoint-ORIG-GUID: vQAItL7VDDfAEm2_iq23t1d0uW7zfKAR
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1b3ea9 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ybSM81NQoQgaoyN03VQA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAwMCBTYWx0ZWRfX+p4b1rQ59Br7
 a9GUogvWsFKf4xwMOLSSz1p8xWZVXsAznrHpdjZ5HxMD/tQ9snvzjCCEGRScxSDo/jmG1ijLaeW
 E8nCC75hbqUbpRNgVxGdzOfj02VQzOxNfrHkhDMfIzaYDWBN6YzuEZ3cNYf7R1y7JsQ5pyS7yj7
 yLgU7oe/ROKb/ZNmM2eeuikycBy5fDSld7ihYz698Yvy1nNb/1HO8GWk1PepGeHq4UiCbD+oDOA
 u77tSMeblk3h7NhoXzAFirUxCGu3G5KpnvMaeY7qJvfsc7bnakN2HGp1mwB8Cpdg3/s/pKpwq48
 lJVg6DcHTX51U7RzeIWQBn/qqtCD/e8QHhwPirjD+pseB8TmtJjj8EosHMLAEz4gJBPYvK2BNBF
 DOld2vdGn4RntI1m4gw09OWisyCFg9OVQfrCo1Q645Q+7SdoejB+c6ZJL0YIwEyJQlMCZ6zqL5u
 xeTIRzCeQFdRbwy0Szg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110000


On 12/3/2026 2:22 AM, Gourav Kumar wrote:
> The decoder instance init uses the format structures right after
> allocating them, without checking for NULL, so a failed allocation
> crashes when a decoder node is opened. The open error paths also leak
> memory. If the instance init fails after the formats were allocated,
> they are not freed. If adding the session fails, the control handler is
> not freed.
>
> Return -ENOMEM when an allocation fails and free the control handler
> and the formats on the error paths, in reverse order of setup. As open
> now frees the formats, drop the free from the encoder instance init so
> they are freed only once.
>
> Cc: stable@vger.kernel.org
> Fixes: 38fc8beaba55 ("media: iris: implement reqbuf ioctl with vb2_queue_setup")
> Fixes: 33be1dde17e3 ("media: iris: implement iris v4l2_ctrl_ops")
> Fixes: 397ebadcbc21 ("media: iris: reject open() when the session limit is reached")
> Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
> ---
>   drivers/media/platform/qcom/iris/iris_vdec.c | 2 ++
>   drivers/media/platform/qcom/iris/iris_venc.c | 5 +----
>   drivers/media/platform/qcom/iris/iris_vidc.c | 9 +++++----
>   3 files changed, 8 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
> index 0dd33ff447bb0..2c7d173ebd0b8 100644
> --- a/drivers/media/platform/qcom/iris/iris_vdec.c
> +++ b/drivers/media/platform/qcom/iris/iris_vdec.c
> @@ -24,6 +24,8 @@ int iris_vdec_inst_init(struct iris_inst *inst)
>   
>   	inst->fmt_src = kzalloc_obj(*inst->fmt_src);
>   	inst->fmt_dst = kzalloc_obj(*inst->fmt_dst);
> +	if (!inst->fmt_src || !inst->fmt_dst)
> +		return -ENOMEM;
>   
>   	inst->fw_min_count = 0;
>   
> diff --git a/drivers/media/platform/qcom/iris/iris_venc.c b/drivers/media/platform/qcom/iris/iris_venc.c
> index 2f2c56bf9122c..0be34d63ea022 100644
> --- a/drivers/media/platform/qcom/iris/iris_venc.c
> +++ b/drivers/media/platform/qcom/iris/iris_venc.c
> @@ -22,11 +22,8 @@ int iris_venc_inst_init(struct iris_inst *inst)
>   
>   	inst->fmt_src = kzalloc_obj(*inst->fmt_src);
>   	inst->fmt_dst = kzalloc_obj(*inst->fmt_dst);
> -	if (!inst->fmt_src || !inst->fmt_dst) {
> -		kfree(inst->fmt_src);
> -		kfree(inst->fmt_dst);
> +	if (!inst->fmt_src || !inst->fmt_dst)
>   		return -ENOMEM;
> -	}
>   
>   	f = inst->fmt_dst;
>   	f->type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
> diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
> index 05aab6e3005d5..b99375d7138cf 100644
> --- a/drivers/media/platform/qcom/iris/iris_vidc.c
> +++ b/drivers/media/platform/qcom/iris/iris_vidc.c
> @@ -221,20 +221,21 @@ int iris_open(struct file *filp)
>   	else if (inst->domain == ENCODER)
>   		ret = iris_venc_inst_init(inst);
>   	if (ret)
> -		goto fail_m2m_ctx_release;
> +		goto fail_free_fmt;
>   
>   	ret = iris_add_session(inst);
>   	if (ret)
> -		goto fail_inst_deinit;
> +		goto fail_free_ctrls;
>   
>   	inst->fh.m2m_ctx = inst->m2m_ctx;
>   
>   	return 0;
>   
> -fail_inst_deinit:
> +fail_free_ctrls:
> +	v4l2_ctrl_handler_free(&inst->ctrl_handler);
> +fail_free_fmt:
>   	kfree(inst->fmt_src);
>   	kfree(inst->fmt_dst);
> -fail_m2m_ctx_release:
>   	v4l2_m2m_ctx_release(inst->m2m_ctx);
>   fail_m2m_release:
>   	v4l2_m2m_release(inst->m2m_dev);
Reviewed-by: Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
