Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337034;
	b=zw+xkdjsVu1f0AwYlf2iRy0RJDGRlQRgKykgLv/OYITdVZtcqYa7/jR7VW8XfL4SgDlk
	 APtySRJJp/f0KMSMajdNBRq+FgDM+gsUaXeUkIwbNw6LT9/IUxBYUN3LtKsNDOSvZRcEc
	 tqvIyPtouvOy2zkolXrxVx3iJw0Ebn13aFHskCucU4suewuZxiPWyGi0CV4/AsH1xa1to
	 SkBPn5/h+fTpKmZGC6iNRHKd9c9oBtIU2kvEgprtV4dMo1EVw3KMQAdoahCFkBy7aKyOV
	 /+KSsdpv935XgHfVupENQSzHXUCgjsiGBEGi2HphJcQ8l/d3AGx4r9OhtQXrnnHO1BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337034;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+8R179K5hAvM6Le2jK/cpZ/VBQG9UuXD7NzTI1fV28I=;
	b=u9UCLRmuAJv4BAGGrXg4QYfgLAmGAeSMYor1ox9kzs84l+6NqFTpu7x8TSBfqGfaEamx
	 6oLGAKsrAlw4XnbyhCWmtrk7HA1+SFmbU8MlUwx0v2UqCk6YMOh+duFLwF1lI3RYQfrcd
	 Djuhhh80p0NwAdiqKa3UG/TcQbNZMC7QmgLrusYVBZVWE8jUtrEMFn1ur2ECLKztg9y2b
	 o812khNXBDXrLp1wklXPMIdfMIQwrtYsZsbqdLWLTSGVNh9GDHxQ5r8afxyiBgVHJUVi6
	 or2Fi7o90osaJcfxDJkrtMU7BS8CB6D4c2OwwgnMbv/yJIrkolVpnk/UHx08rCGngxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fHSG6GOJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hwfo3U3u;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A4AB606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A4AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fHSG6GOJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hwfo3U3u
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFAPTQm4029736
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:17:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+8R179K5hAvM6Le2jK/cpZ/VBQG9UuXD7NzTI1fV28I=; b=fHSG6GOJvnIEohj1
	j8EJ0gAvANdX8Ft6pBQg9tgLYEXWEJzlx64mObDUrTEwIhCqVw1MN4Ww0rVljGt1
	7UQ6OqGOIz1flI1vw3eIAbg/KlWC8Tu8q4B02clmvLylyzbGbiorcHiXAhioRicv
	uUjFKlot9RE8Vs2OnlYYxU89slRnAdJbFsnHBHLxCvj0MBlHsrYNZrs9vHV17klb
	YWm5iX8Zib3EIerbGAkVLLugNU7a5VULGIGnCPtoKapBOLL3RpQmrpYc53bbUVeK
	kMBP7+j+Tx6KQHUJtt+qeeu4nQc4j1ko87UHLLiGeaWMnN6S+SXCVKiKPdqQenfV
	lVlRNw==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh09rm0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:17:12 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5c9e0f047a6so17414e0c.3
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 04:17:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797337031; x=1797941831; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+8R179K5hAvM6Le2jK/cpZ/VBQG9UuXD7NzTI1fV28I=;
        b=hwfo3U3uDWdJsD0RZIpQJnKmmgk4TNjLfTo+jruI0K8BQbk/K4idN4OAu73utQUrfR
         2EIui1Robidxd0Cw5eQYygalR88ilV7uUkPl81Rku9Fobm5jFgs12hBt65bYsRI2lEu9
         m7s1kdLGQ8H2XDbf+54c5ltYJDTa4CWF49omCXYodgeTOyef8P81yJXWWxXNF5ABpQFU
         3cSChto8U3tqG4NKB86hgL5i8jZpF5I7qiYYAG0jpshwuVYVPcOJnNBCgHF91p986gY/
         zsHED1YmFFNP5oAdaCq8Qy0IMCet37kWIs2O7BkJUqCAev2CDO3QtJ9FNZRAwF565kRU
         33Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337031; x=1797941831;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+8R179K5hAvM6Le2jK/cpZ/VBQG9UuXD7NzTI1fV28I=;
        b=lQIFlnpjiVUvTcOwaYbfDohegabC7xSpA4QDtAqOfBPg2shZxGj7tmshnXz7DOesfk
         YNYn+JHY1cZtb5w3ux6k3f+1wqJST8fJaNSg0RDfpHVsOhq7FZQ41OVNoyipQXb3OaPe
         OUBrPDksK3sRMAxTQB0UQliF94W7Qk/GQ5/pwyWKJ42EMAVm/4Pfmu82kFLzb6FPCBMF
         mFKEx9KCPy/IyQZdcbaRk6vRCFGxxtGuTqE7KdGoBt9ydwQ6083AxTgUKpaDyfeG+Z/c
         znalzY/85KiROVQQ/bZCGL2h318e4wkt9uprVPDlde7uQOAzF3+OOOQT4XTf3oGR4yd/
         aUMA==
