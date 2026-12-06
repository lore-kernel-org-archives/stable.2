Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556008;
	b=sptzp0rDxvbdsqipHp5XSiPGJ8gsn5pdOlCY1NROHtUBperuowlTEP1b1JwcA/iW1SZq
	 zzVsgRsTd9ZgAgdgwAzVJ8jj54a4vHsljsZ8cPMDJm4XlbTZ/lKn3dkeHJQ7UxQDmSFL2
	 ALVLbP3E+ccF61Ebrzc4qCaTya3PL3NTXqgoWZJJEBqX+xoSnN0mkx8Ystk7qn1RujYJW
	 zqZn1vA9d61zB+IsU+nYlcl9b++Bvw2O8FGV25jmnql4h7Ao017ja7d2DjgEfU/hI10oA
	 KELZvtiOp98VM/7aFJgvijerC/eLk/4ijvnGUsCJiLN7pioEbO7lBaY2MfrKJZrtzrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556008;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=j3ni14EphtIH8RqD6SKvNxnIUkVv4I2TrJYMBryAUGA=;
	b=tFXdOQtiBbQ1sBCV2XbGaWNUqIvwgdD6WLk3c5lnsM1sHKvedm3NpZHvaWwbzZeW+Spt
	 KuHNFR7Y3tcdcafVLLD1D3qPwdfWAYR4a0dECsDYc9KKxua7JMY/3FRBJmcY+lvmeWxf2
	 QYwvZcJ6ebP3gnqq1KLlK3eg4GYZ1thXmbQmUNURmq6+8yBpyOUxHL2JpFJCXqn4VChRI
	 IO9ZmG/Y0qeFYQXzZTw1gipMBgrD7I7vBkkwLFQDK7Dz8IEG4K589CG96rvu0mawltTbK
	 NwJIPRb/obG2sM5lck2eZLBBFTH3q7IURtk/FWu7StnH9l5YK1/YFmLgRmiwprDNJig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IREGWpP3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fAKhRzxh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E35B606A321
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 11:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E35B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IREGWpP3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fAKhRzxh
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6AMTMO3926751
	for <stable@vger.kernel.org>; Sun, 6 Dec 2026 11:20:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=j3ni14EphtIH8RqD6SKvNxnI
	UkVv4I2TrJYMBryAUGA=; b=IREGWpP30FAAa9g6TqUWbvm+IT7tKHVY22ZN23UA
	KukuC6YDCHdur2Zv/TpGW0jf1lDCBC67g8lx2JDZWrJ9X8Z+UCY3FwUu0l+zGqFW
	uqE3cqjTKFZylscyDl8aiVyUpmIkmkvqAUUSddEwkSRfTlV5q2VwswZzySBDzrZK
	NMd/3E6UASFIrqTx1+aJhbLZrIkzulxXsCjuiZwMCZ5N1tMYlV6aXQM45Mb92c3O
	QAkvKgpz09Fc8O9gafNtq5q6QYCywpg/NIVVq+CNi5Z25HS8ERJqXXl0zF7q70Su
	brOvZvKZJ5u8K714TnUIeDx9JwEaWIg1xe1sUFUNi94gcQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs3dwe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Sun, 06 Dec 2026 11:20:06 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f5844e383so412144685a.1
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 03:20:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796556005; x=1797160805; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j3ni14EphtIH8RqD6SKvNxnIUkVv4I2TrJYMBryAUGA=;
        b=fAKhRzxhHckcO5m7IUxRBsRJ8qmERxOziwfbfAQxncIOUaQ6e+Vg/rMXjgUcZcCJAX
         rqqejMbKokFbO2g9q+bBRrN08++0mOEuxLBc1R3BZCX5DR50sLHJYNenucB/ZxX0Uw6P
         wRCrDGtd/KI6Vu8i8L4JpWKmKmd5R9b3YtjztVW1CviSr33l6/RzkqaY09k0QfAAs2dk
         iMDyEXS99rtxPW3qD56vWt4fnId0hZgFg3pgciaY+BSUd+LlUpBxmTlhY5C4j2+uzYln
         stW2qTJuBX4uiuC8/RUzcjMELkJpRcg2ufTPRXWqhceI+j8IS+IiPmkqSqQGo61LSs3b
         J1Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796556005; x=1797160805;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j3ni14EphtIH8RqD6SKvNxnIUkVv4I2TrJYMBryAUGA=;
        b=PHEobiy0ETsDlK/rr+b3SmtyItU2Zo7JrrNcUGJLsHxJv0geGdWk596d+Sr++zIpFR
         UcmqUqoN8gvP+g1stwliCw0wLbkKQFn7jNA0MvOZkhMCC35AAyfdh2Vx2vr36ePQFD7n
         G9nJs52HmJR2iQ7bNHl0XXkVRB8WfIweIBWC5RldoP10oXiiEZCtUVlvd+JNcG+SxFet
         6FpOzyb6PQZGr6SgDimP/SoBfw8QtTqc3mGtT7fCF+Nh0VqvJE/8+DjxqqjTv7YXlG9E
         b0c8cRiOE9n0g3jsQbGwwZRNgYKEdViHH0ah9Z2LfT08m4xU1bhbZsJ89EMKRYK+v9ac
         VjXQ==
