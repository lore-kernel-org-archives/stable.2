Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796947641;
	b=aprVVUGbIcxrZiaAmmFvjd0EOwJmAAhlkF4BfMds854L4SNMgwW2f5O1lBAOlYjWB//r
	 OaGaQPeQAzS5GEtGIoDKSX5AX+36IawY0TnZbk0pZ/6ElM5pyeFYq9Jnh3GKUKO9Qh9Cr
	 jpWj4MNLeJUrDVhb5sps6H/cxq76T/eqM4PnuIeHxuU8RmgyiINk5fkM5MV/G+qLysS65
	 epLH7erxQCHkUHLWsq7wwfzAr61N+HL1lt/gMX/c5mem02vKbPbrF1abejNQpxIPWd7Pi
	 JkeQfz/0GefVyo2H6AVMz8pelmP/+GRZchHFtyORt7k6LtFYCa8NfCJhaucRwl7Y7zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947641;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jhuYor2Od/XZiRWISydoc6XmnOga/FdQdIsKJVtDW2s=;
	b=h4ibL8fnNvPxDKhO0PhQFKwh2ZwmTrjYDOaVuxYXJ1k8dI955z/Ap+CyUv92XXQBe9xs
	 E7joY0H+NdOxicCy4zkJ1T+XSX74AZW3A8Bo09zqziXEfp6uR+aIcmWgQ1xkdQIiUFpI8
	 lARWL7+RXpnNIjWH2pxg8mmAimjudE3/gtlWeWdPg75yxvPJhddr/vs7FEuH93MlYnhcf
	 1wcsHzuJ2divS06IyzLtieYyvprHVLKZOtd5WmMP1UQXS4JtjttfehZ2G5+dVEEmc0prq
	 DWru3s7QNFCNqxUjFQDxzAGaHlyNwi2s7qHryReqoOFs9G04hUPjdca64Pr4j6NSAHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KAm5Wplc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JJDt8buS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23FC8606A31A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 00:07:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23FC8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KAm5Wplc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JJDt8buS
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BALgP9X2667654
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 00:07:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jhuYor2Od/XZiRWISydoc6XmnOga/FdQdIsKJVtDW2s=; b=KAm5WplcpwGVi+Iz
	R8NnW2KhfmXL5AdSwMCRdWpLzD8YYzkFbbDwbWtgulS3H8xp50sAlbNAmYKEk1RU
	8BJUMjsyvfBrOAzYpFDARpSIr5PQ3FJps2cjmLPIP0IOCkLorqdYbdBLwl3VOdZx
	OTHv0YUuy9RlkectttP8fs6B14Cty/Sr2hCc0d2MPACO2MaAD839S369nxMCWy86
	/0GKCbe7SyTZV6D55omMUZemzQfgnA5uesh+IRvArj006YdzAvU0HMtnPuzzM2+i
	Pos9TLkJPA7Ru88XTlYsDwXME3fWDM6oqihlI1+LNngfJcdmMHnSKOJ4Uz9MF8zH
	YQh+7w==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s3jr3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 00:07:20 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f01caa8ab9so717545ad.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:07:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796947640; x=1797552440; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jhuYor2Od/XZiRWISydoc6XmnOga/FdQdIsKJVtDW2s=;
        b=JJDt8buS02mlFdx0+v5T4kHC3ia3bng1WP6aPxCc8G5GKY271EP4fuB2yJR8DbAoHn
         iepNXbXT57Vi44rap36I2ou39OrVcRCqFy/4lISi6I3qpA0gLBCon5BQLRQNSiAxp0bZ
         3LJi0keQ32uJ1ZRf/heFTbs7Pvia/bS5WwVel5KPhy6wg9DurLVqUkBGjhqeY8nicPV/
         +EeFCRXK9UK64bsfQUX/kdJ+lu+nPhDqBCCu2lDN8KRkcj4/Ft8DaAUF94Fmq2ngqMc/
         jRYbe08Rpuv+jB9UE4TBGVMcAE75DaNv1l1jwW/Tf2nwp3Clw7rcnIItKdBO27gzYOPk
         0ZOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796947640; x=1797552440;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jhuYor2Od/XZiRWISydoc6XmnOga/FdQdIsKJVtDW2s=;
        b=ceE3Jy9488FROENtKHvKrph0U1IN9oc+l9ZDuwRVsXQUeGqNIUylQVV42oFi3JO9pZ
         HkYdMiI2w6VEIcg/sDsJptvvCbMVPNY8Vtny1dLiRNvEIGti0nhV4MC8RqG4gwfUU7ES
         QS3z9ZUK+jFYbMM/YU76E0mOsf8ysXaQcBB4hbydb7ar5KvduTWro4QwtBC1ucTyz+Gz
         bcFi3Ch+S9WBS6z72LoXa4b8wBFrM1j0Kwi8+0icY2CkLJisZzP9oFuizqr93FnlAuDN
         QqOTnYE0DqX4TfXybb7Am+gk4sZJrSaHZeMBejAeJeyyQ8KTuMcxYzs+Eysvs6E1nXx+
         EEGQ==
