Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387686;
	b=OdJYugiTsak4/rZ6N2U6MBSfCGIf6NxSSMoS/UFFLZVAKjKdsOOA3CSgJWusNhW1IlEW
	 Uyw4WPj5/KOdwFLMeu8wtIAwfmXTsVhar7E0g7nRgKJD2QWOgsaCBJ/27dxTE0kKgKloG
	 CHRoR8e8J7RVXq9wSnWZcxz7f7uZIPBv3T4FFqz0HSWxjJVaBH4yVRCc2WJVvsG1cvygq
	 sJLYZJw9n8nvJGdrW045wF9TYdS9wuf1GlHT7Gvk7szBeVEaApLFmsG+dIpbvb+K199VE
	 uBpdPeyVxnR4vxqT4xbq/EcvYVuNPBSR8J+SMSoQoI1t8LPnrIvZAF4SrSqEFd4wxxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387686;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=a5tx2lShPP2wsTa1tHvglhJRwEUVOzr19372InCeUU0=;
	b=Sv8Nc+ljV1qtYjQvjFDxqlSRXhuGj6Ew4X7yU3TOu9OrvKNgnucyJT/jrscOKZodepno
	 qkDaroBWmX4x/ijlvugaeol8NskGvYXhFAJJWRjoGYlfqwXPz3Y2uAJTAWgqKuHQTiWaJ
	 vBTAhB7v763xxfkrSweFK46MjhspjmMEm7SXOs0Tcq1meFPkCMQfiSJjNNkvFPEFtqZGE
	 XPhdYe5PsrjwBLLAs/E6g4k+sfCuvMeC/ScH8V1+f+aRJeEbK+mRBKE8lncXty6fS439j
	 NuckmYqNcghnKCFrgGMfyuAwzrTu1I+XzdNP53qNq/VO5B0uZELM/7D8ONMIz0AjtuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VCEHKuJ1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NsacfFlM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90A61606A324
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:21:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90A61606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VCEHKuJ1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NsacfFlM
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bKlw1744674
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:21:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=a5tx2lShPP2wsTa1tHvglhJR
	wEUVOzr19372InCeUU0=; b=VCEHKuJ1lhNVaEeH6TkeUbyjvmSQC9hUxBg5kX75
	uMADoM3csUIxW4VpWfHD7pv3zbdW531GVh8lCtXRavgza5GQaHx5hDr0wcFHFd9l
	bQgK8oT8VXziUp2YcsVEL1tF3PbVZ2GVnQdkaIBx7uxhZ4zD8KgoWcgxC9kx3BPD
	rsBM/lLjc3uzUNwJ6onwPSPH1VW/Y11bLgHoeupIujSq1+WPyg6d4XKviWLV0scK
	Ws04SBbylCjrMnmoO1mIByUIQLCVcw73JqE7rdvgQF7Gp/tYCIyOElXX9jAyea2r
	03zhPdrgeJW6mw/qjICxeG0PxYuR9c5Cw0v6p5E7X/fRfg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbcfsckj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:21:24 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a3ad5fcb9so1521845eec.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:21:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797387683; x=1797992483; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a5tx2lShPP2wsTa1tHvglhJRwEUVOzr19372InCeUU0=;
        b=NsacfFlMuHgXZxkXIeysVQwoImQUWQegIuMh6FUoQseqf1xfQBr8gqUgxCMqsEKaFy
         uog+cXJULZE8CmP9c6JXacSm1NSPRt0jAJmhkWtVclqulv0byptwJyuyelTBZPeo5NF0
         FahpStdBENpsC4jU1a8oRw9MBdGg8uj9mH01gX2oIbOklUdgc3k2oGbsecFv/WpwcbGD
         sTR/9xB3aMFG8e+s8iEYS6lMmCgw4wC4m2SyVsiZZWTc30wT7L65nc0T+S5CnfU0KVKi
         vSCSxfsNIxqBC6fKUjq5D/sDA9Rj1sYUDInYVUnpcT9D/J3G+I8Ev2mY6IqOI9gxBzVM
         CkZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797387683; x=1797992483;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a5tx2lShPP2wsTa1tHvglhJRwEUVOzr19372InCeUU0=;
        b=IKKpRRAwuU3TDCPN+wkHW21Z+uK8sGu+I3QlrH911kqblrmorQ/4ZIA7Vs3I6UNUe3
         DesVOwqJ9XzMPs0pgVs9YxXrZz5tz2oeo4MunQl08suIsrjpZLPhzQC2wv72TsLFjrQb
         UBtuN92Um7NOFTtgbz1ws1DivTasZsRqy2RZZUcuq0VXMAzJTDmiTPTbk6MhOs1BbBAC
         jg3LrpwdSPxXlvORhluGD+lx6xMZF+dvDHGV0PiDfVdcNle6W/me8U13rNW3GJUuzRzC
         rDaluJuE0XiaGGLyywMVNzBOJxeUPi6w49ECkhmwoFFK0f77OBE+HXSfDU3JwocOa4NE
         E1/A==
