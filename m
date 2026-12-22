Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797933257;
	b=cG/MrIhqQzIKE88+jxbVRr7Kr3DjOs/4wvMHwRy7sqbCz3ceShcH33Xl8YbPM5UQ58mb
	 jYopAwlDmSZ2sHG+2MSiPLsdNz+CuEVzVWDqLCjp4vvd6cILMZXUGs8bxJZX3AVmYCkAE
	 Z12q6l/FefzJzJperJ8KnJ6BdrOYgn/mcm5mkegQKSXFjkpli+4tp2xCRv7DDKVx5fpPC
	 W9b2u+KrhouSwaOWvoHDwwKVpEoDruf6Q0CvYMhjwQsvoEQNqlUa1YtFNt1VIc96livQv
	 bupZM8vm+FQQHIb/wOPRp6eAB0nNIULNkybc9PtfXAngyp++299PD2A4bHQ2eW8ggpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933257;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WvQIwO4AtiulxaEV27PfBCwnMF3N7PKLPP/gLSeqOEQ=;
	b=BY+/WfkZtI/czH8MdpBpmv8UZBIZ+egkgUqP5Tmc+E6b27XD50kgJn0ZJfVqauXPz/cn
	 Fq4Eno9Mh5B0w9ca47Pzh1BVgUb9zeWPEsyFRgC8gbT8tZw2Dj5qLaDF3R/Zm02TZvJgv
	 TLsPS1b6ENaEHAGUxrEgob2QN6NR0HqMYBkoZU3aj41W4OEm+lxcD74BTxPo+v11e4uZc
	 pkBHjQybu+oHHrEVmOxodyQEI/0ghw1uINer32/nG2ShLJdJU/3V4HGCZ91JQyqq62iDj
	 +lrcMqCjJiz3sQkncZfALuMxGr+eV17jrq7RYa/383kVaTn3/ffnk/tlcfTqBpfN3tg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DvkgXpNt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yp0dOVZg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26994606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 09:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26994606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DvkgXpNt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yp0dOVZg
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BJSU1651847
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 09:54:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WvQIwO4AtiulxaEV27PfBCwnMF3N7PKLPP/gLSeqOEQ=; b=DvkgXpNtMfNiDqbm
	WRQ+IOJ1Wcu4TMiEOWcVu3gidBJWd5GtM5i7CQ5fvrm7kBVc9Ie/PVLnejZ1cknt
	dWTVLAYvDTlsmPvXGwCe68b835Vl7jb909316vmgIr7N5Da4C8/K4yPvzZQnQzrK
	HeR1MUf2+EJWZi9ZUWFU5kodNS6jJAZwetKxoCktMnb1tNKKFa9jFK9f7zR71Gko
	tkM2VY/v6vwiyPCJ64HOeGCiSTYdMeMOVbho3SXVj2DLMJrGewRHjlU8cbfR0R9g
	ofWR3L8nnESmznsTZC+MzuPgV38YXx9a1DBAF2A2CYe3Qb496ms7Y4LMV7U91lhG
	W70K3Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbtnj95g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 09:54:16 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94d50bd21f9so108903585a.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 01:54:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797933255; cv=none;
        d=google.com; s=arc-20260327;
        b=nQxMyMv3GgjcLb7d7VaxSMvrBwfS53qcCRKaHHWZATpqZ7d+X6uz5WjSGhrQ/c3vPk
         noVxXVzSXMU+WVMC5JDYLtVo+SE7aPRCHQHg2galW05NmYmwOMAuiAUHmqvDWAgSjAlb
         VzLNFyssnJdIozTI92AvJ0hE6pgTIt4652M5wRzQyZDneq+oCA2EwIZMBwAbBiSLZJds
         gPdG62fYws60ZTGHK9t0vjEuz/K0J9lL4zT3e1UW5vG6rqCdnSlnw5KvACgZpL9vBVF3
         2V6HGHAluJ10hy6onaHZflQQ5oeEhcvAo7NISJlERRWOz+wPJfUSTPmW31EAq5+dd4UF
         1/5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WvQIwO4AtiulxaEV27PfBCwnMF3N7PKLPP/gLSeqOEQ=;
        fh=UEYCvAJXsDgI1RlpGL90qLbeSJ92ZSA9yD59/RLJSeU=;
        b=NUD/+kuDl9rTFgrnXCSTP8W0TTir9h2Cm7QOkVLIxqDV/FhDEaWcxVumxx9aBcnKRr
         201PXfyOuJsrFiCgSOtsZpvEqDac7PRdny9N9DhC+8L09g406MZ22iIroo2TN+h8rm8H
         psMvK8XO3aVWht5OiXGvW4FVnIYg9PpS5w1zR6Qwa2DLAIUcYrS+i1lpmd00PPgMDvPH
         MmGF0wnDS/kE9ZbRnGpwfLW12NumhK3V4Bbd9Y1ddBZuEcZEVqhUjjUIqNU4YV7MXJ0K
         VjSpCxVDNROsjVTRUxuJ4e2hmGPUGLNVWU3CAGx3CxhWbBOzDe/pnNXmby4mVdMn8zxT
         gaSg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797933255; x=1798538055; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WvQIwO4AtiulxaEV27PfBCwnMF3N7PKLPP/gLSeqOEQ=;
        b=Yp0dOVZgnbC9/zRKXw3IdMxClVEuEA81iMJ74BIKkeedSK89wvRrqyykTRlF35sLq7
         F0wUoHT6QucFeQL2a338DvNEnRNK9mSaKVDOOq8cG6kyelTStYARO9BE/7WmlfyvEB/9
         XWQm2plmWUI/T/OZ7iJ1gHZh4EnqtKgQDN99OLYV8PwSdopn9BzjVIBuQ9c+BDuyjRwN
         Gf429cGqrXg+ev2ieB60jiL+n9CzJIzKDOHLj4xBcf3a4m52ybwqPna6MMtTMo5BfFQQ
         8ygGsdXSwlLJOW0LO6HznPpIYS4PJuCUltmjlmeNB5n45jd63vLkn7La8a1VXsmQmq8h
         qspg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797933255; x=1798538055;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WvQIwO4AtiulxaEV27PfBCwnMF3N7PKLPP/gLSeqOEQ=;
        b=Grm/vZFn34tVDatOjWanRqpWowqTgQbPWfdkWzMn/Lv9w6qkyYkVwhc2jOJR1++jNz
         FtTObY35wgNzTpvkKor/ZSAcrAofs3qouSs1uwxsp1TT6cW03enSyL33iDcaiWLCl/jE
         VN+wgkp+D4BYxKSC16dMaIoB2zogrcSBEDCGvOYRFzfjmTtX3twFjA09uqAIyjZytsGe
         Fx8UXFPbt3nCfrGk2X9BbFMQ8+A1B74HPfLpy7DIV6ihC4Y2EBgiuS4FjVxm0KrlChKN
         WtHZMatJFKSaL4Dxi0HaAyKnw+oQxHTyG8/H3Mw3IT152fTegkegZcb7pLe2il3AjJa2
         u6uQ==