X-Forwarded-Encrypted: i=1; AL+hErHS4MFf8NgzncJbgiGGCiEmoya4p2TNbXH/TRJOJLG2tpYuqpDR9p2rsiJ+lj75za9A4Mp7bVc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVTmLfcmwm5I1a32EjP40XYtnvRgfaBmvZsEwCp6hv2nx/1XdC
	x1MEpzDeQgSc1wI6cX2B0A9SbJErUJDsoh5NZX0n5Yy5QR22pwtocs7UCOZUeUhSKjRmPIDcwWk
	mum942m3ef0YxIbEx190XfJl8T9jR77mg3tEZUV07zZsGJpoRG/BwiaptNrrhVRRmwZs=
X-Gm-Gg: AZFdTZfXM6tna3I2rZLc06mou6zLwoNWif8HnScDspINAZ7uyICDYgBLriGbwQ+UHuO
	G3WRcf1IZJZwvo4jnuJlD4y1WJUgsUk4QAG8E8G78NaeOPFkYsNsgYnmA4ezb6hpOLGcZ9a9uxQ
	sWL3nFJvuQiWF3l9uxhEVs3uWP52uGrL84JQ2kGSIZMuvN8L1zZEAX600XSK2cCw73JfJz9O+M8
	pa80ljSccQe9UgLbJuHx7gHrzCmlDcfXC9NSDZABUek/ORyuc/RRIL3SyF/meqWMUsIY9iPUUAB
	3KIWs6cZ4ilj3FUjiEl27XtbZf3hqdYUIL18GWWt2lVaZSZ7PBplJ96u8oli6noB5tFMomHBUOb
	bQpyUdPE5guAmN3by2epfuWQQFUzh94vRyVoTlowrI/+b7uYMPrpxh31TC8sKR+PpINhbTeCw/L
	tlpG50o4vU6dYz9U+xZikw97me8QONp/7Wjtk=
X-Received: by 2002:a17:903:11c3:b0:2f0:7d6d:4a09 with SMTP id d9443c01a7336-2f47b5977f8mr16044705ad.1.1796947639587;
        Thu, 10 Dec 2026 16:07:19 -0800 (PST)
X-Received: by 2002:a17:903:11c3:b0:2f0:7d6d:4a09 with SMTP id d9443c01a7336-2f47b5977f8mr16044195ad.1.1796947638966;
        Thu, 10 Dec 2026 16:07:18 -0800 (PST)
Received: from [10.110.98.17] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9b670fsm3189955ad.70.2026.12.10.16.07.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:07:18 -0800 (PST)
Message-ID: <396b6b6d-ce98-40f6-9b7a-82961a113a60@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:07:16 -0800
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
Subject: Re: [PATCH 3/4] media: iris: Return the real error when the m2m setup
 in iris_open fails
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
 <20261203-iris-core-open-error-fixes-v1-3-c932ddcee73a@oss.qualcomm.com>
