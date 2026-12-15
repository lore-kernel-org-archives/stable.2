Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336796;
	b=rvVOSpMeHa/mFtNuDXZReBfumuFnOulzb4g091F/XhLGilFej0ZYALzfnClEqdgv3KQG
	 kb1qL5VYJhceLvInNy5hQUugMxtIvRbtX8J7WWrW3hSC+tP7n3ThDsq9WY7WoZad+Au+N
	 aRhYq4PgPUpvxX049gJw6ROFrhY4+lWc/FDwwlfxwkPIGJoOzHuUNytxK2sl4VYPneae/
	 67VPhJpnyXDj0x7+41iLMUMXTblSXk5t2DVlKAvOAN6/hjptsIK/3HZuoOfgrO+Qi+Q/D
	 aoprP5V1mr+p1n3gE12voIwLakcvKdnokHyec18qIvODQygQCCI6H25W+BMHxTjXsfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336796;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6wY9+EVjGIqu+Or1pRa1K+MGtz/L3TyD0deTHDhB46A=;
	b=F/LZ9LjXrxPn9QtrCZvJ06VHWRn2+7G6sI4uf9yfdlSjJ0TPwR9qiKPKE/idxjmzExMh
	 HcvWuaJQasBQmyEozalZnwdF/E8SWkB/HuthZ9uHCcEpxbA5LXtnmFJns/E7tZ9+bEEoS
	 Hh86o2dqecoKFT3Q6vjcMkZAfZBgThgZ5/x/irQToin+69txhqrmYTlyXC/LxGmrp9F/t
	 BdO5AAxeYI3n4ZaEikXX0MkAMeZfRdCNhje+4F3xuD3NeV/pP+8PvwSVM6FCiZxncLnE6
	 UgS/LAJHnvzTjvQoS7dQpYDixVPgCZ0TfuTlxp9VVslv82Oc1V0p8o5ukgy7uym/A9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ljm572gF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HVyDX8BF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEE5C606A69F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:13:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEE5C606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ljm572gF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HVyDX8BF
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U22o2433937
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:13:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6wY9+EVjGIqu+Or1pRa1K+MGtz/L3TyD0deTHDhB46A=; b=ljm572gFXSaDlstK
	xWBdMJ6cDglLJYfygusO5u4xmIlHVev2404gwX4m/O1BRs1neHGhbD8oWNiWUCcx
	PrPgKxaPULx4ImlPgMHXWferpyPxYVsrsinmAcw+lKG7gZthhGBjlemvMVeBpYnd
	Ix8W2LNrVeyC79ia6WJg4MFf67Lp2Cnz+qZ4fi551P5u8d1a3y1dJ+IxFhybiN/Z
	hFmZlAwxi39I/h5ry4Yr9pFbhH9E762JVNfKaf1kXBQteCtSR9EmQSghRNxpu/JG
	4dvoBdAAAXDJ9rsvF372/yR9fo4udaKESiZHiwypi3S+nHdBqCBifMsA4pbyYu/F
	3sjnlw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e19bx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:13:15 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-550b1b21674so941191cf.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 04:13:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797336794; x=1797941594; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6wY9+EVjGIqu+Or1pRa1K+MGtz/L3TyD0deTHDhB46A=;
        b=HVyDX8BFDtBhcAbCGXXToAftApnAryBUTnmb5Q8faT87LAc4/eEe1nvfAbtBFjSXDd
         0m0PR/6hvW2FqkCVFwkU7JkHOnNXvOEV5zcSlezFZhms97eVPzD6xpKp/aG1UNvveO1x
         1BoEkQ0P1zjtB5KemUILIMBiR3vMw27jFkeb7Yb5irMObsP7amollA32DWbRDZN0Hles
         iqULSHS9eOVGtMj5rctJ9mnhYHwlOXECK2ZjSOO6LhieFL9rZMO9AJX6pgC8bak2n/Eg
         SPVKGPn8LUEYSFvcxlLp/uQJw5GAQvnWCtNIbSRzTFCqw1qfYUIWK6/2wALABLHHJlff
         mR7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336794; x=1797941594;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6wY9+EVjGIqu+Or1pRa1K+MGtz/L3TyD0deTHDhB46A=;
        b=i7CF5NVXx6PWNdLGcKST21ujAsZddhkU4iody3IwInt7E82moewEqNZ+hOSN7/w4cj
         o/nVLXH1VjRUI8wRiwLIy6vw98Wh19cZxJTdr6UtHjc91f1s4eQ+K1G606UPf0eXJQqC
         QnAwjy4CbWouPFQPnR+2qvOsPHYVAqlCVYg6efZDLJLSnPXKCAufvVUp4LTuCYvjKBwT
         +rdge4A47BS6HBCEidnI8EeP8nH/4WKEGj1ZFxD5SPmLwChU0ZP7dDphgG4Qp4/ATj2X
         2WxmvDWyxvMxswbgFcabPfqKdRejC/Dhllehm7qIk1tgmQvdbsGZO8W7JIMhF+iHLcHx
         /Zrw==
X-Forwarded-Encrypted: i=1; AL+hErHxlQkgEdYQaryMen65H3jI9aJegk/thHwCAlkSwSQo8FD72zeU5kuNQg6XIZ+J3f3VTbDsv5E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjqgSsQctWnlTwf6u6oWCHDHQjzw8bu84GT5wDGNZYpKTqgUVB
	jViCgqKasyGfuKrwO3tjHJyDYZkML3uwuHcy5c47kpaqV1FIw9Wv2aIUrYFU+SlTEpJQUcxxN6p
	4oOZoOT0FssZLAQ3AgPxz91w39FBahHxEZ7pXaeNeDS/9xwwJjg12vSyXzN0=
