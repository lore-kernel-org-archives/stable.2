Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796553031;
	b=gQt/i8buRWaqAk8jqboOhSQPoweg3TRPhvqGKm8V3i7+MzeZnXBgN6d+TE9ARFa3deua
	 l8V8rtCBtzy3kDCcVDjHYATCxmEFL/EJPNwMC5vYr7nVU0FirnDK88jUXZyNLGq67cMaK
	 hU+a2sKpGdGKqG97+WOemyFwdAXCKPnDEajCygbDXwIp0D+laJp6oi3QkXhaM/tbc5c/v
	 f+7reYKlTMNfa2iZ7PP6P0mgUVcgeAGMgeFi69LBnW562pH0Ra1YJmzNFP/hrWDDOtAgl
	 63qYgt2eD6VwkOL3pEsRm+tRhBhIvPbRJKP8HGq2HqmeXC/Yy30gVVaof4uP+BrfXeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796553031;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rpxxXTMawyuY828e2L5/Sx5THGcu4XuPmyg28YLUviM=;
	b=Tp38FuP0gX33b+irck99f9ZnwAC0ifkzuBkqj7XgelKRTCzKAo9sqaPCqEB7Nngph+Bw
	 eBJZgSkaTs/iBGUIoQHGnob+rZ7dH0+VN5hrTvcJpHoDV2MMxJuRZeUpHL6mIV3DkXmJ4
	 QUnqRWkdaLH5uK+cX0caMpZ9PLK3/l246w0uez8ydZJXglX9XhSTqIuY4LkWWvYWUoAQV
	 VOAMJ5sEkOxqY7np5gC5GQV2j5xv3iY0oMThee9dPMDLAcuc7DDg2+ktAD0Oy9wXJ/YYA
	 ensFDYNKQ3/oBvRKQCPiAS3YMCMtGhZyDIc+U+CLzVX8/xrUx0GbD8UoRoUBfgkDW0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C9uS2Fo3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lw2hSxUC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 484DA606A324
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 10:30:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 484DA606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C9uS2Fo3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lw2hSxUC
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6AL2EC4150334
	for <stable@vger.kernel.org>; Sun, 6 Dec 2026 10:30:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=rpxxXTMawyuY828e2L5/Sx5T
	HGcu4XuPmyg28YLUviM=; b=C9uS2Fo3Gs1mppA7ElM8kdG51T1BRbRIxaGtRLeY
	2TLoOPlYzHT0phN0mbP8XfT9fEf8mn3/dKptiIKyez2JrJ14qlAjv9mXFhGS4TM+
	1HpSO+XRa9V8GeNSeJJEYa/8yISRLvnKwDpKw+shaZOG4mWW8XHyLvhcblsgMe+Z
	5T0NDdAOmvjhrZrf2gzuhnFhefRjkTDawXN9onAZezlAAh/vn4Q2aOLUhNjmXkSW
	+7tHPJ4+nCNG3NExsVGSUESeUg85UG0gMiwNvCq1Go/CCnCsXTn+JXd0TpabU4H/
	icgUnxK+TJR328oTa5Ankf1ZulESVLtg29M6FYIFP0U+uQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjtkbaa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Sun, 06 Dec 2026 10:30:29 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-54af6c38092so29917031cf.0
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 02:30:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796553028; x=1797157828; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rpxxXTMawyuY828e2L5/Sx5THGcu4XuPmyg28YLUviM=;
        b=Lw2hSxUCNVeqXQkTwwemEd06TETunTh3bwoa+LUT75PGJ6OKVeaJemR2lJJ6DTxYSx
         78FjGG2bqCsKKpMpCPMJoiulPJNkRyZ61vwRW5ECV69uNFmMziILBODvF5eIS2zXasB4
         WeiJMl2yp8HcHmeFuAsFSbyWtj648k52WvdDWgrpNwp+zWZkGeISbw9xxx80dbVyRBwB
         AnwboEX2/OmPYz98iHJZ1DLHlHLFRZKhvQp1NG20qjhgzJMnCwymPYXSGED4nAadX/J3
         gnut9Kj2aYGOAWgmFGIuS6pK6Cvr2NNEu7fYjFVfrK4eqzot5ChDm13xYGOj/etOdSyf
         qwKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796553028; x=1797157828;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rpxxXTMawyuY828e2L5/Sx5THGcu4XuPmyg28YLUviM=;
        b=ABazdwDxO2DT5yZpVFT1DO1NUHyvDtfRPwtI7Qmzi7hA5tNHTnIHZm3g2M/mBH/NuF
         QUHwdTpTSZ0weL+9SDLOFXbINnIpxjyr22UVMPytKV0JhweiRh5VY20THJh3WIDcGa2f
         oAJOA0E3jiyKDv02A1hx4rowpFzscY5FVXqElo4wMXtLGBNy+sgthYRivr9WBiR+qAas
         lQVfJdlCfHKwaPjln+7/f9CQoayYUDMML2UU20i4tTsmOd3lv6ZC76uwC6TUBsnFuzrL
         OeHkeBhbXiHunyz8vO4YtbsyICbKOZpVhNdvfQGBSNnDdv04OmuJ2gyu8D0i+BV/H/X5
         /KEQ==
X-Forwarded-Encrypted: i=1; AL+hErE34ZQXeYPjf2ZCkoiaHRWK66R93ulNav9vUVR8SNRqMDGAmL8NLmvdyg9P3xIju3BrwBTp1es=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9BMU+sifX4NKKEXS00KV8sjgEC9+T9SD4XxcoGcim09xytgJ2
	Ge9kmRO17cU/n8qS7t02pzU0yUfJXpO5pLI7eMR8ZSb9Sz5bdAxey/XC3PLR8P6hDi8K3T6IXSh
	0wN6JXaWqEJenBn1fHWb5340zdWvtGHwS1nR0gPb/8Fo6z835dlcwDMrtIRi28WGl+dI=