X-Forwarded-Encrypted: i=1; AL+hErHUSpy53Ek/R8mQoCUnpskU/45RK6Vzy4bEjomwkVjCpgRnzcbKyNKEyO1n7EIoOicorUhhYKw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8okRbYDlknjVHUwa3TZNqe2q4z4qlu3tD8zeT+HYJStgp1vstH
	0z8RD0Cml7z4Axfj6MY/jz6qPaTQ/wRLk27n3Hv7xxNX/UtZtQuihp7ze//ug9HpJDCPv4pCgRy
	oCUIArzTpH9vrV0BdNS7GnkmooPD3NxYf0KUc7xSrKCpD1CV7ajZ02PgsYas=
X-Gm-Gg: AZFdTZcqXCqMQ31yrtxYed4wUVjYTgQFG7uvCeeMbS/Qfd0TE7AR2GYt9EGffx7jqDo
	3ouH+qzVsuFSVtHYFVURtvcxFz6uUsg5YP+Ob+DNwvOWH+g5W0zIXPgchkV4cpZSTrSwOQg3xtC
	edPHs1B8tCr6AxrbCWnzfmXG4Q30f6XXMMuCviKjTu3coLDLemoXDMl/2PVvUvJyo0bJsNB+7r0
	N6XHxR9focsuGUtE2sTefQzSv6FcHph3+KtcOukAXj/Hx2P0gxsAlkyNQeoTt0i2JWgcucD2/R5
	RDoyFAUEOfep75LitnHpe8Bdo2RaDW6g6F7HQuprz/9OAtGGEYEFYycLwhK2+kBQ9dAYNUMAqCo
	43uASPnJ2fnDkzOoeuU/h4vXogYJhFIb8KQABQjXFri5IGSMe8AMs1P/bt4mOiMFqS8qPOP0j/G
	6YoDcoSk1OXqXnP+uTDDyWrGyG/Mamn1JGpaY9qTs5POEwKiM5opuSEjDzTsgb
X-Received: by 2002:a05:620a:46aa:b0:93c:7f48:8f46 with SMTP id af79cd13be357-94a82692fd3mr1107524785a.4.1796556005406;
        Sun, 06 Dec 2026 03:20:05 -0800 (PST)
X-Received: by 2002:a05:620a:46aa:b0:93c:7f48:8f46 with SMTP id af79cd13be357-94a82692fd3mr1107521785a.4.1796556004949;
        Sun, 06 Dec 2026 03:20:04 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037de54bsm26455361fa.31.2026.12.06.03.20.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:20:02 -0800 (PST)
Date: Sun, 6 Dec 2026 13:20:00 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: "Beat M. Liechti" <beat@softbase.tech>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Federico Amedeo Izzo <federico@izzo.pro>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] drm/msm/dpu: don't reassign resources on color
 management changes