Content-Language: en-US
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
In-Reply-To: <20261203-iris-core-open-error-fixes-v1-3-c932ddcee73a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAwMCBTYWx0ZWRfX+dX/N14YLU2h
 538tFccwr5zhSlNMVL16RhGB7OuMWalucZCOine0qAGPsx1rYLlRnVTCgTmRBJnI1rUJevsbxAn
 ajloPtW5OF/zCUQNKVXKMMBeCVPY3tnGdH5SQOvcVDuZW5FhM9BhAYHGFeLInjejgqFzbP28dHZ
 Y46WS0Pjdf6JvZLtcYKSPHRD9mvTcZq28UM/y+uMS5pNqNrJNy+ZZ2JWnsZ7O1Dsuajfy8gNNQd
 gtw9woXiGSavrT/rtjhScQSEiKiIa0xNfFwOBuklWFij6vHOQkx/HfH44bhcTtGslPSp3jgIo+f
 9MTYg7bJH8Yqn+vU4ViSDkTFKOZQ2BQEdHeXSklLcgWXRY4UV9cURrKdg8PAo1TLWlfRIUlidAe
 ZvmETt5y+BQxxJ0AWlVstJ6eTIGt+L9my/73D05ZNam7ZIp3F4NgCi+ET7WpixE2VjVbfyiKtKX
 l9ymdGn2YncaPInWj6A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAwMCBTYWx0ZWRfX58f2NyFnizLY
 1S38CBU81J8WKsSf1HGxHwn7UAV/bRyTQD76oXqYoseuctnaLAiJal/rrA0C2XTBwEJJz7IRUhz
 hyLQq7s76UtW/+ndunZidJTn0T1KVe0=
X-Proofpoint-ORIG-GUID: 7JreWL3WfOKo2SKaXMEO4noNCBC3F-t9
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1b3eb8 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=XsAy3nO2LZ-rBIsHjW8A:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: 7JreWL3WfOKo2SKaXMEO4noNCBC3F-t9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110000


On 12/3/2026 2:22 AM, Gourav Kumar wrote:
> Creating the m2m device and context returns an ERR_PTR() carrying the
> reason for the failure, but open replaces it with -EINVAL. User space
> therefore cannot tell an out-of-memory condition from an invalid
> request, and may treat a transient failure as a programming error.
>
> Neither function returns NULL, so use IS_ERR() instead of
> IS_ERR_OR_NULL() and return the error from the pointer.
>
> Cc: stable@vger.kernel.org
> Fixes: fa186c97e3d2 ("media: iris: implement iris v4l2 file ops")
> Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
> ---
>   drivers/media/platform/qcom/iris/iris_vidc.c | 8 ++++----
>   1 file changed, 4 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
> index b99375d7138cf..e7e58790375f8 100644
> --- a/drivers/media/platform/qcom/iris/iris_vidc.c
> +++ b/drivers/media/platform/qcom/iris/iris_vidc.c
> @@ -205,14 +205,14 @@ int iris_open(struct file *filp)
>   	iris_v4l2_fh_init(inst, filp);
>   
>   	inst->m2m_dev = v4l2_m2m_init(&iris_m2m_ops);
> -	if (IS_ERR_OR_NULL(inst->m2m_dev)) {
> -		ret = -EINVAL;
> +	if (IS_ERR(inst->m2m_dev)) {
> +		ret = PTR_ERR(inst->m2m_dev);
>   		goto fail_v4l2_fh_deinit;
>   	}
>   
>   	inst->m2m_ctx = v4l2_m2m_ctx_init(inst->m2m_dev, inst, iris_m2m_queue_init);
> -	if (IS_ERR_OR_NULL(inst->m2m_ctx)) {
> -		ret = -EINVAL;
> +	if (IS_ERR(inst->m2m_ctx)) {
> +		ret = PTR_ERR(inst->m2m_ctx);
>   		goto fail_m2m_release;
>   	}
>   
Reviewed-by: Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
