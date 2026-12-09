Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796825089;
	b=pwufwwTd/JUUbK4vv3XcmcjgEErxBBvPNvJCMa3dwT+t6B6jcAuod7Fhpq04uxL0dDpP
	 aD6DcZlwQP6wMRhPiiLGClfE0KjHGJlPZMVZ5Rp3Gtyipml3sFCHg2Jss6AQsgvQCPTLq
	 FT+sH5QapsEFFQlwNqGADUuGrhUmqUz54iIVS7adDV82valFY3x7tPYXFOqiYIIFIQPLA
	 rWE9DvuCtM2soQp+hJdCjs9noC6zqOkXUIztXHzffEGwmGbKSdEtH2yuAYpqUc9/1KMHK
	 KpuIGTzeGWaJGkS1bLjesG94rfMHPBJLR9OFeFQux8c/eQwyeD+AOuwbUQe/D4DaNRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825089;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nTuc0Ab/KHINtd1l4+gtVG8fb9kyRLVXwDzUZdWl9UA=;
	b=vDOBWPsZULNURUZHIpmwhuNW2aNcn/DGP+ffn8gZFGYSH7ziFlLd6YZueHsElk27fsDD
	 ZkdfPkXFmkd2ZjpBtjNM91suXO/QOgrCKYE9q9hzAWFvgk5akgX6JvgI9i7h5e6M3lxMG
	 FQnl0paAPmHi2V4rMiNHqWcdqrEsvXuaZOPlT+4s9MjcVISAFSg1BL4jzh9yG3mHIbGuz
	 0U4LXO4Jc7iXVUVzCQLCmIsEtgl9IOEpW6Qjc7Ezzj0I1GTFO9RJuh0Wqasvy0gScIQXx
	 kSwOD6Q+2Nfi1qUBW3TuS2cdy1cGjWIvWLKpIcEk2j8euXi8NwHcJVNIPMjURaXgGGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Uvtl8APG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jViKHSi+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAF6A606A339
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 14:04:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAF6A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Uvtl8APG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jViKHSi+
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASjRx3088186
	for <stable@vger.kernel.org>; Wed, 9 Dec 2026 14:04:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=nTuc0Ab/KHINtd1l4+gtVG8fb9kyRLVXwDzUZdWl9UA=; b=Uv
	tl8APGMembgc8lzGv9Ei2sJH2rbtfOcvphJLkX5MBC+VFet3QzMI4IRU2kTYz9dJ
	z2INAZa0RJRP6br0ctT0NqYn9aIdAq6UztU3UnHw+vKTSbQ6SXAOc+AIJAeYsI+e
	SE0R3zmYEYjX6EiGRCNNU+HNhsT6jerbrMitL569AjkmAzLhx1JYdfT5qkPOFBk8
	LSI56gYb9/cunSo3lMK0hHdKXN9Uxw4ow/wereqEhVtjla8IDChg8/5IK73uXnBV
	JGTf00+sw7SdH4OivAGr0ej9I43QL1pOrRHsnzcwTHayLVMqhmwlxhHkWLqQPHUY
	lbTmUkFyHWpOWeXXSbBg==
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173svdh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 09 Dec 2026 14:04:47 +0000 (GMT)
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-46f178d813bso819349fac.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 06:04:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796825087; cv=none;
        d=google.com; s=arc-20260327;
        b=UyV4eD5T+ByvmyrfD7LYGhWhvyKxSmfRd5Zhm3ifOoi5Xn7PMLLWisDmXN8eosb2xP
         4KDMQGTE3GqCjIgIeWWxqsdcHhFdzbtlFQq229NMHrcaQJbif8Y8ZTmRZIfz2KjyRhcm
         e1egR5JK2DBIp4IWYQIubBtIuMI4ljc4EoZC16uJGLBqTZrE5SJfrFjZxLVCvvR2TsGB
         3v++CWMDKYS2dkwCTebydxAKDSrsmX4JVQIzzAp0zUXwMJiw3U0oU+njcj+aMXUKYy1J
         ofVcrAw81Ph7onKqz74E817B639TO7rQ6t1exNw54i9O//BbJsvQSgmIgweDz8GgFZxO
         h06Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=nTuc0Ab/KHINtd1l4+gtVG8fb9kyRLVXwDzUZdWl9UA=;
        fh=UwwRMPpCmA9rsY8TIqJKI4XCxn+i737SOuwmryWG4+o=;
        b=lPlGw16qYtHJ5o+RIcxFU9C/hCfvoYj5Eszh3UC+KVJd2uhTN/is+HFpGoJ/glRhH8
         3aJt92jtV1/TuAglLpDu2tSV0ei4aCD7nX4XlFL0ElOyua6onolkN2TIIKYq3IkxvrLp
         xt9ntK+Ku+QWE0mqko3RzkIgtDkoihLdMdfvOn6LuaXSoXIuvWjFvbkHytszl/qX79k4
         3M8FiClw/vwBm+cl4/p91MIlvz/vRTo4e+i90Dy1OAaDBpFthnmiTCxgCEcA0MdV1CIn
         ePeYNjA4BEh4K0Idl0i+ZiNmyJeNxb2iI6N3KUcHjjfNX7tc425sfUXx/HmW9uosQo3E
         iuCw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796825087; x=1797429887; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nTuc0Ab/KHINtd1l4+gtVG8fb9kyRLVXwDzUZdWl9UA=;
        b=jViKHSi+e7rzLwxfLTeRtv9suzV7hKAcf+DhE9mvjGOOSJ6zHdQLx2JCg5k00NLpnX
         xQYyIDdkSVyM6PKp83UuYuDfALmFyn0Mr3uaVCo7yaz9hBGxxLPsltNwqHnsT9Aut1rP
         Yu2N7lzC4/Br0vDt7hMz6caJPM2k1F4xQpb+0vW8pUJ7pda+n/q20bWLCiqVfPB910Oi
         vN6tnln59E2MOEoKtCoiKsZPYvcf8vtzzRo+A5K3RWib5NkEYpHz+NfeYMrB4eI9tTcE
         P6JJ35iVQPtQeCaiut31DdF+2Nzk/z+Kl+BT7ubXStqPbGr/DiwEHFAzboB56ojXyyu1
         v0ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825087; x=1797429887;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nTuc0Ab/KHINtd1l4+gtVG8fb9kyRLVXwDzUZdWl9UA=;
        b=zyOgjPqMm824kdATzuOM4765g0awmAExYpjaWzD8SGYojSL2ovgp5oqenopzqk/Rbh
         hNgmkw75DDSZx0FG54L5Witc85aqvBzZScPEVsqNdGN6NCAKoMlXoT2GjUSXFFwUvS9A
         SK1xO0dCioBtBNON0idfn0/6yos3h7FuCPQey75E/SEpFGqkwNN0wKjColElo6jc1SUI
         JspCCQM3UHj6gESvyWrjQiXFS/Z9a7bYjSXdKzv04YOJmhGt4f5dMvqVcbggSY3TMW8L
         UyiZK+J5phGS+HYCRdv/6wv++OgKsQdJlAoKVmnO4o4s1PFoz1UWlVDwKZvQT73Fgn2A
         GBLA==