X-Forwarded-Encrypted: i=1; AL+hErGpCkuOCxKTeHREnRpKgbLDBbTf8Axm1IDHQpvjZfQfabbrEkOKZPkiyh1d5tlBtWpEiThj0kI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUky59/wLiAjZE8jb92yYxsWpBnQCGowzpfZPhNrVBnijAaoMk
	jKVLGTg8mKbm/o/MxqcNho5+qR6n27cAR+VdoN6l+vs2IDtwFq4kVyJYssIaMCFGV0Hzyz4dmsc
	nUpj1jelj+G7qwt+KSa/ZPVxI8RIupjyGlLcYzTNSqC5DJmNLjjd8maI1Xu8=
X-Gm-Gg: AZFdTZdpc/AZHKAsnMHYRRj3VD5agSsinD2QkhsGBszEOxhnp8hZB0sExTqsUnNi5Ir
	qvhOs6IrZEDQ/yeNTp3k92tx5iFzosmBpoWouvkK0qhFLsorfeN2xjdhGS0sWTG46AsTcAWPSdv
	1CEnSroizUrhjamkbetYk6IXkNLknMBNUrZmn8e1x/VILWfYP4esyvprht5pUXFZTbBKo3FNOaZ
	URNgh9uWCCzoB1CmqEZ7IpaAiGTzXNLpmZjDWJUepuevjnwt/R7LBRlLuNWhXaqbQB5jOiBRkZa
	XIxJvKXodj8hr6vmTMD79eV2vAj4xWXrdOZ4pRkZ95O/o94DY4+guYxiBn369+A+MIEax6iZh/e
	yBheFOevNVCAZLGTLUBIZGja4+T3i/qe7P8BEl8D56dX3qO01pr/v3OZceEMO17Mhi3qDGN+4tq
	q5S5wkbw5R7hnZLyIsPNIa3YkAsjObs6y7pdpYAQ77
X-Received: by 2002:a05:7300:3b03:b0:386:b0f2:fb1a with SMTP id 5a478bee46e88-38a57699e93mr700389eec.18.1797387683259;
        Tue, 15 Dec 2026 18:21:23 -0800 (PST)
X-Received: by 2002:a05:7300:3b03:b0:386:b0f2:fb1a with SMTP id 5a478bee46e88-38a57699e93mr700326eec.18.1797387682511;
        Tue, 15 Dec 2026 18:21:22 -0800 (PST)
Received: from YUANJIEY2.ap.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm6222820eec.24.2026.12.15.18.21.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:21:22 -0800 (PST)
Date: Wed, 16 Dec 2026 10:21:12 +0800
From: yuanjiey <yuanjie.yang@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Antonino Maniscalco <antomani103@gmail.com>,
        Sharat Masetty <smasetty@codeaurora.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, tingwei.zhang@oss.qualcomm.com,
        stable@vger.kernel.org
Subject: Re: [PATCH v2 5/6] drm/msm/a6xx: clear the GMU TCM retention on
 destroy