Message-ID: <tpfngokuaxjf7ivmjjlempirti3huclhhhscennuz4j3nqz6ji@3ovpkvfujlu2>
References: <20261101095754.33840-1-beat@softbase.tech>
 <20261101122943.8155-1-beat@softbase.tech>
 <20261101122943.8155-2-beat@softbase.tech>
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
In-Reply-To: <20261101122943.8155-2-beat@softbase.tech>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfXyjncQcHCOpV3
 oQez1XzO4jKsvN9XIKvAdMl0w+uKBinQFpWHqq1FRymI0AnqxGitgPlPHYnG2uIVdO/4KtbYi2v
 o23SdqxPsAXYLRZTV0rU11y6V2oUWsLfg6nStyjDYOl5OdNh0kCM7u4SU7na0f9BkzdtWt9W/11
 BnCeJwYYy6hQiBLmRLG8uUM/tJom2BV/QGU1ro6wfqEhWUHN6F1vrdmiV6sDpPSBjZ5p4CjrjqB
 1p7Elg5/3iDRptEkCslStdnX1B5ep2KxOmVjDEoBalPnFOrcF1fAzgJ3FRTggt1fhOaOdcCahEK
 0g5d2T4zVE+L/3Hf8bxptn5YxeYl01oqHUHfpoT5z1hbwSh7BeE5Eym6G4wol8MNWF3THep44FR
 gwk0HyWuQ6mxngejbIzsMKX0ERmQDm8p5RA47rfIL1er0Ub/YnsrgxwANRUc0FnsQDsdG9jIb5L
 Kp4kof/VsMhymaCQX4w==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b1544e6 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=e5mUnYsNAAAA:8 a=jVVUZ_fNmEkmwnTE8U4A:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfX4ISid5ViUnoF
 zipyi/dU1HrQQKnPlBq+hJT9gqPudjamT6ddPsYT/d6mP/PLcHxB9rJ1um2a2cMuM9naAomTerE
 g+slXEa2KZXs7GavaWPiosJACVy6x3E=
X-Proofpoint-ORIG-GUID: ZrNBwfCZEQtT-guwzWC49ufnqffzQ1Jj
X-Proofpoint-GUID: ZrNBwfCZEQtT-guwzWC49ufnqffzQ1Jj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612060035