X-Forwarded-Encrypted: i=1; AL+hErGbtDdFPZu+9GtvB7bGR4w2Ny+L7YfBnX9QHz3RQ8FEkFO85NTXyV2tpgr4e5+Hq/dAr7zUj84=@vger.kernel.org
X-Gm-Message-State: AB4q+uGe9XwS+RPBuaCrfh1QrJze1yRAoggEery+F31KuZwohYL7UfeZ
	K/Y0nX8y9kBoLedCvTjNB0r7vF7MGip0veeVuWCQUPXPwM5CUm/OnIN+hBbwwCmzbMZ7Gj00ssc
	oj+setfpDtF8fTdD9hiJPA4QrGfSki5y7tF1WCU0Gwsn6p+NGRTz2k3iYEYvcmwejXA3Q6DCBkn
	8y227uPnTzzrEWhukZj2Rz5swq8aWJ81mjWg==
X-Gm-Gg: AZFdTZd+syezOZgzQ/CjGRVlzDfVsaeTMP/hFAMvz1MTOpglulLJ35zL+F2hm41I9Da
	bQWfW7DuEeWyj3HkkCPuRTSAXtYr2vO30AbqbIq80etE4MImitGhMerVv6KJXJgbV/ELNKXvdVs
	aio87N++m0HbNHk+Y3XPRWJs/h7SPjXEdq99AT5qUIzl3Givm+JXs4UylrtGOYU5yDu4ApJ7REI
	lN7uCc/BLVNU8B/GRQ6UKkMUWVV1C6i2A+NnxdeUlTS7TZxkmjczf8axkMj1oT2kkOiszYTpXip
	sN4SAzVtLaiBeTbdM+XzdsyxHbYl62LIasgmiR8=