X-Forwarded-Encrypted: i=1; AL+hErE4b+KUbU8MlAfyK5cwZEhkNX6LOjawQVrIdHugApkMHWZDrAtbF9FuU0+LtpPNxpJrYcQUH/U=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3pO3U/OTI2AZQ90T0kqVr6tOHfYzZ2/PKsr40pnZyCjxzTnAo
	V78jmxAd3pz4lD3vaM41g/ELpYlpQ91Pv8XfbX0kXtFzfnkNSXC7zyQa6VV2LUc7nsXRRlnDswj
	WqHlvVx+iR5HXj7WhrC+6wjYjai3u87HuApozv6kIbttJ4DOCbr9qmZgc13M=
X-Gm-Gg: AZFdTZdAEB+zbaztykWuIfJYFEi7XNbMNyvloytWfe+jqxGutv+TSJQWXnhq5399tOg
	7DS4vMasiWA3eL5u3wAFxl/4yootCBj55CCTDxJ3do+t8CmDtoCCSIVSCYP/dd/aPTuS096x3VG
	qAA8fGRUjIPTujKAAtsZK9ZK8L3vtLPGeqGVWttilVmFXHe2WAlgbkYDIZ9NbYxcToievUcPxiF
	i/6ilcnzBd0V0E91GBWmzEpeBBmawOEsagEGcTBE1AwC90OSH4ctggiwVo6bq0FZtbKc08oppOK
	Bsw88kGwOojSvyuutFeuqkZ3DpiGm1tV+Gov6SwA4dldYxhTaooFMelYNFbc3lJqvZr08SDQ39c
	COevEDtMqZjEVgbbapu4bGJPhaQQM3A7wzD+FY1OI5DEkxeB8rnsiDLsPXw8q6VwCDz7vYNQ=
X-Received: by 2002:a05:6122:6844:20b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f06c0b0380mr6178928e0c.4.1797337031276;
        Tue, 15 Dec 2026 04:17:11 -0800 (PST)
X-Received: by 2002:a05:6122:6844:20b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f06c0b0380mr6178898e0c.4.1797337030848;
        Tue, 15 Dec 2026 04:17:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657363eb0sm53891066b.4.2026.12.15.04.17.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:17:10 -0800 (PST)
