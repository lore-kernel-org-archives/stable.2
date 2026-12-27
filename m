Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798341563;
	b=EK5FzGpqR11xIH0uyR/N02TRIKq52FuzsxsX221cP+a4tjp+fPlrFts5p6cmPUtqxLbh
	 BQy+OGuof6UTXxbJvJ/3GD7bhLkoL+QpE+JJFNOF0McBl4NdIyUfcJFBAk8nMMbLh8kL8
	 au3tz0/ZpBw7Q8vSidnytA2BTuzJeyu8/jdh+oqreWk5LcrrTi00cjbIp35AFsDcpSTJ/
	 pm6Qx9y6TYi9kUCCcmgtbB+LPILe2PJoEZAeup8uGV33YHXyfZOZZBScVRnSbr+OUYREI
	 ms5SDqubwUEBvk6HtsfoNsQux2n3UynDegg2EYPjnYd8jOpTavEzb6RaYgG/05q2lOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798341563;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ro0CAiWcptKYRi6F4xtUD3b6uA4YZfrnOBbKrv/Z14U=;
	b=hdrX5rlUYQ6wt1dGFuvS2JF2kGPQL7gGnhpkCIM/rd3wUv7Nl9LB1uYdnEkn35x9fBxD
	 hbavbrgtKN6jLPFVSkv7mnX8/LE/vKVMOuo09v6a/E6C9VtsRZesskleoU/i8nO7oMdVr
	 N/smoYYo0JaK1PbgfQ+hr+xyA3bt++vN96i6DTlDHc4vhrukhxvEJROh1ZqaeuEEjI5lb
	 OVTo2lfhclpFXJPJ81jrD2ChFTqX3MGhQcIrGQgOgy+jfFW6r0GoD7MVTHTIBUY2CtcDM
	 eTtp3Xf7mLeb1h9fdKXXVwlLPQyM/og1EyLtWaYDejpYZ1pGLSyHJdzn3ECtIv+Fn7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D6MVafEk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="XezoI/tb";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E2E7606A31F
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 03:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E2E7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D6MVafEk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XezoI/tb
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR0kPmB856755
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 03:19:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ro0CAiWcptKYRi6F4xtUD3b6
	uA4YZfrnOBbKrv/Z14U=; b=D6MVafEkp3yye4mb+gkxoJhXjoUUtHRob5BVImIO
	FTrv4O3JFIK05b5t8q3FMGTLZpDb1V/NTLfZMShdGt9i8izPnBwhyhmNoyX3B4iP
	2EjqfTHpr3nhIGBJKbUu0vYGZMH9JlN4VHThmSp/xEdR4i7hWrcgG4gMk0Maci0V
	b/wp4zzZFivIESndxsYzBUiyZxMZuzqJKwX9HQignKLHin/5vuEW8DTq3bV0jMdH
	e7kOHW3X4OQFWXoAnP8Hen5KZs69BgyIUrlkbVfcszoW9nnoRSZagbR/nDL9isnq
	bWc5GL2EsgDC1c6kxL9vc/8SKuu+nhoa+77WUbOyCXBKAg==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6rjsnt7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 03:19:21 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9264e2269easo64124666d6.0
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 19:19:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798341561; x=1798946361; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ro0CAiWcptKYRi6F4xtUD3b6uA4YZfrnOBbKrv/Z14U=;
        b=XezoI/tblB/sHyc3UanyKAfmuWJJLwOidCLl9Le0Kf1LrHjOMUgj+4D0lLrYeZRd/M
         5a2YHL30pf2b6HjfAKY/B9S3Id5z+2Q6GZKWE4wT/TOO4bYtOqhrRPspWI6UyIAiabYW
         2tKEmZ3ZjcgibpTrbu7vNMTQpzupD67SttXjK1hnWouk3TUYBseiqXOFwJWc6mv5xLTB
         loOYVcz+9I7TvScTUOkDQ0OJD59dcPIPtof0DCq3gMJJaC2M6Eeoy+R0RFnfdtz2UaPe
         8+qoeT2X9VsomU8uq8BOCRIDcYMjutLPfTzPwDVTzjEiEZZf2e1mWIR9ipCsngf5oo//
         zbbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798341561; x=1798946361;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ro0CAiWcptKYRi6F4xtUD3b6uA4YZfrnOBbKrv/Z14U=;
        b=gKF3ByZektD+HNBwvEmGmv1nw5GXjgwoIhKstKmzKBMYqwkaPIQUkid1z5Cx0TSPQP
         FG5TYIoCnZZTvT58d4pfU3q0AMBatA5vbPBcxCqnMXvzQnFpj6s/ukTQbNN42IVrC/j+
         VZFYs0LsszCsORNU2GtaiPui2tmcNMmJM96RQkxGRVtqKqr4joNQh71OLXTVEW/KB83j
         x7MNBgEOb1Jjua5LAmeYU1WSFvQ/zO5bT3fxSnq1qhpg1n5jpMioIErOy0eeIxXpfRZZ
         +DaZH5iH6TKzUuDKoBMevdE8WvRm/sPEiv/yE6+ywXacE0VLp6dmkzjnWCuMEPaUPIcy
         t/2Q==