X-Received: by 2002:a05:620a:17a4:b0:939:6dea:4f1b with SMTP id af79cd13be357-9562c9bdd9cmr217887585a.49.1797933255338;
        Tue, 22 Dec 2026 01:54:15 -0800 (PST)
X-Received: by 2002:a05:620a:17a4:b0:939:6dea:4f1b with SMTP id
 af79cd13be357-9562c9bdd9cmr217885185a.49.1797933254862; Tue, 22 Dec 2026
 01:54:14 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-fix-camss-height-clamping-v1-1-08f4bd28eec4@oss.qualcomm.com>
 <7a3f240a-2cdd-4f65-80dd-1d532ba51f4e@oss.qualcomm.com>
In-Reply-To: <7a3f240a-2cdd-4f65-80dd-1d532ba51f4e@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 10:54:04 +0100
X-Gm-Features: Aa3M54qaSFlgnJtDdd0YuSRwlRxfWP_-AZRQSLE9oO0BdZ8OmjfdUBXH4opo9ew
Message-ID: <CAFEp6-0LW3rMubDxn3BCr+3OCYEyu8ew0rn7B78qkvegwGTayw@mail.gmail.com>
Subject: Re: [PATCH] media: qcom: camss: Fix frame height clamping for
 line-based video nodes
To: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
Cc: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Hans Verkuil <hverkuil@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: mjJZqasEvgEC2tJH6CRh2h7ZszDRz2Nt
X-Authority-Analysis: v=2.4 cv=UNxIjyfy c=1 sm=1 tr=0 ts=6b2a48c8 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=yi-ThM2nqcnrYOoldvEA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMyBTYWx0ZWRfX4K0lhpCq2Pft
 SCWr07jx88Jv7fcGUH+wQH6fyMeiRLSoCIQDI9s058PbRmhoisB1qvalZlJqYocJI/U0aBkbWMO
 pX87MdvaFZ6c53K5+Bcc6kwv1jI2KgY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMyBTYWx0ZWRfX1lEfQsX4HNhn
 ihxxrrIxazjKi2ZTt3ek6bqqmF0DhAQS+9PtL5TAaWzRz3DDc62FtmBzVd5r8oluca/hLRyjQEN
 lro1/Ni80PJCTqfmfwytPzAOpfo4jrr/kRH/luTwGBxa8U1QZCi3ndG3lndWDU0Gj4c1s0vtoxq
 QyPzOAHimeaJmk3YKN/Beo43R8CE2unzBkWD85mXY5umM4HoIHfAmJ5gwgBYMr9CmKnkVBOXIMy
 PLk03UgC2RSCI/GLh/T5UCgOeCkgwcPdOS2u95nrUhqyXRdH9RhBzyILZH/Rm9duCDdLBDCU+9n
 ZS4ZluIbTL1FW6t/ZrgE77tpuqoKUjzYlImJ6Re/6Xk4lxj7NFEvQTLxt6bOQnnprevVcSKkJgt
 Mhh+yWGb0pu0yiM4dDBHrVpCON1Ukv7mfkQlHpeJD1GbQhaf4RoJhp7ll92Zi/VSTpwEYWESPU7
 j4HFUEk8TB+fDVSQ6Ow==
X-Proofpoint-GUID: mjJZqasEvgEC2tJH6CRh2h7ZszDRz2Nt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 bulkscore=0 spamscore=0 malwarescore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220023

Hi Vijay,

