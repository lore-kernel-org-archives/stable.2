Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337354;
	b=fOs+WrEVcDeCJIUgHcJ42Rfsh5a7uDiRVvSIScfapWne8X804k8i0hjfFu4FMU0eU/sO
	 1lhGpsYqREclaYNzLOnOSD/1z2KyaXumfuiczVejXxMlRMOl74/VWAUmKc3NDcMEJIvy+
	 4xS8oX+bxBaygb1u+z6GeUQSxixHtJkyXVHOGhT9U0EyLFT2yHcstdKekQEsbr6cm537i
	 xAknvgfM2PCR4CoX4f0XDdJPuRH7+ROfhYxQuqOFkWo7RoX6FrLj+3dCjfNYxD5u+w7AG
	 O6NPR/7OhbSQLjaj2P1pwZTxLkhWop0zIwhexXAq93UB0me9wzPoE5R6w/YHRWQaupQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337354;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fwfh8LvedNNVeJb2F7mRZWvlI+c4Fn1OW6FjI3EwEww=;
	b=zde0Lybh1AFx7HCX7MfyB5qMtle+8Zr00mqZLpH8TJsCsKVv9mc1oS7NgJ/q1w2XGyL2
	 9z9w0ofTlFuC3w8NN6W8f7I+aufeMMfM/8UUXQRVVgdTt5D04ImW96Tfguk84WWbonAEY
	 PuxkGlWaHwdf77EDbdB+VsIH4eKeaUYABPfb6BPQER4EbOxhQPYixUdvT1Eq+zAbEpBpl
	 nqFgOhJzT+dvT+DpXlOuRXd3spRSxZGc8+j9BtzWsHp1ElOeg+bkGMPehk5dxpauWEmZt
	 Jo11UHxv6cB3KnOrUd20FcwmFJ1EFHNlhQ32YsvDKiJmuT6w7rEJU1PjWzmq4VOnMXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U3W+Xf06;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PDVuU3O+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A8C3606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A8C3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U3W+Xf06;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PDVuU3O+
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7cupH3917746
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:22:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fwfh8LvedNNVeJb2F7mRZWvlI+c4Fn1OW6FjI3EwEww=; b=U3W+Xf06n+YcR07W
	un2so3JAqFXtmgzUUbrzQIvdhYLdmYMShEDWB81SfrdtI0SCCx6iwhy/ToCdBlpr
	BmYfEJ1BiwfOlz9TSMCZWL7rpa84k8WzGbcuJTajF4od1sTKPB7+20p2UH49CMl1
	xE2S1Ch7oTJswt+iMV6EboIqiu9qtVikWFGc5RFdRN8L43K06n7lpUB5UJBN149h
	TGqdOVsib3cUxneg64RXMFAmIPyAbmqWyqh9QynH20/qlEM0K2YPdKR9Oo1U4Xpf
	pylwW+oDah/SS0iyVQcn8obKzZ8WyL6sHARnITK4tfujlzc2KqyQNeOkq0pPZGfI
	6nuoCg==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgsb6v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:22:32 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-923f587d5a2so1218456d6.3
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 04:22:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797337351; x=1797942151; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fwfh8LvedNNVeJb2F7mRZWvlI+c4Fn1OW6FjI3EwEww=;
        b=PDVuU3O+H1aRH49cbZNNrTnktkp3rqPFEFzZRIKy7f+7b8u/3F+CMHyA/w7yeA3JvW
         Y+xWWUxEB0I770QAjrFNmiMsRrf4xwdr5P8BJcfzWUXJfUhf9bM8MgQ9IgigxRW+r2NI
         BLhaK7T4VQ/yPaXtLUqw9xfnlfzf+l/i+ZYgkMMZ6TuRj1a4vNm5nO/vFqZILTozxwOx
         TlXv+x/tlrGOsWLkvA2XJgUe4tmZVT5n+6FzVDFaqTWUHTEelxQgY8G7Sr5yofdTer5u
         KCJpJ+QOtHTRCHlXJ0QN/fB86kEHYT1B7LlWrqjryacqJfeWmeqv0WljRfbYWa3G0BSn
         Gj6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337351; x=1797942151;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fwfh8LvedNNVeJb2F7mRZWvlI+c4Fn1OW6FjI3EwEww=;
        b=nvhI/IGm2llK6s5Dzsskyf9/WOgbMzfOIf06MUe2mbA1ffTx4GXPzDsxyRDYaMjqDh
         FtCzPdvmSQ+s/LHVp0LXz54Ok4DDIs7j5tA32nM2zBlbs4OmOFQmcgOqFkMU+kG1GkhP
         cSuysLFVpMsfB3zO1ob1h5qtq+m9zOOWg2G2aSo+C2Y5htDgLvOdmLNhUIlR58hwBhbD
         f+ytQreev7+7MWR6+6OXMiwWrbLxcZlSorkbjsA6Yc+vcEfHlgYfH/pgwhqoCy1Z22Ih
         OcCWQcp6RNtSElM0CL2XMqFLaj1xzw4SYA5CXfoRysL1XVbEhVpcF38GEd1MSnY1i5Sa
         6S6w==
X-Forwarded-Encrypted: i=1; AL+hErFImsWvZe4D71h+fn583nW5Mv2L+Rpq4+sgWmPzKY2EjfjzCRBxCe5rd97uBHZDwAXEylM3cEw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGG2nHubFdtC6PZUTerSKwG4BHc/64/8zE2ZfPsN+exQvwGA9m6
	OchxBQh6FaLkO9m9/kTgC5BViyQi+u3jlBOXLaX+/ViM0tiIh0VU3tGboFLMzI23pO0Qno4YemV
	QIhL8OGVdWnyS+hvKppxJOLKJiyO5Jy2NVNSh2yAKL7pTr+pvsekzgrap1kZ14iPAVX8=