X-Forwarded-Encrypted: i=1; AL+hErGTntoO3nvOIdvCiqbMIRSXd3Yqa9gAtzQO+/hKgaZoMTy14h5CHn14AI2igFBsFEUm8C04m7s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMb21z+JWj+qy5yPBtktsjeI7WKyHYxoz2XXKslhX95j1418h/
	8+7pDKEqhCxI3gEZdk9M2HYiwkL9y7aRIF9EJ6O0GKc8WtOE36IRH94BgYWziWFlDgfrZhZwrQ/
	Vs1pUHwbidMbv/YvyXcpxDEPg4iFAPOIg25cVHUcS60PSx30fPb9+rjCDUqw=
X-Gm-Gg: AZFdTZc/fFhTlrtYXHByBC95xT2rLw64D1ErE08a4hbf+s3T6IRu6rvuJr4gTx6hJit
	VuUPekdm6ZkPwAfGxdld4epelx0/zmdwavuomVoxQmabIpnWoz8xa9bPIgcUHCWDSLAHgWZiS9Y
	Kx5Ogmz2L4c5pPO5b3hyCtMg8D81qI9/snywZRKkqVLH9gE6Thi+37wM8dT9LIu/pnrnoq7t9hx
	q32tlRFUVVU9AAXv6rCJDLH+wwQwdFoACjdhkZi3M/iwLPCOl0uujzf8LUNI9M+rAdhsU5fnDhg
	XqTYtn0JzdMNBke5pJdPk26FIkRfsqx+8zJB87E6qckY+A498/lUjvKjvJZs0B9nR4kVDpE4YPi
	/GvaUO2Ypi+2AWq+SkiG6sNJt66aUjeO+XQZNRrkLb2VqragdNtoMHnIbA5tRJEQWN/DEmgwSvw
	6h+dSuME6IEZLVeEk2hWFRzZmne0miETAHo+jYTkQRGfJEAtZCC2gSEoT/XACiEcUB7+JSx/yV
X-Received: by 2002:ad4:5f4c:0:b0:924:9f1e:1438 with SMTP id 6a1803df08f44-9249fc97e40mr286048686d6.21.1798341560751;
        Sat, 26 Dec 2026 19:19:20 -0800 (PST)
X-Received: by 2002:ad4:5f4c:0:b0:924:9f1e:1438 with SMTP id 6a1803df08f44-9249fc97e40mr286048456d6.21.1798341560324;
        Sat, 26 Dec 2026 19:19:20 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5d8632fb1sm1582989e87.32.2026.12.26.19.19.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 19:19:18 -0800 (PST)
Date: Sun, 27 Dec 2026 05:19:14 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Bin Kong <0x200kb@gmail.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        freedreno@lists.freedesktop.org,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        linux-arm-msm@vger.kernel.org, Sean Paul <sean@poorly.run>,
        stable@vger.kernel.org
Subject: Re: [PATCH] drm/msm/mdp4: Enable MDP4 clocks in
 mdp4_irq_postinstall()
Message-ID: <ejkg2b3kk455lr7akybrd2iu6skotwxffb2atmalqsnyqmfxi6@jcu5hkmkyeqa>
References: <20261227-lumia-12-mdp4-irq-postinstall-v1-1-934daf634b34@gmail.com>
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
In-Reply-To: <20261227-lumia-12-mdp4-irq-postinstall-v1-1-934daf634b34@gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAxMiBTYWx0ZWRfX++pdOc4m3A4P
 BVtUdOX4HwaRDz3TRhmrnkXWy8jf57aBsVf1izlKtaN242bO3iKIJd4KkqkKcjajtQ8cXeTwy4T
 M5evNj86HLYADGKWBvowFCM4+GY2uYY=