Message-ID: <ayH1mHYTE0CXrmJ6@YUANJIEY2.ap.qualcomm.com>
References: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
 <20261215-dpu_unbind_rebind_display-v2-5-c54133fdf882@oss.qualcomm.com>
 <155ec48e-0b6a-498e-ae7e-5740910767fb@oss.qualcomm.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <155ec48e-0b6a-498e-ae7e-5740910767fb@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=C9Z8WgP+ c=1 sm=1 tr=0 ts=6b21f5a4 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pkDwUD0b_EcSOFUrwfwA:9 a=CjuIK1q_8ugA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: 2otG_zzYmro1zOlTwqwLLXa8pAB-eQOK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwOSBTYWx0ZWRfX2tF7Isny1MXo
 yBxlXT2b4kTUlG2PbIfrTXgslQeIkAEQD2zsMmw1LQvrEIqmxCyA4mNSF/DEbnarVB/tOwskCeD
 HdxoVhSBcXie0KhIJ9zNpwfdvHRKf2UZcxDGBvIG53vhyuKNOEGkibET+c8TvTJSft+o5hUtRnQ
 rVpUawgIpdGJqjb9AtNdUgUXTjdBxKiiv33XDsEvzNQsRP6TOErd4j+3QXl8CIzPsVOU0DZOnNi
 cPn5/3Pmk4VL67X43mbE+NCB+l+BbVqJk9wQFXP+ilWCbHX8mFQRJLoUTvUF+IUObaOM0DkI80D
 T8AFdwZYZov1VwdZon3zxZCksrkMYpCRtnLoGnhuSJt1luUhEf6EzYSUl6xCuxt0zEwdScz64dy
 k/PsK8jtxsauOLn3JvZ09ixQTueLeg4845TBtauf4g9xYW25vBtQAWeCBmUGyXB2ezuzP1efaGK
 r+ylAgj+IU8ELIKCPqA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwOSBTYWx0ZWRfX4zU6iWOIhBkt
 O55RWyDBfneV9a512ykuCcxz5Rju/I7b7tMC32h2SmptLoi/8olESIE/dFdEGpB2ZZEesSj8ZUt
 d4ZIw42xw64cpYOvnDwkaOkkLTyPchE=
X-Proofpoint-ORIG-GUID: 2otG_zzYmro1zOlTwqwLLXa8pAB-eQOK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160009

On Tue, Dec 15, 2026 at 01:17:07PM +0100, Konrad Dybcio wrote:
> On 12/15/26 9:19 AM, Yuanjie Yang wrote:
> > On a7xx/a8xx a6xx_gmu_resume() warm boots the GMU when
> > CX_MISC_TCM_RET_CNTL reads back 1. The flag survives a GPU unbind/bind
> > as long as CX stays powered, but a warm boot skips a6xx_gmu_fw_load()
> > while the icache/dcache/dummy buffers of the new instance are empty, so
> > the first GPU open after a rebind fails:
> > 
> >   *ERROR* GMU firmware initialization timed out
> >   *ERROR* Couldn't power up the GPU: -110
> > 
> > Clear CX_MISC_TCM_RET_CNTL when the GMU is destroyed, so that the next
> > instance starts with a cold boot like after power-on.
> > 
> > Fixes: af66706accdf ("drm/msm/a6xx: Add skeleton A7xx support")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> > ---
> >  drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 16 ++++++++++++++++
> >  1 file changed, 16 insertions(+)
> > 
> > diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
> > index 48f61b62b58a..90d4bd72f9ad 100644
> > --- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
> > +++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
> > @@ -2182,6 +2182,22 @@ static void a6xx_gmu_destroy(struct a6xx_gpu *a6xx_gpu)
> >  
> >  	mutex_unlock(&gmu->lock);
> >  
> > +	if (adreno_is_a7xx(adreno_gpu) || adreno_is_a8xx(adreno_gpu)) {
> > +		int ret = pm_runtime_resume_and_get(gmu->dev);
> > +
> > +		if (!ret) {
> > +			ret = clk_bulk_prepare_enable(gmu->nr_clocks, gmu->clocks);
> > +			if (!ret) {
> > +				a6xx_cx_misc_write(a6xx_gpu, REG_A7XX_CX_MISC_TCM_RET_CNTL, 0);
> 
> This differs between gens:
> 
>         /* Turn on TCM (Tightly Coupled Memory) retention */
>         if (adreno_is_a7xx(adreno_gpu))
>                 a6xx_cx_misc_write(a6xx_gpu, REG_A7XX_CX_MISC_TCM_RET_CNTL, 1);
>         else if (!adreno_is_a8xx(adreno_gpu))
>                 gmu_write(gmu, REG_A6XX_GMU_GENERAL_7, 1);

Ack, will fix.

Thanks,
Yuanjie


> 
> Konrad