X-Gm-Gg: AZFdTZc0CNhF6NMl03OBT3TivE83sSi13CGCKuepp5F1Eh7KnTkURA4GEcCDDbueL+t
	/QHvzNIJ+whW8+VybElwbOcD7Xa79tzhM7rk8d2tzKJkuO8DFY+zlQyEzUQan+JNCTbMCsJRfyp
	/a6pfnnyF6IRKwb+6vR0mm8H6hfyCrwfgtYFv2w3xQxIjgShEgmQsFukd9SiPqmyn51C9v+uu1T
	Q7nwB5b7oBERFEpsuouYtkv0qU/lXJAr3OBrSH2+tKfzpbNyofJzGbHAWTx8dIpQlQnppYlXAC6
	gJ98AQ3AsuT/zFY01g6c5R13Wg+KqtNj5tOAMZeNQUtkVF6Rvdkl2fTZuribnt9PmCmwHiaAtDI
	7Ex9Odm+oQbLzXlRjp449CsW8N7OJ80qWJe8cat10doZ5ekOV8SBshX6pBxFlrPges8zfkys=
X-Received: by 2002:ac8:5399:0:b0:55f:142a:f097 with SMTP id d75a77b69052e-55f142af1d3mr158008391cf.2.1797337351255;
        Tue, 15 Dec 2026 04:22:31 -0800 (PST)
X-Received: by 2002:ac8:5399:0:b0:55f:142a:f097 with SMTP id d75a77b69052e-55f142af1d3mr158007731cf.2.1797337350668;
        Tue, 15 Dec 2026 04:22:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657367166sm54034666b.9.2026.12.15.04.22.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:22:29 -0800 (PST)
Message-ID: <3c6c3e8b-51be-4db2-98d8-97e3fb08e22f@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:22:28 +0100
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
Subject: Re: [PATCH v2 6/6] drm/msm/a6xx: wake up a PDC left asleep by a
 previous GPU instance
To: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Antonino Maniscalco <antomani103@gmail.com>,
        Sharat Masetty <smasetty@codeaurora.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, tingwei.zhang@oss.qualcomm.com,
        stable@vger.kernel.org
References: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
 <20261215-dpu_unbind_rebind_display-v2-6-c54133fdf882@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-dpu_unbind_rebind_display-v2-6-c54133fdf882@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: j_CaMsnznvg88rviOp6jjhkL5SssVz4s
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX5KaBkHFWyS6g
 YbpwUCXqRn7rC9zGX+VrYHUkG4CPrRBZcciG0faLcu/hfxXqAB5XpICMa6JMdz4fO/2kQQDt3F/
 eJzo1TOkL+/uiX5cScW/rNU/BUB2Tf4=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b213108 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=agzbVUHPyXFhsdjyck8A:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX7NaGymvWXEjI
 LHnOs2vdGug3eD6H5WmdDUKN602hERviYXDMW56CB9m3YbXbhQQGWoS6nmnaniCwthTQS3DYlND
 1hid9r+v8e5kfAyXzV5RrP8yr0efEWqAxtNyEuEwIwcUG5W2QaYCkj1FXYC7wd4hPr5zS6PK/vh
 XnO0SMKrUx6Pz8W2arndWvDb9buAkjZE3kcZXtS5+r4QNRAX6mJi9hDVgMV0gBY58u0FDsSbpry
 9pRrtw+8iXUvT2byLMGtdyTEnT4Kn3yrKBMCPkMRfVBlP+gBtMLUw1VyZwxXZFfVniUUP8Q0frB
 ZM8U0nl1JiYHE8AJwU5gEbYsIJGgp2AuGIrLvT7XXEhmzD+6VjwB6QUZmrysE0RWm+JowvDFDGp
 +oyebNhCcptjiwFs7vLD2sSiysUP5eE7l0pWL8V+2XBt6PtelDz+stD63LLnYT3kowCTzORYDfa
 jRGVW/HU80jmbH3jjIA==
X-Proofpoint-ORIG-GUID: j_CaMsnznvg88rviOp6jjhkL5SssVz4s
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150049

On 12/15/26 9:19 AM, Yuanjie Yang wrote:
> Since commit f248d5d5159a ("drm/msm/a6xx: Fix PDC sleep sequence") the
> PDC is only woken up when GMU_STATUS_PDC_SLEEP is set, i.e. after this
> instance put it to sleep. The PDC lives outside the GPU and stays
> asleep across a GPU unbind/bind, while gmu->status of the new instance
> starts out clear. The wake sequence is then skipped, the GMU cannot
> reach RPMh and the first GPU open after a rebind fails:
> 
>   *ERROR* Message HFI_H2F_MSG_GX_BW_PERF_VOTE id 8 timed out waiting for
>   response
>   *ERROR* Timeout waiting for GMU OOB set GPU_SET: 0x0
>   *ERROR* gpu hw init failed: -110
> 
> Set GMU_STATUS_PDC_SLEEP before the wake sequence if the RSC status
> reports the PDC asleep, using the same bit a6xx_rpmh_stop() waits for.
> a6xx_rpmh_stop() always sets the flag when it puts the PDC to sleep, so
> within one instance this only happens on the first GMU boot after a
> rebind, and the wake sequence still only follows a sleep. Move
> the bit selection into a helper shared with a6xx_rpmh_stop().
> 
> Fixes: f248d5d5159a ("drm/msm/a6xx: Fix PDC sleep sequence")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