X-Gm-Gg: AZFdTZcw5V9Q3+fudZX7RjGCA6bjZ7+s6SfWUJx6GTVWhnK46xbWtbEZHimzWi9v3Cn
	wIZ0d3F4Hi3BfwAc6pFcZLB1SHIbKV0KSbuKkflSE+EKmVvvnt1kjhSKu6vgxYuOESL/x/oCfUH
	e0rAbZM/qcVE+D2DIEqaAxFDKrmuNeW3QdKrAyqCl1QX1njxUKwU4GNFMTGK7NFrQVrHuxpipP0
	LF2/zpBkKhCZ0fq5mgufrOv4NpcnQzoXFLVX6rrTWRknqaT0jvHf31VFXlm6Xk49P1Qblka5q+k
	Hgac67VN9limxvajqhP2NGk6Em/Y3/FOCINTbC/DduvlsgUmYKtgszdj5LK6w7++W7Slclgo6BY
	531VcS5fjk18XtyWCUeUcact0xHwckHNfrQTd7o/hYjomJQxu/rOXpgQrKSSsJQbysZoLYTM=
X-Received: by 2002:a05:622b:3c8:b0:560:369c:1a62 with SMTP id d75a77b69052e-560369c1fddmr10684781cf.1.1797336793951;
        Tue, 15 Dec 2026 04:13:13 -0800 (PST)
X-Received: by 2002:a05:622b:3c8:b0:560:369c:1a62 with SMTP id d75a77b69052e-560369c1fddmr10684361cf.1.1797336793458;
        Tue, 15 Dec 2026 04:13:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578929aesm52053566b.57.2026.12.15.04.13.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:13:12 -0800 (PST)
Message-ID: <e362c7df-0622-48ce-b830-1f897ce38e86@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:13:09 +0100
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
Subject: Re: [PATCH v2 4/6] drm/msm/a6xx: free the preemption and
 pwrup_reglist buffers on destroy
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
 <20261215-dpu_unbind_rebind_display-v2-4-c54133fdf882@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-dpu_unbind_rebind_display-v2-4-c54133fdf882@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfXyFspGgokPp3h
 kbN5h+jCNRp8j5C8TUSVfXIqX6P9Ic1bCpoPK/yRkyLUskTs116fT/oq9l7aeOB8GHrMlFWL080
 KPFI56bwFjGECKNLiiBEj9mQYRi5HRQ=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b212edb cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=MppRpmRckssD09cs1YMA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: Mgo9R-t5ZsRiFKb0WrrULuNZ6awh47ft
X-Proofpoint-GUID: Mgo9R-t5ZsRiFKb0WrrULuNZ6awh47ft
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX5hhdS8oXtVQq
 DCuNuHCrPenaDoUOb0XqcDhoWI7tpq/CXUHKG1LK3FFiGcm9xgIdRwb0p3Z2kMs82ZuoOGDY/MC
 CzLecgSlut/qZRHujJHr39xL3Oiqy9HPHObWRyTET9I/9XwKiTD+gyyU6uDFA6iWBjxoJow4DmD
 Fe+nzTLFjnFpJL0QzOvzaOpDqRI2dzCGe9mCc2wqYaSt2AECka8gvfXLanMb+qNU/UOaVjMvO0o
 wVyzveDA9lMlrBNSsubH5cDoZvV60S7rwV+xB2CB7SAap+g4JUpH8RL8VedxAHsPaVEEbwe7R+e
 RzKFfVLdERF3Fy6KBQReQ03sRG9bEnx9/1hdE7YdjnXEi2omZ/ipDVzZ0l57KVJNSihLQR3XGbK
 /UNug+UrRYmituzWVRZg5psphgCN+5spVcxN/cGFUEIXyn8iGV6zXnN2EveF1IxKT6e+16qjjSg
 gXfLhsBPbubUKPKSd1A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150048

On 12/15/26 9:19 AM, Yuanjie Yang wrote:
> a6xx_destroy() never calls a6xx_preempt_fini(), which only frees
> preempt_bo[] anyway, and never frees pwrup_reglist_bo. The leaked BOs
> keep gpu->vm alive, so its SMMU context bank is never released and the
> next bind of the GPU fails:
> 
>   failed to bind 3d00000.gpu (ops a3xx_ops [msm]): -28
> 
> Free all the preemption BOs in a6xx_preempt_fini() and call it, plus
> the pwrup_reglist_bo release, from a6xx_destroy(). Allocate
> pwrup_reglist_bo only once, as a6xx_ucode_load() runs on every
> adreno_load_gpu() and would orphan the previous BO after a failed
> hw_init.

Can we cleanup as we fail instead of a "if (maybe someone allocated
at some point)"?

> Also shut down the preemption watchdog timer, which would
> otherwise fire on the freed a6xx_gpu if a preemption is in flight at
> unbind. Do it first in a6xx_destroy(), so that the timer cannot trigger
> a recovery that would use the BOs freed right after.
> 
> Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx targets")
> Fixes: 50117cad0c50 ("drm/msm/a6xx: Use posamble to reset counters on preemption")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> ---

Sashiko is concerned about a possible race

Konrad