On Sun, Nov 01, 2026 at 01:26:57PM +0100, Beat M. Liechti wrote:
> Since commit 39a750ff5fc9 ("drm/msm/dpu: Add DSPP GC driver to provide
> GAMMA_LUT DRM property"), dpu_crtc_atomic_check() releases and reserves
> the hardware blocks of a CRTC whenever color_mgmt_changed is set, not
> only on a modeset. A commit that merely replaces the GAMMA_LUT or CTM
> blob of an active CRTC can therefore move that CRTC to a different
> CTL/LM pair without disabling and re-enabling the pipeline, and the
> hardware keeps scanning out through blocks the driver no longer
> considers in use.
> 
> This is easy to hit with GNOME/mutter on a laptop driving an external
> display: closing the lid disables the eDP CRTC, and in the same atomic
> commit mutter sets new color blobs on the still active HDMI CRTC. With
> drm.debug enabled, dpu_rm_reserve() moves the HDMI CRTC from CTL_1 to
> the just released CTL_0 while its encoder is neither disabled nor
> re-enabled. A few seconds later the display SMMU reports context faults
> at the refresh rate and the external screen fills with garbage. Opening
> the lid again leads to a stream of "vblank timeout" and "frame done
> timeout" errors and the machine has to be power cycled.
> 
> Color management affects the topology in only one way: DSPP blocks are
> requested when either CTM or GAMMA_LUT is set. Handle that case in
> dpu_crtc_check_mode_changed() by requiring a full modeset when the
> presence of CTM/GAMMA_LUT changes, and stop reallocating resources on a
> bare color_mgmt_changed. Don't set allow_modeset here: if userspace
> did not allow a modeset, the atomic core rejects the commit instead of
> the CRTC being silently moved to other blocks.
> 
> Fixes: 39a750ff5fc9 ("drm/msm/dpu: Add DSPP GC driver to provide GAMMA_LUT DRM property")
> Cc: stable@vger.kernel.org
> Assisted-by: LLM
> Signed-off-by: Beat M. Liechti <beat@softbase.tech>
> ---
> 
> Notes:
>     Changes in v2:

Please don't send new iterations as a response to the previous one.

>     - Don't set allow_modeset on behalf of userspace; only set mode_changed
>       and let drm_atomic_check_only() reject commits that did not allow a
>       modeset (Dmitry)
>     - New patch 2/2 removes the CTM-only allow_modeset hack from
>       msm_atomic_check(), which is redundant with this check (Sashiko review)
>     - Link to v1: https://lore.kernel.org/r/20261101095754.33840-1-beat@softbase.tech
>     
>     Testing: ThinkPad T14s Gen 6 (X1E78100), GNOME 50 / mutter on Wayland,
>     LG 4K60 monitor on the HDMI port (DP to HDMI bridge), logind set to not
>     suspend on lid close while on external power. Without this patch every
>     lid close reproduces the corruption and hang described above. With it,
>     closing and opening the lid produces no SMMU faults, vblank timeouts or
>     frame done timeouts, and both displays keep working.
>     
>     v2 was retested on the same kernel with both patches applied: lid
>     close/open, Night Light toggled repeatedly with the lid open and closed,
>     and a color profile change. No SMMU faults or timeouts, no visual
>     problems, and with drm.debug=0x16 no commit was rejected for requiring
>     a modeset, so mutter is not affected by the stricter check.
>     
>     On msm-next the patch has only been compile tested (W=1, no new
>     warnings), not run.
>     
>     The RFC "drm/msm/dpu: Force modeset if new CTLs have been reserved"
>     (https://lists.freedesktop.org/archives/freedreno/2025-March/036824.html)
>     addresses reassignment without a modeset in general. This patch only
>     removes the color management trigger.
>     
>     The root cause analysis of the drm.debug trace, the fix and the
>     changelog were developed with an AI coding assistant (Claude by
>     Anthropic). I reviewed the change and tested it on the hardware above.
> 
>  drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c | 25 +++++++++++++++++++++---
>  1 file changed, 22 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> index 42d0a529b..cfcc3556a 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> @@ -1516,6 +1516,19 @@ int dpu_crtc_check_mode_changed(struct drm_crtc_state *old_crtc_state,
>  	    (!clone_mode_requested && clone_mode_enabled))
>  		new_crtc_state->mode_changed = true;
>  
> +	/*
> +	 * DSPP blocks are reserved only when CTM or GAMMA_LUT is set (see
> +	 * dpu_crtc_get_topology()), so enabling or disabling color management
> +	 * changes the hardware topology. Changing resources on an active CRTC
> +	 * requires a full modeset; otherwise the CTL/LM blocks get swapped
> +	 * underneath a running pipeline. If userspace did not allow a modeset,
> +	 * drm_atomic_check_only() rejects the commit.
> +	 */

Drop over-verbose comments. Ask your LLM to remove comments if they are
better suitable for the commit message.

> +	if (new_crtc_state->enable &&
> +	    (!!(old_crtc_state->ctm || old_crtc_state->gamma_lut) !=
> +	     !!(new_crtc_state->ctm || new_crtc_state->gamma_lut)))

Disabling CTM / gamma should not require a modeset (it's fine to
continue using DSPP-enabled LM even if it's not necessary). Only enabling any of
them requires a DSPP.

> +		new_crtc_state->mode_changed = true;
> +
>  	return 0;
>  }
>  
> @@ -1534,9 +1547,15 @@ static int dpu_crtc_atomic_check(struct drm_crtc *crtc,
>  
>  	bool needs_dirtyfb = dpu_crtc_needs_dirtyfb(crtc_state);
>  
> -	/* don't reallocate resources if only ACTIVE has beeen changed */
> -	if (crtc_state->mode_changed || crtc_state->connectors_changed ||
> -	    crtc_state->color_mgmt_changed) {
> +	/*
> +	 * Don't reallocate resources if only ACTIVE or color management
> +	 * values have changed. A change in DSPP requirements is turned into a
> +	 * modeset by dpu_crtc_check_mode_changed(). Reallocating on a plain
> +	 * color_mgmt_changed would move an active CRTC to different CTL/LM
> +	 * blocks without a modeset, leaving the hardware scanning out through
> +	 * stale CTL/LM state (SMMU faults, corrupted output, vblank timeouts).
> +	 */

The same.

> +	if (crtc_state->mode_changed || crtc_state->connectors_changed) {
>  		rc = dpu_crtc_assign_resources(crtc, crtc_state);
>  		if (rc < 0)
>  			return rc;
> -- 
> 2.53.0
> 

-- 
With best wishes
Dmitry