Message-ID: <155ec48e-0b6a-498e-ae7e-5740910767fb@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:17:07 +0100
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
Subject: Re: [PATCH v2 5/6] drm/msm/a6xx: clear the GMU TCM retention on
 destroy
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
 <20261215-dpu_unbind_rebind_display-v2-5-c54133fdf882@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-dpu_unbind_rebind_display-v2-5-c54133fdf882@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX+c/rRfB5UI9J
 nK/2PSoERUOhaFNw35B74ac5Yw9zKR9kdJlh+sZIXY/HeoqWYY5LvjRpXvvsnKmuB03dPHGfxAw
 Po6ym/lHoTgDCoBsOA26fYVLh3ryxiozxKFfCP4SqJL/taskp9/ron6Tg2pfm5Ld+snjbz3mVbg
 3G91Yd1yqkxUQzjUX916s2xCx4yMtOUWeHq5sPlvWUJxARhdjfluSGk+151nTAu0OocFRxPuKLz
 +K9y1VrcNpEhpvugvnZb0i0Amds/iuO81ytTiwpAuPZNtHXfrmxBWrEUOxZgKyTIYEnfh7DzBHt
 gqlByqMlJDIj9NTgRcv/dXoovPqJGljoOWLFpV4q6tJO+edoTIjHlomplVQJlDXTWgmDaff0W/a
 62obbfRBZRK6AYnoJZ/wVoBCwFUuxXsi6yd3/oBlTjKdlTIAkLde0IRQP1buhd778aZaeZTOm1+
 H2ozq3jj1Y9aG3dpitg==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b212fc8 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=baIlw1Zp5k7f4dbZrEUA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfXyEckTIJ1wnEA
 Iztj8xm0goOhh52RywaxmGOab9k/R4+yChr4816UIilHJcjZEvctZRmZr7PhwNbSQiSgYqacDnh
 RJ/YFRAzj8vUfadvYqTEN2IdTrCbCQk=
X-Proofpoint-ORIG-GUID: rIpqzo6yR9IZMVxhl0jsROxnIhU5ifgW
X-Proofpoint-GUID: rIpqzo6yR9IZMVxhl0jsROxnIhU5ifgW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150048

On 12/15/26 9:19 AM, Yuanjie Yang wrote:
> On a7xx/a8xx a6xx_gmu_resume() warm boots the GMU when
> CX_MISC_TCM_RET_CNTL reads back 1. The flag survives a GPU unbind/bind
> as long as CX stays powered, but a warm boot skips a6xx_gmu_fw_load()
> while the icache/dcache/dummy buffers of the new instance are empty, so
> the first GPU open after a rebind fails:
> 
>   *ERROR* GMU firmware initialization timed out
>   *ERROR* Couldn't power up the GPU: -110
> 
> Clear CX_MISC_TCM_RET_CNTL when the GMU is destroyed, so that the next
> instance starts with a cold boot like after power-on.
> 
> Fixes: af66706accdf ("drm/msm/a6xx: Add skeleton A7xx support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> ---
>  drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 16 ++++++++++++++++
>  1 file changed, 16 insertions(+)
> 
> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
> index 48f61b62b58a..90d4bd72f9ad 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
> @@ -2182,6 +2182,22 @@ static void a6xx_gmu_destroy(struct a6xx_gpu *a6xx_gpu)
>  
>  	mutex_unlock(&gmu->lock);
>  
> +	if (adreno_is_a7xx(adreno_gpu) || adreno_is_a8xx(adreno_gpu)) {
> +		int ret = pm_runtime_resume_and_get(gmu->dev);
> +
> +		if (!ret) {
> +			ret = clk_bulk_prepare_enable(gmu->nr_clocks, gmu->clocks);
> +			if (!ret) {
> +				a6xx_cx_misc_write(a6xx_gpu, REG_A7XX_CX_MISC_TCM_RET_CNTL, 0);

This differs between gens:

        /* Turn on TCM (Tightly Coupled Memory) retention */
        if (adreno_is_a7xx(adreno_gpu))
                a6xx_cx_misc_write(a6xx_gpu, REG_A7XX_CX_MISC_TCM_RET_CNTL, 1);
        else if (!adreno_is_a8xx(adreno_gpu))
                gmu_write(gmu, REG_A6XX_GMU_GENERAL_7, 1);


Konrad