X-Forwarded-Encrypted: i=1; AL+hErHN6HryJAi0iDXqDORhzJKtlASM7+vQ6svWnlYbv5zfTKIruMjg1JAjPS3asq9+/R47gXgDtX8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFcBZjoPsC/6by7sDUZbVSFw5Zsn+vz0GcEpjbuz5dijzfmTfg
	RDf4W48ySp38iCDgJNrPP+Vvc29YkMSkvYEnEA9lXSrMWswzirFI/FSLxJhLXGNd3waqn/f5o4x
	C3nc8/juRLccK9mWppcLIEk3mnuXJ56/4uBE+ktBXX9ST4RWvjWq37dKUaMjSNCvlEKkHh9OaxD
	xkLiK0ZO1+NB0fg60N21bi0O0lQDES8X3RYA==
X-Gm-Gg: AZFdTZecZ5uJle8wIUG8p6VGy8n/8B3fNHCqznClbG04caynj+ySUCYSTkoB8ZUI2vo
	5Ob282wDUAsrHjMU569lruNEsgpjpaY8bt5JnrxveR1rtlnrDXqwf6a4/mN6Pu5ygYptXlYu2Cl
	oeduWxjpnj+vWTkx0kBb4gubdP+z8e1iOg0grsaR6KlhJgHTjOUZSmlrN6FORqB+SlZsvJT9yi1
	wjJ//OGZp5S2gcOO5s8xg==
X-Received: by 2002:a05:6870:8193:b0:4c5:badd:8846 with SMTP id 586e51a60fabf-4f5132bf5d0mr1739022fac.20.1796825086788;
        Wed, 09 Dec 2026 06:04:46 -0800 (PST)
X-Received: by 2002:a05:6870:8193:b0:4c5:badd:8846 with SMTP id
 586e51a60fabf-4f5132bf5d0mr1738993fac.20.1796825086367; Wed, 09 Dec 2026
 06:04:46 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203143807.7404-1-tvrtko.ursulin@igalia.com> <c7791206-5bc0-469d-802f-377c4721be8b@igalia.com>