X-Gm-Gg: AZFdTZcmeyw8vaRepfk5IWEEZNK+XvCSn1UdxQm9M1TdZKsYHrBpsQmvFZVBKjwACB5
	2dgFt8IwWMLbas6yDXbHCu2coGyLaX6frbJ3DDgKAI9dYiK6PXNSKurl1tjX8QuJpWKcMBV2aFD
	CbcFsvy7LFo9okjBeK53eVqzBVhWixDFV2K8ObUgdEMdRdXSBtt+VAUwUBWksCkJwigMoUc18E8
	Btn1GMaSfd/ClbhimwP78fRkPtY83sP3YCd9nr/sDjvJKuVXHOYCi9Gb6csgBMpoCB9oiQakHdW
	zRxH3JjdpsQP7ijeBpenHoWrzqKVax6VGLMRbTG4rPNcMwUt6O4PaQOVVP8YaD2PIuXBhj2WRMu
	YeP73PxD6Cv8uK7uSK6fdzkWLFEe4QDUM+B056EL5RK4sn+Jc7IKVHnt8k41fxaIv0eLSC7/npU
	0pPrR/VjkBE96l8WaXPkEW4QbKvbD5rsPqh0Jb1FKWKc38yROF+VgpKAq3J8/1
X-Received: by 2002:a05:622a:392:b0:55d:324a:81f6 with SMTP id d75a77b69052e-55e38969bd7mr108707371cf.20.1796553028290;
        Sun, 06 Dec 2026 02:30:28 -0800 (PST)
X-Received: by 2002:a05:622a:392:b0:55d:324a:81f6 with SMTP id d75a77b69052e-55e38969bd7mr108707181cf.20.1796553027837;
        Sun, 06 Dec 2026 02:30:27 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa38a5sm2272166e87.66.2026.12.06.02.30.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:30:25 -0800 (PST)
Date: Sun, 6 Dec 2026 12:30:23 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Jesse Casco <jesse.casco@gmail.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH] drm/msm/dpu: link Glymur layer mixers 4-7 to DSPPs 4-7
Message-ID: <vc2mnxuy44c2oqhhobdxmfoh2n7poccoqey7etlelpxln7rx7k@2znuryauhdeb>
References: <20261127210857.65336-1-jesse.casco@gmail.com>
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
In-Reply-To: <20261127210857.65336-1-jesse.casco@gmail.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzNCBTYWx0ZWRfX152jhxM2W/gY
 +p4STS5Ot9ds/8fedcL3mvLCI6MYoYoD5CEx2Y+GSMKnXR9X970ZJ3xk/PAE66cqAlodSOY5sTK
 hK6gHHpRyK26pqRJiqAvdm4hfYbjHDHGwOxOCXDVH+EXNvMq+90KqAsNNqHIYA72GO2IgE3712G
 y6ktmwWaVvk9Do8vv4TgE6zWLZ9cAfpQgOT2sxtc1RQKnC0n7kIezswwJM5lyKgqA97i6F+RNoU
 T/OwiIk/31Kd6rtjayEEWm60EA8/j8gkMTxNTdRuKkBQKf7qpB4nRA1z8Bh3D0FS1obOyZZEmEj
 Ltvkimd8Z1dG3S5iMxz2tBqTfNY13cC6+5CTtBdrmqw3svPVlxq0ICQMogzcaT9LafN7mY55fzD
 8WMxTPKV2p0ZcS9Ix/uPPUFsXOaZtQOEkWf6UStIGDYUVxaMfDc/HFuqenDxtcVhbAPHWt/Luzu
 hoWeQ2h4qy/ailRsvSA==
X-Proofpoint-GUID: _-RnS4d-Iy4Si4X4AeXJ5tUzF-2rAfvl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzNCBTYWx0ZWRfX25OyY2PDjMgf
 IX74slmT3PUSfvWRipZzCfKiKEMmfKrBAPFrw3fLb+iWtunnk6jzuPNm2juohIJfpi35A54GfKC
 I+l7L2IRGcV+XadwpRV+tegn8kURFPw=
X-Authority-Analysis: v=2.4 cv=c4U+0h9l c=1 sm=1 tr=0 ts=6b153945 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=fuAufeGScaSSvGG5OYAA:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: _-RnS4d-Iy4Si4X4AeXJ5tUzF-2rAfvl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0 impostorscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060034

On Fri, Nov 27, 2026 at 04:08:57PM -0500, Jesse Casco wrote:
> The Glymur DPU catalog defines eight DSPP blocks (DSPP_0..DSPP_7), but
> only LM_0..LM_3 set .dspp. When a CRTC requests a DSPP per mixer (e.g.
> for a CTM or gamma LUT), any third display assigned to LM_4..LM_7 fails
> resource reservation:
> 
>   LM_4, invalid DSPP_-1
>   failed to reserve hw resources: -119
> 
> Set .dspp = DSPP_4..DSPP_7 on LM_4..LM_7 to match the declared DSPP
> blocks. Tested on an ASUS Zenbook A16 (UX3607OA) with eDP, HDMI, and
> USB-C DP active simultaneously.
> 
> Fixes: e2aeb8deddae ("drm/msm/dpu: Add support for Glymur")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jesse Casco <jesse.casco@gmail.com>
> ---
>  drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_2_glymur.h | 4 ++++
>  1 file changed, 4 insertions(+)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