On Mon, Dec 21, 2026 at 9:55=E2=80=AFPM Vijay Kumar Tumati
<vijay.tumati@oss.qualcomm.com> wrote:
>
> Hi Loic,
>
> On 12/21/2026 7:41 AM, Loic Poulain wrote:
> > __video_try_fmt() unconditionally clamps the requested frame height to
> > CAMSS_FRAME_MAX_HEIGHT_RDI (8191), while for line-based (PIX) video
> > nodes the plane sizeimage is capped to CAMSS_FRAME_MAX_HEIGHT_PIX (4096=
)
> > lines.
> >
> > A line-based node can therefore accept a height of up to 8191 lines
> > with buffers only sized for 4096 lines. As pix_mp->height is later used
> > to program the VFE write master, the hardware can DMA past the end of
> > the buffer and corrupt memory.
> >
> > Compute the maximum height once, based on the node type, and use it for
> > both the height and the sizeimage clamping.
> >
> > Fixes: 7b4aff6f8104 ("media: camss: vfe: Support for frame padding")
> > Cc: stable@vger.kernel.org
> > Link: https://sashiko.dev/#/bug/linux-3a25c105-f8a3-4839-9583-7899449ac=
f5a
> > Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> > ---
> >   drivers/media/platform/qcom/camss/camss-video.c | 8 +++++---
> >   1 file changed, 5 insertions(+), 3 deletions(-)
> >
> > diff --git a/drivers/media/platform/qcom/camss/camss-video.c b/drivers/=
media/platform/qcom/camss/camss-video.c
> > index 678d1cae8dae..02f339ace4a3 100644
> > --- a/drivers/media/platform/qcom/camss/camss-video.c
> > +++ b/drivers/media/platform/qcom/camss/camss-video.c
> > @@ -476,6 +476,8 @@ static int video_g_fmt(struct file *file, void *fh,=
 struct v4l2_format *f)
> >   static int __video_try_fmt(struct camss_video *video, struct v4l2_for=
mat *f)
> >   {
> >       unsigned int alignment =3D video->bpl_alignment;
> > +     u32 max_height =3D video->line_based ? CAMSS_FRAME_MAX_HEIGHT_PIX=
 :
> > +                                          CAMSS_FRAME_MAX_HEIGHT_RDI;
> >       struct v4l2_pix_format_mplane *pix_mp;
> >       const struct camss_format_info *fi;
> >       struct v4l2_plane_pix_format *p;
> > @@ -494,7 +496,7 @@ static int __video_try_fmt(struct camss_video *vide=
o, struct v4l2_format *f)
> >                                                 1, 65528);
> >                       sizeimage[i] =3D clamp_t(u32, p->sizeimage,
> >                                              bytesperline[i],
> > -                                            bytesperline[i] * CAMSS_FR=
AME_MAX_HEIGHT_PIX);
> > +                                            bytesperline[i] * max_heig=
ht);
> >               }
> >
> >       for (j =3D 0; j < video->nformats; j++)
> > @@ -515,7 +517,7 @@ static int __video_try_fmt(struct camss_video *vide=
o, struct v4l2_format *f)
> >
> >       pix_mp->pixelformat =3D fi->pixelformat;
> >       pix_mp->width =3D clamp_t(u32, width, 1, CAMSS_FRAME_MAX_WIDTH);
> > -     pix_mp->height =3D clamp_t(u32, height, 1, CAMSS_FRAME_MAX_HEIGHT=
_RDI);
> > +     pix_mp->height =3D clamp_t(u32, height, 1, max_height);
> >       pix_mp->num_planes =3D fi->planes;
> >       for (i =3D 0; i < pix_mp->num_planes; i++) {
> >               bpl =3D pix_mp->width / fi->hsub[i].numerator *
> > @@ -541,7 +543,7 @@ static int __video_try_fmt(struct camss_video *vide=
o, struct v4l2_format *f)
> >                                                 1, 65528);
> >                       p->sizeimage =3D clamp_t(u32, p->sizeimage,
> >                                              p->bytesperline,
> > -                                            p->bytesperline * CAMSS_FR=
AME_MAX_HEIGHT_PIX);
> > +                                            p->bytesperline * max_heig=
ht);
> Is my understanding correct that pix_mp->height represents the image
> height (i.e, number of Y rows only, in NV21 for ex)? If yes, this image
> size clamping based on that looks incorrect, if this is a V4L2 memory
> plane consisting of all the image planes (Y and VU)? Do we need to do
> the clamping based on fi->vsub as well, like this function is doing
> above? Btw, this seems to have existed before as well but we could
> consider fixing this, if we intend to fix the buffer overrun fully.

Yes, at the moment, clamping is incorrect for semi-planar formats. I
think if we want to go further, there is some cleanup to do in that
function, will do for V2.

Thanks,
Loic

> >                       lines =3D p->sizeimage / p->bytesperline;
> >
> >                       if (p->bytesperline < bytesperline[i])
> >
> > ---
> > base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
> > change-id: 20261221-fix-camss-height-clamping-4f1dadacb4fe
> >
> > Best regards,
> > --
> > Loic Poulain <loic.poulain@oss.qualcomm.com>
>
> Thanks,
> Vijay.
>