In-Reply-To: <c7791206-5bc0-469d-802f-377c4721be8b@igalia.com>
Reply-To: rob.clark@oss.qualcomm.com
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 06:04:35 -0800
X-Gm-Features: Aa3M54oDMB7bx8oGTSrNStqXvO9V4jTA4hGGby2auVg474Ue7SsFaZG5B35PlHc
Message-ID: <CACSVV02YGRzEEnvz7Njp8gp8cAeCVHS+hLWUs9cnFXbK9TkvHw@mail.gmail.com>
Subject: Re: [PATCH] drm/msm: Check drm_sched_entity_init() return value
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Cc: dri-devel@lists.freedesktop.org, kernel-dev@igalia.com,
        Dmitry Baryshkov <lumag@kernel.org>, linux-arm-msm@vger.kernel.org,
        freedreno@lists.freedesktop.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: 1dlP0jA2F9-K-Fg7lf-Rc0He88d-U_Gu
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b195fff cx=c_pps
 a=CWtnpBpaoqyeOyNyJ5EW7Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=V2sgnzSHAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=e5mUnYsNAAAA:8 a=Je2FYa6uP1TudNYl2HUA:9 a=QEXdDO2ut3YA:10
 a=vh23qwtRXIYOdz9xvnmn:22 a=Z31ocT7rh6aUJxSkT1EX:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MiBTYWx0ZWRfXyKuN69JeK2MA
 XxbhauVQQ8U1ZZXJ465boUAE16QrcWAGVJ6Vp2OXWChh3GZUZLiQivmk0ib4qbqrK7cwPacpvZw
 /Mfp2KBU0sgt7NfzGN0hp8NvZPWYFnE=
X-Proofpoint-ORIG-GUID: 1dlP0jA2F9-K-Fg7lf-Rc0He88d-U_Gu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MiBTYWx0ZWRfX3kzCb4YoI7yC
 i1JIRXJYjNw7r3oWe5pQSAQXh2h5VkD6wEyRYOeQu+l/bzaa05xkZaO/aAjOm9eFYqpUUZaEnxH
 NCWxPeeDFawZCVvUlOUA6mWSRixBMme+KHliDEvYF4gLr4hvIrjjdzHkm0dwki1PUuf909bXQ8G
 0dGb0p44fyzgdBz/nzJlbPJ0X2n3l8AHrbvEiiGYqMitZEK/mbzoDvLH/+r4VPyWl4Md2175hmX
 RZ8sHSm099Gcrx+r3DBxi5HPnymUYaymunw0QJKydQHsUcGU1aHrspvv/QEcLjZshNcKBMdK0k8
 DXRdmE8h5H+xmusSrf3oGXOsn1bl50GV/7hhb84ndMpihiCxheqaiqy48PIvfftGqU0elZyIsn3
 sMmXIHwiKSINlycvHInozWBeKYGhOaVEEF/NR6pyrrGdXWFeOqjIarZDBHSJyiiUpQ3yLg/geL7
 96HC2bxdFv3VXvsbh/g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090052

On Wed, Dec 9, 2026 at 1:34=E2=80=AFAM Tvrtko Ursulin <tvrtko.ursulin@igali=
a.com> wrote:
>
>
> Gentle reminder if anyone on the msm side would be able to give this fix
> a smoke test and r-b.
>
> Thanks,
>
> Tvrtko
>
> On 03/12/2026 14:38, Tvrtko Ursulin wrote:
> > Check drm_sched_entity_init() return value since ever since commit
> > fd177135f0e6 ("drm/sched: Account entity GPU time")
> > drm_sched_entity_init() can fail with -ENOMEM regardless of the sanity =
of
> > the input parameters.
> >
> > Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> > Fixes: fd177135f0e6 ("drm/sched: Account entity GPU time")
> > Cc: Rob Clark <robin.clark@oss.qualcomm.com>
> > Cc: Dmitry Baryshkov <lumag@kernel.org>
> > Cc: linux-arm-msm@vger.kernel.org
> > Cc: freedreno@lists.freedesktop.org
> > Cc: <stable@vger.kernel.org> # v7.2+

Reviewed-by: Rob Clark <rob.clark@oss.qualcomm.com>

> > ---
> > Compile tested only.
> > ---
> >   drivers/gpu/drm/msm/msm_submitqueue.c | 9 +++++++--
> >   1 file changed, 7 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/msm/msm_submitqueue.c b/drivers/gpu/drm/ms=
m/msm_submitqueue.c
> > index 8d550d281704..16852cf0c081 100644
> > --- a/drivers/gpu/drm/msm/msm_submitqueue.c
> > +++ b/drivers/gpu/drm/msm/msm_submitqueue.c
> > @@ -227,8 +227,13 @@ int msm_submitqueue_create(struct drm_device *drm,=
 struct msm_context *ctx,
> >
> >               queue->entity =3D &queue->_vm_bind_entity[0];
> >
> > -             drm_sched_entity_init(queue->entity, DRM_SCHED_PRIORITY_K=
ERNEL,
> > -                                   &sched, 1, NULL);
> > +             ret =3D drm_sched_entity_init(queue->entity,
> > +                                         DRM_SCHED_PRIORITY_KERNEL,
> > +                                         &sched, 1, NULL);
> > +             if (ret) {
> > +                     kfree(queue);
> > +                     return ret;
> > +             }
> >       } else {
> >               queue->ring_nr =3D ring_nr;
> >
>