X-Proofpoint-ORIG-GUID: apc1YTdXOTX78BvNF-08LBQXKw79csUx
X-Proofpoint-GUID: apc1YTdXOTX78BvNF-08LBQXKw79csUx
X-Authority-Analysis: v=2.4 cv=DYGCOftW c=1 sm=1 tr=0 ts=6b3083b9 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=T8Tc7iaHzYw3JNKPOREA:9 a=CjuIK1q_8ugA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAxMiBTYWx0ZWRfX/9tivel+QtAR
 FMv4fHaso6Z4cVvjxcUeud3RnQbdXE3FRr2wD7wsHGHLfb3XPJNyDcQ+tUwXxth0Srcb0Ww7bhS
 /YRUuyW//7MgIiKnChkz4xXuVHJ9+mSDBixTBD8lRillDYIlU2vl26X61Zg+i+HpTNA6ADl3SWd
 VTq00z0XjuQTA+FRO4zGx7Q+eXqR4o6QBoSczeCa6DudVYQtJl91Zen5m/PW4kuq8qL5ardhbwM
 qbxezdnOlbmaGF3rYMvWYxbM/gGugw0AozLTLjR0xImAaom7NIU2HldIkZAwebkYApphVzjmC9I
 INWlwqF46sG48JmZFMCEJzE9haUjA3XaIExfFueIelAfofv41Fm4jgF5Mqi4KhPkcSSIRFVn0g6
 Re2durYpPKLdzxrKYS3JkpopFYjUxeFxc+40KnObOcDqH5aJrnYS2sfF1x0TNOjiLL/owPp5ZpV
 ix9n6V9tuQBNfQ02vpQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270012

On Sun, Dec 27, 2026 at 02:11:41AM +0800, Bin Kong wrote:
> mdp4_irq_preinstall() and mdp4_irq_uninstall() bracket their MDP4
> interrupt register writes with mdp4_enable() and mdp4_disable(), and
> mdp5_irq_postinstall() similarly wraps mdp_irq_register() with runtime
> PM. However, mdp4_irq_postinstall() calls mdp_irq_register() without
> enabling MDP4 clocks, causing mdp4_set_irqmask() to write
> REG_MDP4_INTR_CLEAR and REG_MDP4_INTR_ENABLE while MDP4 clocks are off
> during msm_irq_install().
> 
> Bracket mdp_irq_register() with mdp4_enable() and mdp4_disable() in
> mdp4_irq_postinstall().
> 
> Tested on Nokia Lumia 1020 (MSM8960 MDP4).
> 
> Fixes: aa80a4a5190e ("drm/msm: kexec fixes")

Please correct the Fixes trailer as suggested by Sashiko. You might want
to tune your AI to look for the actual patch introducing the change.

> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Kong <0x200kb@gmail.com>
> ---
> Base: linux-next (next-20261221)
> 
> Tool disclosure: an AI coding assistant assisted with auditing MDP4
> clocked register accesses during IRQ installation and drafting this
> patch; verified on real MSM8960 MDP4 hardware (Nokia Lumia 1020 RM-875)
> running Linux 6.12 and rebased onto linux-next (next-20261221).
> ---
>  drivers/gpu/drm/msm/disp/mdp4/mdp4_irq.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/gpu/drm/msm/disp/mdp4/mdp4_irq.c b/drivers/gpu/drm/msm/disp/mdp4/mdp4_irq.c
> index ddcdd5e87..35dcc31d2 100644
> --- a/drivers/gpu/drm/msm/disp/mdp4/mdp4_irq.c
> +++ b/drivers/gpu/drm/msm/disp/mdp4/mdp4_irq.c
> @@ -51,7 +51,9 @@ int mdp4_irq_postinstall(struct msm_kms *kms)
>  	error_handler->irqmask = MDP4_IRQ_PRIMARY_INTF_UDERRUN |
>  			MDP4_IRQ_EXTERNAL_INTF_UDERRUN;
>  
> +	mdp4_enable(mdp4_kms);
>  	mdp_irq_register(mdp_kms, error_handler);
> +	mdp4_disable(mdp4_kms);
>  
>  	return 0;
>  }
> 
> ---
> base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
> change-id: 20261227-lumia-12-mdp4-irq-postinstall-cee1b9b14413
> 
> Best regards,
> --  
> Bin Kong <0x200kb@gmail.com>
> 

-- 
With best wishes
Dmitry
